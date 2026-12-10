Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC11606A327
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TDgA1X20
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E60C10EDD1;
	Thu, 10 Dec 2026 20:49:40 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E10810EDD1
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:33 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92135a58c91so5269416d6.1
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935772; x=1797540572;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V0EwBVd/+36qMAehpsiQ0g5BQXx1L5EfYG/74ZPZ71Y=;
 b=TDgA1X20l/4r2HhGhpRnoPebc24onSnji4tiWEKHL5eRlBEkiKJ5VnEbFY9TjHNxIG
 v6gIpgTgV2TVNAm1Uz4O2jED2JyrBjIw3n/AsOcAtBClUOm16ZtvxPQzXLzKU06EWQLh
 a5e+ga6pIPM9xspz0X/UFlWZbeSbiNNffdpUKVEzOjAiYKfYqbyjnV4D+jXZe8wacvYP
 Ppr5mvjQJy0vlnxaAXifaDjhufT23bxZDXysxdQHY8IboDbm4PCUpVhbJORDcvL/4OIx
 2WkbL1Birxc595hjVIEEnHEeeDiqjim6qo/P6T+fMVuv6hpu9eqg7umo+QhYpdpZHBSc
 qk6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935772; x=1797540572;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V0EwBVd/+36qMAehpsiQ0g5BQXx1L5EfYG/74ZPZ71Y=;
 b=ZaibILl3qbGKGQWUnDmkA+mzREsH4/oCQBgWvmNDCjV3OUGA4rk6ZSVQiFwp4+B6Ba
 GnH9800VqFllS01vJaxlqp3KA7b0Fl3vvUoWUB2lhbSfg5UmN8B0gg6PhbF1FCBLji9H
 0qC0o2I11ZHnW9c3sufVAqLSwzixuEqOKqvOpXwhVdjttcHsqJvDqVT+ZAxUpYSNV4/q
 LecEmPZ5TcKf4EDpc1IQRDF3Ynwz02KqC4qtYEkcl4mGnCo2znT4vnFshE3TnSSaduOU
 wJ+STxkkfHYkBp5d5E4bYWR9OmI/5CXMoLXs18/vuOghAbZvmhtvrsoFApXfaco42qoV
 TYrg==
X-Forwarded-Encrypted: i=1;
 AL+hErGZrt983cbdnuNg/DHVrCMcq2021zV/ZqXv00TpYkYa76M2Kvwy/0LwqmIpXxZGJsCpUhXLiWi2bzo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/auSNW7fuKKrrAzmZjSssds/7bz9+cNBUtd6tUPfb76lgC9/7
 FDYZnFq3QeB8uh46l/gLY+rImeRQvmnBHq5FHOR8mDnFk0c9ClsGz0hcoAfYIJSGtneQZWr2Im7
 MPxiU5SJqyNzdng==
X-Received: from qvbn20-n1.prod.google.com
 ([2002:a05:6214:6294:10b0:921:19e2:33f4])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:438a:b0:921:dd0b:1c with SMTP id
 6a1803df08f44-923e5762fc3mr4681216d6.36.1796935772193; 
 Thu, 10 Dec 2026 12:49:32 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:31 -0500
In-Reply-To: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204931.1268986-1-gildekel@google.com>
Subject: Re: [PATCH v1 0/8] drm/i915/color: Fix plane color state tracking
From: Gil Dekel <gildekel@google.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>, 
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Vidya Srinivas <vidya.srinivas@intel.com>, 
 Khaled Almahallawy <khaled.almahallawy@intel.com>,
 Sasha McIntosh <sashamcintosh@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

Thanks for picking this up and cleaning up the per-plane state tracking
upstream. The overall approach makes sense and lines up well with what
we have been carrying downstream.

For follow-up versions, could you please also Cc Vidya Srinivas
<vidya.srinivas@intel.com>, Khaled Almahallawy
<khaled.almahallawy@intel.com>, and Sasha McIntosh
<sashamcintosh@google.com> (added them on this reply)?

Left inline notes on the individual patches, with two main items for v2:
1. Fold patch 1/8 into (or after) 8/8 and drop Cc: stable on 1/8 to
   avoid the DSB overflow window when an unchanged 3D LUT plane is
   pulled in during DDB allocation.
2. Cover firmware-inherited fastset resume via old_crtc_state->inherited
   in patch 6/8 (and specifically avoid intel_crtc_needs_fastset(),
   which regresses runtime fastsets like seamless refresh-rate switches).

> Wrote some (not-so-throwaway) tests to validate the series, on Nova Lake
> (xe): an IGT subtest [1] and a tracing helper [2].

Please also consider sending the plane-color persistence IGT subtest to
igt-dev so CI exercises it going forward.

>  - Second problem: function tracing of the same run shows
>    intel_color_plane_program_pipeline() called 0 times over the 20
>    flips, against 20 without the series.

Because 8/8 removes per-flip reprogramming, it would also be good to
explicitly verify that plane LUT RAM, CSC, and the 3D LUT survive
PSR / Panel Replay + DC5/DC6 between flips. Enabling pipe CRC forces
PSR exit and disables selective update / Panel Replay in intel_psr.c,
so the CRC subtest alone cannot cover that path.

Assisted-by: Gemini, Claude
