import 'package:args/args.dart';
import 'package:tally_ledger_export/tally_ledger_export.dart' as tally_ledger_export;

void main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption('company', abbr: 'c')
    ..addOption('host', abbr: 'h')
    ..addFlag('verbose', abbr: 'v');

  final args = parser.parse(arguments);
  final company = args.option('company') ?? '';
  final host = args.option('host') ?? '';
  final verbose = args.flag('verbose');

  if (company.isNotEmpty && host.isNotEmpty) {
    await tally_ledger_export.ledgerExport(company, host, verbose);
  }
  // await tally_ledger_export.ledgerExport('LINGA CHEMICALS 24-25', 'http://127.0.0.1:9000');
}
