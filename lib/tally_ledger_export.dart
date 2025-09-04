import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:xml/xml.dart';
import 'package:xml/xpath.dart';

Future<void> ledgerExport(String companyName, String tallyUrl, bool verbose) async {
  final client = Dio(BaseOptions(baseUrl: tallyUrl));
  final String query = '''<ENVELOPE>
    	<HEADER>
    		<VERSION>1</VERSION>
    		<TALLYREQUEST>EXPORT</TALLYREQUEST>
    		<TYPE>COLLECTION</TYPE>
    		<ID>CUSTOMLEDGERCOLL</ID>
    	</HEADER>
    	<BODY>
    	<DESC>
    		<STATICVARIABLES>
    		<SVEXPORTFORMAT>\$\$SysName:XML</SVEXPORTFORMAT>
    		<SVCURRENTCOMPANY>$companyName</SVCURRENTCOMPANY>
    		</STATICVARIABLES>
    		<TDL>
    		<TDLMESSAGE>
    			<COLLECTION NAME="CUSTOMLEDGERCOLL">
    			<TYPE>LEDGER</TYPE>
    			<FETCH>LEDGERNAME</FETCH>
    			</COLLECTION>
    		</TDLMESSAGE>
    		</TDL>
    	</DESC>
    	</BODY>
    </ENVELOPE>''';
  Response<dynamic> response;
  try {
    response = await client.get(
      '/',
      data: query,
      options: Options(contentType: 'Content-Type: application/xml'),
    );
  } catch (_) {
    print('\nCould not query or connect tally host\n');
    return;
  }
  if (response.data == null) {
    print('\nResponse data is null\n');
    return;
  }
  String ledgersStr = '{}';
  try {
    final document = XmlDocument.parse(response.data);
    final ledgers = document
        .xpath('/ENVELOPE/BODY/DATA/COLLECTION/LEDGER')
        .map((x) => (x as XmlElement).getAttribute("NAME")!)
        .toList();
    ledgersStr = jsonEncode(ledgers);
    if (verbose) {
      print('\n');
      for (final ledger in ledgers) {
        print(ledger);
      }
      print('\n');
    }
  } catch (ex) {
    print('\nCould not parse response data\n');
  }

  try {
    final file = File('tally_ledgers.json');
    await file.writeAsString(ledgersStr);
    print('\nTally ledgers exported in ${file.path}\n');
  } catch (_) {
    print('\nCould not write ledgers as json\n');
  }
}
