PORTNAME=	pear-desktop
DISTVERSION=	3.12.1
CATEGORIES=	multimedia
MASTER_SITES=	https://github.com/pear-devs/pear-desktop/releases/download/v${DISTVERSION}/
DISTFILES=	youtube-music-${DISTVERSION}.freebsd
DIST_SUBDIR=	${PORTNAME}/${DISTVERSION}

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Unofficial YouTube Music desktop client
WWW=		https://github.com/pear-devs/pear-desktop

LICENSE=	MIT
LICENSE_FILE=	${FILESDIR}/LICENSE

ONLY_FOR_ARCHS=	amd64

RUN_DEPENDS=	electron45:devel/electron45

USES=		desktop-file-utils

NO_BUILD=	yes
NO_WRKSUBDIR=	yes
SUB_FILES=	pear-desktop

EXTRACT_CMD=	/usr/bin/tar
EXTRACT_BEFORE_ARGS=	-xf
EXTRACT_AFTER_ARGS=	-C ${WRKSRC}

do-install:
	${MKDIR} ${STAGEDIR}${DATADIR} ${STAGEDIR}${DESKTOPDIR} \
		${STAGEDIR}${PREFIX}/share/icons/hicolor/256x256/apps
	${INSTALL_DATA} "${WRKSRC}/opt/YouTube Music/resources/app.asar" ${STAGEDIR}${DATADIR}/app.asar
	(cd "${WRKSRC}/opt/YouTube Music/resources/app.asar.unpacked" && ${COPYTREE_SHARE} . ${STAGEDIR}${DATADIR}/app.asar.unpacked)
	${INSTALL_SCRIPT} ${WRKDIR}/pear-desktop ${STAGEDIR}${PREFIX}/bin/pear-desktop
	${INSTALL_DATA} ${FILESDIR}/pear-desktop.desktop ${STAGEDIR}${DESKTOPDIR}/pear-desktop.desktop
	${INSTALL_DATA} ${FILESDIR}/pear-desktop.png ${STAGEDIR}${PREFIX}/share/icons/hicolor/256x256/apps/pear-desktop.png

.include <bsd.port.mk>
