import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:nfc_id_reader/mrz_helper.dart';

void main() {
  test('extracts the MRZ without printing identity data', () {
    final printed = <String>[];
    final mrz = runZoned(
      () => MrzHelper.extractMRZ(
        RecognizedText(
          text: 'IDIRQAL36266736199472118365<<<\n'
              '9403155M3112314IRQ<<<<<<<<<<<8\n'
              'SPECIMEN<<TEST<<<<<<<<<<<<<<<<',
          blocks: [],
        ),
      ),
      zoneSpecification: ZoneSpecification(
        print: (_, __, ___, line) => printed.add(line),
      ),
    );

    expect(mrz, {
      'docNumber': 'AL3626673',
      'dob': '940315',
      'expiry': '311231',
    });
    expect(printed, isEmpty);
  });
}
