Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835E4606A31D
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaKhQfPo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00C2910EB35;
	Sun, 13 Dec 2026 20:40:47 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44DE510EB35
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:40:41 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-385c497bf94so6164005eec.1
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 12:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797194440; x=1797799240; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=El4kYXuoMnlpndumVr9wmQom17dvqdNc5kweQOQ8tVk=;
 b=IaKhQfPoyS2+r0nbHzruCTesU+1cmlPfOaprbAAtaGw/XEaLhTFns6SbIA22eKRP/w
 NdStPgKz749W5jKA4PQMFcrbFQjTgA8Dft1BzNC/u1RGSp6hEvqkW3DosJW6J90q9ecW
 3u+M0XvDV0oE++w/aQWQtK0NN8j27vPQfqYrOeahTMYU8cL+W6+ZUuQb/Gh0d2NXBvHk
 ox8wOCnQ2Ii5wz0xF3+OWoDngw7D8alzLAEPD0e6uGjI8zZ5oBgTGKli3YBZqb24mjQp
 K4jFEroK8pYnJazZnPUbBUC64pN8UPyeOucV62MbOcqMR7QQFlutyXby9xBeQ443keI3
 YagA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797194440; x=1797799240;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=El4kYXuoMnlpndumVr9wmQom17dvqdNc5kweQOQ8tVk=;
 b=Y2o6nihIxaVDQOPa0ztdKb3DyBkyka6sHHWaW2aEcfthLkS5fEEDTqU6KEiuALSm7/
 I7snMCQssbpoGm4becOV9jqrXVOCrfSucIB+hgPtk9dYm+BTyCeMxU889SIPVEQYxYog
 FIkEQRhmxwXAPWIvRjP6P2VM0AbpIi/37ZAYRNZd7Zd2pjHUwe6NjcN+IIm4hYvcFK+n
 rzj0qhAF2Du/RO58uViGltmaxBnBAOnlTlAZUoZYWkESj1Zct6njkrMMQPDFpXBszXvz
 YMP69AVEJWLS7ZedOfQ+FATKZ1Bpc6qxfcJKv8gzuWejHHYCordYDi6tBYDsDnyI5UH3
 50yg==
X-Gm-Message-State: AB4q+uFf82Cl/EXPEuFrYRpDIqLnjoEU63goxbuDCDfBKtcQyV5jw5bg
 kj31BwsENgrWzl8oT4VGoSBfaegOZyyN2gOKlTFLeII82trcLmC8dG1heEhxeA==
X-Gm-Gg: AZFdTZdn4o8023Dxu6WoqAPxuAYv5u0IGKa2ZxKW+AhFXVFM8qt20ru5t/lBt1GZPoG
 OlGgdKFA8APqfUv3hFGOxp+OiqGNxbEq3vP/NLB1oZJLo2e7jYeEl4JWVWkrpZjd1gyt2bBMY+9
 dW0DS8dAslph1RYQtwRYAYnWZkXlvXQejsY3pMLRPERjzxg+6irRIYF1PYHxCic5p+Fkltbgzi0
 L9lXRxo+bKm6qU8RNEi1SjXpMkaVlozyExkb5U40QogRY2/npYJrDBZN6hAA+nGOlJ/zfRSCF7B
 giazReVJnhAbomcf+5OfII3QfI44HUqsDN4sDVT43TggmclzOv1gEKg6QoybUb/XzwovVKAuOLV
 i3oKpaCqTHauEQQo7xWhq0pof735ufIvlmEDBSIC08GYSVdmbBj62fdHGb4uhat9yfgk33ub0YW
 GkzO5W+RpkC2s0YxBR70gAJJzLhvSZ/gD0dG5EVcLoX39CmCVd/BWt0Yf9eBbjqvfJUWejEv90T
 XFMNyXpSRbViT6NZj0lbPTpTOFm4ntnuPWtFR7CtYm7xcEDBa6PK3oHTgqtV9hmxt8qwGvCuWvD
 ZKLDSZ72VClc8W9B9EDpdmRWw630tQrC8voqdCiBJPn0A2mr2EVysg==
X-Received: by 2002:a05:7300:188b:b0:386:9f4c:e07f with SMTP id
 5a478bee46e88-389f6340c08mr6880133eec.14.1797194440264; 
 Sun, 13 Dec 2026 12:40:40 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76ad6d9sm32017152eec.15.2026.12.13.12.40.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 12:40:39 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v6 0/2] drm/i915/guc: Fix requests of a banned context never
 completing
Date: Sun, 13 Dec 2026 17:39:28 -0300
Message-ID: <20261213203942.26168-1-javiermv@gmail.com>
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
leaked; with v4, none of 42; with v5 and v6, 20 runs each, 6 and 5 hangs,
none leaked.
I can reproduce this and test other approaches.

Written with Claude Code (Opus 5.5). I ran the tests and reviewed the patches.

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
v5: https://lore.kernel.org/intel-gfx/sashiko-outbox-265739@kernel.org/T/

My address isn't on the Patchwork CI allowlist. If someone can trigger CI for
this version, I'd appreciate it.

Javier MV (2):
  drm/i915/guc: Complete all requests of a non-schedulable context
  drm/i915/guc: Don't unblock a non-schedulable context

 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.56.1

