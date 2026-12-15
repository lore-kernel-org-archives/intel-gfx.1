Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239C3606A32D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EyOm0z4O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB18B10FF4E;
	Tue, 15 Dec 2026 14:01:08 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D41010FD1D
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 09:56:22 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso391158f8f.2
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 01:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797328580; x=1797933380;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
 b=EyOm0z4OCWDm+w3QJn5RVHGIgXtYqH5dbUm9iZaq47yMvVnUjxjlE6P5pRDitM8CyG
 zzkN0C78s04F2FnI06NrxhdD4WK8PcQSHn9sGE7rJ1Yj8aeg27BGa/0fD+UgUlrxgK+W
 TXS2IZxhoDs1QRZrV1VKoR3b7WvNK2wXUgyGFEt6JVjEi+CCJh5c7noJ6+6QUA+UCeKo
 kjUZWC+B5l9y0UVP8BR8K5867MswbmjKa/lx+6GQnCQkn6bpw65NyB4Qjo2akHz5Wn4g
 jrp+cFyQAols2Zhb2RZKofMIRBc0X2o7YtFq4yV/28Or7sKKRagenrka6UuTkMfujuro
 urbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328580; x=1797933380;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
 b=tcwvAgHqnowO30WVr99q70JBnJ12IM4ZLp/3Ya/o4GhBX/Pk4UriqxVozCyhkccUOf
 FEN8036cMSpZoBlaYoKH7qFzRBQegA5BON71r0anOzaJONM5ojBCi5Gwn41ecsK6xPAx
 5hCAxAjyhzUYWjqo9r9HruoJheiBOUruJSqbpCHJh1+tEub7zACcOInRHt2gBr3a3Smc
 fsOBi5gPn6aQ1ZEG42U+k0ZXN4RI/qngLrgV+vc7g3JJTvsGJ6QEepBNnBy0zSNVh3Qz
 DmMPJdfX3Ihq4jiBo4teDo/0pAovFmkobBXHlCImn1LnA8Zpmo4vOnDxHDRBHSXsGw/h
 7tGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEulUZHkOkdhFM9d5y9BZTrh0pXmdGaBbWZ61dY24VSiXy1oml951lyC0fisRjzQfIdMkyRmFVCcoM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+wAaRxkq6u66xb65583nCgFWLvtvBlv/a0lPv0TF6gJ8/k5GQK
 3rW79Q8AMnE9m7WtxucSyX3wU6UmDmJ7f8km0qZwFyXS9bfa5fX3VlWG6/YQZnyEQFc=
X-Gm-Gg: AZFdTZfe56nJ6hWOS6BbPHThmzfc//EJYSkogm2m6pS55sfLH8eH6sVFkbyTzjsLCRR
 EYM0p996MFtzK42hDAXTL8Z4/FdSpmI/UXhx7JVj2J45hAN4LgBuyLudM+r/dQj5t4JDcd1NcO5
 MUWsYI09e3Zir+RvPx7FLHh3uRkxCpynHXKiRLEOW0sM/KIVftVbucsHSGPhEczi7YxYOG0HQyX
 E950kpy6VOcBbW0J2GTEjOiV/Gas9HskBE+JDPFUA/7WfUNAlveBfMizitYSrezY2AcLdVRc8sd
 P8Thqd7pc+/VEUPTFCDhW/kEe0RlD2YfVS4I3sKdLH+K5ZOlXJhHFLPTOBhz4sRMkaWGDv4hojN
 waxy25bsgvL8bIsq5/4nxlju1oTIriclTOvFPfO6rpbTZ9gWH3FeGSJADnNlaJN722D4xwy3HQf
 VrIZaiXssVmng6vNJhkR+aV8o18xjdS0x5ruPgorQj6Ezlfqy053eTaJdwXGjDJlV6XzJfbwuQF
 30Hq/XMYO0AzvegKUOUphWfVqcC6z2rEhvGg7p+Xy8CnfDLIr5BEoskxU/G+yRj908G458b/oFm
 ge0SzzflKq7fB62hbnE7898XkR+fOhi9dC4iiv0g+nMyt0H5Ncayif0OxbSDcRA40XwHWq62Pdv
 uwkrCllzyK1UtimZAwrC10zMbprwXAL4K5P1Gqg==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id
 5b1f17b1804b1-4bc368921aamr162845455e9.18.1797328580188; 
 Tue, 15 Dec 2026 01:56:20 -0800 (PST)
Received: from localhost
 (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de.
 [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm91013855e9.15.2026.12.15.01.56.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:56:19 -0800 (PST)
Date: Tue, 15 Dec 2026 10:56:17 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, 
 Mario Limonciello <mario.limonciello@amd.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>, 
 "Yo-Jung Leo Lin (AMD)" <Leo.Lin@amd.com>, Hugo Sales <hugo@hsal.es>,
 Wentao Liang <vulab@iscas.ac.cn>, Zhigang Luo <Zhigang.Luo@amd.com>,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Marcus Folkesson <marcus.folkesson@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 David Lechner <david@lechnology.com>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>, 
 Alex Lanzano <lanzano.alex@gmail.com>, LiangCheng Wang <zaq14760@gmail.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Dave Airlie <airlied@redhat.com>, 
 Jani Nikula <jani.nikula@intel.com>, Kees Cook <kees+treewide@kernel.org>, 
 Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Linus Walleij <linusw@kernel.org>, Jagan Teki <jagan@amarulasolutions.com>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Lyude Paul <lyude@redhat.com>, 
 Danilo Krummrich <dakr@kernel.org>, nouveau@lists.freedesktop.org, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Jocelyn Falempe <jfalempe@redhat.com>, 
 Yongbang Shi <shiyongbang@huawei.com>, Tian Tao <tiantao6@hisilicon.com>, 
 Xinwei Kong <kong.kongxinwei@hisilicon.com>,
 Sasha Finkelstein <k@chaosmail.tech>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 asahi@lists.linux.dev, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
 imx@lists.linux.dev, 
 linux-riscv@lists.infradead.org, etnaviv@lists.freedesktop.org,
 linux-samsung-soc@vger.kernel.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 imagination@lists.freedesktop.org, linux-mips@vger.kernel.org,
 lima@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 virtualization@lists.linux.dev, 
 spice-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
Message-ID: <ayEMMoFKaPA4fFuW@monoceros>
References: <cover.1795002467.git.ukleinek@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="6wmesjc76ke5t6xp"
Content-Disposition: inline
In-Reply-To: <cover.1795002467.git.ukleinek@kernel.org>
X-Mailman-Approved-At: Tue, 15 Dec 2026 14:01:07 +0000
X-BeenThere: intel-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel graphics driver community testing & development
 <intel-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-gfx>
List-Post: <mailto:intel-gfx@lists.freedesktop.org>
List-Help: <mailto:intel-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-gfx>,
 <mailto:intel-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--6wmesjc76ke5t6xp
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
MIME-Version: 1.0

Hello,

On Wed, Nov 18, 2026 at 01:08:07PM +0100, Uwe Kleine-K=F6nig wrote:
> the motivation for this series is the wish to replace .driver_data in
> various *_device_id structs by an anonymous union. See
> https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre=
=2Ecom/
> for the idea behind that and the added benefit.
>=20
> This bases on top of yesterday's next. (Note:
> https://lore.kernel.org/all/cover.1794469153.git.u.kleine-koenig@baylibre=
=2Ecom/
> is also needed for my quest, but this is orthogonal to this series.)
>=20
> I didn't split the patches per driver or maintainer team, and I hope I
> don't need to because that is quite some effort for very little gain.
> I'm happy to provide a stable branch for the unsplit series if desired.
> For that I'd rebase on top of v7.4-rc1 in the hope that there aren't too
> many changes that were introduced after that point that need adaption
> here.
>=20
> All but the last patch is necessary to progress with the quest pointed
> out above. If you consider the last patch churn, that's fine for me,
> just drop it then.
>=20
> I didn't add everyone to Cc: who was emitted by get_maintainer.pl to not
> trigger mail server limits. Even only keeping maintainers and lists was t=
oo
> much.

I got mostly positive feedback for this series, only some concerns about
patch #9 that I don't care about much (the patch, not the concerns) and
which also isn't needed for my quest described above. What is the
maintainer opinion here? Should these go in all together? Or should I
prod the respective submaintainer given that the patches #1 - #8 have no
interdependencies? Would you prefer a pull-request?

The series isn't applicable to next-20261214, due to commit
86808ff9b455 ("drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2").
The conflict is simple to resolve:

diff --cc drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index 0854c4cf7ebd,bdbe1fe9c879..000000000000
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@@ -3145,9 -2924,8 +3145,9 @@@ static const struct of_device_id ili988
  	{ .compatible =3D "wanchanglong,w552946aba", .data =3D &w552946aba_desc =
},
  	{ .compatible =3D "waveshare,7.0-dsi-touch-a", .data =3D &waveshare_7inc=
h_a_desc },
  	{ .compatible =3D "ampire,am8001280g", .data =3D &am8001280g_desc },
 +	{ .compatible =3D "mingjun,mj070bi30ia2", .data =3D &mj070bi30ia2_desc },
- 	{ .compatible =3D "raspberrypi,dsi-5inch", &rpi_5inch_desc },
- 	{ .compatible =3D "raspberrypi,dsi-7inch", &rpi_7inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-5inch", .data =3D &rpi_5inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-7inch", .data =3D &rpi_7inch_desc },
  	{ }
  };
  MODULE_DEVICE_TABLE(of, ili9881c_of_match);

Should I resend?

Best regards
Uwe

--6wmesjc76ke5t6xp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshDr8ACgkQj4D7WH0S
/k6dIQf/dqWzmDeji8JGZBvyjBa4oTxO1dVRYHJLIBq2+K71lQ11B3wfKHoSHWLU
89Eop+UNFSjGDW1yJPWMBtPDFDvyrJEZCdGkEbc6ho5rs+LFQz/ouBzgUrhSoBzt
n1fq9qNS6KoGD0M3Q4+9rWm7/io9jmhQM62qEZuBIOugDdoOPPN/GdYDX04VAYMp
NqlV8tBh00aUGjn4++UFXPboedKuk/Lc21fYDBr96+URWiFQn0g4KoUeUU9Qhyfp
m0Es/A21O36hxMxPjL4ihctWe2oiBP1szPl7BEuUhWmFlS441V0nvI/8poJs1auj
Ct9cPMsWIsbZpnCWKv3TSrkkMQhM8g==
=0HY4
-----END PGP SIGNATURE-----

--6wmesjc76ke5t6xp--
