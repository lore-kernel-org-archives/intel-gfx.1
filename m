Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1E4606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4ZsC2Xm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF1F810E5F4;
	Tue,  8 Dec 2026 12:20:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46B0010E5F4
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:19:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1875B40635;
 Tue,  8 Dec 2026 12:19:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0A31F0092B;
 Tue,  8 Dec 2026 12:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796732395;
 bh=sXs9i3tE0REMl9iqlg0hadiHwZCm+mz6nImSQzSh0YU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=F4ZsC2XmmnLQ5GUekLiEvraENrURmxUZ7vsTqySJDfzjJoQcYTgLNdzqogzl29U6B
 XRaiffjCTTJWerKH6LQJHlx1uaJcOJQ7T8hLH9hrGwgTRO6PKQhLLjdt1dv5eIPuRF
 BANQEOgErYEK11hFluUirnMC0k4AabjdmtDYZGKpNOSGl9SXstTzrxg68AaD8irPf5
 i/Aq6ANbRbXJ5bWFS8tfBkmT+KDtnNtVOtSRmPCy/Z3uiSUBKCO91l/MRFYI6A/Lqb
 WBIe+20H+tEKmpE6BZSW8HQBfmHc28klaZ9MdEu3GWJGjLmGKUog8ViPS97YdkI+8K
 fAxQeWoon+48g==
Message-ID: <sashiko-outbox-256445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 02/25] drm/i915: Convert remaining intel_uncore.c
 wait_for() users to poll_timeout_us()
To: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <1e444279e8cbcc6637d81f58230aef83e497306c.1796722009.git.sebastian.brzezinka@intel.com>
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
 <1e444279e8cbcc6637d81f58230aef83e497306c.1796722009.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:19:54 +0000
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
- [Medium] drm/i915: clockless poll_timeout_us_atomic() inflates
  __wait_for_ack() stall
--

commit c9e99ed19e7b20bc1f7b4015c1b4044e7dffc766
Author: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

drm/i915: Convert remaining intel_uncore.c wait_for() users to poll_timeout=
_us()

This commit converts the remaining wait_for() and wait_for_atomic*()
calls in intel_uncore.c and its selftest to poll_timeout_us*().

> diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/i=
ntel_uncore.c
> index 29cde88973029..73d7307e3c9a2 100644
> --- a/drivers/gpu/drm/i915/intel_uncore.c
> +++ b/drivers/gpu/drm/i915/intel_uncore.c

[ ... ]

> @@ -132,8 +131,11 @@ __wait_for_ack(const struct intel_uncore_forcewake_d=
omain *d,
>  	       const u32 ack,
>  	       const u32 value)
>  {
> -	return wait_for_atomic((fw_ack(d) & ack) =3D=3D value,
> -			       FORCEWAKE_ACK_TIMEOUT_MS);
> +	u32 reg_value;
> +
> +	return poll_timeout_us_atomic(reg_value =3D fw_ack(d),
> +				      (reg_value & ack) =3D=3D value,
> +				      1, FORCEWAKE_ACK_TIMEOUT_MS * 1000, false);
>  }

[Severity: Medium]
Can replacing wait_for_atomic() with poll_timeout_us_atomic() here stretch
IRQ-disabled uncore->lock stalls past the hardlockup watchdog threshold?

Because poll_timeout_us_atomic() reads no clock and only charges its 1 us
delay per iteration, a 50 ms timeout executes roughly 50,000 readl() calls
with MMIO read latency uncounted.  On discrete PCIe GPUs or stalled PCIe
completions, each timeout can easily take multiples of 50 ms.

On Gen9+ platforms, fw_domains_get_with_fallback() chains up to 10 passes
of wait_ack_clear() and wait_ack_set() per domain without bailing out on
0xFFFFFFFF.  On a wedged or surprise-removed GPU across FORCEWAKE_ALL,
those inflated waits under uncore->lock can trigger NMI hardlockups.

The same unclocked 1 us polling under uncore->lock applies to
__gen6_gt_wait_for_fifo() and __gen6_gt_wait_for_thread_c0().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796722009.gi=
t.sebastian.brzezinka@intel.com?part=3D2
