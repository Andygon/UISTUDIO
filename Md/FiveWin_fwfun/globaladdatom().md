**
****
**[](getwndtask().htm)[](introduction.htm)[](globalalloc().htm)
| GlobalAddAtom() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GlobalAddAtom( <cString> ) --> nAtom |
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

|  | <cString>A string to be added to the system atom table to return a unique value for it. |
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

|  | <nAtom>A numeric value (nAtom) unique for that string. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This function is case sensitive. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | MsgInfo( GlobalAddAtom( "Hello" ) ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Atom.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | GlobalGetAtomName() GlobalDeleteAtom() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |