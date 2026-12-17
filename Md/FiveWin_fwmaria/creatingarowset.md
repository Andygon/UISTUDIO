# Creating a RowSet
[](RowsetObject.htm)[![Parent](img/arrow_up.png)](RowsetObject.htm)[![Previous](img/arrow_left.png)](RowsetObject.htm)[![Next](img/arrow_right.png)](Navigationmethodsanddatas.htm)

Rowset object is similar to RecordSet of ADO, TDatabase for DBF and oQuery of TMySql and TDolphin. RowSet works more like DBF and RecordSet and differences from oQuery of TMySql and Dolphin are discussed here.

We must use rowset method to create a rowset object, and there are many ways to create a rowset. Let's see some of them:

Option (1):

oRs := oCn:RowSet( cTable(or)cSql, [lShowError] )
This is similar to other libs. The parameter can also be a table name without prefixing "select * from". If the last optional parameter is .T., error message is displayed in case of failure.

Option (2):

oRs := oCn:RowSet( cSql/table, NumRows, [lShowError] )
This method works only for either (a) simple table name or (b) if the sql statements ends with "ORDER BY <x>". This method internally uses LIMIT/OFFSET clauses to retrieve the first NumRows records.

Later we can use
oRs:ReadNext( n )--> lMoreRecsRemaining
to read next n records or
oRs:ReadNext()to read all remaining records.

DATAoRs:lMoreindicates if there are some more records to be read. When this data is false it indicates that all records are read.

Note: It is expected that the users are well acquinted with the issues, side-effects and possible inaccuracies while using LIMIT clause. Desirable to be thorough with MySql documentation. By far using Limit/Offset is safer when ordered by primary key.

Option (3):

oRs := oCn:RowSet( cSql, aParams, [lShowError] )
cSqlshould be a parameterised statement
aParamsis array of values to be used in the place of parameters.

Example:

cState := "NY"
nMinAge := 41
nMaxAge := 50
oRs := oCn:RowSet( "select * from `customer` where `state` = ? and 'age' between ? and ?", { cState, nMinAge, nMaxAge } )

These values are substituted for the 3 place holders before executing the sql. Later we can use :
oRs:Requery( aNewParams ), In the above example we can use

cState := "WA"
nMinAge := 51
nMaxAge := 60
oRs:Requery( { cState, nMinAge, nMaxAge } )

The data in the same rowset is replaced with the results of the new query.

Parameters:
Place-holders for the parameters can be specified in any manner like:
? ? ? : like in sql
&1, &2, ... : compatible with other libs

Or named parameters:
:param1, :param2, ... : standard sql
&param1, &param2, .. : compatible with other libs

In the case of named parameters the array needs to be a multi-dim { { value1, value2, ..} ... }

Option (4):

:
oRs := oCn:Call( cStoredProc, params, ... )

A RowSet can also be created by calling a Stored Procedure returning a result set. In case the stored procedure is called with parameters, subsequenlty oRs:Requery( params ) can be called with same parameters with different values.
Though in such cases, the real SQL statement executed by the stored procedure is not visible, the rowset object makesw its best efforts to identify the base table and prepares appropriately to Requery, Refresh and Resync.

Option(5):

oRs2 := oRs:Clone()

This works similar to the ADO method Clone().
All the Clones work on the same data but can be sorted / filtered independently.
All changes in one RowSet are automatically seen in all the Clones.
The internal linkage of the Clones does not work / broken in the following cases.
a) Deletions and Inserts are not seen by other clones. (differs from ADO)
b) ReQuery() of a Clone totally de-links it from other clones. (like ADO)

In all the options,oCNis a connection object you should create previously. You also can useQuery Method. Actually Query/Rowset are the same.

Created with the Personal Edition of HelpNDoc:[Easily create Web Help sites](https://www.helpndoc.com/feature-tour)