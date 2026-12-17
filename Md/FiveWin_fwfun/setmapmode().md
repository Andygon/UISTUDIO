**
****
**[](setlayeredwindowattributes().htm)[](introduction.htm)[](setmenu().htm)
| SetMapMode() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetMapMode( <hDC>, <nMode> ) --> nOldMode |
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

|  | <hDC>Identifies the device context. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nMode>Specifies the new mapping mode. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This parameter can be any one of the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

**
****
****
****

********

|  | <nOldMode>The previous mapping mode if the function is successful. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | The MM_TEXT mode allows applications to work in device pixels, where one unit is equal to one pixel. The physical size of a pixel varies from device to device. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The MM_HIENGLISH, MM_HIMETRIC, MM_LOENGLISH, MM_LOMETRIC, and MM_TWIPS modes are useful for applications that must draw in physically meaningful units (such as inches or millimeters). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The MM_ISOTROPIC mode ensures a 1:1 aspect ratio, which is useful when it is important to preserve the exact shape of an image. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The MM_ANISOTROPIC mode allows the x- and y-coordinates to be adjusted independently. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\SetMapMo.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | GetMapMode() SetViewPortExt() SetWndExt() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |