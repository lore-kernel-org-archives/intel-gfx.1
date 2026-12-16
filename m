Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5214B606A334
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 13:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=ZuSSiED9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA699112893;
	Wed, 16 Dec 2026 13:11:41 +0000 (UTC)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com
 [209.85.208.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC12D10E732
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 10:55:13 +0000 (UTC)
Received: by mail-ed1-f47.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so2757372a12.2
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 02:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418512; cv=none;
 d=google.com; s=arc-20260327;
 b=IxfOHIh/rxrh1U4vyhNQu1h1+F66KKuGE6gNNe89gXAyTuZQGNwLkUmT6KvIbKuD9c
 dQ0zsS9Gb5fM2mdD4i+9xTidtmSNTyFGUBj55jVcfMFSGyYKW78Sjeh6xgZ45ELwZ/nQ
 wgcIlkUqsAVEwXrlwDfiPVbMZ9reGMvYZUtcr/Bz5kDwz2clv197UVoIASM8JIPfCDg4
 pdqgd5YXE4gSulGvkPsbr2jYeSkHgSAoLEH7foI40/+iWsmiZiAs5LVqJmuSUYDP237q
 LiewVZ+xgu2bqVpZqXnrekOwrg93PUUEzJ0qvA+t2MiATYsSSYgmuujzgiSKMGBIk92s
 x5Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=0bPyuQPCzJBxCR1N5eb+O1DD2CSr4sSv57kpcTI8AoI=;
 fh=HQK1q+jMonHS26fZeeNriaTcz5xEod0k0Nl6rhvdHe8=;
 b=hwxql6bNt2tHHnc+i/YyAqGcWYmcm8n/SA/0Uq4cmfIanIjRvfDPphePFFOaw/60aU
 kwsgbMyFnIorQb4+78EVx9gL3IWN1CH+1UkJbAYy75f4Qw6h+NP4rFf7ohqLpVrpG5he
 UsTHWmzLC9ov86DOL0uqYNCzvzoxhQKHmKilWqlo6nleulk5Rdp3AiiitfgATFhBJK5x
 OIfXVtGmOevoPnXiyTm421nD0SKM9qXQ95aGO2LZEfDTY/3nSL674fvFclzceu+tY31o
 +fSeN+tb1VEyw+2dqzYOv4ipTOMiH9P06c80kZuUBKnmB7cDoI2dduQCF636EA1UsLXc
 /9dw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797418512; x=1798023312; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0bPyuQPCzJBxCR1N5eb+O1DD2CSr4sSv57kpcTI8AoI=;
 b=ZuSSiED9OgjoiY8mcJMKmhV43ypyNc9WlpzULlohDRqoMYMXOgH2hTIrMgj51J/UEx
 Ks4Lr3fghR8ypmqK+P0pnfeR6nUYKBVNQtcdzOvAR/ySVkC94AmEIuYLSgCdwE939fSE
 q6RpI7j7c9liJ1GKLKG0O2C0+MCgxctCHtjk2l/DJkAhg5hQD2ocueZ8z6e6g8Xjyq4b
 AVtafG+4b7+MnxwpGolohLCkqneFYtCl1p1gN/c9+9zLGJebne4tSCe31VSPUvRbyqhn
 C6+qJwfq9DloM447Yl1MxqMA88c8t/SaXhvNLqhn7h2/vMI1eq9Mf6cw2QiGt+vVgnuq
 JxZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797418512; x=1798023312;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0bPyuQPCzJBxCR1N5eb+O1DD2CSr4sSv57kpcTI8AoI=;
 b=FjxlRoSBbLIv46AuzObqqoBQSIZ+MuYfCZmrcH/wMqyegrkw3MBdB+B4vsFpn7JY8j
 4H/1nl7X3ZgxI58FVDj4dW5yZB5ztjNoPpn5/ZmtD3NCqdpr1aWwRVTBnVeQVVH6NLNP
 EgrGKqnP70tooMnIzzxTwCxziBWkdQadNQqbAgYHs1YlKpcHCwr94zUXdJ/FupyEUknq
 srqg+U9dPwP3Gag54J7A9hOiku2qPFcn/PT8+DWUGsjqu/nxeJEXQL2QPpNFoPytpdJP
 G4A9r4V+iye3TnoHtec6CqdWZWsCTNGLQSY/BKxQbcJPMjsCTBrPgv4WvsAMMWFFsXWv
 /FiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHYqyDmEMp8y+txfJRDyBp80KzF+sSDpWBqv1YU89EKyBqsM2H3khEsT3NgHVgtlFwAz65osi1ILgs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGIrlTp54nezPUzhMLt7cuFajB3g9bh+3qIy244qusWzhsDVapF
 gDLxbgBsNfUMhm3/FB04CcKatHJ6I9U5AdiYhGsO2C7fOxGTSsoGJ3NLYLgdFqgjmCGV/I2B9kW
 lX5cm1xIGGjoPE+Pk+khMV2FPYejBMq0Pc5Hgf0Jn
X-Gm-Gg: AZFdTZdga7ivB4o2gszUQX/UCzstPdVPWtultRohe1VBfawMO4FEx/wulG/ndypPMs/
 BvQFc3E0ABo5x6WuQiSgnHjNCWSka8qHmfLbFuSDFKxLyUhDspKHykzTRVmDJl1PXjaxpvgRIKx
 NG296JNAy2q2iJOXTRVuDjfEbNKDA7huFJ5gjRBmTcIDhGlU75lNzE0zW9paIyt/o6U/49n48NX
 FGohGZEq+GKYWwEA9CNSN1UjlTl6WQ3Q7aPWqOT6CtQesXNJKsNmDujWuCOEkcVycgE7L1KpXLm
 HPBrMLJlj71ymmpdCMhPS6Xl8j6lOC5ZcdI2tlKWlewhJAAn5AQyWXs8CuMao+xWTBd4PuYY9Ya
 3ISpcSsCGH4f3YtRis71FXy2Zbtpwxx06Ppsr8DwzSRp37paWJ1nrQ5R9jxb/+0R57iaP1sSpbY
 XlcbeWBCW4sWi3x0+738lEMJ8y5NwtKxBxkzBIyg9nzPLkX0LB7oQbS0dbNRwhm4SW1aBGcw4RJ
 nOmOZhgqgzlGc3dMWMWRpSObw==
X-Received: by 2002:a05:6402:4593:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6c931ea96demr1675245a12.15.1797418511900; Wed, 16 Dec 2026
 02:55:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat> <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org>
 <ayJXwuBhgGSQHWFi@houat>
In-Reply-To: <ayJXwuBhgGSQHWFi@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 11:54:52 +0100
X-Gm-Features: Aa3M54pZXUfigTKSwu4hBDxVt7UIT82MTlUGWW7F9NUjhhUdCSNxFYqFkiV4Fck
Message-ID: <CAMN5SjZaOADhdiqU7CiB1vCEODOdywW72_Taw9RLNGH=ydgw2g@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: mripard@kernel.org, michel.daenzer@mailbox.org, 
 ville.syrjala@linux.intel.com
Cc: nicolas.frattaroli@collabora.com, harry.wentland@amd.com, 
 maarten.lankhorst@linux.intel.com, tzimmermann@suse.de, airlied@gmail.com, 
 simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000ea36a00662be1b7a"
X-Mailman-Approved-At: Wed, 16 Dec 2026 13:11:41 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ea36a00662be1b7a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:23:54AM +0100, Maxime Ripard wrote:
> Generally speaking, it would make sense to me, but the actual output_bpc
> being picked by a driver is not tracked anywhere generic so we can't
> check it at the framework level. We need to call into the drivers to
> tell.

Thanks all. Then I'll follow Ville's suggestion for v2: the helper
stops looking at max_requested_bpc, and each driver that exposes
"max bpc" checks it in its connector .atomic_check(). It has to be the
connector check, so that the encoder and bridge checks that run later
in drm_atomic_helper_check_modeset() still see the flag. The drivers
that attach the property:

- i915/xe: add it to intel_digital_connector_atomic_check(), next to
"Broadcast RGB" and the others. That covers DP, HDMI and DP MST.
pipe_bpp and the DSC config are in the fastset compare, so it only
does a modeset if the result really changes.
- amdgpu: set mode_changed in amdgpu_dm_connector_atomic_check() and
in dm_dp_mst_atomic_check() for the MST connectors. I was wrong
about amdgpu in v1 (Sashiko caught it): dm_update_crtc_state()
removes the stream in the disable pass, so mode_changed still
gives a full modeset there, as today.
- dw-hdmi: set mode_changed in dw_hdmi_connector_atomic_check(); it
reads max_requested_bpc when it picks the bus format.
- vc4 and drm_bridge_connector with an HDMI bridge: no change, they
call drm_atomic_helper_connector_hdmi_check(), which sets
mode_changed if the output bpc changes. sun4i and meson only allow
8, so the value can't change.

link_status stays in the helper, as Ville said. "color format" has the
same pattern, but I'd leave it out of this series.

One thing I'm not sure about. Sashiko pointed out that on i915 DP MST,
mst_connector_atomic_topology_check() pulls in the other streams'
CRTCs as soon as a modeset may be needed. If the fastset check then
clears mode_changed on all of them, a commit without
DRM_MODE_ATOMIC_ALLOW_MODESET hits the "adding CRTC not allowed
without modesets" WARN in drm_atomic_check_only(). As far as I can
tell, "Broadcast RGB" on an MST connector can already do that today,
so v2 would add "max bpc" to an existing case rather than create a new
one. Ville, is that acceptable, or should the MST code only pull in
the other streams when the link bandwidth really changes?

Nicolas, your "min bpc" series adds min_requested_bpc to the same
place in drm_atomic_helper_check_modeset(). If this goes in, "min bpc"
would be checked by the drivers too. Which series should go first?

Ville, do you want the connectors_changed -> routing_changed rename
as part of this, or as a separate series later? I'd rather keep this
one small.

Andr=C3=A9

--000000000000ea36a00662be1b7a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div><div dir=3D"auto">On Wed, Dec 16, 20=
26 at 10:23:54AM +0100, Maxime Ripard wrote:<br>&gt; Generally speaking, it=
 would make sense to me, but the actual output_bpc<br>&gt; being picked by =
a driver is not tracked anywhere generic so we can&#39;t<br>&gt; check it a=
t the framework level. We need to call into the drivers to<br>&gt; tell.<br=
><br>Thanks all. Then I&#39;ll follow Ville&#39;s suggestion for v2: the he=
lper<br>stops looking at max_requested_bpc, and each driver that exposes<br=
>&quot;max bpc&quot; checks it in its connector .atomic_check(). It has to =
be the<br>connector check, so that the encoder and bridge checks that run l=
ater<br>in drm_atomic_helper_check_modeset() still see the flag. The driver=
s<br>that attach the property:<br><br>  - i915/xe: add it to intel_digital_=
connector_atomic_check(), next to<br>    &quot;Broadcast RGB&quot; and the =
others. That covers DP, HDMI and DP MST.<br>    pipe_bpp and the DSC config=
 are in the fastset compare, so it only<br>    does a modeset if the result=
 really changes.<br>  - amdgpu: set mode_changed in amdgpu_dm_connector_ato=
mic_check() and<br>    in dm_dp_mst_atomic_check() for the MST connectors. =
I was wrong<br>    about amdgpu in v1 (Sashiko caught it): dm_update_crtc_s=
tate()<br>    removes the stream in the disable pass, so mode_changed still=
<br>    gives a full modeset there, as today.<br>  - dw-hdmi: set mode_chan=
ged in dw_hdmi_connector_atomic_check(); it<br>    reads max_requested_bpc =
when it picks the bus format.<br>  - vc4 and drm_bridge_connector with an H=
DMI bridge: no change, they<br>    call drm_atomic_helper_connector_hdmi_ch=
eck(), which sets<br>    mode_changed if the output bpc changes. sun4i and =
meson only allow<br>    8, so the value can&#39;t change.<br><br>link_statu=
s stays in the helper, as Ville said. &quot;color format&quot; has the<br>s=
ame pattern, but I&#39;d leave it out of this series.<br><br>One thing I&#3=
9;m not sure about. Sashiko pointed out that on i915 DP MST,<br>mst_connect=
or_atomic_topology_check() pulls in the other streams&#39;<br>CRTCs as soon=
 as a modeset may be needed. If the fastset check then<br>clears mode_chang=
ed on all of them, a commit without<br>DRM_MODE_ATOMIC_ALLOW_MODESET hits t=
he &quot;adding CRTC not allowed<br>without modesets&quot; WARN in drm_atom=
ic_check_only(). As far as I can<br>tell, &quot;Broadcast RGB&quot; on an M=
ST connector can already do that today,<br>so v2 would add &quot;max bpc&qu=
ot; to an existing case rather than create a new<br>one. Ville, is that acc=
eptable, or should the MST code only pull in<br>the other streams when the =
link bandwidth really changes?<br><br>Nicolas, your &quot;min bpc&quot; ser=
ies adds min_requested_bpc to the same<br>place in drm_atomic_helper_check_=
modeset(). If this goes in, &quot;min bpc&quot;<br>would be checked by the =
drivers too. Which series should go first?<br><br>Ville, do you want the co=
nnectors_changed -&gt; routing_changed rename<br>as part of this, or as a s=
eparate series later? I&#39;d rather keep this<br>one small.<br><br>Andr=C3=
=A9</div></div></div>
</div>

--000000000000ea36a00662be1b7a--
