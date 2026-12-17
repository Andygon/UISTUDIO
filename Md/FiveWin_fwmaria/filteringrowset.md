# Filtering RowSet
[](RowsetObject.htm)[![Parent](img/arrow_up.png)](RowsetObject.htm)[![Previous](img/arrow_left.png)](SortingandSearching.htm)[![Next](img/arrow_right.png)](ReQueryRefreshandReSync.htm)

After creating a rowset object, you can useSetFilter()method to filter its content.

Filtering of the rowset is done on the client independent of the server, where as other libs read the entire query result again from the server with a revised where clause. This results in a performance difference.

Filter expression should be in DBF syntax and evaluated with DBF rules but not in Sql syntax. However, RowSet object tries its best to translate the Sql syntax to Dbf syntax in simple cases.

oRs:SetFilter() --> present filter expression
oRs:SetFilter( cFilter ) --> cFilter

oRs:SetFilter( cFilter, aParams ) --> cFilter
oRs:ReFilter( aParams )
oRs:Filter := cFilter // ADO compatible

Variables can not be used in the filter expression. Either convert the variables as constants or use Filter with parameters.

Example:
"age between 30 and 40" is translated as "age >= 30 .and. age <= 40"
"name like 'R_m%'" is translated as "HB_WILDMATCHI( "R?m*", name)" or "WILDMATCH( "R?M*", Upper( name ) )"

We recommend using Parameterised filters: First advantage is that we need to go through the difficult process of concatenating the prepare the expression. Normally we need to do something like this:

cFilter := "fname = '" + cVar + "'", etc.
Parameterised filters save this work. Example:

cDept := "123"
dDate := {^ 2008/02/20 }
oRs:SetFilter( "dept = ? and hiredate > ?", { cDept, dDate } )

This is easier to write. RowSet object internally takes all the tedium of converting the variables into suitable constants.

Another advantage is that later we can change the variables and again call
oRs:ReFilter( { "456", dNewDate } )

Record positioning after filter is set: If the current record satisfies the filter condition, the record pointer stays on the current record even after the filter is set. Otherwise record pointer moves to the first filtered set.

Created with the Personal Edition of HelpNDoc:[Easy to use tool to create HTML Help files and Help web sites](https://www.helpndoc.com/help-authoring-tool)