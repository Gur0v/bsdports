PORTNAME=	ente-auth
DISTVERSION=	4.4.27
CATEGORIES=	security
MASTER_SITES=	https://github.com/ente-io/ente/releases/download/auth-v${DISTVERSION}/
DISTNAME=	ente-auth-v${DISTVERSION}-x86_64
EXTRACT_SUFX=	.deb

MAINTAINER=	thuggerthugger1@duck.com
COMMENT=	Ente Auth two-factor authenticator for Linux
WWW=		https://ente.io/auth/

LICENSE=	AGPLv3

ONLY_FOR_ARCHS=	amd64

USES=		desktop-file-utils

NO_BUILD=	yes
NO_WRKSUBDIR=	yes
SUB_FILES=	ente-auth

do-extract:
	@${MKDIR} ${WRKSRC}
	@/usr/bin/ar p ${DISTDIR}/${DISTNAME}${EXTRACT_SUFX} data.tar.zst | \
		${TAR} -xf - -C ${WRKSRC}

do-install:
	@${MKDIR} ${STAGEDIR}${DATADIR} ${STAGEDIR}${DESKTOPDIR}
	(cd ${WRKSRC}/usr/share/enteauth && ${COPYTREE_SHARE} . ${STAGEDIR}${DATADIR})
	${CHMOD} 755 ${STAGEDIR}${DATADIR}/enteauth
	${INSTALL_SCRIPT} ${WRKDIR}/ente-auth ${STAGEDIR}${PREFIX}/bin/ente-auth
	${INSTALL_DATA} ${FILESDIR}/ente-auth.desktop ${STAGEDIR}${DESKTOPDIR}/ente-auth.desktop
.for size in 128 256 512
	@${MKDIR} ${STAGEDIR}${PREFIX}/share/icons/hicolor/${size}x${size}/apps
	${INSTALL_DATA} ${WRKSRC}/usr/share/icons/hicolor/${size}x${size}/apps/enteauth.png \
		${STAGEDIR}${PREFIX}/share/icons/hicolor/${size}x${size}/apps/ente-auth.png
.endfor

.include <bsd.port.mk>
