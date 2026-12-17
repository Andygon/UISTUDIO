**
****
**[](regqueryvalue().htm)[](introduction.htm)[](releasecapture().htm)
| RegSetValue() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | RegSetValue( <nKey>, <cSubKey>, <cValue> ) --> nResult |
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

|  | <nKey>Handle of an open key. Can be 2147483648 that is the HKEY_CLASSES_ROOT. Can not be a nil parameter. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cSubKey>String of a subkey |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cValue>Text string to set |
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

|  | <nReturn>If the function is success a zero is returned. In other case a numeric error code. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****
******

|  | SOURCE\WINAPI\REGEDIT.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |