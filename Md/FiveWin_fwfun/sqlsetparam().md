******
**[](sqlsetcursorname().htm)[](introduction.htm)[](sqlsetpos().htm)
| SQLSetParam() | PreviousTopNext |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  | SQLSetParam( <hStmt>, <nParamOrder>, <nCType>, <nSQLType>, <nPrecision>, <nScale>, <ptrData>, <@nLen> ) --> nRetCode |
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

|  | <nParamOrder>The parameter number. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nCType>The C data type of the parameter. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nSQLType>The SQL data type of the parameter. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nPrecision>The size of the column. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nScale>???. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <ptrData>A pointer to a buffer for the parameter's data. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLen>The parameter's length. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

************

|  | <nRetCode>The return code: SQL_SUCCESS, SQL_SUCCESS_WITH_INFO, SQL_ERROR, or SQL_INVALID_HANDLE. |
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