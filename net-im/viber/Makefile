PORTNAME=	viber
DISTVERSION=	29.4.0.7
CATEGORIES=	net-im
MASTER_SITES=	https://download.cdn.viber.com/cdn/desktop/Linux/
DISTNAME=	viber
EXTRACT_SUFX=	.deb
DIST_SUBDIR=	${PORTNAME}/${DISTVERSION}

MAINTAINER=	thuggerthugger1@duck.com
COMMENT=	Viber messaging and calling client for Linux
WWW=		https://www.viber.com/

LICENSE=	VIBER
LICENSE_NAME=	Viber Terms and Policies
LICENSE_TEXT=	https://www.viber.com/terms/
LICENSE_PERMS=	no-dist-mirror no-dist-sell no-pkg-mirror no-pkg-sell auto-accept

ONLY_FOR_ARCHS=	amd64

USES=		desktop-file-utils

NO_BUILD=	yes
NO_WRKSUBDIR=	yes
SUB_FILES=	viber

EXTRACT_CMD=	/usr/bin/ar
EXTRACT_BEFORE_ARGS=	p
EXTRACT_AFTER_ARGS=	data.tar.xz

do-extract:
	@${MKDIR} ${WRKSRC}
	@${EXTRACT_CMD} p ${DISTDIR}/${DIST_SUBDIR}/${DISTFILES} data.tar.xz | \
		${TAR} -xJf - -C ${WRKSRC}

do-install:
	@${MKDIR} ${STAGEDIR}${DATADIR} ${STAGEDIR}${DESKTOPDIR} \
		${STAGEDIR}${PREFIX}/share/icons/hicolor/256x256/apps
	(cd ${WRKSRC}/opt/viber && ${COPYTREE_SHARE} . ${STAGEDIR}${DATADIR})
	${CHMOD} 755 ${STAGEDIR}${DATADIR}/Viber \
		${STAGEDIR}${DATADIR}/libexec/QtWebEngineProcess \
		${STAGEDIR}${DATADIR}/sentry-crash
	${INSTALL_SCRIPT} ${WRKDIR}/viber ${STAGEDIR}${PREFIX}/bin/viber
	${INSTALL_DATA} ${FILESDIR}/viber.desktop ${STAGEDIR}${DESKTOPDIR}/viber.desktop
	${INSTALL_DATA} ${WRKSRC}/opt/viber/icons/256x256.png \
		${STAGEDIR}${PREFIX}/share/icons/hicolor/256x256/apps/viber.png
	${LN} -s viber.desktop ${STAGEDIR}${DESKTOPDIR}/com.viber.Viber.desktop

.include <bsd.port.mk>
