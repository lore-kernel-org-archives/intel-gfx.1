Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02414606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLlWgXJB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DBDC10FA3C;
	Tue,  8 Dec 2026 12:26:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B6E010FA3C
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:26:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0AE2C406FA;
 Tue,  8 Dec 2026 12:26:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D042D1F00936;
 Tue,  8 Dec 2026 12:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796732767;
 bh=tjH3sTecnv9sNdDOc/bUfVPir38Gla6W4QbjuC2CGkY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MLlWgXJBV44rMGeeURQM81ucqHZsCNxQ6FCRg1xiK/p3+HtwY4AQ+QPN38eYXmXUx
 AvrbE3vinXd/Rk92X7x6lCixOHBp8dbJThYSmq58hc44wji4eqNaJ//D3OsMH4FOWH
 N10xSkUYKEW9GX14k6EhHTPQzNnOCrb9qacCLLtnZ0nEHLv0Bk+zIExrSLpjuvLsQe
 MqbmyoDagF1QO4ze1pwNrMVmUt/52WkSHze98Bz3nFig1lnXmlv6RN5kgWNYbVdd+7
 ADGRAE9aJNwsiVcmc1iOHqbQn9gx8IWo2cOu3BlGtuM8HDGF6BTRDTP5tcOut8BYHZ
 i17k77EfA/Kyw==
Message-ID: <sashiko-outbox-256457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 21/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in vlv_suspend.c
To: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <21602d3b9e6cd24a7f269a17275ab942199b9810.1796722009.git.sebastian.brzezinka@intel.com>
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
 <21602d3b9e6cd24a7f269a17275ab942199b9810.1796722009.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:26:07 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: overly frequent 30us polling in
  vlv_wait_for_pw_status()
--

commit 2e0f22370c6a1141e9bd34cc535b7685eba8dadc
Author: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

drm/i915: Convert wait_for() to poll_timeout_us() in vlv_suspend.c

This commit replaces wait_for() in vlv_wait_for_pw_status() with
poll_timeout_us(), polling every 30 us with a 3 ms timeout.

> diff --git a/drivers/gpu/drm/i915/vlv_suspend.c b/drivers/gpu/drm/i915/vl=
v_suspend.c
> index 3612b03cabd14..0f7a805b5f718 100644
> --- a/drivers/gpu/drm/i915/vlv_suspend.c
> +++ b/drivers/gpu/drm/i915/vlv_suspend.c

[ ... ]

> @@ -293,9 +293,8 @@ static int vlv_wait_for_pw_status(struct drm_i915_pri=
vate *i915,
>  	 * Transitioning between RC6 states should be at most 2ms (see
>  	 * valleyview_enable_rps) so use a 3ms timeout.
>  	 */
> -	ret =3D wait_for(((reg_value =3D
> -			 intel_uncore_read_notrace(&i915->uncore, reg)) & mask)
> -		       =3D=3D val, 3);
> +	ret =3D poll_timeout_us(reg_value =3D intel_uncore_read_notrace(&i915->=
uncore, reg),
> +			      (reg_value & mask) =3D=3D val, 30, 3 * 1000, false);
> =20
>  	/* just trace the final value */
>  	trace_i915_reg_rw(false, reg, reg_value, sizeof(reg_value), true);

[Severity: Medium]
Is a fixed 30 us polling interval too frequent for VLV_GTLC_PW_STATUS?

Previously, wait_for(..., 3) backed off exponentially from 10..20 us up to
1280..2560 us, limiting reads to roughly 7-9 over 3 ms.  With sleep_us =3D =
30,
poll_timeout_us() calls usleep_range(8, 30) on every iteration, causing
100-375 register reads and uncore->lock cycles over a 3 ms wait.

vlv_wait_for_pw_status() was introduced in commit 3dd14c04d77d ("drm/i915:
Avoid busy-spinning on VLV_GLTC_PW_STATUS mmio") because Valleyview and
Cherryview hardware dislikes frequent polling of VLV_GTLC_PW_STATUS and hit
hard lockups during suspend/resume.

Would a coarser interval such as 500 us, matching chv_set_memory_dvfs() in
drivers/gpu/drm/i915/display/i9xx_wm.c, be safer here?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796722009.gi=
t.sebastian.brzezinka@intel.com?part=3D21
