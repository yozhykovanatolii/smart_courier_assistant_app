import 'package:intl/intl.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:smart_courier_assistant_app/domain/entity/order_entity.dart';
import 'package:smart_courier_assistant_app/localization/generated/l10n.dart';
import 'package:smart_courier_assistant_app/ui/extensions/delivery_result_extension.dart';
import 'package:smart_courier_assistant_app/ui/extensions/delivery_risk_extension.dart';
import 'package:smart_courier_assistant_app/ui/extensions/order_status_extension.dart';

class PdfGenerator {
  static Future<void> generateOrderReportPdf(
    OrderEntity order,
    BuildContext context,
  ) async {
    final l10n = S.of(context);
    final orderDeliveryRisk = order.deliveryRisk.mapDeliveryRiskToText(context);

    final pdf = pw.Document();
    final robotoData = await rootBundle.load('assets/fonts/Roboto-Regular.ttf');
    final robotoFont = pw.Font.ttf(robotoData);
    final emoji = await PdfGoogleFonts.notoColorEmoji();

    final theme = pw.ThemeData.withFont(
      base: robotoFont,
      bold: robotoFont,
      fontFallback: [emoji],
    );

    final List<pw.MemoryImage> proofImages = [];
    final proof = order.proofDeliveryEntity;
    if (proof != null && proof.orderPhotos.isNotEmpty) {
      for (final url in proof.orderPhotos) {
        final imageBytes = await _downloadImageBytes(url);
        if (imageBytes != null) {
          proofImages.add(pw.MemoryImage(imageBytes));
        }
      }
    }

    pdf.addPage(
      pw.MultiPage(
        theme: theme,
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context pdfContext) {
          return [
            pw.Header(
              level: 0,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    l10n.orderId(order.id),
                    style: pw.TextStyle(
                      font: robotoFont,
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey200,
                      borderRadius: pw.BorderRadius.circular(6),
                    ),
                    child: pw.Text(
                      order.status.mapOrderStatusToText(context),
                      style: pw.TextStyle(
                        font: robotoFont,
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 12),
            _buildSectionBox(
              font: robotoFont,
              title: l10n.orderInformation,
              children: [
                _buildInfoRow(
                  robotoFont,
                  l10n.clientFullNamePdfText(order.clientFullName),
                ),
                _buildInfoRow(
                  robotoFont,
                  l10n.clientPhoneNumberPdfText(order.clientPhoneNumber),
                ),
                _buildInfoRow(
                  robotoFont,
                  l10n.orderAddressPdfText(order.address.name),
                ),
                _buildInfoRow(
                  robotoFont,
                  l10n.bottlesForDelivery(order.bottleQuantity),
                ),
                pw.Divider(color: PdfColors.grey300),
                _buildInfoRow(
                  robotoFont,
                  l10n.orderDeliverByPdfText(_formatDate(order.deliveryBy)),
                ),
                _buildInfoRow(
                  robotoFont,
                  l10n.orderPlannedEtaPdfText(_formatDate(order.plannedEta)),
                ),
                _buildInfoRow(
                  robotoFont,
                  l10n.deliveryRiskPdfText(orderDeliveryRisk ?? l10n.unknown),
                ),
              ],
            ),

            pw.SizedBox(height: 20),

            if (proof != null) ...[
              _buildSectionBox(
                font: robotoFont,
                title: l10n.deliveryConfirmation,
                borderColor: PdfColors.green700,
                children: [
                  _buildInfoRow(
                    robotoFont,
                    l10n.resultDelivery(
                      proof.deliveryResult.mapDeliveryResultToText(context),
                    ),
                  ),
                  _buildInfoRow(
                    robotoFont,
                    l10n.emptyContainersCollected(proof.entiesCollected),
                  ),
                  _buildInfoRow(
                    robotoFont,
                    l10n.confirmationTime(_formatDate(proof.confirmedAt)),
                  ),
                  _buildInfoRow(
                    robotoFont,
                    l10n.deliveryCoordinates(
                      proof.latitude.toStringAsFixed(5),
                      proof.longitude.toStringAsFixed(5),
                    ),
                  ),
                ],
              ),

              if (proofImages.isNotEmpty) ...[
                pw.SizedBox(height: 16),
                pw.Text(
                  l10n.deliveryPhotos,
                  style: pw.TextStyle(
                    font: robotoFont,
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 8),
                pw.Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: proofImages.map((img) {
                    return pw.Container(
                      width: 240,
                      height: 180,
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.grey400),
                        borderRadius: pw.BorderRadius.circular(8),
                      ),
                      child: pw.ClipRRect(
                        horizontalRadius: 8,
                        verticalRadius: 8,
                        child: pw.Image(img, fit: pw.BoxFit.cover),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ] else ...[
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  color: PdfColors.amber50,
                  border: pw.Border.all(color: PdfColors.amber300),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Text(
                  l10n.emptyDeliveryConfirmation,
                  style: pw.TextStyle(
                    font: robotoFont,
                    fontSize: 14,
                    color: PdfColors.amber900,
                  ),
                ),
              ),
            ],
          ];
        },
      ),
    );

    final downloadsPath = '/storage/emulated/0/Download';
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('$downloadsPath/order_${order.id}_$timestamp.pdf');
    await file.writeAsBytes(await pdf.save());
  }

  static String _formatDate(DateTime date) {
    return DateFormat('dd.MM.yyyy HH:mm').format(date.toLocal());
  }

  static pw.Widget _buildSectionBox({
    required pw.Font font,
    required String title,
    required List<pw.Widget> children,
    PdfColor borderColor = PdfColors.grey400,
  }) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.all(14),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: borderColor, width: 1),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(
              font: font,
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  static pw.Widget _buildInfoRow(pw.Font font, String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: 14),
      ),
    );
  }

  static Future<Uint8List?> _downloadImageBytes(String url) async {
    try {
      final uri = Uri.parse(url);
      final httpClient = HttpClient();
      final request = await httpClient.getUrl(uri);
      final response = await request.close();
      if (response.statusCode == 200) {
        final bytes = await consolidateHttpClientResponseBytes(response);
        return bytes;
      }
    } catch (_) {}
    return null;
  }
}
