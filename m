Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A4A606A31A
	for <intel-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 22:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FAxdZFzY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F01C710E28F;
	Mon, 21 Dec 2026 22:27:50 +0000 (UTC)
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com
 [209.85.167.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B619C10E28F
 for <intel-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 22:27:44 +0000 (UTC)
Received: by mail-lf1-f45.google.com with SMTP id
 2adb3069b0e04-5c3a13bd8d7so100459e87.0
 for <intel-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:27:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797892062; cv=none;
 d=google.com; s=arc-20260327;
 b=rMhYYOoTREiF+u+PPZtP1r+YAGr8BK0HQjEtZQO3Y9c4O2SBcROpBO1vuLh05bypM/
 KK+Ak4H+HTdGQ4mxiTMlCRo84inh5Aldd6wAI0A4hOuSrpI1xuR+XAj0wVG1VYWpvzoh
 Mtjb3cZQRWJKVOcqsF0HGIAFBl/hdXI/NH1H6V19eJHM9sJpfodAzY91wBd74ijDjk7k
 6GnzK+V8N/fhBjFaFaMnp6Kh4xpsmCWRq9Re/hxocEybVD795GU+mMynwdfzTayVYNX5
 p1g0TRsCXy2MEGiEoHIXR4E6ZDZhiauTfdOGz1K3LaCa23oosXpILM0c3mK+iyJBsrG4
 eKyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=306WZVGaVTrDku9jCzArHTxPUOvKYUU+wO9x7hmL7vA=;
 fh=cCQNMglZ757ciHcsthYOIcAxSukx5+UztMA7H6WLVYE=;
 b=LKe/v/54Qph1yOXdfbKu8DfprpoRnbIYR4aGgLUQIB3Jg8/CMpCd4Z+mwSUfNGGdvM
 C0vC8AGcWfQV8PUWfbJsikO+wizYb7FJ6CI2T+ic1ILm8mhs2yr7dLeO30ulhLKOcX5L
 zpWzLBvlq9MAT5rPAkO0cyKPNUIgXlj/SyVb06PhV+6AEjS0wvwTKvhibN4AamjHobJ3
 pgC3hlyULdqX+zn+hmFZOB1tsES55sQO96hFz9C6RNvU5+05FHw5KOG6djg30RjSN0eM
 rd8XbcYjv1cwdygU7Wr50sSsmUm+9DGObGeVdA7c+6GvzBkrFm6TEA9wANrTq2UbTQxw
 eBag==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797892062; x=1798496862;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=306WZVGaVTrDku9jCzArHTxPUOvKYUU+wO9x7hmL7vA=;
 b=FAxdZFzYCDlx9FRUayh68GcWNIky9PS4yog7MGY9DWLDe5pWVnkht0f0jyioWF/rzg
 GzHZjDJAItrUlumRcrqSQXcokRI6lkQCwmBeGJDp4xchQDbfP3ijDC9/adcQ8eoCy5K/
 tDp7kfVXPjwe5lVISxIrZukNfgF+VrPhginVT7u3m6EmCWCOa0bWKfx2AnA6Af32WdvK
 wZu1WtxcRjjVWrNajm1z6pdfFyimNnmt53QaQvF4TojNGeEL1pGIL8BHACHiBOamGtzQ
 9/8GICI2pBtSZHV9EDEmyq8AANPQ/fxPkCWGI7KqrWJ7cSEC8Zqjh+c1hpyT/AIYupdS
 7cLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797892062; x=1798496862;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=306WZVGaVTrDku9jCzArHTxPUOvKYUU+wO9x7hmL7vA=;
 b=uOUHcSJzkpCTDgRJOvkWmcQUJo49/WKQllnPKyUtc5rYbD8k1sSiXSt8oty8rJWuiu
 Gz5Mnvxri+OJNscVjzZMcQfY+XuK91LrLmZ7qSXW6ZbQAOndMeEh8S/INJRZCjVMEdgH
 5M70jS+BuSyugwf0SjMTNuA/ZOwWai8g0aSjbS0qpXk3X5t4yWqKPvWgxHLevDbVbqFJ
 mN/1MH3lYGOLLaJRF9f0vSW05Trka33/b3AJGLPKJt17y1sWJiRLkg4GDyLYm8DQs1gY
 V+zIJrxF/xcPGitjFnsIuLkLtSmej6eV+C+7kta/DyalKDwjsBoCj1TsIKPP/qRTJKqw
 m+CQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEpmhESTOOq4h4d9QgnawdyJbdLqTKJ/XC5vZ6Crt6KMWL546XYafHCGwMJfZ9hsyO0mXkYKseRPGo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+SfFBLowhy/AJmtDxqqr0K2Ot6qC0WI+7v4DqqzY6t0D9Y+Tj
 2P1oA4zngwXO//CTQIgKtMgx/e6cp8++OQzpLh6giUxO2K6Zp2N1gfbEvzbPRXYvWuZ6OC4EIgw
 IG30OuXfHg4TwXglhLd0GMshbOVfEd2o9h8DiD8Wb
X-Gm-Gg: AZFdTZcgyl2hgfJsZu/gk0OPJZvFoDXUe6zYyMjGEFkLbToeFeTlT538oxjsYm3WFYm
 zdFetigyKPzXpQleW3eMA2/xdOiIzE1YMba/Zto3hTyPB7rxwXzZfl9HAL6aQiBqViAU2SBfLXL
 oXsHzfnQGtYjAu+VVJ+9QhWUBU21VHWYirToY1haMh2ixLa8Ha244A9eEIC1mBpMLxMaMuX13gP
 GmSIwFQXTp2A4RV+kAvwdcrZzuofxt7xhakRQzpXY7Rrdc4I6N1bftPsV0XWI4R8Vhg5lsCytRm
 mr8sz5UGrbOB/8LJ6VO1rGZjsQmvH/LNMGLUSZU2IuGwdToTFh169n4zsmDg+BEeeyoiy17AUC+
 A7/DPxDuNPw50SD7qU1EX3I5KQMnDldjDyhbjKA/Rqr8xGTIfcBUp98zsCe7Hg2Ec/k6rqpH+xB
 Z36iXdK7c0p5IViqH8h1UmhroZUCp+4D+0g3M1OonZGGMBQoLdmav0qUmS
X-Received: by 2002:a05:6512:1251:b0:5c3:b41c:dbdc with SMTP id
 2adb3069b0e04-5c5a3cfd759mr6527e87.17.1797892061880; Mon, 21 Dec 2026
 14:27:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261012-feat_link_cap-v3-0-7517f4aba0f3@bootlin.com>
 <51ec15feef9a88e460ab6fefc48b5b982f4857c0@intel.com>
 <dfe3ce17-8153-4cd1-b9df-fe0d61cec9c4@bootlin.com>
 <20261116154931.GA1763340@killaraus.ideasonboard.com>
 <20261117091117.GA1851633@killaraus.ideasonboard.com>
In-Reply-To: <20261117091117.GA1851633@killaraus.ideasonboard.com>
From: Manasi Navare <navaremanasi@google.com>
Date: Mon, 21 Dec 2026 14:27:29 -0800
X-Gm-Features: Aa3M54p9T7TMoexdekayN85uG7G0Nu8VP_q6PG5xP-LeORhS8yBy4jr6QUZi2p8
Message-ID: <CAMNLLoQz_riqRsgO0pNqEzpPwpkajfbF-jpp7iC7TB3mQ7eQow@mail.gmail.com>
Subject: Re: [PATCH RFC v3 0/8] Add support for DisplayPort link training
 information report
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Jani Nikula <jani.nikula@intel.com>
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
Content-Type: multipart/alternative; boundary="000000000000b2d53906632c5d26"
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b2d53906632c5d26
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you @K=C3=B6ry Maincent <kory.maincent@bootlin.com>  for the RFC patc=
h and
thank you @Jani Nikula <jani.nikula@intel.com>  and @Laurent Pinchart
<Laurent.pinchart@ideasonboard.com>  for your feedback here.
I think the effort started here as a requirement for our userspace to get
more diagnostics after the kernel has successfully link trained after
certain fallback.
This is useful to even just pass it to our UI in a diagnostic/debug mode.

So to keep it simple, we would want the link info link rate and lane count
at which the link was trained and as Jani suggested
it would be good to have info like max available bandwidth per connector
exposed to usersapce, this will be far better useful
since the userspace can request a mode based on this rather than playing a
fallback based on atomic check rejections.

Regards
Manasi

On Tue, Nov 17, 2026 at 1:11=E2=80=AFAM Laurent Pinchart <
laurent.pinchart@ideasonboard.com> wrote:

> On Mon, Nov 16, 2026 at 05:49:31PM +0200, Laurent Pinchart wrote:
> > On Mon, Nov 16, 2026 at 04:13:52PM +0100, Kory Maincent wrote:
> > > On 11/16/26 14:10, Jani Nikula wrote:
> > > > On Mon, 12 Oct 2026, Kory Maincent <kory.maincent@bootlin.com>
> wrote:
> > > >> DisplayPort link training negotiates the physical-layer parameters
> needed
> > > >> for a reliable connection: lane count, link rate, and optionally
> Display
> > > >> Stream Compression (DSC). Currently, each driver exposes this stat=
e
> in
> > > >> its own way, often through driver-specific debugfs entries, with n=
o
> > > >> standard interface for userspace diagnostic and monitoring tools.
> > > >>
> > > >> This series introduces generic helpers, for exposing DP link
> capabilities
> > > >> and state as standard sysfs entries.
> > > >
> > > > So how did we end up with sysfs here?
> > >
> > > In the first RFC it was in DRM properties. I presented it in the
> display
> > > hackfest in Nice last years. People suggested to use sysfs instead bu=
t
> > > if the need appears later in the development move back to DRM
> > > properties. I first though DRM properties seems better as it is the
> user
> > > interface used by distros but I had no strong argument about the
> change
> > > to sysfs, so I moved on to it.
> > >
> > > >> The aim of such development is to guide users to select the most
> suitable
> > > >> DisplayPort connector for their needs. For example, if you have a
> USB-C
> > > >> hub with lesser capabilities than your computer=E2=80=99s native D=
isplayPort
> > > >> connector (such as HBR2 versus HBR3 support), the system could
> recommend
> > > >> connecting high-resolution displays directly to the computer=E2=80=
=99s port
> > > >> instead of through the hub to ensure optimal performance.
> > > >
> > > > I do wonder how all this is supposed to work in more complex real
> world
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
> > > > lot of work to compute the bandwidth requirements, taking into
> account
> > > > DP SST vs. MST vs. UHBR and DSC and bit depth and everything, and
> you'll
> > > > still miss any driver/GPU specific contraints. Or are you just
> proposing
> > > > to match the physical characteristics only?
> > >
> > > This is a requirement from Google, yes they want to compute the
> > > bandwidth for modes in the userspace side.
> > > @Manasi could describe in detail how would you implement it?
> > >
> > > > Given all the connectors and displays and their modes on a system,
> you
> > > > could estimate a) for each display, what modes could be used on eac=
h
> > > > connector, and b) for each connector, what modes could be used on a
> > > > display, if connected. From the user POV, they could be shown why
> some
> > > > display mode is not available on the current connector, and
> crucially,
> > > > on which connector it could be available.
> > > >
> > > > In general, I'm wondering if you're really after higher level
> > > > information, something like "connector max available bandwidth
> > > > with/without DSC", that would more directly map to the user needs a=
s
> I
> > > > see them than low level link details.
> > > >
> > > > Do you have the userspace somewhere? That's needed for merging UABI
> > > > anyway [1].
> > > >
> > > > [1]
> https://docs.kernel.org/gpu/drm-uapi.html#open-source-userspace-requireme=
nts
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
> > > >> The new drm_dp_source_set_caps and drm_dp_sink_set_caps helper
> expose
> > > >> source and sink training capabilities to userspace via sysfs
> attributes
> > > >> under dp_link. Finally drm_dp_set_cur_link_params helper is
> provided to
> > > >> report current link information at runtime.
> > > >>
> > > >> Three drivers are updated as reference implementations: i915 (dire=
ct
> > > >> connector path), ANX7625 and MediaTek (via the bridge connector
> framework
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
> > > > For development, please just base your work on top of drm-tip, and
> the
> > > > tree(s) will be sorted out later.
> > >
> > > Oh, ok, thanks you.
>
> --
> Regards,
>
> Laurent Pinchart
>

--000000000000b2d53906632c5d26
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thank you=C2=A0<a class=3D"gmail_plusreply" id=3D"plu=
sReplyChip-0" href=3D"mailto:kory.maincent@bootlin.com" tabindex=3D"-1">@K=
=C3=B6ry Maincent</a>=C2=A0 for the RFC patch and thank you=C2=A0<a class=
=3D"gmail_plusreply" id=3D"plusReplyChip-1" href=3D"mailto:jani.nikula@inte=
l.com" tabindex=3D"-1">@Jani Nikula</a>=C2=A0 and=C2=A0<a class=3D"gmail_pl=
usreply" id=3D"plusReplyChip-2" href=3D"mailto:Laurent.pinchart@ideasonboar=
d.com" tabindex=3D"-1">@Laurent Pinchart</a>=C2=A0 for your=C2=A0feedback h=
ere.</div><div>I think the effort started here as a requirement for our use=
rspace to get more diagnostics after the kernel has successfully link train=
ed after certain fallback.</div><div>This is useful to even just pass it to=
 our UI in a diagnostic/debug mode.</div><div><br></div><div>So to keep it =
simple, we would want the link info link rate and lane count at which=C2=A0=
the link was trained and as Jani suggested</div><div>it would be good to ha=
ve info like max available bandwidth per connector exposed to usersapce, th=
is will be far better useful</div><div>since the userspace can request a mo=
de based on this rather than playing a fallback based on atomic check rejec=
tions.</div><div><br></div><div>Regards</div><div>Manasi</div><br><div clas=
s=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_att=
r">On Tue, Nov 17, 2026 at 1:11=E2=80=AFAM Laurent Pinchart &lt;<a href=3D"=
mailto:laurent.pinchart@ideasonboard.com">laurent.pinchart@ideasonboard.com=
</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">=
On Mon, Nov 16, 2026 at 05:49:31PM +0200, Laurent Pinchart wrote:<br>
&gt; On Mon, Nov 16, 2026 at 04:13:52PM +0100, Kory Maincent wrote:<br>
&gt; &gt; On 11/16/26 14:10, Jani Nikula wrote:<br>
&gt; &gt; &gt; On Mon, 12 Oct 2026, Kory Maincent &lt;<a href=3D"mailto:kor=
y.maincent@bootlin.com" target=3D"_blank">kory.maincent@bootlin.com</a>&gt;=
 wrote:<br>
&gt; &gt; &gt;&gt; DisplayPort link training negotiates the physical-layer =
parameters needed<br>
&gt; &gt; &gt;&gt; for a reliable connection: lane count, link rate, and op=
tionally Display<br>
&gt; &gt; &gt;&gt; Stream Compression (DSC). Currently, each driver exposes=
 this state in<br>
&gt; &gt; &gt;&gt; its own way, often through driver-specific debugfs entri=
es, with no<br>
&gt; &gt; &gt;&gt; standard interface for userspace diagnostic and monitori=
ng tools.<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; This series introduces generic helpers, for exposing DP =
link capabilities<br>
&gt; &gt; &gt;&gt; and state as standard sysfs entries.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; So how did we end up with sysfs here?<br>
&gt; &gt; <br>
&gt; &gt; In the first RFC it was in DRM properties. I presented it in the =
display <br>
&gt; &gt; hackfest in Nice last years. People suggested to use sysfs instea=
d but <br>
&gt; &gt; if the need appears later in the development move back to DRM <br=
>
&gt; &gt; properties. I first though DRM properties seems better as it is t=
he user <br>
&gt; &gt; interface used by distros but I had no strong argument about the =
change <br>
&gt; &gt; to sysfs, so I moved on to it.<br>
&gt; &gt; <br>
&gt; &gt; &gt;&gt; The aim of such development is to guide users to select =
the most suitable<br>
&gt; &gt; &gt;&gt; DisplayPort connector for their needs. For example, if y=
ou have a USB-C<br>
&gt; &gt; &gt;&gt; hub with lesser capabilities than your computer=E2=80=99=
s native DisplayPort<br>
&gt; &gt; &gt;&gt; connector (such as HBR2 versus HBR3 support), the system=
 could recommend<br>
&gt; &gt; &gt;&gt; connecting high-resolution displays directly to the comp=
uter=E2=80=99s port<br>
&gt; &gt; &gt;&gt; instead of through the hub to ensure optimal performance=
.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; I do wonder how all this is supposed to work in more complex=
 real world<br>
&gt; &gt; &gt; scenarios, though.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; I believe the user primarily cares about *modes*. Which disp=
lay modes<br>
&gt; &gt; &gt; can be used with each display/connector pair.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; With the low level link information, are you proposing to co=
mpute the<br>
&gt; &gt; &gt; required bandwidth for modes in userspace? I think it&#39;s =
going to be a<br>
&gt; &gt; &gt; lot of work to compute the bandwidth requirements, taking in=
to account<br>
&gt; &gt; &gt; DP SST vs. MST vs. UHBR and DSC and bit depth and everything=
, and you&#39;ll<br>
&gt; &gt; &gt; still miss any driver/GPU specific contraints. Or are you ju=
st proposing<br>
&gt; &gt; &gt; to match the physical characteristics only?<br>
&gt; &gt; <br>
&gt; &gt; This is a requirement from Google, yes they want to compute the <=
br>
&gt; &gt; bandwidth for modes in the userspace side.<br>
&gt; &gt; @Manasi could describe in detail how would you implement it?<br>
&gt; &gt; <br>
&gt; &gt; &gt; Given all the connectors and displays and their modes on a s=
ystem, you<br>
&gt; &gt; &gt; could estimate a) for each display, what modes could be used=
 on each<br>
&gt; &gt; &gt; connector, and b) for each connector, what modes could be us=
ed on a<br>
&gt; &gt; &gt; display, if connected. From the user POV, they could be show=
n why some<br>
&gt; &gt; &gt; display mode is not available on the current connector, and =
crucially,<br>
&gt; &gt; &gt; on which connector it could be available.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; In general, I&#39;m wondering if you&#39;re really after hig=
her level<br>
&gt; &gt; &gt; information, something like &quot;connector max available ba=
ndwidth<br>
&gt; &gt; &gt; with/without DSC&quot;, that would more directly map to the =
user needs as I<br>
&gt; &gt; &gt; see them than low level link details.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Do you have the userspace somewhere? That&#39;s needed for m=
erging UABI<br>
&gt; &gt; &gt; anyway [1].<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; [1] <a href=3D"https://docs.kernel.org/gpu/drm-uapi.html#ope=
n-source-userspace-requirements" rel=3D"noreferrer" target=3D"_blank">https=
://docs.kernel.org/gpu/drm-uapi.html#open-source-userspace-requirements</a>=
<br>
&gt; &gt; <br>
&gt; &gt; I wanted to add it to IGT GPU tools, but I was hopping for commun=
ity <br>
&gt; &gt; review on this RFC before the IGT development.<br>
&gt; <br>
&gt; Note the following requirement:<br>
&gt; <br>
&gt;=C2=A0 =C2=A0The open-source userspace must not be a toy/test applicati=
on, but the<br>
&gt;=C2=A0 =C2=A0real thing. Specifically it needs to handle all the usual =
error and<br>
&gt;=C2=A0 =C2=A0corner cases. These are often the places where new uAPI fa=
lls apart<br>
&gt;=C2=A0 =C2=A0and hence essential to assess the fitness of a proposed in=
terface.<br>
&gt; <br>
&gt; I think think IGT qualifies. An implementation in a desktop environmen=
t<br>
<br>
I meant I *don&#39;t* think IGT qualifies.<br>
<br>
&gt; would likely be needed.<br>
&gt; <br>
&gt; &gt; &gt;&gt; The new drm_dp_source_set_caps and drm_dp_sink_set_caps =
helper expose<br>
&gt; &gt; &gt;&gt; source and sink training capabilities to userspace via s=
ysfs attributes<br>
&gt; &gt; &gt;&gt; under dp_link. Finally drm_dp_set_cur_link_params helper=
 is provided to<br>
&gt; &gt; &gt;&gt; report current link information at runtime.<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; Three drivers are updated as reference implementations: =
i915 (direct<br>
&gt; &gt; &gt;&gt; connector path), ANX7625 and MediaTek (via the bridge co=
nnector framework<br>
&gt; &gt; &gt;&gt; using a new DRM_BRIDGE_OP_DP flag).<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; Here is a sysfs example:<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; cur_link_info_dsc=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sink_link_caps_nlanes<br>
&gt; &gt; &gt;&gt; cur_link_info_link_rate=C2=A0 =C2=A0 =C2=A0 source_link_=
caps_dsc<br>
&gt; &gt; &gt;&gt; cur_link_info_nlanes=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0so=
urce_link_caps_link_rates<br>
&gt; &gt; &gt;&gt; sink_link_caps_dsc=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0source_link_caps_nlanes<br>
&gt; &gt; &gt;&gt; sink_link_caps_link_rates<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; 1620000 2160000 2700000 3240000 4320000 5400000<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; 1620000 2700000 5400000 10000000 20000000<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; 5400000<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; This series is rebased on top of drm-misc and may confli=
ct with the<br>
&gt; &gt; &gt;&gt; current state of the drm i915 tree. Which tree should pi=
ck this up,<br>
&gt; &gt; &gt;&gt; given that it mixes core development with driver changes=
?<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; For development, please just base your work on top of drm-ti=
p, and the<br>
&gt; &gt; &gt; tree(s) will be sorted out later.<br>
&gt; &gt; <br>
&gt; &gt; Oh, ok, thanks you.<br>
<br>
-- <br>
Regards,<br>
<br>
Laurent Pinchart<br>
</blockquote></div></div>

--000000000000b2d53906632c5d26--
