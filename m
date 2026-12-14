Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C591B606A31D
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 23:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqAM4q2H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6695810ECCB;
	Mon, 14 Dec 2026 23:40:23 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BDAD10ECC9
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 23:40:16 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so199421c88.1
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797291616; x=1797896416; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IZzFnlXb3a9kVjsQZ+lqs4nFmJ20iQ7nUefG4ZfRIVM=;
 b=AqAM4q2H3kQWiOjnX9nOO2y6OBztmOaUC8at2wqL1xqXM3YZ7BenARgFnDsl419UEF
 UueacSFNRltEYIkEWhF77Z7RDsL8FI6KfWBBgh1BCw2Ybfa+1fUAHAeqY+joQlxZIxTy
 kN+u3BrzMH5SoSX8lZ1eXwDW97irdjnIG9UVr0BBUmOymiCdZnJHIKXkIWynGZvxYFIT
 +mJfU2lAaYHZ6n5qXK4yPTa4Tnr64wmtde59crjJ+UhYu5w30EfFEmKNozVkmvzj3TBY
 9H9fi/Ffi/fRJXoGpVaEm7fydkCwAKmfwydEdmh4mMiyK35bUawhxN+0hT89Nin5qaKD
 vHAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797291616; x=1797896416;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IZzFnlXb3a9kVjsQZ+lqs4nFmJ20iQ7nUefG4ZfRIVM=;
 b=KMsaVRbc61DHW3u8sy6obxwHaQ51YGA5N21B29AcqKWjOOGScWodSAxyq2W7xeVkgp
 nTEeTOY46gzD2xae7DeZv2xu4tjQd6v8LfZZY+q0Q61rH0CS/3rOc50SNQveeomdMSH7
 8ZRoSeHE1f+QtJG++72pcIXjHDflXXN7ecE0JR1xQ/HdYdAlplr8ELgkPKbX7H7rj753
 PZfzGtqqLzV7QFUX5KlAjWq9LiVD8E+KaqRWY0CuquwIy3E4Hrq8+4Af2cvkZY+E1TjY
 Q0hEPNL/Bwyb9wiMCnS5xSKhmWemQzPJdQ2NPtu1OsCmHWbCU63RJ3ho0cl++fDnt0KU
 7lGg==
X-Gm-Message-State: APuU4Z/v4oWHlJbMOfZeJ7xwwO4VZbOJ9UMjlIOFCaIQo3TZ4Hzvz626
 Ld8lnfM8tyB0fols2E937igpcdu8lHf62H04261pqxmbjxE5W27cjtpBhIyZZQ==
X-Gm-Gg: AZFdTZf6SzJ87ZOp5SmFkZG+P7+SFZK4SPdwH/FLvVJfbuT79n1/SJZSg4Cv12ro6N4
 kNqVQe1UW+XKC4CpU+r0N5F7ZIhi8ymysggOspNbSZ9TG9T2wEhzvaQo+OfWZPjeYXLjrj8gHXP
 0iTL1Rc15OZZ2xHJDJXhbG2TPNvWuHBO/RZ04TFcRmleKlwIxHXW11MUAX74EP8DAMI8LAzA2a+
 47jDrucjSSOxbixuxvi2EZjBonVbt0vlImjRRzjbjrt4FhgtAvuN2olq5cAg04g17Xm3/cNDk8i
 JGRV5iMqVPLEIiW+M3fpI77AAFiiXhOaG2Y/HPXuiYSpzhkwgZxdQrnxX4SW7ThZu9wGrW0yg4L
 OBG5TBYn/7zGBIAS05qPGW16QMMQmEpju77acO2hHIUBAonYTqxlxCYMmdJByBOiKWe7N8owELZ
 QFfJHQWmtvimrs9U+G9Xwgl4C1tgTG5y3Ewxl+PhHMrOkefmoLmIR8ZMWjYYmRT8L0ef617KKu1
 TLyzeR211caJKVVnRdnfiiXed/ePOHGCQjzp5/6P/2H8VInia0Afbqa03qYIrsgsxVXgXwa39OA
 3yemkKG+Lx3kW4VXWfQagWmtfDNpuRo5oz/9Xxz/eVACAtIacXOQaqNsclLwmuWK4/CwkVowI/o
 =
X-Received: by 2002:a05:7023:a47:10b0:1b2:43ac:d3a3 with SMTP id
 a92af1059eb24-1b6252bbb72mr5334941c88.24.1797291615465; 
 Mon, 14 Dec 2026 15:40:15 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm256416c88.2.2026.12.14.15.40.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 15:40:14 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v7 0/2] drm/i915/guc: Fix requests of a banned context never
 completing
Date: Mon, 14 Dec 2026 20:38:54 -0300
Message-ID: <20261214233921.100738-1-javiermv@gmail.com>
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
leaked; with v4, none of 42; with v5, v6 and v7, 20 runs each, 6, 5 and 2
hangs, none leaked.
I can reproduce this and test other approaches.

Written with Claude Code (Opus 5.5). I ran the tests and reviewed the patches.

v7: patch 1 completes the new requests in order again. v6 completed them
    from the tail, newest first, so a waiter on the newest could retire
    past older incomplete ones, and on a parallel context a complete
    request isn't a boundary (Sashiko). Now, if the context is parallel or
    its first request is incomplete, it walks the whole list, with v5's
    __guc_cancel_context_requests(). Otherwise it finds the last complete
    request from the tail and completes forward from there. If you'd rather
    have v5's whole-list walk in every case, simpler at O(N^2) for N
    requests that reach a banned context, I can send that.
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
v6: https://lore.kernel.org/intel-gfx/sashiko-outbox-267260@kernel.org/T/

My address isn't on the Patchwork CI allowlist. If someone can trigger CI for
this version, I'd appreciate it.

Javier MV (2):
  drm/i915/guc: Complete all requests of a non-schedulable context
  drm/i915/guc: Don't unblock a non-schedulable context

 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 53 +++++++++++++++++--
 1 file changed, 49 insertions(+), 4 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.56.1

