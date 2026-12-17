[](introduction.htm)[](topic194.htm)[](set_multiple.htm)
| Serial Communications | TopPreviousNext |
| --- | --- |

| Communications commandsDEFINE COMM<oComm>[ STOP<nStop>];[ BAUD<nBaud>];[ PARITY<cParity>];[ INSIZE<nInQueue>];[ OUTSIZE<nOutQueue>];[ DEVICE<nDevice>];[ DATA<nData>];DEFINE LPT<oComm>[ STOP<nStop>];[ BAUD<nBaud>];[ PARITY<cParity>];[ INSIZE<nInQueue>];[ OUTSIZE<nOutQueue>];[ DEVICE<nDevice>];[ DATA<nData>];WRITE COMM<oComm>STRING<cString>CLOSE COMM<oComm>SETUP COMM<oComm>BREAK COMM<oComm>UNBREAK COMM<oComm>FLUSH COMM<oComm>NUMBER<nNumber>ESCAPE COMM<oComm>NUMBER<nCode><oComm>The variable to hold this object.<nNumber>Number of queue to flush.<nData>Number of bits.<nCode>Escape code to send.<cString>A text to send.<nDevice>Device number.<nBaud>Bauds speed.<nOutQueue>Size of the out queue in bytes.<cParity>Parity "y" yes or "n" no.<nStop>Number of stop bytes. |
| --- |