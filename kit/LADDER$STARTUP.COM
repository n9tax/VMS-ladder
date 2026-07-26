$ ! LADDER$STARTUP.COM
$ ! Defines the VAX Ladder commands.  Invoke it from SYS$MANAGER:SYLOGIN.COM
$ ! (to give the commands to every user) or from a personal LOGIN.COM:
$ !
$ !     $ @SYS$MANAGER:LADDER$STARTUP
$ !
$ LADDER  == "$SYS$SYSTEM:LADDER.EXE"
$ LADCONF == "$SYS$SYSTEM:LADCONF.EXE"
$ KEYCODE == "$SYS$SYSTEM:KEYCODE.EXE"
