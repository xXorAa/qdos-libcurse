;   This is a dummy file to insert at the start of a library to
;   get a comment into it.   It also means that examination of the
;   binary program can tell what versions of the libraries were used.
;
;   It is assembled with AS68. The exported version string identifies the
;   library used by the program.
;
;   AMENDMENT HISTORY
;   ~~~~~~~~~~~~~~~~~
;   30 Mar 94   DJW   - Added 2 underscores to name
;
;   16 Sep 94   DJW   - Removed udnerscores from name again.  This makes
;                       this variable invisible at the C level.
;
;   16 May 98   DJW   - Version updated to 4.24
;   01 Aug 98   DJW   - Version updated to 4.24d
;   31 Oct 98   DJW   - Version updated to 4.24f

    .text

    ; C68 libcurses_a v4.24f

    .globl    LIBCURSES_VER
LIBCURSES_VER:
    .ascii "C68 libcurses_a v4.24f"
    .dc.b 0

    .extern    __initcon
    .extern    __conread
    .extern    __conwrite
    .extern    __condetails

    .dc.l    __initcon-*
    .dc.l    __conread-*
    .dc.l    __conwrite-*
    .dc.l    __condetails-*
    .end
