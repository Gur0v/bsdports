PORTNAME=	bun
DISTVERSION=	1.4.5
CATEGORIES=	lang
MASTER_SITES=	https://github.com/oven-sh/bun/releases/download/bun-v${DISTVERSION}/
DISTFILES=	bun-linux-x64-baseline.zip
DIST_SUBDIR=	${PORTNAME}-${DISTVERSION}

MAINTAINER=	thuggerthugger1@duck.com
COMMENT=	Linux version of Bun JavaScript runtime and package manager
WWW=		https://bun.com/

LICENSE=	LGPL20

ONLY_FOR_ARCHS=	amd64

USES=		zip

NO_BUILD=	yes
NO_WRKSUBDIR=	yes
STRIP=

CONFLICTS_INSTALL=	bun-linux
PLIST_FILES=	bin/bun libexec/bun
SUB_FILES=	bun

do-install:
	${INSTALL_PROGRAM} ${WRKSRC}/bun-linux-x64-baseline/bun ${STAGEDIR}${PREFIX}/libexec/bun
	${INSTALL_SCRIPT} ${WRKDIR}/bun ${STAGEDIR}${PREFIX}/bin/bun

.include <bsd.port.mk>
