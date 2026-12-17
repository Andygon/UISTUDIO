**
****
**[](getmeaitem().htm)[](introduction.htm)[](getmenustring().htm)
| GetMenuState() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GetMenuState( <hMenu>, <nId>, <nFlags> ) --> nState |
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

|  | <hMenu>Handle of the menu |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nId>Identifier position of the MenuItem |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nFlags>Type of identification of the menuitem |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | If the specified item doesn't exist the function returns -1. In case nId belongs to a popup menu nHiWord (nState) retrieves the number of items and nLoWord (nState) retrieves the menuitem state. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Use The Or() function to check the different states. |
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

|  | SOURCE\FUNCTION\MENUS.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |