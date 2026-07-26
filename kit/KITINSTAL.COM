$!
$! KITINSTAL.COM - VMSINSTAL control procedure for VAX Ladder V1.0
$!
$! Invoked automatically by VMSINSTAL during:
$!     @SYS$UPDATE:VMSINSTAL LADDER010 <saveset-location>
$!
$! VMSINSTAL restores saveset A (this file plus the images) into the working
$! directory VMI$KWD and then calls this procedure once per phase, passing the
$! phase name in P1.
$!
$ SET NOON
$!
$ IF P1 .EQS. "VMI$_INSTALL"     THEN GOTO INSTALL
$ IF P1 .EQS. "VMI$_POSTINSTALL" THEN GOTO POSTINSTALL
$ EXIT VMI$_SUCCESS
$!
$!==============================================================  INSTALL  ===
$ INSTALL:
$ ON WARNING THEN GOTO FAIL
$ ON ERROR   THEN GOTO FAIL
$!
$ VMI$CALLBACK MESSAGE I LADDER "Installing VAX Ladder V1.0 (the 1982 CP/M game)"
$!
$! Place the executable images into SYS$COMMON:[SYSEXE] (= SYS$SYSTEM:).
$ VMI$CALLBACK PROVIDE_IMAGE LADDER.EXE
$ VMI$CALLBACK PROVIDE_IMAGE LADCONF.EXE
$ VMI$CALLBACK PROVIDE_IMAGE KEYCODE.EXE
$!
$! Place the foreign-command definitions into SYS$LIBRARY:.
$ VMI$CALLBACK PROVIDE_FILE LADDER_SYMBOLS.COM VMI$ROOT:[SYSLIB]
$!
$! Ask for the post-install phase so we can print usage.
$ VMI$CALLBACK SET POSTINSTALL YES
$ EXIT VMI$_SUCCESS
$!
$!==========================================================  POSTINSTALL  ===
$ POSTINSTALL:
$ VMI$CALLBACK MESSAGE I LADDER ""
$ VMI$CALLBACK MESSAGE I LADDER "VAX Ladder is installed in SYS$SYSTEM:."
$ VMI$CALLBACK MESSAGE I LADDER "To define the LADDER, LADCONF and KEYCODE commands, add:"
$ VMI$CALLBACK MESSAGE I LADDER "    $ @SYS$LIBRARY:LADDER_SYMBOLS"
$ VMI$CALLBACK MESSAGE I LADDER "to SYS$MANAGER:SYLOGIN.COM (all users) or your LOGIN.COM."
$ VMI$CALLBACK MESSAGE I LADDER "Then:  $ LADCONF   (once, to set your terminal)   $ LADDER"
$ VMI$CALLBACK MESSAGE I LADDER ""
$ EXIT VMI$_SUCCESS
$!
$!=================================================================  FAIL  ===
$ FAIL:
$ VMI$CALLBACK MESSAGE E LADDER "Installation failed."
$ EXIT VMI$_FAILURE
