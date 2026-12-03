PORTNAME=	electron45
DISTVERSION=	45.6.0
CATEGORIES=	devel
MASTER_SITES=	https://github.com/tagattie/FreeBSD-Electron/releases/download/v${DISTVERSION}/
DISTNAME=	${PORTNAME}-${DISTVERSION}-freebsd15-amd64
EXTRACT_SUFX=	.pkg

MAINTAINER=	thuggerthugger1@duck.com
COMMENT=	FreeBSD Electron binary from the port maintainer
WWW=		https://github.com/tagattie/FreeBSD-Electron

LICENSE=	BSD3CLAUSE LGPL21 MIT MPL11
LICENSE_COMB=	multi

ONLY_FOR_ARCHS=	amd64
ONLY_FOR_ARCHS_REASON=	prebuilt for FreeBSD 15 amd64

RUN_DEPENDS=	alsa-lib>0:audio/alsa-lib \
		alsa-plugins>0:audio/alsa-plugins \
		at-spi2-core>0:accessibility/at-spi2-core \
		cairo>0:graphics/cairo cups>0:print/cups \
		dav1d>0:multimedia/dav1d dbus>0:devel/dbus \
		expat>0:textproc/expat2 flac>0:audio/flac \
		fontconfig>0:x11-fonts/fontconfig freetype2>0:print/freetype2 \
		gdk-pixbuf2>0:graphics/gdk-pixbuf2 gettext-runtime>0:devel/gettext-runtime \
		glib>0:devel/glib20 gtk3>0:x11-toolkits/gtk30 \
		harfbuzz>0:print/harfbuzz jpeg-turbo>0:graphics/jpeg-turbo \
		libX11>0:x11/libX11 libXScrnSaver>0:x11/libXScrnSaver \
		libXcomposite>0:x11/libXcomposite libXcursor>0:x11/libXcursor \
		libXdamage>0:x11/libXdamage libXext>0:x11/libXext \
		libXfixes>0:x11/libXfixes libXi>0:x11/libXi \
		libXrandr>0:x11/libXrandr libXrender>0:x11/libXrender \
		libXtst>0:x11/libXtst libdrm>0:graphics/libdrm \
		libepoll-shim>0:devel/libepoll-shim libevent>0:devel/libevent \
		libffi>0:devel/libffi libglvnd>0:graphics/libglvnd \
		libiconv>0:converters/libiconv libnotify>0:devel/libnotify \
		libpci>0:devel/libpci libsecret>0:security/libsecret \
		libva>0:multimedia/libva libxcb>0:x11/libxcb \
		libxkbcommon>0:x11/libxkbcommon libxml2>0:textproc/libxml2 \
		libxshmfence>0:x11/libxshmfence libxslt>0:textproc/libxslt \
		mesa-libs>0:graphics/mesa-libs nspr>0:devel/nspr nss>0:security/nss \
		openh264>0:multimedia/openh264 opus>0:audio/opus \
		pango>0:x11-toolkits/pango pipewire>0:multimedia/pipewire \
		png>0:graphics/png re2>0:devel/re2 sndio>0:audio/sndio \
		wayland>0:graphics/wayland webp>0:graphics/webp \
		xdg-utils>0:devel/xdg-utils

NO_BUILD=	yes
NO_WRKSUBDIR=	yes
STRIP=

PLIST_FILES=	bin/electron45

.include <bsd.port.pre.mk>

.if ${OSVERSION} < 1501000 || ${OSVERSION} >= 1600000
IGNORE=		requires FreeBSD 15.1 or later within the 15.x release series
.endif

.if ${PREFIX} != /usr/local
IGNORE=		requires PREFIX=/usr/local
.endif

do-install:
	@${MKDIR} ${STAGEDIR}${PREFIX}/share
	(cd ${WRKSRC}/usr/local/share && ${COPYTREE_SHARE} electron45 ${STAGEDIR}${PREFIX}/share)
	${CHMOD} 755 ${STAGEDIR}${PREFIX}/share/electron45/electron ${STAGEDIR}${PREFIX}/share/electron45/chromedriver
	${LN} -s ../share/electron45/electron ${STAGEDIR}${PREFIX}/bin/electron45

post-install:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} share/electron45 -type f -o -type l | ${SORT} >> ${TMPPLIST}

.include <bsd.port.post.mk>
