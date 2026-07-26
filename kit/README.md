# VAX Ladder — VMSINSTAL kit

This directory builds a classic **VMSINSTAL** kit (`LADDER010.A`) that installs
the prebuilt Ladder images on any OpenVMS VAX system with `@SYS$UPDATE:VMSINSTAL`.

The kit ships **prebuilt images**, so the target machine needs no compiler — but
because those images can only be produced by DEC/Compaq/VSI C on a VAX, you
build them once yourself and then package them.

## 1. Build the images (once, on the VAX)

```
$ SET DEFAULT disk:[...VAXLADDER]
$ @BUILD                       ! produces LADDER.EXE, LADCONF.EXE, KEYCODE.EXE
```

## 2. Make the kit saveset

```
$ SET DEFAULT [.KIT]
$ @MAKE_KIT
```

This BACKUPs `KITINSTAL.COM`, the three images, `LADDER_SYMBOLS.COM`, and the
release notes into `LADDER010.A`.

## 3. Install it

```
$ @SYS$UPDATE:VMSINSTAL LADDER010 disk:[...VAXLADDER.KIT]
```

VMSINSTAL restores the saveset, runs `KITINSTAL.COM`, copies the images into
`SYS$SYSTEM:` and `LADDER_SYMBOLS.COM` into `SYS$LIBRARY:`, and prints the
finishing steps.

## 4. Play

```
$ @SYS$LIBRARY:LADDER_SYMBOLS   ! (add this to SYLOGIN.COM / LOGIN.COM to make it permanent)
$ LADCONF                       ! first time only — choose terminal + keys
$ LADDER
```

## Kit contents

| File | Role |
|------|------|
| `KITINSTAL.COM` | VMSINSTAL control procedure (install + post-install phases). |
| `MAKE_KIT.COM` | Builds `LADDER010.A` from the prebuilt images (run on the VAX). |
| `LADDER_SYMBOLS.COM` | Foreign-command definitions, installed to `SYS$LIBRARY:`. |
| `LADDER.RELEASE_NOTES` | Release notes. |

## Notes

- The product name `LADDER010` encodes version **V1.0** (VMSINSTAL reads the
  trailing three digits as `VV.U`).
- `KITINSTAL.COM` installs images into `SYS$SYSTEM:`, the VMSINSTAL default. To
  put them elsewhere, change the `PROVIDE_IMAGE` calls to `PROVIDE_FILE` with a
  target directory.
- These procedures follow standard VMSINSTAL conventions but were authored off
  the VAX; if a callback behaves differently on your VMS version, it's a small
  edit in `KITINSTAL.COM`.
