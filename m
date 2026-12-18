Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1BD606A32D
	for <intel-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAs3wXx4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E99C10F1BE;
	Fri, 18 Dec 2026 14:11:14 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3B7E10F1BE
 for <intel-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:11:07 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-38692f62b22so3651424eec.0
 for <intel-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 06:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797603067; x=1798207867; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pD4dj24wp4nsspUOfDeYIAMxkKX2PxfhWiYKlljVaTg=;
 b=KAs3wXx4C5GW+pFHgsM74+gQb9rLPsf3rwK5ZaN40wSqkLffFtLgXtWSNWM4gp0fv+
 IFwlfCbM3j/BuTrMxyTBA8SyouOprWDDrrAoTBfsIMJeYNY9S36dsWFSVuMGsERk3eWQ
 KkvEdZjt1Sl5H5rJvSXqruI+9UHdzKiEdNbBfJuBYz3jcNjJVGM9b+5VggIHeoiq79WW
 DCeSefqHxm7zKp6N1fdY94V/hsMdBmaQjqzN/Tqml9J7n077ODBrNDBD21qTEMbPw3Qv
 PXuDBjS1t/1W/C9xQfOBmzuc65iEmjy4WQ3L38kehSMMm4DHCsVSpw2aIl4LI8Lexn3w
 dPog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603067; x=1798207867;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pD4dj24wp4nsspUOfDeYIAMxkKX2PxfhWiYKlljVaTg=;
 b=lvOulyPnxUJ3Iqn8CsCGUireUfskEABvXzXtClCTw1ZiAMqQDsIfgKbfRN9f9SwdH9
 A2Om4N4s6wj0TFJibBu822Jc0YXdIjjPXeMT3G4j7AUA3QVvlSEC30hn0a/8PpNHZUbg
 zGHuzQBxKga0l2FN3POMSeBGxDiV1rOc2XTfy8ITvqbXHV2I4yNPDN1PSd8QPCmkbdjt
 7SEgtJ9BgJYKxdJpiY/pjGmt5E1wMhimQVXLbQlMOwbG1dGnNR4wobd1Y1GLGoZJGCf0
 qrNaeXcPuPM8OHiWmVfGH1I8f+5Krl/DN/aEUXT97YinGRN0KjuQpYEC12RnV4f3VP9/
 2jrg==
X-Gm-Message-State: AB4q+uG+ncnyEZYB5rm0DeJYj6h6a7KIPbWgW9Hi+QztFqS421cttdYN
 UaGzTcFNIbhD8mNBB7JUp4XIR+fOWqIkmGLxXXYZ3P7jh4+l+waWL8xXSi+UPg==
X-Gm-Gg: AZFdTZfazf4DhZzM+fL80rsT0f3C8kL1Rmd4JRZ6PVV9P9l9gX+L+PlR8vWtNpNSmMz
 HEiRrDRY/p4lyn+IXC16dHJfZXRs+AeNCXEVUaolgM6CO/REhGJMvYXNoE+D+DRBGxnV262L2O1
 5I+YuZeRTzbhbdAobp5P7hfZ7zNsMrfjx9IK8clj1O1snM5eDqkY044EsVY4K4pGbAzxYhe1D1m
 w7lAVUfxM47jAV9Gq/ct+Kx9SLyWrFHuf099MBOsOg1Qt1+LaDtY9/lM+2Kc4VXOZ9AKNQmWsA9
 Dvdh8oPn2H14TN/DKZZ1ZIiyAElrmddwcUNKV+JykviBaPnfl+YNnW0Qc2/c3aliiL0TjEZ5HKv
 HxoQRHKyzRfuAaO06YzjI3YLPJPtBL5Fgsne9c8Pn6melEpXxBwrkOoko3LK0YsRjxYTC5nXvBR
 H3nAjT9cme9xuX8NYidgBGIKpsak6/EbUeDknFMb2r0fX60FIawc9i/T5d3/9L2DQzvtsg+pqaQ
 P1QKsZy9R6uccBtPbM+k+PfhtxUYas4K843GHLuwo04pudwvE4R5imqnGD2gzCLXd49hP5PFtd9
 ARgir+Tmm+Pvo+nNWgd/Mqwhhpw2Ze5LtlSu/8/cFfvkYMAE4CMB2KxQDkL4IDaWNSOrELM2/OQ
 =
X-Received: by 2002:a05:7300:3b2b:b0:386:ebc5:3dfe with SMTP id
 5a478bee46e88-38a725f4ea7mr7505419eec.22.1797603065351; 
 Fri, 18 Dec 2026 06:11:05 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm28201996eec.28.2026.12.18.06.11.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:11:04 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v9 0/2] drm/i915/guc: Fix requests of a banned context never
 completing
Date: Fri, 18 Dec 2026 11:09:33 -0300
Message-ID: <20261218140952.64425-1-javiermv@gmail.com>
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
unblock from re-enabling a non-schedulable context. Both are needed.

Not tested: patch 1's loop over the children of a parallel context. I have
no parallel workload, and found no IGT test that bans or closes a parallel
context.

Tested on i5-1235U (8086:46a8) with request_timeout_ms=500 to make hangs
frequent. Without the series, 3 of 35 hangs leaked. With it, none did: 42
hangs with v4, 19 with v5 to v7, 42 with v8 (all on kernel 7.3.8), and 34
with v9 (60 runs, kernel 7.3.9, GuC 70.49.5, desktop apps in use). The two
crashes I reported on v8 didn't happen again in v9's 60 runs.

CI didn't run on v8, as my address isn't on the allowlist. Could someone
click 'retest' for this series in Patchwork?

Written with Claude Code (Opus 5.5). I ran the tests and reviewed the patches.

v9: patch 1 does v8's walk once per context, each child and then the
    parent, looking only at that context's requests. In v8 a complete
    parent request could hide its child's incomplete one (Sashiko).
    Patch 2's message: the ban's preemption timeout is 1 us, not 1 ms.
    Daniele, the question from v8 stands: is it OK to drop
    __guc_cancel_context_requests(), the shared loop you asked for on v4?
    The two walks now differ, so nothing would share it.
v8: patch 1 walks back to the last complete request of the context (the
    parent, if parallel), then completes forward, in every case (Rodrigo).
    It starts at the tail of the list, not at the request, because a reset
    can take a stalled request off the list. This also fixes v7 reading
    the first entry of a list that can be empty, and its O(N^2) walk for
    parallel contexts (Sashiko).
v7: patch 1 completes the new requests in order again. v6 completed them
    from the tail, newest first, so a waiter on the newest could retire
    past older incomplete ones, and on a parallel context a complete
    request isn't a boundary (Sashiko). If the context is parallel or its
    first request is incomplete, it walks the whole list, with v5's
    __guc_cancel_context_requests(). Otherwise it finds the last complete
    request from the tail and completes forward from there.
v6: patch 1 walks the list from the tail and stops at the first complete
    request. v5 walked the whole list for each request that reached a
    banned context, O(N^2) for N of them (Sashiko). The whole-list walk
    stays in guc_cancel_context_requests() only, so the
    __guc_cancel_context_requests() helper from v5 is gone.
v5: patch 1 splits the loop of guc_cancel_context_requests() into
    __guc_cancel_context_requests() and uses it; patch 2's message names
    guc_handle_context_reset(). Added Daniele's Reviewed-by to patch 2.
v4: patch 1 uses the off-HW test of guc_context_revoke() and leaves the
    other cases to the schedule disable done handler (Sashiko).
v3: shorter commit messages and comments (Rodrigo), rebased on v7.4-rc3.
v2: fix a use-after-free in patch 1; patch 2 also covers exiting contexts
    (Sashiko).
v8: https://lore.kernel.org/intel-gfx/sashiko-outbox-274327@kernel.org/T/

Javier MV (2):
  drm/i915/guc: Complete all requests of a non-schedulable context
  drm/i915/guc: Don't unblock a non-schedulable context

 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 46 ++++++++++++++++++-
 1 file changed, 45 insertions(+), 1 deletion(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.56.1

