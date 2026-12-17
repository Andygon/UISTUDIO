**
****
**[](hidecaret().htm)[](introduction.htm)[](htmlhelp().htm)
| HiliteMenuItem() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | HiliteMenuItem( <hWnd>, <hMenu>, <idItem>, <nHiliteFlags> ) --> lSuccess |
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

|  | <hWnd>Handle of the window that contains the menu |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <hMenu>Handle of the menu that contains the menuitem |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <idItem>Identifier of the menuitem that it is necessary to manage |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nHiliteFlags>Combination of MF_HILITE or MF_ULITE and MF_BYCOMMAND or MF_BYPOSITION. This way we will know if we want to light or to turn off the menuitem and if idItem is to understand it as a identifier or as the position the menuitem in the menu beginning to count from zero. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | It returns true if the function was executed correctly. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

****

|  | SOURCE\CLASSES\MENU.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | METHOD Hilite( nPopUp ) INLINE ; HiliteMenuItem( ::oWnd:hWnd, ::hMenu, nPopUp - 1,; nOr( MF_HILITE, MF_BYPOSITION ) ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\FUNCTION\MENUS.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |