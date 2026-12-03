PORTNAME=	nightcap
DISTVERSION=	0.5.7
PORTREVISION=	1
CATEGORIES=	games linux
MASTER_SITES=	https://github.com/CoderDayton/nightcap/releases/download/v${DISTVERSION}/
DISTFILES=	Nightcap-x86_64.AppImage
DIST_SUBDIR=	${PORTNAME}/${DISTVERSION}
EXTRACT_ONLY=

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Linux Android compatibility runtime for Roblox
WWW=		https://github.com/CoderDayton/nightcap

LICENSE=	APACHE20

ONLY_FOR_ARCHS=	amd64

USES=		desktop-file-utils

NO_BUILD=	yes
NO_WRKSUBDIR=	yes
SUB_FILES=	nightcap pkg-message

do-install:
	${MKDIR} ${STAGEDIR}${DATADIR} ${STAGEDIR}${DESKTOPDIR} \
		${STAGEDIR}${PREFIX}/share/icons/hicolor/scalable/apps
	${INSTALL_SCRIPT} ${DISTDIR}/${DIST_SUBDIR}/${DISTFILES} ${STAGEDIR}${DATADIR}/Nightcap.AppImage
	${INSTALL_SCRIPT} ${WRKDIR}/nightcap ${STAGEDIR}${PREFIX}/bin/nightcap
	${INSTALL_DATA} ${FILESDIR}/nightcap.desktop ${STAGEDIR}${DESKTOPDIR}/io.github.CoderDayton.nightcap.desktop
	${INSTALL_DATA} ${FILESDIR}/nightcap.svg ${STAGEDIR}${PREFIX}/share/icons/hicolor/scalable/apps/io.github.CoderDayton.nightcap.svg

.include <bsd.port.mk>
