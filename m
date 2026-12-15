Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119BC606A32C
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4mfMJ84
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1F2E10E138;
	Tue, 15 Dec 2026 15:25:54 +0000 (UTC)
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com
 [209.85.222.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75AFD10E138
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:25:48 +0000 (UTC)
Received: by mail-qk1-f182.google.com with SMTP id
 af79cd13be357-94b0803169eso95073385a.3
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 07:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797348347; x=1797953147; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
 b=L4mfMJ84onPccd/Dbafxlp1IaLnCXojbrNf9tQUP8HTDKqlMhKjrwiLXiC//zFBXms
 i9MD/8j4nQE+JcxdsILvY7zuc9Aj8vaGgSdo0ouf8qZd2khzf8h4E58GHPBQ2y7Kx/bP
 uPbp4ZpIhPplI1kAGiVYAL3rxEuSLYsfSNIa5ZDgECpljn0HdOn42lOGcDjJqyJuuUSy
 O1sHk/8BX6LZJacovlJPX5VHd0q2Muvb/UDU2YVjnbhb+/IUQM30h65GFLnFMncDqSfU
 fTGZ1tJZIE4xDQODzbSqt3fJJjEyMJzn5vAu78PGHVdmmhmoKJyBwFRdsUHrc5Y7nsVy
 3mfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348347; x=1797953147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
 b=QjcD6wuGNXEFxY7kEb4MSwy5Z7i93FTDWUz2qWEC4unIHQhbfmQpqGJ+HL/NfHtUUx
 uAtprViSaQ9NaDxRVnF/jFod96jlfz36blLhkOVMRArsZxWi3hcCL7Iu6mco63IIB3aJ
 1rmTcrpYuoaDwKgzxBeQKQT2KoEGnW0+W5PQSx7wNwb/ML6OLSwsJ7R8itl0oPx711Zk
 +QLkNhI+P+IADu+4NunVZLf6NSEMDYJYF1njn1urTpWyHrdJEhPF3xc2lveN3j0yx3dX
 40cv0b4rMdrBa11QBTlc3f8HJRJ2fl+dHGAtABYnJREv0867Eil9ePoSW041OHSyofGv
 k/xA==
X-Gm-Message-State: AB4q+uGGcQYh7V0Tkt0UV3hSmsPZjVuxZxIeGQIcqgglsOqvGw7fsqwr
 bCHL4MV8MQJM1MZvMXHaCoSdCHB+EwTMRzUieEzLwmTMxZz61Fqgf5svxkPnOGfwUU8=
X-Gm-Gg: AZFdTZfpYGqDLZJHVlUOQgr12z+z8eyRtBvLyz64it86qn1CH3uh9OC3s6U5ORW4aGs
 v0lRLfzDXC4YoTbXLRNQRO7s6CUkd7M1ytHw3zKY2lDclPG44vNa1sHKEilApMYnbEKYIrgscFb
 MhCCwm6vksqEDuKY6jryxq/RT+sKF3N+zuj57NCy8RN9zCSmGmtuJixmTFO+lrOUCbpmOOMMBWz
 X1OQjjHiJcycy9r/Nrn0PyJ0xL3hxtZMy1Pvy5mp/U8VxScbxwkJp9hMbOwHVECVl7D3QFgbTtb
 SR3yL+02/BiWtbtQ5IlR7w7TEyDX2Lsm48/V2O03SS5a6nDAkAn57ucreqRo/Ov3vkQgX/cOoFM
 0uxLeFotsGBxrzNvpgQOApJLKLvgEzA6eo5oRYROkMgSs0OSvyxg3MU8CuSP8XJ14SvGKggS3lx
 PhWdT3E+PqvuSYJB85v5mvFlfhrq4dTRLoxBahd5nJt7Mhj4KgjeS+D2MNag2fjIC9l3cFx6fjt
 xTx7TlkPGsWT5u7PvRiraJeuTKOS1PgUfdL8tzmc7lqqW/3c9xYznMGDWJEK6EqK2BIxNrPrFne
 jf7DMwTJOXkIs7SdQYi+SlPFuwCrgwWTzSV1JknnlpeHDmK1bT8iBGJJwI9b5C4iFOF9Dfi4PbI
 VxV7XnAgRN+avBRQY92WscvsHG0QEphh8Brnbnfvo3i9pBNA25oxkI/zHRm+Mk+g=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94b003529c3mr1967977885a.34.1797348342677; 
 Tue, 15 Dec 2026 07:25:42 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:25:42 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 10:25:38 -0500
Message-ID: <20261215152539.1736889-2-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269989@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
 <sashiko-outbox-269989@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can updating up to four infoframes sequentially via intel_write_infoframe()
> exceed the 100 us vblank evasion budget in commit_pipe_pre_planes()?

Not on the machine that I tested, an Alder Lake-N mini PC (N100,
display 13) with an HDMI panel at 1024x600.

In practice a fastset writes at most three infoframes: SPD data is
constant, so it only changes on the first commit after boot, and a
fastset can't turn the HDR infoframe on or off. Four would need firmware
that already sends HDR metadata.

To time more than that, I added a test-only module parameter that
rewrites GCP and every enabled infoframe on each fastset, with AVI, SPD,
vendor and HDR all enabled, and measured with
CONFIG_DRM_I915_DEBUG_VBLANK_EVADE. Average and longest update under
vblank evasion, without and with the rewrites (1000 commits each):
- i915, idle: 7.4 and 16.9 us without, 14.7 and 23.9 us with.
- i915, all CPUs busy: 6.5 and 11.6 us without, 14.9 and 41.9 us with.
- xe, idle: 8.3 and 32.6 us without, 15.4 and 25.8 us with.
- xe, all CPUs busy: 6.7 and 31.4 us without, 14.8 and 40.4 us with.

So GCP and the four infoframes take 7 to 8 us, and the longest updates
depend more on the load than on the infoframes. None went over the
budget.

On this machine neither driver takes a lock per MMIO access (display
12+), so this doesn't cover HSW to ICL under i915, which take the mmio
lock on each access, or LNL and later, which take the DMC wakelock (and
on LNL do four dummy writes before each read). I can't measure those.
Batching would need a fastset version of hsw_write_infoframe(), so I'd
rather keep the shared path unless a platform comes close to the budget.
