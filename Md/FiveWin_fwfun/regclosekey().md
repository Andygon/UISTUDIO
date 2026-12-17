**
****
**[](recv().htm)[](introduction.htm)[](regcreatekey().htm)
| RegCloseKey() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | RegCloseKey( <hKey> ) --> nResult |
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

|  | <hKey>Handle of the key to close |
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

|  | <nResult>Return a zero if the function is success, otherwise return a error code. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\TESTREG.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Managing Register services from FiveWin |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | #define HKEY_CLASSES_ROOT 2147483648 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define HKEY_CURRENT_USER 2147483649 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define HKEY_LOCAL_MACHINE 2147483650 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define HKEY_USERS 2147483651 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define HKEY_PERFORMANCE_DATA 2147483652 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define HKEY_CURRENT_CONFIG 2147483653 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define HKEY_DYN_DATA 2147483654 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | function Main() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | local nHandle, cValue |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | if RegOpenKey( HKEY_LOCAL_MACHINE,; |
| --- | --- |

|  |  |
| --- | --- |

|  | "SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths",; |
| --- | --- |

|  |  |
| --- | --- |

|  | @nHandle ) == 0 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | RegQueryValue( nHandle, "IEXPLORE.EXE", @cValue ) |
| --- | --- |

|  |  |
| --- | --- |

|  | MsgInfo( cValue ) |
| --- | --- |

|  |  |
| --- | --- |

|  | RegCloseKey( nHandle ) |
| --- | --- |

|  |  |
| --- | --- |

|  | endif |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | return nil |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | //--------------------------------------------------------------// |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\REGEDIT.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |