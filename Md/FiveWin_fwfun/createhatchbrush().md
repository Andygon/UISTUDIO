**
****
**[](createfont().htm)[](introduction.htm)[](createmenu().htm)
| CreateHatchBrush() | PreviousTopNext |
| --- | --- |

**

**

****

|  | CreateHatchBrush( <nStyle>, <nRGBColor> ) --> hBrush |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function creates a brush that has the specified hatched pattern and color. The brush can be subsequently be selected as the current brush for any device. |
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

|  | <nStyle>nStyle specifies the hatch style of the brush. This parameter can be one of the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

******

|  | <nRGBColor>Specifies the foreground color of the brush (the color of the hatches). |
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

|  | <hBrush>The return value is the handle of the brush if the function is successful. Otherwise, it is NULL. |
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

|  | When an application has finished using the brush created by the CreateHatchBrush function, it should select the brush out of the device context and then delete it by using the DeleteObject function. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Not provided. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | CreatePatternBrush() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |