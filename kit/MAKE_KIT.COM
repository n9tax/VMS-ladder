$!
$! MAKE_KIT.COM - build the VMSINSTAL saveset  LADDER010.A  from prebuilt images.
$!
$! Run this ON THE VAX, from the [.KIT] subdirectory, AFTER building the images:
$!     $ SET DEFAULT disk:[...VAXLADDER]
$!     $ @BUILD                       ! produces LADDER.EXE, LADCONF.EXE, KEYCODE.EXE
$!     $ SET DEFAULT [.KIT]
$!     $ @MAKE_KIT
$!
$! Produces LADDER010.A, a BACKUP save set VMSINSTAL can install:
$!     $ @SYS$UPDATE:VMSINSTAL LADDER010 disk:[...VAXLADDER.KIT]
$!
$ ON ERROR THEN GOTO FAIL
$ SET NOON
$!
$ WRITE SYS$OUTPUT "Building VMSINSTAL kit LADDER010.A ..."
$!
$! The built images live in the parent directory ([-]).
$ IF F$SEARCH("[-]LADDER.EXE")  .EQS. "" THEN GOTO NOIMAGES
$ IF F$SEARCH("[-]LADCONF.EXE") .EQS. "" THEN GOTO NOIMAGES
$ IF F$SEARCH("[-]KEYCODE.EXE") .EQS. "" THEN GOTO NOIMAGES
$!
$ IF F$SEARCH("LADDER010.A") .NES. "" THEN DELETE/NOLOG LADDER010.A;*
$!
$ BACKUP -
    KITINSTAL.COM, LADDER_SYMBOLS.COM, LADDER.RELEASE_NOTES, -
    [-]LADDER.EXE, [-]LADCONF.EXE, [-]KEYCODE.EXE -
    LADDER010.A /SAVE_SET /INTERCHANGE
$!
$ WRITE SYS$OUTPUT ""
$ WRITE SYS$OUTPUT "Created save set:  LADDER010.A"
$ WRITE SYS$OUTPUT "Install it with:"
$ WRITE SYS$OUTPUT "    $ @SYS$UPDATE:VMSINSTAL LADDER010 ''F$ENVIRONMENT(""DEFAULT"")'"
$ EXIT
$!
$ NOIMAGES:
$ WRITE SYS$OUTPUT "*** Build the images first:  SET DEFAULT [-] then @BUILD ***"
$ EXIT
$!
$ FAIL:
$ WRITE SYS$OUTPUT "MAKE_KIT failed (status ''$STATUS')."
$ EXIT $STATUS
