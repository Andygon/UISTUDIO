**
****
**[](inportword().htm)[](introduction.htm)[](interruptregister().htm)
| InsertMenu() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | InsertMenu( <hMenu>, <nIdItem>, <nFlags>, <nNewItem>, <cPrompt> ) --> lSuccess |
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

|  | <hMenu>Handle of the menu where we will insert the menuitem |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nIdItem>Identifier of the menuitem. It will depend on that that let us indicate in nFlags so that it is an identifier that is to say the position of the Menuitem inside the menu. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | <nFlags>Constant MF_BYCOMMAND or MF_BYPOSITION that it will indicate as nIdItem should be interpreted. It combines with those following constants to indicate that class of menuitem is inserting in our menu. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nNewItem>nNew identifier for the menuitem. If nFlags contains MF_POPUP in nNewItem the handle of the submenú will be stored. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cPrompt>nString to indicate in the menuitem. If nFlags contains MF_BITMAP this parameter will be the Handle of the bitmap. If MF_OWNERDRAW contains the parameter it will be included in those it structures DRAWITEMSTRUCT and MEASUREITEMSTRUCT that Windows sends when it has to draw elements of owner draw. (to see method DrawItem and MeasureItem in the class TWindow). |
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

|  | SOURCE\CLASSES\MENU.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | InsertMenu( ::hMenu, oPrevItem:nId, nOr( MF_POPUP,; |
| --- | --- |

|  |  |
| --- | --- |

|  | If( oMenuItem:lHelp, MF_HELP, 0 ),; |
| --- | --- |

|  |  |
| --- | --- |

|  | If( oMenuItem:lBreak, MF_BREAK, 0 ) ),; |
| --- | --- |

|  |  |
| --- | --- |

|  | oMenuItem:bAction:hMenu,; |
| --- | --- |

|  |  |
| --- | --- |

|  | oMenuItem:cPrompt ) |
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