# Connecting to Server
[](ConnectionObject.htm)[![Parent](img/arrow_up.png)](ConnectionObject.htm)[![Previous](img/arrow_left.png)](ConnectionObject.htm)[![Next](img/arrow_right.png)](ConnectingtoanEmbeddedServer.htm)

Instantiation of the connection object may be done only with the bellow command or function:

FWCONNECT oCn HOST cHost USER cUser PASSWORD cPwd [DB cdb] [PORT nPort] [FLAGS nFlags]
or oCn := maria_Connect( cHost, [cDB], cUser, cPwd, [nPort], [nFlags] )
or oCn := maria_Connect( { server, database, user, password, port, flags } ) // database,port,flags are optional
or oCn := maria_Connect( "server,database,user,password" )

Where:

cServer- Address of the Server(e.g. localhost)

cUser- Name of the User

cPwd- User password

cDB- Name of the MySql Schema

nPort- Port Number, default value is 3306

nFlags-

Example:

FWCONNECT oCn HOST "localhost" USER "root" PASSWORD "secret" DB "fwh"
if oCn == nil
? "Connect Fail"
return nil
else
oRs := oCn:RowSet( "customer" )
XBROWSER oRs FASTEDIT
oCn:Close()
endif

Other Example

oCn := maria_Connect("server,database,user,password", .T. )

Last parameter .T. means ShowError. In that case(.T.) the library shows the error as MySql shows.

You can suppress display of error by this way:

oCn := maria_Connect("server,database,user,password", .F. )

if oCn == nil

? "connection failed"

// display your own error

return nil

endif

Created with the Personal Edition of HelpNDoc:[iPhone web sites made easy](https://www.helpndoc.com/feature-tour/iphone-website-generation)