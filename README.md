# Auditplus Tally Ledger Export Tool

### Commands:

#### Create New Project
* dart create -t console tally_ledger_export

#### Enter into project folder
* cd .\tally_ledger_export\

#### Used Packages
* dart pub add xml dio args

#### Run Project
* dart run

#### Compile to executable
* dart compile exe bin/tally_ledger_export.dart

#### Run executable
* tally_ledger_export\bin> ./tally_ledger_export

#### Run Options
* tally_ledger_export\bin> ./tally_ledger_export.exe -c "APTally" -h "http://127.0.0.1:9000" -v

* -c company
* -h host
* -v verbose

#### Possible Responses

* Tally export success as file 'tally_ledgers.json'
* Tally connect error
* File write error
* Response data null error
* Response data cannot be parsed error

#### Screenshot
* Tally Export

![tally export](tally_export.png)    

* Exported Ledgers

![exported ledgers](exported_ledgers.png)    

* Tally Connect Error

![tally connect error](tally_connect_error.png)  

* File Write Error

![file write error](file_write_error.png)  

