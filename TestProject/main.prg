// TestProject - Simple Harbour/FiveWin Application
#include "fivewin.ch"

FUNCTION Main()
   LOCAL oWindow

   // Crear ventana principal
   DEFINE WINDOW oWindow ;
      TITLE "Test Project - UIStudio IDE" ;
      AT 0, 0 SIZE 800, 600 ;
      ICON IDI_UISTUDIO ;
      MAIN ;
      ON INIT InitApp()

   ACTIVATE WINDOW oWindow
RETURN NIL

//----------------------------------------------------------------------------//
FUNCTION InitApp()
   LOCAL oSay, oBtn, oEdit

   // Status bar
   oWindow:StatusBar := { "Ready", "UIStudio Test", "Line 1", "Col 1" }

   // Say
   oSay := TSay():New( 50, 50, "Hello from UIStudio IDE!", oWindow )
   oSay:Font := TFont():New( "Segoe UI", 16, .T. )

   // Edit
   oEdit := TEdit():New( 50, 100, 300, 24, oWindow )
   oEdit:VALUE := "Type something here..."

   // Button
   oBtn := TButton():New( 360, 100, 100, 30, "Click Me", oWindow, { || MsgInfo( "Button clicked!", "Test" ) } )

   // Button to close
   oBtn := TButton():New( 470, 100, 100, 30, "Close", oWindow, { || oWindow:End() } )

RETURN NIL