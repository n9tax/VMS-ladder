$ ! MAKE_KIT.COM -- assemble the VAX Ladder VMSINSTAL kit saveset LADDER010.A
$ !
$ ! Run this ON THE VAX from the [.KIT] subdirectory, AFTER building the images:
$ !     $ SET DEFAULT disk:[...VAXLADDER]
$ !     $ @BUILD                 ! produces LADDER.EXE, LADCONF.EXE, KEYCODE.EXE
$ !     $ SET DEFAULT [.KIT]
$ !     $ @MAKE_KIT
$ !
$ ! Produces LADDER010.A, which installs with:
$ !     $ @SYS$UPDATE:VMSINSTAL LADDER010 <this-directory>
$ !
$ on error then goto fail
$ !
$ kit = "LADDER010"
$ !
$ ! Bring the freshly-built images (in the parent directory) in here so the
$ ! save set holds them by their bare names.
$ if f$search("[-]LADDER.EXE")  .eqs. "" then goto noimages
$ if f$search("[-]LADCONF.EXE") .eqs. "" then goto noimages
$ if f$search("[-]KEYCODE.EXE") .eqs. "" then goto noimages
$ copy [-]LADDER.EXE  LADDER.EXE
$ copy [-]LADCONF.EXE LADCONF.EXE
$ copy [-]KEYCODE.EXE KEYCODE.EXE
$ !
$ ! Verify the control files are here too.
$ if f$search("KITINSTAL.COM")      .eqs. "" then goto nocontrol
$ if f$search("LADDER$STARTUP.COM") .eqs. "" then goto nocontrol
$ !
$ if f$search("''kit'.A") .nes. "" then delete 'kit'.A;*
$ !
$ write sys$output "Building saveset ''kit'.A ..."
$ ! /BLOCK_SIZE=2048 is what VMSINSTAL expects; the BACKUP disk default
$ ! (32256) makes VMSINSTAL misframe the saveset (INVBLKSIZE / CRC errors).
$ backup KITINSTAL.COM,LADDER$STARTUP.COM,LADDER.EXE,LADCONF.EXE,KEYCODE.EXE -
      'kit'.A/SAVE_SET/BLOCK_SIZE=2048/LOG
$ !
$ ! The copied images were only needed for the save set.
$ delete LADDER.EXE;*,LADCONF.EXE;*,KEYCODE.EXE;*
$ !
$ write sys$output ""
$ write sys$output "Kit built:  ''f$environment("DEFAULT")'''kit'.A"
$ write sys$output "Install with:"
$ write sys$output "  $ @SYS$UPDATE:VMSINSTAL ''kit' ''f$environment("DEFAULT")'"
$ exit
$ !
$ noimages:
$ write sys$output "*** Build the images first:  SET DEFAULT [-] then @BUILD ***"
$ exit
$ !
$ nocontrol:
$ write sys$output "*** KITINSTAL.COM / LADDER$STARTUP.COM missing from this directory ***"
$ exit
$ !
$ fail:
$ write sys$output "*** KIT BUILD FAILED (status ''$status') ***"
$ exit $status
