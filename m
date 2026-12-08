Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74313606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrHxDDsF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0886810E6A7;
	Tue,  8 Dec 2026 12:25:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8026910FA39
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:25:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BE5A1600DB;
 Tue,  8 Dec 2026 12:25:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D8D1F0092B;
 Tue,  8 Dec 2026 12:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796732716;
 bh=NNDiZJYp+0bM2I0yI8cKPU4HsALKDu3FdGmNT+peCR0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GrHxDDsFXGSwG59XEu4KeHtvxNJCEMwG3UKHGy89aE77IJOwkHalV2c5t16h+KuCf
 p5oPbS8e+/BNQRZqLm8pAJnU0q5QEnKOtXD1dCmfzfC8O+uAr9Z5dpoDX3a4XmqwqT
 dUyESDRGPtuiGwIKisxhNu2CPsvWUVgVYYgB5ZQ5pw8Uy0y6MrEd2obnyWyGWRikbS
 NLq+hcLx0+opAl0LU1yuiUI+vG0Gwg4+fvg8mhEs09FROnB/AQX8BAtm9YxtLyE1E4
 sZ1NHlXxy3Wbr3B645DOzdlMb50YDdQJ0+/h90wLLq2G3Lt+8WMaNW5iP30j2TsXal
 CJLvSEzwjpVkw==
Message-ID: <sashiko-outbox-256455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 22/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in i915_request.c selftests
To: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <965128a1993f1a1ad12fb405cf3be35ec0b23a74.1796722009.git.sebastian.brzezinka@intel.com>
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
 <965128a1993f1a1ad12fb405cf3be35ec0b23a74.1796722009.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:25:15 +0000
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915: inaccurate 1% poll interval claim in commit message
  for 500 ms waits
--

commit 1f953be9ad2625be887652fa74df4912171c6dcd
Author: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

drm/i915: Convert wait_for() to poll_timeout_us() in i915_request.c selftes=
ts

This commit replaces the seven wait_for() calls in the i915_request.c
selftests with poll_timeout_us() using fixed polling intervals, and adds
the linux/iopoll.h include to i915_request.c.

> to poll_timeout_us(). poll_timeout_us() only takes a fixed interval,
> so poll every 1% of the timeout (500us for 50 ms, 1000us for 500 ms)

[Severity: Low]
Is the 1% description accurate for the 500 ms waits?

In measure_busy_dispatch() and measure_preemption(), the 500 ms waits
pass a 1000 us poll interval, which is 0.2% of 500 ms rather than 1%
(5000 us).  If the interval is intentionally capped at 1000 us, the
commit message could mention that cap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796722009.gi=
t.sebastian.brzezinka@intel.com?part=3D22
