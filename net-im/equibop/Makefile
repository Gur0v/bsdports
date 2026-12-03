PORTNAME=	equibop
DISTVERSION=	3.3.4
CATEGORIES=	net-im
MASTER_SITES=	https://github.com/Equicord/Equibop/releases/download/v${DISTVERSION}/

MAINTAINER=	thuggerthugger1@duck.com
COMMENT=	Alternative Discord client with Equicord
WWW=		https://github.com/Equicord/Equibop

LICENSE=	GPLv3

ONLY_FOR_ARCHS=	amd64

RUN_DEPENDS=	electron45:devel/electron45

USES=		desktop-file-utils

NO_BUILD=	yes
NO_ARCH=	yes
SUB_FILES=	equibop

PLIST_FILES=	bin/equibop \
		share/applications/equibop.desktop \
		share/icons/hicolor/256x256/apps/equibop.png \
		%%DATADIR%%/app.asar

do-install:
	@${MKDIR} ${STAGEDIR}${DATADIR} ${STAGEDIR}${DESKTOPDIR} \
		${STAGEDIR}${PREFIX}/share/icons/hicolor/256x256/apps
	${INSTALL_DATA} ${WRKSRC}/resources/app.asar ${STAGEDIR}${DATADIR}/app.asar
	${INSTALL_SCRIPT} ${WRKDIR}/equibop ${STAGEDIR}${PREFIX}/bin/equibop
	${INSTALL_DATA} ${FILESDIR}/equibop.desktop ${STAGEDIR}${DESKTOPDIR}/equibop.desktop
	${INSTALL_DATA} ${FILESDIR}/equibop.png ${STAGEDIR}${PREFIX}/share/icons/hicolor/256x256/apps/equibop.png

.include <bsd.port.mk>
