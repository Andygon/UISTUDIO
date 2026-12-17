**
****
**[](defwindowproc().htm)[](introduction.htm)[](deletedc().htm)
| DelDbfMdx() | PreviousTopNext |
| --- | --- |

**

**

****

|  | DelDbfMdx( <cDbfFileName> ) --> lSuccess |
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

|  | <cDbfFileName>The name of the DBF file to reset its MDX flag. |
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

|  | <lSuccess>A logical value indicating if the operation was successful. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This function has been created to be able to reindex from scratch a MDX file (as a MDX index would never be reindexed as it gets corrupted!). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 1. | Close the DBF file. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  | 2. | Erase the MDX file. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  | 3. | Call DelDbfMdx( <cDbfFileName> ) |
| --- | --- | --- |

|  |  |
| --- | --- |

|  | 4. | Open the DBF file in anormal way. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  | 5. | Index it. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |  |
| --- | --- | --- |

****

|  | SOURCE\\FUNCTION\\NtxTools.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | cNtxPos() cNtxKey() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |