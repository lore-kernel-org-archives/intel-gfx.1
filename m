Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE51C606A329
	for <intel-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 01:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwwmakbA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 811EC10E8D5;
	Thu, 17 Dec 2026 01:27:53 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C49D10EAF0
 for <intel-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 01:27:46 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso517801eec.0
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 17:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797470866; x=1798075666; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=j29ivaHDKHw+NSTDabsme2JETVKky4bOPw6VaZFmCAY=;
 b=TwwmakbAwhTl4QVYsBVgC2n3WZK3T66yOsksxltPC5rFhy/hVrhFNBGQdQXUvubD7T
 Zzp4ji+9eij60Q52j//1BESGkZ2AvNGGY5cYfZXooGROLzAKRJhXDazsUOeJ1AMDEY1y
 THtpw5Ovk51jACHDmwGc5Gut9mzYJvCbqrloy0r2PS4pER0jmUZGw3Wu6WLjk+xiYQ3D
 Ir/PdKUl4n4a6MsFhzcTNVkzc6GK2wf6azjg4Q4CQU6PEL4ubYcREoFNN4PhDtIcMqtQ
 ldipugpN1Atya1wWQgHDxYQ9BOq95w5aSlnZ8BKYkztrnOG5pTZeqXlkPrcQf3DW2pl/
 FYEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797470866; x=1798075666;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j29ivaHDKHw+NSTDabsme2JETVKky4bOPw6VaZFmCAY=;
 b=poSjJSJIb/j2oIX66SR9RNUcQfJz/67Rx775GsaBfWF7sXJt1ZCJcJnZk/m7zHytIs
 g3YijJRqk+XwAkcpQy3sKmTR+4pKOSyz94SVvJz+BQUGDgGd/ZDsjd9VCkkDqghag2gJ
 1nHW8Mxl6STlcD8UgD6hQ/pPd8hC3iBJ/Tq3FXUTdRNW9K625q6z0RyXLHb5/AKgzrb1
 tH70F6GiYeJPs4bHhEN93MfwbSZGH6LIHfZFQG3Kv15ysD//RqDYg7H/5zj+0+SuTXHa
 /gyS0dmDyjq57xevVDtVQGAgQaltD+TVETOQ2bgjC0UoYaJ2Sel1Feblhb2yOszoRZww
 CG/g==
X-Gm-Message-State: AB4q+uHddOEwFPJRkybqV7E5Zytey6jM9bovRQPuuwqVgGe1aXRKXA5b
 xU5J6KqyPJXK7ekCsHuZJEMawBhmAOfO9rWjv+jxJ/QXsU9TWJu8UBz97XId6Q==
X-Gm-Gg: AZFdTZeGodweljEw7rOu2Utkex9QG/SmiyGaX9vLQ1RjSthAP1Mb4m8atpR1FrJUrKl
 +QKsM7yUNrjJXX/uIc7Qyl6t61pB16zYAuMXzb0RFt7qvnO7emInrAxApdl0It+SXqzH7XLpQoG
 ttxrhVk67tECm9+CCWcwkygVOqIexfhj/uRcNMKUXCgTdEH+viItcRwCE4pH6zSQYNc9sNFvDZK
 rqokE41vXzTiP50dmI9QAkYVfLGOA68dpN3LizB4PeFbdNBdFZWazl5xnp9y8Lhew19E6wOqLw2
 Gx9lNU2EU90KsVnxrS/L6htnCspv71k9IF/8s8IX1Nejdz6x2oCmk1chxKs1UqfdY3GN6n9W7qS
 cBpTFxPpviF2beou3s86CuesXPO9/xGKeWrH2sNatBi1DmhYAshUBt2aF5Skn9T9vcM8aklTifd
 tBVtoyn4ToVt00tM9awJ6tfUew6WsD1EHxaa8oDHZ4Qirk7uTW1jOpjIw7ZnuwmWyW/SVhVHg/M
 t1H3tuZq57pZESJ+TB1jAT9CT7SPXgcFm+oMENSkL/SIr7nVjOX5u686RVrmWWgRHzulAywxzEG
 C4Iqoecpg/KWjTqN8AA3oieX8NdRPHvZNI8c1kYEiF0KDwJ4vkrU8/xe6Aq8TyNtoh/tGPRW+jC
 T4/hNXPekPi5s2Gh6j1aB
X-Received: by 2002:a05:693c:2d89:b0:38a:55e5:5aa2 with SMTP id
 5a478bee46e88-38a725b210amr153288eec.13.1797470865392; 
 Wed, 16 Dec 2026 17:27:45 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a5e9da03bsm6426827eec.3.2026.12.16.17.27.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 17:27:44 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v8 0/2] drm/i915/guc: Fix requests of a banned context never
 completing
Date: Wed, 16 Dec 2026 22:26:54 -0300
Message-ID: <20261217012703.54272-1-javiermv@gmail.com>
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

Possible limit, for parallel contexts only. This is from reading the code: I
haven't seen it happen, and I have no parallel workload to test with. If the
context leaves the HW when a parent request is complete but its child's
isn't yet, the walk stops at the parent and skips the child. As far as I can
tell the child doesn't leak: the full cancel completes it, or, if a reset
requeued it first, it comes back after the parent and the walk finds it. But
if the walk runs just before the full cancel, a newer request of that child
could briefly be complete before the older one, and a waiter for ring space
could find less space than it expects. The window looks very small. v5's
whole-list walk avoids it, at O(N^2).

Tested on i5-1235U (8086:46a8), kernel 7.3.8, with request_timeout_ms=500 to
make hangs frequent. Without the series, 3 of 35 hangs leaked. With it, none
did: 42 hangs with v4, 19 with v5 to v7, and 42 with v8 (118 runs, on GuC
70.49.4 and 70.49.5). v7's cover letter said GuC 70.36.0, but its 7.3.8
results were on 70.49.4.

The computer also crashed twice with v8 on 70.49.5, probably from the power
at another place: 60 later runs at the usual place had no crash.

Written with Claude Code (Opus 5.5). I ran the tests and reviewed the patches.

v8: patch 1 walks back to the last complete request of the context (the
    parent, if parallel), then completes forward, in every case (Rodrigo).
    It starts at the tail of the list, not at the request, because a reset
    can take a stalled request off the list. This also fixes v7 reading
    the first entry of a list that can be empty, and its O(N^2) walk for
    parallel contexts (Sashiko).
    Daniele, this drops __guc_cancel_context_requests(), the shared loop
    you asked for on v4: the two walks now differ, so nothing would share
    it. Is that OK with you?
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
v7: https://lore.kernel.org/intel-gfx/ayFU_oMmM_Y2K3o4@intel.com/T/

My address isn't on the Patchwork CI allowlist. If someone can trigger CI for
this version, I'd appreciate it.

Javier MV (2):
  drm/i915/guc: Complete all requests of a non-schedulable context
  drm/i915/guc: Don't unblock a non-schedulable context

 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.56.1

