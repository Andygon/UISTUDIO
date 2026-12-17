[](introduction.htm)[](dbcombo.htm)[](dbms_dictionary.htm)
| Dbms | TopPreviousNext |
| --- | --- |

| Defining a new dbmsDEFINE DBMS<oDbms>;[ FILE<cFile>]END DBMSAdding a new fieldDEFINE FIELD<cField>;[ AS STRING | AS NUMBER | AS LOGIC | AS DATE | AS MEMO ] ;[ LEN<nLen>] ;[ DEC<nDec>]Adding a new indexDEFINE INDEX<cName>ON<key>;[ TO<cFile>] ;[ FOR | FILTER<for>] ;[ UNIQUE ]Redefining a dbmsREDEFINE DBMS<oDbms>FROM FILE<cFile><oDbms>A reference to the dbms object.<cFile>The dbms filename.<cField>The name of the field.<aIndex>An array of index objects.<nLen>The field length.<nDec>The number of decimals of the field.<cName>The name of the index.<key>The index key expression.<for>The index FOR expression.CLAUSESAS STRINGTo create a character field.AS NUMBERTo create a numeric field.AS LOGICTo create a logical field.AS DATETo create a date field.AS MEMOTo create a memo field.UNIQUETo create a UNIQUE index. |
| --- |