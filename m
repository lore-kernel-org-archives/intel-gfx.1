Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88296606A321
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 23:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQ/wm+LO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F84310ECD9;
	Mon, 14 Dec 2026 23:41:14 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2142310ECC9
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 23:41:08 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so192147eec.0
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797291667; x=1797896467; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yrqsp7vDBC2s2FAaMMtJ1Y7YtEZ4YXJxVeTeO1XlhkQ=;
 b=yQ/wm+LOjYEgSpQWFnv1CJAB4wHu/RP486Oje3mWj6mKxg7Ado+qxlHkWHaw/7Ke9b
 ED1w75WXCPPCpQuCaK6gUtnoHbJOzIwjKOJJjntCdVYKtIz1rBgIyjc/391dy9ct6wLH
 bpu6DnSF6RYTExMUd2QMUd90Yov51lEKYn6ZpuIUH8mMrisSlhd2ijNRCwQNLZfZ7pRv
 sf0kgJ62BVwu+SSavQjis4fgj5jmLbjBRqhm9B0mvjpF6CUsF4wNq3Vq+nwK5BMbdVQ1
 BT/OTV3zCVkV0xNwlrm8kosUZ/EHpkxZGDo6Jj89W/9k9BLt0vz7btDuqwIM/adD0Ple
 EnRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797291667; x=1797896467;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Yrqsp7vDBC2s2FAaMMtJ1Y7YtEZ4YXJxVeTeO1XlhkQ=;
 b=qOGkExsBay/aBOS1qmgtJJCD+vsJbpAucBhdDBxU2xkQvfpG0UjItyyqJpgzt78XQx
 805TW6jjtUYBV5KY9SqAoueA2TEcYSBju/u/OtxY0sgaZEswlBKfpjxAsOFlBNf18hKI
 FizORrZ3pWudh+GQ7smy9/lbZtVdS73hIZ48VHcLTBh+BIT0ZLk3RcZRQ+iKOvV7sSxJ
 XCXKWC4fPIWrfwj4nRBcfdgNSMiPyQo5N5ClTRwgJ6TDxH2lGx8Ad0GwD+/57ViDdJSD
 QARHkbPNrcsPIwOvK4Gfg/27dhqJ4lxOPPeqdDUbf4H2p/kCiwCU8DKICqyOwgxkwXE3
 EWRQ==
X-Gm-Message-State: APuU4Z/xta2s5p2cHyiXvV6LyMQ6LeOpXqTEf+OAXGgq4kCI6zS7UVf2
 6c8mzlWwOCjreQf6pC0CJlhDlsA8BMoprzRp/ylBdJ+bJUljCPLBivrI8HL1Ug==
X-Gm-Gg: AZFdTZdflnF9eF9Rzz7ggg8mLI4InJDuRDBMGwUnkbY8dDPU96qD19FulK0VDqwhgva
 RqaUBp1k1IgY9yfeQ6JGcoXJ+T7AqlRlhMeRnO0Xhrz+D8TfNF3/mxcWTPAR+JgSXylrJJ9VN4T
 sW4zEgLFVr8wLHFFYKMYSd8xjmgKAelvsK5Mp6BWNmGuFnpV1YfbP+tmOULV4TawQRD2vys/0r5
 fYaB4jQu3U7WNzadtGzxWhiGz1m+rwcH67ZvRHDGhgV82BaTG+lw61KEaLJyemfVdEIYfLG0JID
 omn6KdtdXejF60sCq57wy2isWdrSccM4yMvY5C+7imFOWfBDLgwfiQgb3zrsjGJ0XCiH1FxCYH2
 Uqg9pUapnYD+DvNArxC89QJWL7G+W/43zBtt6FA9xhWRTUQcUtGrX/6LbN3H+PbEYQjK3awQUJh
 TyzwV3RSDYAQaddzJkZOCosJ4UlIQV0MYGX7TTsO/uDRXZFogK4XzSrTEItiK2FRzqaWWJbNzog
 Nd3IbwSnrjrt80943uAlQ0vA89Mpb6Z8D90kWZ4NVphEWiZHmh07WPIUmLYBu1L7ZN+nnobCKDG
 bu3Zk6QS5o3jdZV8FukqgQSiojmJwPnUqeGdGiFiL0w/m5iaFJnAUg==
X-Received: by 2002:a05:693c:3944:b0:389:c077:ce9 with SMTP id
 5a478bee46e88-38a40aa12dcmr311181eec.10.1797291667116; 
 Mon, 14 Dec 2026 15:41:07 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm256416c88.2.2026.12.14.15.41.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 15:41:06 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v7 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
Date: Mon, 14 Dec 2026 20:38:55 -0300
Message-ID: <20261214233921.100738-2-javiermv@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214233921.100738-1-javiermv@gmail.com>
References: <20261214233921.100738-1-javiermv@gmail.com>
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

Complete the requests on the list once the context is off the HW, with
the same test as guc_context_revoke(), in order, with the loop of
guc_cancel_context_requests(), split out so both use it. Requests that
arrive after the context was banned find the earlier ones cancelled but
still on the list until retired, so a full walk for each would cost
O(N^2). If the first request is complete, complete only those after the
last complete one, found from the tail: the revoke, or the unwind of a
reset, left no incomplete request before it. Parallel contexts keep the
full walk, as their list mixes the timelines of the parent and children.
If the context is still on the HW, leave the requests to the schedule
disable done handler, which cancels the whole list in order.

Found with the help of Claude Code.

Fixes: ae8ac10dfd2a ("drm/i915/guc: Implement banned contexts for GuC submission")
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
Signed-off-by: Javier MV <javiermv@duck.com>
---
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 51 +++++++++++++++++--
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 788e59cdfac9..f968d68aa21e 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -693,6 +693,42 @@ int intel_guc_wait_for_idle(struct intel_guc *guc, long timeout)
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
+/*
+ * Like __guc_cancel_context_requests(), for a context that may have had its
+ * requests cancelled already. On a single-LRC context the revoke or a reset
+ * unwind leaves no incomplete request before a complete one, so if the first
+ * is complete, complete only those after the last complete one, in order.
+ */
+static void guc_cancel_new_context_requests(struct intel_context *ce)
+{
+	struct list_head *requests = &ce->guc_state.requests;
+	struct i915_request *rq;
+
+	rq = list_first_entry(requests, typeof(*rq), sched.link);
+	if (intel_context_is_parallel(ce) || !__i915_request_is_complete(rq)) {
+		__guc_cancel_context_requests(ce);
+		return;
+	}
+
+	list_for_each_entry_reverse(rq, requests, sched.link)
+		if (__i915_request_is_complete(rq))
+			break;
+
+	list_for_each_entry_continue(rq, requests, sched.link)
+		i915_request_put(i915_request_mark_eio(rq));
+}
+
 static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
 {
 	int err = 0;
@@ -709,7 +745,16 @@ static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
 	 * request resubmitted after the context was banned.
 	 */
 	if (unlikely(!intel_context_is_schedulable(ce))) {
-		i915_request_put(i915_request_mark_eio(rq));
+		/*
+		 * rq and the requests merged before it are at the tail of
+		 * ce->guc_state.requests. If the context is off the HW, complete
+		 * them here; otherwise the schedule disable done handler will.
+		 */
+		spin_lock(&ce->guc_state.lock);
+		if (!context_enabled(ce) && !context_pending_disable(ce))
+			guc_cancel_new_context_requests(ce);
+		spin_unlock(&ce->guc_state.lock);
+
 		intel_engine_signal_breadcrumbs(ce->engine);
 		return 0;
 	}
@@ -1959,14 +2004,12 @@ void intel_guc_submission_reset(struct intel_guc *guc, intel_engine_mask_t stall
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

