PORTNAME=	xf86-input-libinput
DISTVERSION=	25.0.1
CATEGORIES=	x11-drivers

MAINTAINER=	thuggerthugger1@duck.com
COMMENT=	XLibre libinput input driver
WWW=		https://github.com/X11Libre/xf86-input-libinput/

LICENSE=	MIT
LICENSE_FILE=	${WRKSRC}/COPYING

BUILD_DEPENDS=	${LOCALBASE}/include/linux/input.h:devel/evdev-proto \
		${LOCALBASE}/libdata/pkgconfig/xorg-server.pc:x11-servers/xorg-server
LIB_DEPENDS=	libinput.so:x11/libinput
RUN_DEPENDS=	xorg-server>=25.2.4.r1,1:x11-servers/xorg-server

USES=		autoreconf libtool pathfix pkgconfig xorg
USE_GITHUB=	yes
GH_ACCOUNT=	X11Libre
GH_TAGNAME=	xlibre-xf86-input-libinput-${DISTVERSION}
USE_XORG=	xorgproto
GNU_CONFIGURE=	yes
CONFIGURE_ARGS=	--with-sdkdir=${PREFIX}/include/xorg
CONFIGURE_ENV=	DRIVER_MAN_SUFFIX=4x DRIVER_MAN_DIR=${PREFIX}/share/man/man4
INSTALL_TARGET=	install-strip
PLIST_SUB=	MODULEDIR=lib/xorg/modules/xlibre-25

.include <bsd.port.mk>
