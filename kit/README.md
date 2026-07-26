# VAX Ladder — VMSINSTAL kit

This directory builds a classic **VMSINSTAL** kit (`LADDER010.A`) that installs
the prebuilt Ladder images on any OpenVMS VAX with `@SYS$UPDATE:VMSINSTAL`.

The kit ships **prebuilt images**, so the target machine needs no compiler — you
build them once yourself and then package them.

## 1. Build the images (once, on the VAX)

```
$ SET DEFAULT disk:[...VAXLADDER]
$ @BUILD                       ! produces LADDER.EXE, LADCONF.EXE, KEYCODE.EXE
```

## 2. Make the kit saveset

```
$ SET DEFAULT [.KIT]
$ @MAKE_KIT                    ! copies the images in and builds LADDER010.A
```

## 3. Install it

```
$ @SYS$UPDATE:VMSINSTAL LADDER010 disk:[...VAXLADDER.KIT]
```

`KITINSTAL.COM` copies the images into `SYS$SYSTEM:` and `LADDER$STARTUP.COM`
into `SYS$MANAGER:`, then prints the finishing steps.

## 4. Play

```
$ @SYS$MANAGER:LADDER$STARTUP   ! (add to SYLOGIN.COM / LOGIN.COM to make permanent)
$ LADCONF                       ! first time only — choose terminal + keys
$ LADDER
```

## Kit contents

| File | Role |
|------|------|
| `KITINSTAL.COM` | VMSINSTAL install procedure — `COPY`s the images and startup proc into place. |
| `MAKE_KIT.COM` | Builds `LADDER010.A` from the prebuilt images (run on the VAX). |
| `LADDER$STARTUP.COM` | Foreign-command definitions, installed to `SYS$MANAGER:`. |
| `RELEASE_NOTES.TXT` | Release notes (documentation; **not** packaged in the saveset). |

## Notes

- The product name `LADDER010` encodes version **V1.0**.
- `MAKE_KIT.COM` builds the saveset with **`/BLOCK_SIZE=2048`** — the BACKUP
  disk default (32256) makes VMSINSTAL misframe the saveset (`INVBLKSIZE` / CRC
  errors), so this qualifier matters.
- `KITINSTAL.COM` installs with plain `COPY/PROTECTION` rather than the
  `VMI$CALLBACK PROVIDE_*` callbacks — simpler and robust across VMS versions.
- Release notes are deliberately kept **out** of the save set: VMSINSTAL's
  automatic `*.RELEASE_NOTES` handling can fail with `%RMS-F-WLD` when the file
  isn't named exactly to its convention, so the notes live here as plain text.
- This kit follows the same structure as a known-working VAX VMSINSTAL kit.
