#include "HarbourCompat.ch"

FUNCTION Main()
   ? "Testing MyDirExists..."
   ? "C:\Windows exists:", MyDirExists("C:\Windows")
   ? "C:\NonExistentDir exists:", MyDirExists("C:\NonExistentDir")
   ? "C:\Users\Andres\AppData\Roaming\UIStudio exists:", MyDirExists("C:\Users\Andres\AppData\Roaming\UIStudio")
RETURN 0