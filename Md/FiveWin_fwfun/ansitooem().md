**
****
**[](ansilower().htm)[](introduction.htm)[](ansiupper().htm)
| AnsiToOem() | PreviousTopNext |
| --- | --- |

**

**

****

|  | AnsiToOem( <cWindowText> ) --> cOemText |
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

|  | <cWindowText>The Window string to convert into OEM format. |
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

|  | <cOemText>The equivalent OEM string. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Normally all the data that you capture from MsDos into a DBF is stored as OEM text. In this situation you may call OemToAnsi() to properly review it from inside Windows. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Text that is captured from Windows is in Ansi format. To use it from MsDos later, store it as the result of AnsiToOem(). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\OemAnsi.c |
| --- | --- |

|  |  |
| --- | --- |