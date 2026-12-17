******
**[](mapiaddress().htm)[](introduction.htm)[](mapifindnext().htm)
| MAPIDeleteMail() | PreviousTopNext |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  | MAPIDeleteMail( [<cMsgId>] ) --> nRetCode |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

******

|  | <cMsgId>The message id. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <nRetCode>The return code: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MAPI_E_FAILURE |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | One or more unspecified errors occurred while deleting the message. No message was deleted. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MAPI_E_INSUFFICIENT_MEMORY |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | There was insufficient memory to proceed. No message was deleted. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MAPI_E_INVALID_MESSAGE |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

|  | An invalid message identifier was passed in thelpszMessageIDparameter. No message was deleted. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MAPI_E_INVALID_SESSION |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

|  | An invalid session handle was passed in thelhSessionparameter. No message was deleted. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | SUCCESS_SUCCESS |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The call succeeded and the message was deleted. |
| --- | --- |

|  |  |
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

|  | SOURCE\WINAPI\MAPI.C |
| --- | --- |

|  |  |
| --- | --- |