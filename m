Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1707606A32D
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=TJw+WnML
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 141F610E7A2;
	Sun, 13 Dec 2026 17:33:25 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3DCA10EAF9
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 03:31:34 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so12932875ad.1
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=markrose.ca; s=google; t=1797132694; x=1797737494; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pBxycX1dWYiw1MN4M7G1+00hja9rYU0OkacxUm13s44=;
 b=TJw+WnMLOg5ztsp/5QCXZNdSVSmzaHH2N8VScFPrS52qUF1o1ZYkEDurW86Z0Yhv5k
 ZpzUyj7iL7Q2+hW+RRMrJ/eMkO9Paf4mdJZ6egdZmt6TtRsAj8gsvJwSrpYS4jUvHlb6
 2IsIlbaOBU1hvCUKP8cTELyVhOcRA80CyaUp4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797132694; x=1797737494;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pBxycX1dWYiw1MN4M7G1+00hja9rYU0OkacxUm13s44=;
 b=NXIJK7MY3rn9GV5D7Z8y4n0DXIrBpayYbfQG/3UO6wTQvtJ1uqpWXxTOnohJLdyaAq
 EnZKyy4cf23F47yG7q9JleUns1rh54My4caoISp6bIM+NyhSkvp3cSv17vMg44ZrSDXC
 1lnpIy2zW3ea71lpvgK+4f2PwDHL2wTG67eirqscZ0NM787NmN2e9SKgK2z+ZaUQ1psv
 aQu7gp0u6LNLiObwjuiknztt5HRk0pGvOjZDpnefFcbUaxFeFPurUMnr7N+K592pDiNY
 BDfO8c8QvzqO6gIzGJztCFCtpaO4gAVk2A3COxtLzknKMpsig9pR1hsL9yl9gWrx6EVa
 1KdA==
X-Gm-Message-State: AB4q+uE1pmxDInzNdtDMy3mIUTMKailyov7GV8Z7o8N9y3cRQwikm9V3
 kwPsbVRfZHgGR8KUjMUdQDuJ5Nr3t4LkRToi1LR2TBD8vN18phkewEtqAh6sQiBp4goPfRXJNaj
 htTjd3JMPIw==
X-Gm-Gg: AZFdTZfk5dsyNvM0DQDU9A2uAj3NXHURBd45C4z3lCfnbZ1TXUXUEO3UChd2URFqo7w
 qOxuh3iJ6QmrelB1rXiSJ3CYEzs1eyEx8oZK9JIm08cVSsGnD9DEVtBFCoeDdKzNt7z4EIaVx0M
 GP85rRWUeoZGbo+X/AR+2aTl0VTIBmY/y97xwd+WMmRVdmC6XtKlTO1rhokZk43Qzue16TA8gt3
 O5oEitY6FGgjdpp5KmqcbusAt0/1bq5Vtvh2MOR/CqlKKkscjLbMRrF5EZ1vd77hJ/Giercj9Vu
 7LRpsZW5Slh912iyMk+IsfyjxLU9TmaPAUjGZwkEdkZ8cq4FpDJq/LW/4LzBoGxl8Ezt841CUl3
 /T5m53m+c1D/my9i0ohw1fsKsHTySu4eTex/dogky+BvVEXoVHiKPp4+KXt9w7qMzLhFrym1aFi
 nUIOCI7qio047LgVbh9zzQQTyfhAx5k3XQ5VYpUqKPARMRh25jbh0PcSfoLTLfjhVn9edAT8ER7
 YCVAopJvclPrc50+Zqt6A3p19AHY6HYql/4WBwcHTaPwFAR5H32v/ejXMGIxqs9EkK8GWdoxY+M
 K+JoZH56arX5QiyZn0JFp7WGVIH3b5GItuFFeCgYIDHATPeaRd0Pdl8=
X-Received: by 2002:a17:903:3d0c:b0:2ef:e9df:2432 with SMTP id
 d9443c01a7336-2f49f585d39mr24849885ad.68.1797132694427; 
 Sat, 12 Dec 2026 19:31:34 -0800 (PST)
Received: from mark-precision7750.localdomain ([44.32.181.45])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm11192785ad.15.2026.12.12.19.31.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 19:31:32 -0800 (PST)
From: Mark Rose <markrose@markrose.ca>
To: intel-gfx@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/i915/gem: Unpin userptr pages if submit_init fails
Date: Sat, 12 Dec 2026 21:31:30 -0600
Message-ID: <20261213033130.12160-1-markrose@markrose.ca>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 13 Dec 2026 17:33:15 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i915_gem_object_userptr_submit_init() hands its pinned page vector to
obj->userptr.pvec and then drops its page reference with a bare
decrement. If ____i915_gem_object_get_pages() fails (the object was
marked I915_MADV_DONTNEED, or allocation or DMA mapping failed), that
was the last reference: page_ref goes back to 0 with pvec still set, and
nothing unpins the pages again, even after the object and the process
are gone.

The next execbuf also spins: submit_init returns early because pvec is
set and the notifier sequence is unchanged, userptr_get_pages() returns
-EAGAIN because page_ref is 0, and the slow path retries until an
invalidation hits the range.

Any client of the render node can trigger it with I915_GEM_USERPTR,
I915_GEM_MADVISE(DONTNEED) and an execbuf using the object.

Use i915_gem_object_userptr_drop_ref(), which unpins and frees the
vector when the last reference goes.

Fixes: b4b9731b02c3 ("drm/i915: Simplify userptr locking")
Cc: stable@vger.kernel.org
Signed-off-by: Mark Rose <markrose@markrose.ca>
---
This was found by an AI-assisted review (Claude) of the i915 driver; the
assistant also wrote this fix. I reproduced the leak on v7.4-rc6
(Comet Lake) and confirmed the fix.

 drivers/gpu/drm/i915/gem/i915_gem_userptr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_userptr.c b/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
index 043095f93a..e20785d62a 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
@@ -294,7 +294,7 @@ int i915_gem_object_userptr_submit_init(struct drm_i915_gem_object *obj)
 		ret = ____i915_gem_object_get_pages(obj);
 	}
 
-	obj->userptr.page_ref--;
+	i915_gem_object_userptr_drop_ref(obj);
 
 out_unlock:
 	i915_gem_object_unlock(obj);
-- 
2.56.1

