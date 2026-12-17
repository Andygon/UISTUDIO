**
****
**[](choosecolor().htm)[](introduction.htm)[](chord().htm)
| ChooseFont() | PreviousTopNext |
| --- | --- |

****

|  | ChooseFont( <aPreviousFont>, <@nRGBColor>, <hPrinterDC>, <nFlags> ) --> aFont |
| --- | --- |

|  |  |
| --- | --- |

|  | This function calls the Windows standard font selection DialogBox. |
| --- | --- |

|  |  |
| --- | --- |

|  | This function is automatically called from TFont():Choose() METHOD and automates the process of providing parameters. |
| --- | --- |

|  |  |
| --- | --- |

|  | Also you may call TWindow():SelFont() METHOD for a much easier way of managing this. |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <aPreviousFont>An array with the default font description to show as selected when invoking the DialogBox. These are the elements of this array: |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nRGBColor>A numeric RGB color supplied by reference where the DialogBox will place the user color selection. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <hPrinterDC>Handle to the device context of the printer whose fonts will be listed in the dialog box. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nFlags>A set of bit flags that you can use to initialize the dialog box. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <aFont>An array that holds the new font definition, with the same structure as <aDefaultFont>. |
| --- | --- |

|  |  |
| --- | --- |

****

|  | See IDE-->SOURCE for several samples used. |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\FontChoo.c |
| --- | --- |

|  |  |
| --- | --- |

****