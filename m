Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6E2606A31A
	for <intel-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 22:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CB4qncnG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B94C10EF03;
	Mon, 21 Dec 2026 22:31:50 +0000 (UTC)
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com
 [209.85.208.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A42B10EA04
 for <intel-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 22:31:43 +0000 (UTC)
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-3b02ef6d3fbso2204591fa.3
 for <intel-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797892301; cv=none;
 d=google.com; s=arc-20260327;
 b=DDjBKNm3H6FVr8XZoNUdxok4KCM9C88ju+lY880P86TfZM2XdTInN6ptGZHWHG5WEf
 pT1JFkDvAp89dRNegeygcOYLsYI2fvq6EawCANyaA4r1R8Pd6gO64ZE/OuD68kyCeKhl
 ypqxgR9DSDAtYXyFlLl7VeURD5+Y+2OiSJmusfLV/S8ae77MgDGqbwb7BIFQBb/zE0ht
 iPvUALeuQ2tV8CKRVuWNyRiCx5qbobsY2Qi9oHZwyCdnwP1b8XYUGAM9oZI73/LnlFZm
 WTNC+O8+o3rwjfXtXzsJFnU9w31QZs4aF+YEqaAnS+VbNd02exx3+Rg52eYtx4UaICI9
 QpoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
 fh=7XPXZaHtVQ2xJsMoSlWlAXfwhJA/6AYbF2hoxiLbiws=;
 b=i6ixt2aFn/ZAjR/aWByT7c6+soJRlQs2ME7HDA0OSamFKlqWOTJJRM7Pwjq3KJNr1n
 OUpyuqhj7c05MKgpTBFIaK1J6xZnsXIg9eddWx29STEZgXBxf4Ers9ycU39gFEO5mcd8
 Y3LTBskDwJEA9p0xGy4hQgM0M936opXN+vtYS7/akP4Dmiq3M9KOK7kCTAg037LvnfRt
 5ZsygpKoC4ElpYhpfK8aPQAmTbrEQsLje9F/4n2nDFX+kOk3n+j6RvKulS7SVByK6Z9v
 cau/Ys2NRS3UUT7VBv1nJFojX4AMAZvAEbfveW+RrC1tURedIR1TfqMw0bNTrGlEBO5Z
 me4A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797892301; x=1798497101;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
 b=CB4qncnG0lBJjDZoECi1EI0b1FSza7gazGYsrUbYatDqNHwws3d04joHow+X+Blwge
 f7Z5//GzksoxgOoYhHxSlzMwmy6/xlXuGr6UirD8DGN9Rt/JkK1B7nw4OE4VUXSGa5co
 kK1yOz9Q05nKt6Ejs/DCwUsDzMUlyhFw44NvloFfj0aWKPd6HSpymvuJJEDuMH4fKTqQ
 EffG6ujTE+I5mWPi/kLntg6zHKwIXIE4sAYLhQc5wSsip/nNAEO0kRokGG5jqawkT2YO
 sE+vlhqzt0JNYBtMklLDpmdo/8Y5OQZV3F9vmn7J+c8wCzZ9y2BAnqbDt1e8o01qMXKo
 i1Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797892301; x=1798497101;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
 b=EfKjCoHHd/PG9HkI+Ainb1Rq1sdo4GAnvPG3xmrWd3eu5uMCUprCoWfostNuS9dHlB
 CLqfYHc7DuZtYkixPXIvACNEuETRVLXy9O+EElYL9xFoRtBIsS9VSZItpTw5vIacdwoQ
 VhOsgA53dLXBtZTpP5MgY7Inq/ZlQ1bBIRLV3GWxK0F7Bnj5w3lVKbji42lLLvsdFlm4
 GwUxrAch4ihFpDOjvjAHf6RnlA/I8Ymfh9S2f/YZ82KQxvsSkyUwVG40x6yKtxTHEvRS
 zOUiF9oAbUFFGqSnyCJ8O12+gMVUDieSSTj5BBDM65aiquInAcpbg21YlvJKJlUmkGoP
 rsYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF9EMZxBk2GoIuQY4r5kECwHc2fEUl5e6+MyFXG49sU59G/G/m8CnRmg5HGqln1U2zsmBIR+gmLqSo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH7K4wMLxcPnUoBI+kOfHxtSW65xr+HAEpZxnqBQ5T9KTGRA9QO
 nnoiDQIWZtuQ/lArjCJHa9Gx/K16FEGCLxpIXc5S15qX7f0W4vW1NzKLZf0Kf4omSeg2Csx3ZdM
 BpCMWywvPh0HVUCwYdggQVAEveZBJc0PktzwpICNI
X-Gm-Gg: AZFdTZesGj1Qf9/tid8tCX1zGjvztvscDK2jBNUdSnuu0U4LK5hHSKzgnt2LG8vi7ry
 Evd3XEfC2ia8J4CTZPkJP98hvlI70MTvb2zMJXFogcDm1iEyrRIJzSsY2yVhpGU9Zqc4/SjS8Qz
 hh7dAgmOFlw6VC8f2u4LwI6Jy6sTEtR6/ehWDwhNPZISlmfJ6+70Bj8KsMLCqFxdA40v8yUogY5
 dwh18htI6E8IRmqwjHDlpseJfcI9W/eVbZu7L/Q9k0T6XyQi4cOU5KdfPCOrDNsYBECV0DQNOUM
 creLmMedW98J1DKWvAUDGJXRBGbM4ITiGC0pj30gozLITiA6xNAEX4/PxqjAbkLoWO8WUEEICrr
 WUx/WgtpUpeixlDdbGA9zIznKQYSY7EvSdYAWRd8PYp5XwKo8YJrF0e51wHtPlo+qVvYBszt+SN
 dM5kfCemLrSK0A4HVInuAYZe9DQCFnALXhcHx/Z+XV39yWtMlCZD82YqJN
X-Received: by 2002:a05:651c:b08:b0:3b0:277b:5632 with SMTP id
 38308e7fff4ca-3c253f37dbemr380271fa.15.1797892301075; Mon, 21 Dec 2026
 14:31:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261012-feat_link_cap-v3-0-7517f4aba0f3@bootlin.com>
 <51ec15feef9a88e460ab6fefc48b5b982f4857c0@intel.com>
 <dfe3ce17-8153-4cd1-b9df-fe0d61cec9c4@bootlin.com>
 <20261116154931.GA1763340@killaraus.ideasonboard.com>
 <20261117091117.GA1851633@killaraus.ideasonboard.com>
In-Reply-To: <20261117091117.GA1851633@killaraus.ideasonboard.com>
From: Manasi Navare <navaremanasi@google.com>
Date: Mon, 21 Dec 2026 14:31:29 -0800
X-Gm-Features: Aa3M54ri7kI0B-Z5kRK7HgzeuIXXB0nK4xz2iZBWWBK4Q7B6xN3viOUvGX79HYQ
Message-ID: <CAMNLLoRuiwJiRnYKwCDcffmVSp8i8xp5_S9ZRRmNQmcABfWGeg@mail.gmail.com>
Subject: Re: [PATCH RFC v3 0/8] Add support for DisplayPort link training
 information report
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>,
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>,
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Daniel Stone <daniels@collabora.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Mark Yacoub <markyacoub@google.com>, 
 Sean Paul <seanpaul@google.com>, Drew Davenport <ddavenport@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you @K=C3=B6ry Maincent  for the RFC patch and thank you @Jani Nikula
 and @Laurent Pinchart  for your feedback here.
I think the effort started here as a requirement for our userspace to
get more diagnostics after the kernel has successfully link trained
after certain fallback.
This is useful to even just pass it to our UI in a diagnostic/debug mode.

So to keep it simple, we would want the link info link rate and lane
count at which the link was trained and as Jani suggested
it would be good to have info like max available bandwidth per
connector exposed to usersapce, this will be far better useful
since the userspace can request a mode based on this rather than
playing a fallback based on atomic check rejections.

Regards
Manasi

On Tue, Nov 17, 2026 at 1:11=E2=80=AFAM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Mon, Nov 16, 2026 at 05:49:31PM +0200, Laurent Pinchart wrote:
> > On Mon, Nov 16, 2026 at 04:13:52PM +0100, Kory Maincent wrote:
> > > On 11/16/26 14:10, Jani Nikula wrote:
> > > > On Mon, 12 Oct 2026, Kory Maincent <kory.maincent@bootlin.com> wrot=
e:
> > > >> DisplayPort link training negotiates the physical-layer parameters=
 needed
> > > >> for a reliable connection: lane count, link rate, and optionally D=
isplay
> > > >> Stream Compression (DSC). Currently, each driver exposes this stat=
e in
> > > >> its own way, often through driver-specific debugfs entries, with n=
o
> > > >> standard interface for userspace diagnostic and monitoring tools.
> > > >>
> > > >> This series introduces generic helpers, for exposing DP link capab=
ilities
> > > >> and state as standard sysfs entries.
> > > >
> > > > So how did we end up with sysfs here?
> > >
> > > In the first RFC it was in DRM properties. I presented it in the disp=
lay
> > > hackfest in Nice last years. People suggested to use sysfs instead bu=
t
> > > if the need appears later in the development move back to DRM
> > > properties. I first though DRM properties seems better as it is the u=
ser
> > > interface used by distros but I had no strong argument about the chan=
ge
> > > to sysfs, so I moved on to it.
> > >
> > > >> The aim of such development is to guide users to select the most s=
uitable
> > > >> DisplayPort connector for their needs. For example, if you have a =
USB-C
> > > >> hub with lesser capabilities than your computer=E2=80=99s native D=
isplayPort
> > > >> connector (such as HBR2 versus HBR3 support), the system could rec=
ommend
> > > >> connecting high-resolution displays directly to the computer=E2=80=
=99s port
> > > >> instead of through the hub to ensure optimal performance.
> > > >
> > > > I do wonder how all this is supposed to work in more complex real w=
orld
> > > > scenarios, though.
> > > >
> > > > I believe the user primarily cares about *modes*. Which display mod=
es
> > > > can be used with each display/connector pair.
> > > >
> > > > With the low level link information, are you proposing to compute t=
he
> > > > required bandwidth for modes in userspace? I think it's going to be=
 a
> > > > lot of work to compute the bandwidth requirements, taking into acco=
unt
> > > > DP SST vs. MST vs. UHBR and DSC and bit depth and everything, and y=
ou'll
> > > > still miss any driver/GPU specific contraints. Or are you just prop=
osing
> > > > to match the physical characteristics only?
> > >
> > > This is a requirement from Google, yes they want to compute the
> > > bandwidth for modes in the userspace side.
> > > @Manasi could describe in detail how would you implement it?
> > >
> > > > Given all the connectors and displays and their modes on a system, =
you
> > > > could estimate a) for each display, what modes could be used on eac=
h
> > > > connector, and b) for each connector, what modes could be used on a
> > > > display, if connected. From the user POV, they could be shown why s=
ome
> > > > display mode is not available on the current connector, and crucial=
ly,
> > > > on which connector it could be available.
> > > >
> > > > In general, I'm wondering if you're really after higher level
> > > > information, something like "connector max available bandwidth
> > > > with/without DSC", that would more directly map to the user needs a=
s I
> > > > see them than low level link details.
> > > >
> > > > Do you have the userspace somewhere? That's needed for merging UABI
> > > > anyway [1].
> > > >
> > > > [1] https://docs.kernel.org/gpu/drm-uapi.html#open-source-userspace=
-requirements
> > >
> > > I wanted to add it to IGT GPU tools, but I was hopping for community
> > > review on this RFC before the IGT development.
> >
> > Note the following requirement:
> >
> >   The open-source userspace must not be a toy/test application, but the
> >   real thing. Specifically it needs to handle all the usual error and
> >   corner cases. These are often the places where new uAPI falls apart
> >   and hence essential to assess the fitness of a proposed interface.
> >
> > I think think IGT qualifies. An implementation in a desktop environment
>
> I meant I *don't* think IGT qualifies.
>
> > would likely be needed.
> >
> > > >> The new drm_dp_source_set_caps and drm_dp_sink_set_caps helper exp=
ose
> > > >> source and sink training capabilities to userspace via sysfs attri=
butes
> > > >> under dp_link. Finally drm_dp_set_cur_link_params helper is provid=
ed to
> > > >> report current link information at runtime.
> > > >>
> > > >> Three drivers are updated as reference implementations: i915 (dire=
ct
> > > >> connector path), ANX7625 and MediaTek (via the bridge connector fr=
amework
> > > >> using a new DRM_BRIDGE_OP_DP flag).
> > > >>
> > > >> Here is a sysfs example:
> > > >>
> > > >> cur_link_info_dsc            sink_link_caps_nlanes
> > > >> cur_link_info_link_rate      source_link_caps_dsc
> > > >> cur_link_info_nlanes         source_link_caps_link_rates
> > > >> sink_link_caps_dsc           source_link_caps_nlanes
> > > >> sink_link_caps_link_rates
> > > >>
> > > >> 1620000 2160000 2700000 3240000 4320000 5400000
> > > >>
> > > >> 1620000 2700000 5400000 10000000 20000000
> > > >>
> > > >> 5400000
> > > >>
> > > >> This series is rebased on top of drm-misc and may conflict with th=
e
> > > >> current state of the drm i915 tree. Which tree should pick this up=
,
> > > >> given that it mixes core development with driver changes?
> > > >
> > > > For development, please just base your work on top of drm-tip, and =
the
> > > > tree(s) will be sorted out later.
> > >
> > > Oh, ok, thanks you.
>
> --
> Regards,
>
> Laurent Pinchart
