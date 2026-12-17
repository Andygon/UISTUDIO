# Silent Automatic Daily Backups
[](BackupandRestore.htm)[![Parent](img/arrow_up.png)](BackupandRestore.htm)[![Previous](img/arrow_left.png)](Restore.htm)[![Next](img/arrow_right.png)](EncryptedBackupfiles.htm)

Implementing asilent automatic backupwith FWH is easy, just build the exe of the code bellow in c:\fwh\samples folder.

#include "fivewin.ch"

function Main()

local oCn

oCn := mysql_Connect( "localhost", "fwh", "gnrao", "secret" ) // DB selected is FWH
oCn:BackUp( NIL, "c:\mysqlbackups\" )

return nil

Now use Windows TaskSheduler to run this program every night at 03:00 AM silently using SYSTEM user account.

Every morning this program creates a new folder with the weekday name and creates a backup in that folder.

Example:

c:\mysqlbackups\monday\fwh.sql
c:\mysqlbackups\tuesday\fwh.sql
etc.

Created with the Personal Edition of HelpNDoc:[Easy to use tool to create HTML Help files and Help web sites](https://www.helpndoc.com/help-authoring-tool)