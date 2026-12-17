******
**[](sqlconnect().htm)[](introduction.htm)[](sqldescribecol().htm)
| SQLDesc32() | PreviousTopNext |
| --- | --- |

****

**
**

|  |  |
| --- | --- |

|  | SQLDesc32( <hStmt>, <nField>, <@cColName>, <@nType>, <@nLen>, <@nDec>, <@nNull> ) --> nRetCode |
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

|  | <nNull>SQL_NO_NULLS: The column does not allow NULL values. SQL_NULLABLE: The column allows NULL values. SQL_NULLABLE_UNKNOWN: The driver cannot determine if the column allows NULL values. |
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

|  | SOURCE\WINAPI\ODBC32X.C |
| --- | --- |

|  |  |
| --- | --- |