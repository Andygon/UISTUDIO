**
****
**[](regclosekey().htm)[](introduction.htm)[](regdeletekey().htm)
| RegCreateKey() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | RegCreateKey( <nKey>, <cSubKey>, <@nHandle> ) --> nResult |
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

|  | <nKey>Handle of an open key |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cSubKey>String of character of the a subkey to open |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <@nHandle>Handle of the open key |
| --- | --- |

|  |  |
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
****

********

|  | <nResult>If the function is success a zero is returned. In other case a numeric error code. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****

**

|  | If the key exists it will open up. If it doesn't exist it will be created. nHandle will be used later on in the functions of handling of the registration. |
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

****

|  | SOURCE\WINAPI\REGEDIT.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |