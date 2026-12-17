******
**[](sqldesc32().htm)[](introduction.htm)[](sqldisconnect().htm)
| SQLDescribeCol() | PreviousTopNext |
| --- | --- |

****

**
**

|  |  |
| --- | --- |

|  | SQLDescribeCol( <hStmt>, <nField>, <@cColName>, <@nType>, <@nLen>, <@nDec>, <@lNull> ) --> nRetCode |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

******

|  | <hStmt>The statement handle. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nField>The column number of result data. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cColName>The column name. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nType>The data type. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLen>The column size. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nDec>The number of decimal digits of the column. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <lNull>.t. if the column allows NULL values. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

************

|  | <nRetCode>The return code: SQL_SUCCESS, SQL_SUCCESS_WITH_INFO, SQL_STILL_EXECUTING, SQL_ERROR, or SQL_INVALID_HANDLE. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
|  |  |
| --- | --- |

**
**
|  |  |
| --- | --- |

**
**
|  |  |
| --- | --- |

****
|  |  |
| --- | --- |

**
****
****
|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\ODBC.PRG |
| --- | --- |

|  |  |
| --- | --- |