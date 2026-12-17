**
****
**[](sin().htm)[](introduction.htm)[](sndplaysound().htm)
| SndPlayResource() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SndPlayRes( <cSndName>, <nMode> ) --> lSuccess |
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

|  | <cSndName>Specifies the name of the sound stored at resources to play. It may be a string or a numeric identifier. To include a WAV file into an RC, you must specify a new user defined resource type named "WAVE": |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MyApp.rc |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | OKSOUND WAVE "OkSound.wav" |
| --- | --- |

|  |  |
| --- | --- |

|  | NOSOUND WAVE "NoSound.wav" |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | or |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 110 WAVE "OkSound.wav" |
| --- | --- |

|  |  |
| --- | --- |

|  | 120 WAVE "NoSound.wav" |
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

|  |  |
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

|  | SAMPLES\\Lolo.prg |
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

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | SndPlaySound() MsgSound() MsgBeep() MessageBeep() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |