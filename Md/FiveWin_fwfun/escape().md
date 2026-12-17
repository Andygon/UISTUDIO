**
****
**[](enumfontfamilies().htm)[](introduction.htm)[](escapecommfunction().htm)
| Escape() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | Escape( <hDC>, <nEscape>, <cInput>, <@cOutPut> ) --> nReturn |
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

|  | <hDC>Device context |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nEscape>Specifies the escape function to be performed. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cInput>Specifies the Input Data required for the specified escape |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <@cOutPut>Buffer passed by Reference, where the output of the Escape is stored. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | If the returned value is smaller than zero, it has happened a error. In another case it has gone well except for the QUERYESCSUPPORT printer escape, which checks for implementation only. The return value is zero if the escape is not implemented. A return value less than zero indicates an error. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****
****
****
**
****
****
****

****
****
****
****
****
**
****
****
****
****
****
****
****
****
******

|  | SOURCE\WINAPI\PRINTDC.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |