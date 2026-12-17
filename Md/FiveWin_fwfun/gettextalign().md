**
****
**[](gettasks().htm)[](introduction.htm)[](gettextcolor().htm)
| GetTextAlign() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GetTextAlign( <hDC> ) --> nFlags |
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

**
****
****
****

********

|  | <nFlags>It returns the current state of the flag of text alignment It will be one or more than the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The alignments are regarding the limits of a rectangle |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | These alone alineaciónes will take effect when we use to write the functions TextOut or ExtTextOut, not working since for the DrawText this function has a parameter that allows their own alignment. |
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

|  | SOURCE\WINAPI\TEXT.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |