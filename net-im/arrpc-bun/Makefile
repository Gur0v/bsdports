PORTNAME=	arrpc-bun
DISTVERSION=	1.4.0
CATEGORIES=	net-im
MASTER_SITES=	https://codeload.github.com/Creationsss/arrpc-bun/tar.gz/refs/tags/v${DISTVERSION}?dummy=/
DISTNAME=	${PORTNAME}-${DISTVERSION}

MAINTAINER=	thuggerthugger1@duck.com
COMMENT=	Bun implementation of Discord Rich Presence RPC
WWW=		https://github.com/Creationsss/arrpc-bun

LICENSE=	MIT
LICENSE_FILE=	${WRKSRC}/LICENSE

ONLY_FOR_ARCHS=	amd64

RUN_DEPENDS=	bun:lang/bun

NO_BUILD=	yes
NO_ARCH=	yes
SUB_FILES=	arrpc-bun

PLIST_FILES=	bin/arrpc-bun

do-install:
	@${MKDIR} ${STAGEDIR}${DATADIR}
	(cd ${WRKSRC} && ${COPYTREE_SHARE} src ${STAGEDIR}${DATADIR})
	${INSTALL_DATA} ${WRKSRC}/package.json ${WRKSRC}/detectable.json \
		${WRKSRC}/detectable_fixes.json ${STAGEDIR}${DATADIR}
	${INSTALL_SCRIPT} ${WRKDIR}/arrpc-bun ${STAGEDIR}${PREFIX}/bin/arrpc-bun

post-install:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} share/arrpc-bun -type f -o -type l | ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
