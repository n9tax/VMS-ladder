$!
$! LADDER_SYMBOLS.COM - define the VAX Ladder foreign commands.
$!
$! Add   $ @SYS$LIBRARY:LADDER_SYMBOLS   to SYS$MANAGER:SYLOGIN.COM (for all
$! users) or to your own LOGIN.COM.
$!
$ LADDER  == "$SYS$SYSTEM:LADDER.EXE"
$ LADCONF == "$SYS$SYSTEM:LADCONF.EXE"
$ KEYCODE == "$SYS$SYSTEM:KEYCODE.EXE"
