**
****
**[](createpatternbrush().htm)[](introduction.htm)[](createpopupmenu().htm)
| CreatePen() | PreviousTopNext |
| --- | --- |

**

**

****

|  | CreatePen( <nStyle>, <nWidth>, <nRGBColor> ) --> hPen |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function creates a pen having the specified style, width and color. The pen can be subsequently be selected as the current pen for any device. |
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

|  | <nStyle>Specifies the pen style. This parameter can be one of the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nWidth>Specifies the width, in logical units, of the pen. If this value is zero, the width in device units is always one pixel, regardless of the mapping mode. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nRGBColor>Specifies the color of the pen. |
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

|  | <hPen>The handle of the brush or 0 if it was not possible to create it. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\TestRpt5.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\CreatePe.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | See TPen Class and Pen xBase commands. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |