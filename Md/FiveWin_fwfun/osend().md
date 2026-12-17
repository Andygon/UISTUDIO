**
****
**[](oread().htm)[](introduction.htm)[](outportbyte().htm)
| OSend() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | OSend( <oObject>, <cMsg> [,<uParam1>,...<uParamN>] ) --> uReturnedValue |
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

|  | <oObject>The object which we want to send it a message |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cMsg>A string with the message name |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <uParam1>They are optional parameters if needed |
| --- | --- |

|  |  |
| --- | --- |

***
***
|  | <uParamN> |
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

|  | <uReturnedValue>The value returned cause that message, if there is a returned value defined. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | OSend( <oObj>, "XXX" ) is the same as: <oObj>:XXX |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | DATA and METHODs messages in Clipper are managed in the same way, except that to retrieve a value you have to place an underscore before the DATA message name: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MsgInfo( OSend( oWnd, "_hWnd" ) ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Not supplied. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | ASend() aOData() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |