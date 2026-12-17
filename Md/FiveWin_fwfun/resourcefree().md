**
****
**[](resetdc().htm)[](introduction.htm)[](restoredc().htm)
| ResourceFree() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | ResourceFree( <hResource> ) --> nil |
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

|  | <hResource>Handle of the given resource loaded with LoadResource. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Nil |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Internally every time that is loaded a same resource an accountant is increased. This function decreases this accountant until it is zero, moment in the one which the resource is liberated really liberating the occupied memory. |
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

|  | SOURCE\WINAPI\RESOURCE.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |