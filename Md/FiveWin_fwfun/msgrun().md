**
****
**[](msgretrycancel().htm)[](introduction.htm)[](msgsound().htm)
| MsgRun() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | MsgRun( <cMsg> [,<cTitle>], [<bAction>] ) --> nil |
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

|  | <cMsg>The message to display |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cTitle>The title of the dialogbox. By default "Please, wait..." |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <bAction>The codeblock to execute. By default it just waits 1 second and finish. MsgRun() will end automatically the modal DialogBox once the codeblock action is performed. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | nil |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This function simplifies the process of showing a brief message to the user and issuing an action, without having to design and manage a non-modal DialogBox. This function uses a Modal DialogBox which guaranties that the application execution will wait until the codeblock action is performed. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\TestMsg.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\FUNCTION\\MsgRun.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | All Msg...() functions. They greatly simplify your work! |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |