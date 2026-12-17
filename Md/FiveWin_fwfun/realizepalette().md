**
****
**[](readvar().htm)[](introduction.htm)[](rectangle().htm)
| RealizePalette() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | RealizePalette( <hDC> ) --> nEntries |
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

|  | <nEntries>Number of entries in the palette that they have been maped in the palette of the system. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Usually each bitmap that we paint in our windows associate takes a palette of different colors. For to prevent not wanted effects, this function is used to accommodate the palette selected in the current one device context to the palette of the system and to prepare of all the colors used simultaneously in the screen in damage of those that in that moment not you be using. |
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

|  | SOURCE\WINAPI\PALETTE.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |