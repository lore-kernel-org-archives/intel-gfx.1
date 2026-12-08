Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B720606A338
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN7afra4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FD6210E1C0;
	Tue,  8 Dec 2026 12:22:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 261CF10E1C0
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:22:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 454B461DEA;
 Tue,  8 Dec 2026 12:22:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03481F00A1E;
 Tue,  8 Dec 2026 12:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796732521;
 bh=68mQqkx/FZOysgI/bNakXKea6h/ZSCGFAHFAg5H5odg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PN7afra4YPtMw3n4h44dsYqG1xiwYpGhMgr0cV9GtD69Vwwk0J7jVNkqiptnhqxE4
 w/NSYnsPNa302eHCZln1ScAZwD2/Jg0Igs7rrBR1YE5mrT1tF4Oj0EzS0hZtZhMJ9L
 wRNBYQSyB+HgUEb/1iEFAA8Et/k5VczPbhi7GOtDcHhe0Gok5qCwKZLwe7czgTCbHT
 6TNYUCdjTx2UYjnvImuUi3VpjkhEsBbZeoeJN62FRbsxYVQci4qEQjuMiHDlkPETTu
 uvNM0i06bX2d6pfg78n959GiIqOZP1cHyUqOi6siLwTA+Osh4u17QPO8s7C+zh1+sU
 7s97J8vef7QIw==
Message-ID: <sashiko-outbox-256449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 01/25] drm/i915: Convert wait_for() wrappers to
 poll_timeout_us()
To: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <16f250cefe45af311503104d80d7a17921359cf3.1796722009.git.sebastian.brzezinka@intel.com>
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
 <16f250cefe45af311503104d80d7a17921359cf3.1796722009.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:22:00 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915: 32-bit overflow in slow_timeout_ms passed to
  poll_timeout_us()
- [Medium] drm/i915: unclocked 1us atomic poll in
  __intel_wait_for_register_fw()
--

commit c72f4c17577b3cfbf7c4039cd3a8579c952a2b3a
Author: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

drm/i915: Convert wait_for() wrappers to poll_timeout_us()

This commit converts __intel_wait_for_register_fw() and
__intel_wait_for_register() from the i915 wait_for() helpers to
poll_timeout_us_atomic() and poll_timeout_us().

> diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/i=
ntel_uncore.c
> index cefcec468963a..29cde88973029 100644
> --- a/drivers/gpu/drm/i915/intel_uncore.c
> +++ b/drivers/gpu/drm/i915/intel_uncore.c

[ ... ]

> @@ -2593,15 +2595,18 @@ int __intel_wait_for_register_fw(struct intel_unc=
ore *uncore,
> =20
>  	ret =3D -ETIMEDOUT;
>  	if (fast_timeout_us && fast_timeout_us <=3D 20000)
> -		ret =3D _wait_for_atomic(done, fast_timeout_us, 0);
> +		ret =3D poll_timeout_us_atomic(read_reg, done, 1, fast_timeout_us, fal=
se);

[Severity: Medium]
Can poll_timeout_us_atomic() with a 1 us delay cause an NMI watchdog hard
lockup when MMIO reads stall during GPU reset?

poll_timeout_us_atomic() only decrements its budget by 1001 ns per
iteration without reading a clock, so MMIO read time is uncounted.  On
healthy discrete PCIe GPUs, 1-2 us reads stretch timed-out waits by 2x-3x.

In gen8_reset_engines(), spin_lock_irqsave(&gt->uncore->lock, flags) is
held across 2000 us atomic waits in gen6_hw_domain_reset().  On a wedged
PCIe GPU where reads hit PCIe Completion Timeout (10-50 ms each), this
runs ~2000 stalled reads with IRQs disabled instead of exiting after two.

Using a clock-bounded atomic loop, as in intel_de_wait_for_register(),
would bound wall-clock time under spin_lock_irqsave().

>  	if (ret && slow_timeout_ms)
> -		ret =3D wait_for(done, slow_timeout_ms);
> +		ret =3D poll_timeout_us(read_reg, done,
> +				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
> +				      slow_timeout_ms * 1000, false);

[Severity: Medium]
Can slow_timeout_ms * 1000 and slow_timeout_ms * 10 overflow 32-bit
unsigned int here and in __intel_wait_for_register()?

poll_timeout_us() treats timeout_us =3D=3D 0 as never timing out and
sleep_us =3D=3D 0 as busy-looping without sleeping.  For a multiple of
0x20000000 ms, slow_timeout_ms * 1000 wraps to 0 (infinite wait); for
0x80000000 ms, slow_timeout_ms * 10 also wraps to 0 (infinite busy-loop).

Root can set such values via engine stop_timeout_ms sysfs
(intel_clamp_stop_timeout_ms() allows up to MAX_SCHEDULE_TIMEOUT), which
reaches __intel_wait_for_register_fw() from intel_gt_reset() ->
__intel_engine_stop_cs() with gt->reset.mutex held, wedging GPU reset.

Using (u64)slow_timeout_ms * USEC_PER_MSEC for the timeout and
min(slow_timeout_ms, 100U) * 10 for the sleep interval avoids both
overflows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796722009.gi=
t.sebastian.brzezinka@intel.com?part=3D1
