Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E6E606A333
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 03:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kj4+Bw9q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 365BB10E008;
	Thu,  3 Dec 2026 03:58:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B653910E008
 for <intel-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 03:58:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4F2E343AE4;
 Thu,  3 Dec 2026 03:58:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F06F1F000C1;
 Thu,  3 Dec 2026 03:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796270332;
 bh=pWtrOwcr9WCvXfNH9EuWLCK7Vg0RnFjbynjtav99wL8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kj4+Bw9qxdlBoWsRzeq4DQXaQqnMFkCVlv8lvECDjEz3Lz7Ht4jecai+qUfWlG5kO
 ZdjJO74399mz3hesHdyepqsDkXyqdN4uNJSAx32JeI1q7HieHAzHzczqMBfoFXGHr+
 i8tjX3i67HBB4cctHfxY7b94jfUqYDHpifWxPdeCcwrOXiDaL2s6VJ1Vfs401VgXUI
 KJkJ69tWP5oa+iiVivOsmaz9BigwLJgbv1+QNjbjG3gzGM6HnWWijx/ZL09XXoVZpq
 fPyVl9kYe0iDF1U4PZPml6PEzsW4YLEETnz+3IvVjIuTe1GP0uD/2h0ty8C2BKJRPt
 v/8ZHyn2wlGSw==
Message-ID: <sashiko-outbox-247130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time
To: "Lee Shawn C" <shawn.c.lee@intel.com>, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261203034645.582597-1-shawn.c.lee@intel.com>
References: <20261203034645.582597-1-shawn.c.lee@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:58:51 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/alpm: missing Fixes trailer for
  _lnl_compute_aux_less_wake_time() fix
--

commit cc84d9f7382b309ab17f5f11afd031b20a986feb
Author: Lee Shawn C <shawn.c.lee@intel.com>

> drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time
>
> eDP 1.5 Figure 5-8 shows the CDS period as 2 x t2.
> Use it in the wake time calculation instead of 1 x t2.
>
> Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> Cc: Jouni H=C3=B6gander <jouni.hogander@intel.com>
> Signed-off-by: Lee Shawn C <shawn.c.lee@intel.com>

[Severity: Low]
This fixes the AUX-less wake time calculation in
_lnl_compute_aux_less_wake_time().  Should this include:

  Fixes: da6a9836ac09 ("drm/i915/psr: Calculate aux less wake time")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203034645.5825=
97-1-shawn.c.lee@intel.com?part=3D1
