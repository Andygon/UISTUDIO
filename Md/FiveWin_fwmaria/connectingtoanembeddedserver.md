# Connecting to an Embedded Server
[](ConnectionObject.htm)[![Parent](img/arrow_up.png)](ConnectionObject.htm)[![Previous](img/arrow_left.png)](ConnectingtoServer.htm)[![Next](img/arrow_right.png)](DATAs.htm)

Also is possible to use FWMariaDB to create and use MYSQL embedded server, using libmysqld.dll instead of libmariadb.dll (or libmysql.dll). This Possible only with 32 bit Borland and MSVC Harbour / xHarbour. Not possible with 64 bit compliers.Mysql embedded version, we do not need to install any server. Stores the data in a local folder. It is easy to distribute such a program to your clients.

Usage:

1) Download libmysqld.dll
2) Build implib libmysqld.lib for borland or msvc compiler as required.
3) Link the application with this implib instead of libmariadb.dll (or libmysql.lib)
4) Locate or create a folder containing "errmsg.sys" file for the language required. (cLangFolder)
5) Creae a folder for creation of the embedded server.(cDataFolder)
6) Use the same command for connection, specifying cDatFolder (with trailing backslash) as HOST and cLangFolder as LANGFOLDER.

Important:cDataFolder should contain trailing backslash.

Syntax:

FWCONNECT oCn HOST cDataFolder [LANGFOLDER cLangFolder] [DATABASE cDatabase]
//OR
oCn := maria_Embedded( cDataFolder, [cDataBase], [cLangFolder] )

Notes:

If cDataFolder contains "errmsg.sys" file, cLangFolder can be omitted.
All other functionality remains same as FWMARIADB server and rowsets

Unicode:

To work with Unicode data, set FW_SetUnicode( .T. ) and then connect to the Server. To get best results, set FW_SetUnicode( .T. ) before creating the server for the first time.

Created with the Personal Edition of HelpNDoc:[Produce Kindle eBooks easily](https://www.helpndoc.com/feature-tour/create-ebooks-for-amazon-kindle)