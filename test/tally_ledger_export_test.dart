import 'package:tally_ledger_export/tally_ledger_export.dart';
import 'package:test/test.dart';

void main() async {
  test('ledgerExport', () async {
    await ledgerExport('LINGA CHEMICALS 24-25', 'http://127.0.0.1:9000', true);
  });
}
