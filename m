Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7015B606A325
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 15:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnKi/em6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AA2D10E5ED;
	Sat, 12 Dec 2026 15:15:26 +0000 (UTC)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAFAB10E7AF
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 15:15:19 +0000 (UTC)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1b5d5f0ba39so1743747c88.0
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 07:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797088519; x=1797693319; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EMt2LHoQjhEdV2ftrlbfj1iHEVN5gag0ctu0aEL2SWU=;
 b=WnKi/em6FFH53r5yrnV7hGK0YM2H68Eu6jAbkj8BNSXCpxkSx7V65s6Q5BvnPrqj1c
 cyI07DkI/SueQbRNVFlaqTZaWcd0AcSSQPZePxTyL8qiRQlSWsVoH5g2X1hMR3ognCYn
 gM9Dcb47LTWaTru+4SSDK6CnybIBGJJozQOThbwdMS/bzkJn9phxXtfJKJygdo7qKnuq
 JoBz6iKfIggHcIFhzug2KVp7tDkS/BGKb3mwWLrMcD+2SlMYUElIvdppKSHtFV2pPdHs
 UNKL+c8e05oeYIUSLIvkK8CgzS3hSrJCzvi/IgtQHdkVMPXieJlRpmZNqyaQpJxmtpQz
 rVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797088519; x=1797693319;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EMt2LHoQjhEdV2ftrlbfj1iHEVN5gag0ctu0aEL2SWU=;
 b=qIgh0RjcoGg7b13oD/lqgbos8q1cno/WqC7QagASN2OD8e4My7a/U/0km1oivjHvoD
 TvZ+UoY4+ltL+sGQ3PlkinqpZx+A/z6DG+FyiVJKfOHfgrU4cZW8AKYCQwlRpdy9bL9A
 RS9GaCCPt6x9wP8M0KQRgVTSec6q0QJfVU5a3YtoscGw/Hy7BrxFEzgPIvq4qML5Hy68
 9zByy4sjMXuOpUanBOF4k968RYGTSvQqLPz1JUo8VArElLgPT2+oS7qis3CQpi1HiBrn
 GY5Pq/dcERAELN8qdEn+051HC9V9fwzH7vfjnHFP5l70N99jglhcbCwewJEwPs35ld/W
 7o2g==
X-Gm-Message-State: APuU4Z+U/hGVmlnf5mJeaieOHCl0r5nw5OKspej+TBMwUcraUK0XB0nf
 DPwv+37F4ETGNyMogXHjGmwwY0K//f5//wLs9oWHvK6YGLjHrjXXIWnKuC4Y0A==
X-Gm-Gg: AZFdTZfNxmvqmnrs8l+6g5wCJjp/EMG92SQPPNf8A/pyMYNMo2qrmidS0vNQqtuJVle
 xFsIB2+9vX/KpROJzV4X2/0ZhrcIT8BGn/1ev45L9yRCRwIgvA3nYPcyGQpdGaa3JzPaf3OQfbO
 73vgOiMh2Bl6fi4v1Pd1XtgYRb4z9cdn9N9QfMTat5gPoz8HiO2a1P8YEB2MGLD2sxf/SAM/xOQ
 pSaYqp1OgDlBUdwNQkETBA6VXfCF7hZDEXkWGnjC1uokv5itisMYbc2aC91RsXNsufH6MzJ0Z7a
 g0ZhBqxpz8HwpzxxWllAJybX6F+ARZMh2J6oXFBZEfknUmbtUElyZzZ1XHV0BcAPrh6zegoB8oQ
 9QDSHZMf4+VODsW4fBc/aZ4abZYc+quhyZzlTfSjCUBcJEJMZosyr9dos3HbYbUSdVbRLzUPFEK
 Rf3VFHnanQUkFcWAd7DMmvH4mMz/gUH+9Q+Z58waiyCtapgcdCBfvelHdkyFRG6zBei2nOTNIPt
 VRDIf70j9Pdl2To84Kzi+E1zU0BB3T1Uk9Md68Wvd8NUoF/7kn6IsNFCzYyKxqIFv1Quf4C0qTo
 H+WX7ssUcxPTO5zYAy5AO5wjgH9RD29afmm2v74tUkBsThi1S9v/buk=
X-Received: by 2002:a05:7022:b1d3:10b0:1b6:2213:e5b8 with SMTP id
 a92af1059eb24-1b62529f943mr706238c88.21.1797088519038; 
 Sat, 12 Dec 2026 07:15:19 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62215cbbbsm6488756c88.12.2026.12.12.07.15.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:15:18 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v5 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
Date: Sat, 12 Dec 2026 12:12:39 -0300
Message-ID: <20261212151251.34606-2-javiermv@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212151251.34606-1-javiermv@gmail.com>
References: <20261212151251.34606-1-javiermv@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Javier MV <javiermv@duck.com>

guc_dequeue_one_context() merges the queued requests of a context and
passes only the last one to __guc_add_request(), which marks only that
one complete when the context is banned or exiting. The earlier ones
are on ce->guc_state.requests and need the context to run to signal
their breadcrumbs. After a full GT reset the context is unregistered and
never runs again, so they never complete and their objects stay pinned.
Seen on ADL-P after a GuC context reset of a Vulkan compute job: the
client waited on its fences forever, and 7.5 GB stayed pinned after it
was killed.

Complete every request on the list once the context is off the HW, with
the same test as guc_context_revoke(), and the loop of
guc_cancel_context_requests(), split out so both use it. Otherwise leave
them to the schedule disable done handler, which cancels the whole list
in order.

Found with the help of Claude Code.

Fixes: ae8ac10dfd2a ("drm/i915/guc: Implement banned contexts for GuC submission")
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
Signed-off-by: Javier MV <javiermv@duck.com>
---
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 788e59cdfac9..d837e1eea3b9 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -693,6 +693,17 @@ int intel_guc_wait_for_idle(struct intel_guc *guc, long timeout)
 static int guc_context_policy_init_v70(struct intel_context *ce, bool loop);
 static int try_context_registration(struct intel_context *ce, bool loop);
 
+static void __guc_cancel_context_requests(struct intel_context *ce)
+{
+	struct i915_request *rq;
+
+	lockdep_assert_held(&ce_to_guc(ce)->sched_engine->lock);
+	lockdep_assert_held(&ce->guc_state.lock);
+
+	list_for_each_entry(rq, &ce->guc_state.requests, sched.link)
+		i915_request_put(i915_request_mark_eio(rq));
+}
+
 static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
 {
 	int err = 0;
@@ -709,7 +720,16 @@ static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
 	 * request resubmitted after the context was banned.
 	 */
 	if (unlikely(!intel_context_is_schedulable(ce))) {
-		i915_request_put(i915_request_mark_eio(rq));
+		/*
+		 * rq and the requests merged before it are on
+		 * ce->guc_state.requests. If the context is off the HW, complete
+		 * them all here; otherwise the schedule disable done handler will.
+		 */
+		spin_lock(&ce->guc_state.lock);
+		if (!context_enabled(ce) && !context_pending_disable(ce))
+			__guc_cancel_context_requests(ce);
+		spin_unlock(&ce->guc_state.lock);
+
 		intel_engine_signal_breadcrumbs(ce->engine);
 		return 0;
 	}
@@ -1959,14 +1979,12 @@ void intel_guc_submission_reset(struct intel_guc *guc, intel_engine_mask_t stall
 static void guc_cancel_context_requests(struct intel_context *ce)
 {
 	struct i915_sched_engine *sched_engine = ce_to_guc(ce)->sched_engine;
-	struct i915_request *rq;
 	unsigned long flags;
 
 	/* Mark all executing requests as skipped. */
 	spin_lock_irqsave(&sched_engine->lock, flags);
 	spin_lock(&ce->guc_state.lock);
-	list_for_each_entry(rq, &ce->guc_state.requests, sched.link)
-		i915_request_put(i915_request_mark_eio(rq));
+	__guc_cancel_context_requests(ce);
 	spin_unlock(&ce->guc_state.lock);
 	spin_unlock_irqrestore(&sched_engine->lock, flags);
 }
-- 
2.56.1

