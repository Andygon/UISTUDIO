**
****
**[](sndplayresource().htm)[](introduction.htm)[](socket().htm)
| SndPlaySound() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SndPlaySound( <cSndName>, <nMode> ) --> lSuccess |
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

|  | <cSndName>Specifies the name of the sound to play. The function searches the [sounds] section of WIN.INI for an entry with this name and plays the associated waveform file. If no entry by this name exists, then it assumes the name is the name of a waveform file. If this parameter is 0, any currently playing sound is stopped. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nMode>Specifies options for playing the sound using one or more of the following flags: |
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

|  | <lSuccess>A logical value indicating if the operation was performed successfully. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\TestBmp2.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Sound.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | MsgBeep() MessageBeep() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |