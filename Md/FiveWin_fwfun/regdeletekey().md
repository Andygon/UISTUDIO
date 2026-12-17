**
****
**[](regcreatekey().htm)[](introduction.htm)[](regenumkey().htm)
| RegDeleteKey() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | RegDeleteKey( <hKey>, <cSubKey> ) --> nResult |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****

****
****
|  |  |
| --- | --- |

******
****
|  |  |
| --- | --- |

**********

|  | <nKey>Handle of an open key |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cSubKey>String of character of the a subkey to delete |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****

****
****
|  |  |
| --- | --- |

******
****
|  |  |
| --- | --- |

**********

|  | <nResult>Return a zero if the function is success, otherwise return a error code. |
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

|  | When we erase a key, all the subkeys is erased. We will be careful to specify the second parameter if what we want is to erase simplmente it is a subkey |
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