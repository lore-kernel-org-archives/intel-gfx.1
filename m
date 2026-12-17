Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C095A606A32F
	for <intel-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 01:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jq71UzlS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A7D310EF85;
	Thu, 17 Dec 2026 01:31:29 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC44410EF79
 for <intel-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 01:31:23 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-387486ad5abso312811eec.0
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 17:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797471083; x=1798075883; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R1GI6TtKiXT5B52aBYrsFV3THG401+UgOxSwAnHv/k4=;
 b=Jq71UzlSr5dOkcUP+kuvRLBQamtkX4YQl1EWY1hvnNa6J+UHMdcrrJvqMhopaycBcd
 /p1jtYEzM+fDf/JOzp6E8bkeBGQNDxpEhIL8M/r+4MoFkrUlv/+WssRxlW4opxLCxrVk
 gNo8MY103RjOSvt6YfWe9V+B2jx7GdDXDJeEQoLvia65Wz6N39TOuQtaauSFy4jcXH5U
 BNoLUOz9wnvRihCyyuSOkflt3V4XU8SW39AiTAvjKKg0yUwHCH0+B05InJCyRs5IeWT2
 /Didu4hg+Bjb9+x+1fFmDLIvMOPdDtgGHkIvQquH5rwmsB1jPEbLDbPqs4jKfKNqm9aq
 1x/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797471083; x=1798075883;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R1GI6TtKiXT5B52aBYrsFV3THG401+UgOxSwAnHv/k4=;
 b=idfmeN4TFk71/juZedrFkBi01fDRewSqEKXrM0ETrrma1tT4BMybBN5Z/jhA8wE6m3
 cOKO+lWx+52CBH+hG2FY2+kOsLJK26miHnkvbfO+cjVqGCErb0+8nTu5WjzEoLl1k+qj
 JlbsS4t29PsON+FU8uKtJu6bz8BZ45Nxnn70w60JkfZh9NcUtEhwR5D5/0fLT1ePc+wJ
 jsaibGsimeuGaqjDTny44kAMzV1DSqZ1OZKjDG5W1ZAewMQepqrIPEmmaCqnLmJwe33/
 uNXoZ5yYcUw79E0xJRLWJX4DcMdynuILOGe3XDUsG6A1hRjtEXjAJnpbZgMQp0o6t0sI
 kqZw==
X-Gm-Message-State: AB4q+uHgCtOwA2t+LJUnR5zYQziaf7ufUa0CcOaNlIyA5mB7txFX3EHj
 UW2tTyvVgVDxW5EwgPC0qpGeypUI/iiF9MzkFNkhTMow3PQWeQ7UXLCHRt+3OQ==
X-Gm-Gg: AZFdTZdF4x1T4fdXUpU02xoy0jmx68OVMKOOSR+02gHbtGKhj+j1oesBim7n8aHuKbv
 8fflttmrsx8zCV2hEpTIlP4KgGLXPUplfACGpidW39Cy3cr8ScZpoAQBzggEZ0kZ6iOAdrUyTlA
 oh6do1XBRuM47Gkc/JGS1CgzhPeiTUE4XRxOR+QDHedTaMNgLUA33nY2/lP7f2mTbfl+d9wW+Fh
 xMGGuu9N71gnosDB0/2Ql3aLY5fkzgerd/9poJjIwTvDJtZK+iSION45e+tOqV+6fLDlCYB08D5
 smzcD+eAUSQ/B/x/yJaXWPEANa84mRxS37a27BJ/9RCZfYXcUG66rIr99+TQeBbc5h+rEF/O4B1
 X0jG93nPQBvDSJSeYYoKAEEnp9WaTfw6zNK+k5Un/dV8xVx/MYMrKmThQFvGT1CoGBh8co3cbBA
 lKZSt23dSi1Z3NqH4UgqaYMz987K6viSoT4Yty6H2Y5U10AhW0/syOBWeD/6hOsyAra+Qvj2Vn2
 FI/stqKpHlOK/u3hC0+YVSyD7E9YMtenvleODX4rfKKeG6wNHjDFzIPaPzye9LYit7vmoFCW9hi
 Q4jz4SZV4plnLpkenTZ+5CI7AhFls311Ew/R6UWWlIW/jAIOGRxHnsj542k6ynwEJLquR1Byf5I
 KCzWuxepWtUySr9x4nu9m
X-Received: by 2002:a05:7300:1159:10b0:389:ebb6:7d48 with SMTP id
 5a478bee46e88-38a72616d1fmr144207eec.22.1797471082955; 
 Wed, 16 Dec 2026 17:31:22 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a5e9da03bsm6426827eec.3.2026.12.16.17.31.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 17:31:22 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v8 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
Date: Wed, 16 Dec 2026 22:26:55 -0300
Message-ID: <20261217012703.54272-2-javiermv@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217012703.54272-1-javiermv@gmail.com>
References: <20261217012703.54272-1-javiermv@gmail.com>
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

Once the context is off the HW, with the same test as
guc_context_revoke(), find the last complete request of the context (the
parent, if parallel) from the tail of the list, and complete all the
requests after it, in order. Requests that arrive after the ban then
don't walk the whole list each time. If the context is still on the HW,
leave them to the schedule disable done handler, which cancels the whole
list in order.

Found with the help of Claude Code.

Fixes: ae8ac10dfd2a ("drm/i915/guc: Implement banned contexts for GuC submission")
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
Signed-off-by: Javier MV <javiermv@duck.com>
---
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 788e59cdfac9..ea7955277d3c 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -693,6 +693,24 @@ int intel_guc_wait_for_idle(struct intel_guc *guc, long timeout)
 static int guc_context_policy_init_v70(struct intel_context *ce, bool loop);
 static int try_context_registration(struct intel_context *ce, bool loop);
 
+/*
+ * Complete, in order, all requests after the last complete one of ce. If ce is
+ * the parent of a parallel context, that includes its children's requests.
+ */
+static void guc_cancel_new_requests(struct intel_context *ce)
+{
+	struct i915_request *rq;
+
+	lockdep_assert_held(&ce->guc_state.lock);
+
+	list_for_each_entry_reverse(rq, &ce->guc_state.requests, sched.link)
+		if (rq->context == ce && __i915_request_is_complete(rq))
+			break;
+
+	list_for_each_entry_continue(rq, &ce->guc_state.requests, sched.link)
+		i915_request_put(i915_request_mark_eio(rq));
+}
+
 static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
 {
 	int err = 0;
@@ -709,7 +727,16 @@ static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
 	 * request resubmitted after the context was banned.
 	 */
 	if (unlikely(!intel_context_is_schedulable(ce))) {
-		i915_request_put(i915_request_mark_eio(rq));
+		/*
+		 * rq and the requests merged before it are on
+		 * ce->guc_state.requests. If the context is off the HW, complete
+		 * them here; otherwise the schedule disable done handler will.
+		 */
+		spin_lock(&ce->guc_state.lock);
+		if (!context_enabled(ce) && !context_pending_disable(ce))
+			guc_cancel_new_requests(ce);
+		spin_unlock(&ce->guc_state.lock);
+
 		intel_engine_signal_breadcrumbs(ce->engine);
 		return 0;
 	}
-- 
2.56.1

