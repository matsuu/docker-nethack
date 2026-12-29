FROM alpine:3.25

ARG NH_VER=5.0.1

RUN \
  NH_V=$(echo ${NH_VER} | sed -e 's/\.//g') && \
  apk add ncurses && \
  apk add --virtual .build byacc curl flex gcc groff linux-headers make musl-dev ncurses-dev util-linux && \
  curl -sL https://nethack.org/download/${NH_VER}/nethack-${NH_V}-src.tgz | tar zx && \
  ( \
    cd NetHack-${NH_VER} && \
    sh sys/unix/setup.sh sys/unix/hints/linux.${NH_V} && \
    make PREFIX=/usr WANT_SHARED_INSTALL=1 musl=1 WANT_WIN_TTY=1 WANT_WIN_CURSES=1 all install \
  ) && \
  rm -rf NetHack-${NH_VER} && \
  apk del --purge .build

# for backup
VOLUME /usr/games/lib/nethackdir

ENTRYPOINT ["/usr/games/nethack"]
CMD ["--windowtype:tty"]
#CMD ["--windowtype:curses"]
