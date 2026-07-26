$ ! KITINSTAL.COM
$ ! VMSINSTAL installation procedure for VAX LADDER V1.0
$ !
$ ! Invoked by:  @SYS$UPDATE:VMSINSTAL LADDER010 device:[dir]
$ ! (where LADDER010.A -- built by MAKE_KIT.COM -- lives in device:[dir])
$ !
$ ! VMSINSTAL calls this procedure once per phase, passing the phase in P1.
$ !
$ IF P1 .EQS. "VMI$_INSTALL" THEN GOTO INSTALL
$ EXIT VMI$_UNSUPPORTED
$ !
$ INSTALL:
$ !
$ ! VMSINSTAL has already restored saveset A into VMI$KWD (it auto-restores
$ ! the first saveset), so we just copy the files to their destinations:
$ ! the images into SYS$COMMON:[SYSEXE], the command-setup procedure into
$ ! SYS$MANAGER:.
$ !
$ COPY/PROTECTION=(S:RWED,O:RWED,G:RE,W:RE) -
      VMI$KWD:LADDER.EXE          VMI$ROOT:[SYSEXE]LADDER.EXE
$ COPY/PROTECTION=(S:RWED,O:RWED,G:RE,W:RE) -
      VMI$KWD:LADCONF.EXE         VMI$ROOT:[SYSEXE]LADCONF.EXE
$ COPY/PROTECTION=(S:RWED,O:RWED,G:RE,W:RE) -
      VMI$KWD:KEYCODE.EXE         VMI$ROOT:[SYSEXE]KEYCODE.EXE
$ COPY/PROTECTION=(S:RWED,O:RWED,G:RE,W:RE) -
      VMI$KWD:LADDER$STARTUP.COM  VMI$ROOT:[SYSMGR]LADDER$STARTUP.COM
$ !
$ WRITE SYS$OUTPUT ""
$ WRITE SYS$OUTPUT "  VAX Ladder V1.0 installed:"
$ WRITE SYS$OUTPUT "    SYS$COMMON:[SYSEXE]LADDER.EXE    (command:  LADDER)"
$ WRITE SYS$OUTPUT "    SYS$COMMON:[SYSEXE]LADCONF.EXE   (command:  LADCONF)"
$ WRITE SYS$OUTPUT "    SYS$COMMON:[SYSEXE]KEYCODE.EXE   (command:  KEYCODE)"
$ WRITE SYS$OUTPUT ""
$ WRITE SYS$OUTPUT "  To enable the LADDER, LADCONF and KEYCODE commands for"
$ WRITE SYS$OUTPUT "  every user, add this line to SYS$MANAGER:SYLOGIN.COM :"
$ WRITE SYS$OUTPUT ""
$ WRITE SYS$OUTPUT "      $ @SYS$MANAGER:LADDER$STARTUP"
$ WRITE SYS$OUTPUT ""
$ WRITE SYS$OUTPUT "  (or run that yourself / add it to your LOGIN.COM), then:"
$ WRITE SYS$OUTPUT "      $ LADCONF     ! first time only -- choose your terminal"
$ WRITE SYS$OUTPUT "      $ LADDER"
$ WRITE SYS$OUTPUT ""
$ !
$ EXIT VMI$_SUCCESS
