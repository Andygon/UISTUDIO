******
**[](mapiresolvename().htm)[](introduction.htm)[](mapisendmail().htm)
| MAPISendDocuments() | PreviousTopNext |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  | MAPISendDocuments( <cFilename> ) --> nRetCode |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

******

|  | <cFilename>A string containing a comma separated list of the original filenames as they should appear in the message. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

************

|  | <nRetCode>The return code: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MAPI_E_ATTACHMENT_OPEN_FAILURE |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

|  | One or more files in thelpszFilePathsparameter could not be located. No message was sent. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MAPI_E_ATTACHMENT_WRITE_FAILURE |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | An attachment could not be written to a temporary file. Check directory permissions. |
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

|  | One or more unspecified errors occurred while sending the message. It is not known if the message was sent. |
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

|  | There was insufficient memory to proceed. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MAPI_E_LOGIN_FAILURE |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | There was no default logon, and the user failed to log on successfully when the logon dialog box was displayed. No message was sent. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MAPI_E_USER_ABORT |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The user canceled one of the dialog boxes. No message was sent. |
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

|  | The call succeeded and the message was sent. |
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

******
****
|  | SAMPLES\fivedit.prg |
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