**
****
**[](msgyesno().htm)[](introduction.htm)[](nargc().htm)
| nAnd() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | nAnd( <nValue1>, <nValue2> [,...<nValueN>] ) --> nResult |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****

********

|  | <nValue1>A numeric value to be bit-ANDed with other numeric values. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nValue2>More numeric values to be bit-ANDded. |
| --- | --- |

|  |  |
| --- | --- |

***
***
|  | <nValueN> |
| --- | --- |

*********
***
|  |  |
| --- | --- |

******
|  |  |
| --- | --- |

***
******
******
*****
****
****
****

********

|  | <nResult>A numeric value as result of bit-ANDded all the numeric values supplied as parameters. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Just a little remembering: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 1 AND 1 = 1 |
| --- | --- |

|  |  |
| --- | --- |

|  | 1 AND 0 = 0 |
| --- | --- |

|  |  |
| --- | --- |

|  | 0 AND 1 = 0 |
| --- | --- |

|  |  |
| --- | --- |

|  | 0 AND 0 = 0 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This is applicable to each bits in those numeric values |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | MsgInfo( nAnd( 15, 2 ) ) // it will return 2 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | // 15 = '00001111' |
| --- | --- |

|  |  |
| --- | --- |

|  | // 2 = '00000010' |
| --- | --- |

|  |  |
| --- | --- |

|  | ------------------------ |
| --- | --- |

|  |  |
| --- | --- |

|  | // 2 = '00000010' |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\FUNCTION\\Or.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | nOr() lAnd() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |