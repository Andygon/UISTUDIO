FUNCTION Main()
   LOCAL cTempFile := "temp_cl_output.tmp"
   LOCAL cCmd := "where cl.exe > " + cTempFile + " 2>&1"
   LOCAL nResult := hb_Run( cCmd )
   LOCAL cOutput := MemoRead( cTempFile )
   FErase( cTempFile )
   
   ?? "Exit code:", nResult
   ?? "Output:", cOutput
   ?? "Output type:", ValType( cOutput )
RETURN NIL