Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0880C606A31A
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 15:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttAKuCql
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D60710EA55;
	Sat, 12 Dec 2026 15:14:30 +0000 (UTC)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D391910E5ED
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 15:14:24 +0000 (UTC)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so2513922c88.1
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 07:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797088464; x=1797693264; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hzmt1aeXpfv+6o1BYTBqmDAv4X+bMhNyBCppSUgP8rE=;
 b=ttAKuCqlcfkYlk42G+mroptRZveQCECf73O45qg50rjlLxdrGe5/5yupYaE1Mvmmbw
 sN4fr/TBq+mjQubd++4avlvc+NXhCEkbehFzomKpaoQamVEMrZ4FgoK1YEx8aUKSizUF
 kLehas04YDLUThwKp6PhEap69qGgeB+mrX/7uFK1IhfLWb941Nv/+NJlSmaTTvVHoPsB
 l++FIQc4mktmAXAVNfei48f0KHjovIHNBebkzAm0lRNfuQQgTRlPCn1OKg9uDsYr51fR
 3Q8UAvQ18fUEgxUQqmRvrO6x6yoYJRp225/k80mt3HQQ77toT/AnCSi5PTbvtPMp+C/k
 PVcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797088464; x=1797693264;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hzmt1aeXpfv+6o1BYTBqmDAv4X+bMhNyBCppSUgP8rE=;
 b=O5iO8MspD9LV8RufHok5390y9/DD3gFDxqep1/amw23g6wCfQKUvDLPgoiyLHQjKVX
 ctg186dPdatBEacSTMulXMr6LsfIiCozFGcpvzSfSJrxxeuvqNQJeE+SKT5KXuAeZg2a
 EKEdQmRoE2qzxEfIp00U3qrmgpEc4DZy4VsqXbWNVqzP2vOSnWGR6FVr8Gb7DezX2j7U
 QQXJeli0/rWLFzqp8SEWf3N9GA4C5oKHF3z14+NExsgeowasntTlnN6kKApihh2xZH4v
 wDZ4ZnjPnb0CyclmcVnx6tBY/SLgUHESWGUEECfHUwGXKohllivpw2S8PQs6PfKLA18K
 lcCA==
X-Gm-Message-State: APuU4Z9tBzYooU1MXazkaABoD9KSCH5B4gfFdvK98182qtEVPvS/rR2B
 PEKJ1/EfGCDSK3ZE6Bh9LXrbxz7gDkTkSDj50MVCwrywBsWHhUu6WdbI9kTRjg==
X-Gm-Gg: AZFdTZf7/q+DjC6vg3BWCUaMGcLl276PqVhPRbah/mHnqCP3GMOa365drLFX5AntVGI
 8Vc5k4CN9KUfmoWbsE9CZg5SR4TK0jSWjOaxKQTEW+E4JFK/uINwYCf85x9yndEtQMsEeJtbmYD
 n/K4PNgTNbd5+P9njKojxxH5JsFT15WtohqevHZg9XZrp5MYwi3dfNPbLhlIAgqINv/OtvCpcSt
 c/R9OrYwrNYWGMjPyT5pyo673eCqwFyxdzjpfbyKHjcijGVDqPCHXBLtA6HybxpRj3rq/ICpHig
 v6JNPJivKEnJhIfztSgq3ecmBQxPp7bmM5JcC0/gip2EnEvYi29b39cPsdraCmSl6s/VY2EouWt
 DgVJ++OlGekQC3sjZTd89kfiD3VruJ1EQ/KZFh23kELKd5Av7eDcKmkqs/QAjYN6YylUkzRnH1/
 mSJR97gYLug8A2cfO1WoYHVNlM0f/5C9/taOI8lbL6E27VJrUd6/ZQJT91VoouxS0fOcCIj4Pfs
 929OTP3cdPaoGWEhFzXtGK6/gCVI0Y//aF74mx1fcphVEYny3L/EerpROIvh/ECNXdk9jLcJdoY
 9n6myYR2pvpurCoFhUUa/+ETNvkwRlsKoK19PO0N28mMov+HpFsf+A==
X-Received: by 2002:a05:701a:cc84:20b0:1b5:88f8:91d1 with SMTP id
 a92af1059eb24-1b6252f10f3mr681324c88.40.1797088463816; 
 Sat, 12 Dec 2026 07:14:23 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62215cbbbsm6488756c88.12.2026.12.12.07.14.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:14:23 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v5 0/2] drm/i915/guc: Fix requests of a banned context never
 completing
Date: Sat, 12 Dec 2026 12:12:38 -0300
Message-ID: <20261212151251.34606-1-javiermv@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Javier MV <javiermv@duck.com>

On ADL-P with GuC submission, a GuC context reset during a request watchdog
cancellation can leave the context's requests incomplete forever: the client
hangs on its fences and, once killed, its buffers stay pinned until reboot
(7.5 GB here). Reported in
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301.

Sequence (llama.cpp Vulkan compute, request_timeout_ms=2000,
preempt_timeout_ms=7500):
 1. The watchdog blocks the context to cancel a request.
 2. GuC can't preempt the compute work and resets the context. i915 bans it
    and unwinds its requests.
 3. The late schedule disable done clears SCHED_STATE_BANNED, and unblock
    re-enables the banned context.
 4. GuC resets it again at the first preemption. guc_handle_context_reset()
    ignores that reset, as the context isn't schedulable, and after a full
    GT reset the dequeue completes only the last of its merged requests.

Patch 1 completes all of them once the context is off the HW. Patch 2 stops
unblock from re-enabling a non-schedulable context.

Tested on i5-1235U (8086:46a8), GuC 70.36.0, with request_timeout_ms=500
to make hangs frequent. On 7.3.8: without the series, 3 of 35 hangs
leaked; with v4, none of 42; with v5, 20 runs, 6 hangs, none leaked.
I can reproduce this and test other approaches.

Written with Claude Code (Opus 5.5). I ran the tests and reviewed the patches.

v5: patch 1 splits the loop of guc_cancel_context_requests() into
    __guc_cancel_context_requests() and uses it; patch 2's message names
    guc_handle_context_reset(). Added Daniele's Reviewed-by to patch 2.
v4: patch 1 uses the off-HW test of guc_context_revoke() and leaves the
    other cases to the schedule disable done handler (Sashiko).
v3: shorter commit messages and comments (Rodrigo), rebased on v7.4-rc3.
v2: fix a use-after-free in patch 1; patch 2 also covers exiting contexts
    (Sashiko).
v4: https://lore.kernel.org/intel-gfx/9abdcb32-c0cf-44fc-8388-ff19f5180838@ursulin.net/T/

My address isn't on the Patchwork CI allowlist. If someone can trigger CI for
this version, I'd appreciate it.

Javier MV (2):
  drm/i915/guc: Complete all requests of a non-schedulable context
  drm/i915/guc: Don't unblock a non-schedulable context

 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.56.1

