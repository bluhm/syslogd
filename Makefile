#	$OpenBSD: Makefile,v 1.9 2022/01/13 10:34:07 martijn Exp $

PROGS=		syslogd syslogd-parent

SRCS_syslogd=	evbuffer_tls.c log.c parsemsg.c privsep.c \
		privsep_fdpass.c ringbuf.c syslogd.c ttymsg.c
LDADD_syslogd=	-levent -ltls -lssl -lcrypto
DPADD_syslogd=	${LIBEVENT} ${LIBTLS} ${LIBSSL} ${LIBCRYPTO}

SRCS_syslogd-parent=	parent.c privsep.c privsep_fdpass.c

MAN=		syslogd.8 syslog.conf.5

.include <bsd.prog.mk>
