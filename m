Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6D3606A688
	for <intel-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2t1kto6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22EF710E3F6;
	Fri, 18 Dec 2026 14:12:10 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9980C10E3F6
 for <intel-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:12:04 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-389abda70cbso2840893eec.0
 for <intel-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 06:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797603124; x=1798207924; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g/Tm8NuEdjPfZHawHLkU87SMoP7zTVE4+s4H0GwfD8c=;
 b=O2t1kto6Y9sid05fwhCB7QmcMH5or7sQbKvUntR/y+9Vdtc+m3NilKvJI2zzlxo1F2
 3525aqZXDmAF/RNleAlGzDeRs6ZnvFZ5PAYXS4pdnzO89rPemFCust6vmzJzNjm3akFG
 Ix0BpwtxsXnPP8coDUNBpOh+YWJ6+zux+D/qk3JGZ2zgOK5yRFQ8bzzJ7IGtjgAY0M6N
 C7GafxCJgy62JABU8dfrUPV4jT/Itz41r1vXeSZ7RjnO12SKqCWNe+1LK4dM0SyrvMLu
 x9Tt+47CMg0kVGWXTvpP8oaC0tbUvh/tQGKsNv+aBuyR0daRxprD+waMhX/7c7lO5VSq
 HWjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603124; x=1798207924;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g/Tm8NuEdjPfZHawHLkU87SMoP7zTVE4+s4H0GwfD8c=;
 b=oSVemRCGSy5IUmjGuUvgDmldtTEfVEXJs8DwkGDULb8+y1Qna1flauXp9X8pnVy4hR
 TbEMQWeDSb07CpMgEpt6o99DVk7Q4gkxZj7Tl6Do3PVgyl2WbYN+k8IqpAdoYHzwBh8D
 +8232S4ooP/rMaComouOAzlE/CGTqbTzmYE55DNY7dGWJ1YVX6m6Vy6BHKeFfMxU525G
 jGVDCyxvp5qeJy2KLJlgoVuGFqQL5c1Uq3peJs8Vv5qmfcop5bh8DZZzcsgzECzY5oIy
 U0MFLOb1qiJie/ldK1anyNlSZQpARE3rvvP05G0lax9AVGGzgB38qa485pZ0FnCft4Zd
 wHNg==
X-Gm-Message-State: AB4q+uE/VwB3WSxolyohRkm3WMn+neD7Y/1T+cOd5saFRWfsfjLXfOwX
 wPru52eqtn+0xEF7auU+f0Jse2AfPEoIo40ngYtyTzxmgUaKryoEDdGNlvP/ZQ==
X-Gm-Gg: AZFdTZcP5MSwH772y/zReAmha36VAgtkgPzgCCs+bgeRm1cmdeVj9eiZhOmC4HoqAsp
 Wca+bPK1GQ+AMl92wb02CNnOz9SnPxDlo0yX7D4yLpEfUuxH7BeHpjMKSkvqS8FmPyNR6hy/ZzH
 80JeTLJCEOIpd12aEyStmF1MgAH/iQOrSeAmTpzrE+OW0+mWrpRQTP4UYK2LrDk5hMt5rvg4iN1
 axT0Jx8qxphgyGmoTjYxpJG0CPVWdc13G4ye4sHUlYi2DOtnK8070ohe4V7r497fqhByTx7RqaI
 QqZ/R2kTSfSD0vB/o339oSefmud3DZoFT5edB8Nwq6x4KTOnYOrYqq7P0HXr/92OptgVgJnpql2
 xBtYeV5CtzqetwPtGk9pTfZCAdvI+OeqhUNFly8tfE/K8zg+g0A/xqnVZIPNyfo360KawrcRDIM
 JoW80qfGTpkHrtoeVJ5BnYH9eh3plQgt4j10RPMGxKKY1x9euiCn9i3dk+ksEJA/wKsxaSIe4F1
 qZxIGwaxUhzRziPsGWu9On13MqIBDrq3az0T4EgG+ZIIj3bH6V/XPoXztuxUlZ7Ml1O9mSY9sBc
 iK6VRqjCMLRLmK8BanjK3VabfrQqqG5qVh0BRt+myNgBbX8JQoMEALS0C+YuH1D2zX6KqmPUPP4
 =
X-Received: by 2002:a05:7301:1f10:b0:38a:5af9:a948 with SMTP id
 5a478bee46e88-38a84d5066dmr2894760eec.10.1797603123676; 
 Fri, 18 Dec 2026 06:12:03 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm28201996eec.28.2026.12.18.06.12.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:12:03 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v9 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
Date: Fri, 18 Dec 2026 11:09:34 -0300
Message-ID: <20261218140952.64425-2-javiermv@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218140952.64425-1-javiermv@gmail.com>
References: <20261218140952.64425-1-javiermv@gmail.com>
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
passes only the last one to __guc_add_request(), which marks only that one
complete when the context is banned or exiting. The earlier ones are on
ce->guc_state.requests and need the context to run to signal their
breadcrumbs. After a full GT reset the context is unregistered and never
runs again, so they never complete and their objects stay pinned. Seen on
ADL-P after a GuC context reset of a Vulkan compute job: the client waited
on its fences forever, and 7.5 GB stayed pinned after it was killed.

Once the context is off the HW, with the same test as guc_context_revoke(),
find the last complete request of the context from the tail of the list,
and complete its requests after it, in order. For a parallel context, do it
for each child and then the parent: a complete parent request doesn't mean
that its children's are complete. Requests that arrive after the ban then
don't walk the whole list each time. If the context is still on the HW,
leave them to the schedule disable done handler, which cancels the whole
list in order.

Found with the help of Claude Code.

Fixes: ae8ac10dfd2a ("drm/i915/guc: Implement banned contexts for GuC submission")
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
Signed-off-by: Javier MV <javiermv@duck.com>
---
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 44 ++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 788e59cdfac9..c1b6008605af 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -693,6 +693,39 @@ int intel_guc_wait_for_idle(struct intel_guc *guc, long timeout)
 static int guc_context_policy_init_v70(struct intel_context *ce, bool loop);
 static int try_context_registration(struct intel_context *ce, bool loop);
 
+/*
+ * Complete, in order, the requests of ce after its last complete one. They are
+ * on the list of parent, which is ce itself unless ce is a child.
+ */
+static void __guc_cancel_new_requests(struct intel_context *parent,
+				      struct intel_context *ce)
+{
+	struct i915_request *rq;
+
+	list_for_each_entry_reverse(rq, &parent->guc_state.requests, sched.link)
+		if (rq->context == ce && __i915_request_is_complete(rq))
+			break;
+
+	list_for_each_entry_continue(rq, &parent->guc_state.requests, sched.link)
+		if (rq->context == ce)
+			i915_request_put(i915_request_mark_eio(rq));
+}
+
+/*
+ * Walk each context of a parallel context on its own: a complete parent
+ * request doesn't mean that its children's are complete.
+ */
+static void guc_cancel_new_requests(struct intel_context *ce)
+{
+	struct intel_context *child;
+
+	lockdep_assert_held(&ce->guc_state.lock);
+
+	for_each_child(ce, child)
+		__guc_cancel_new_requests(ce, child);
+	__guc_cancel_new_requests(ce, ce);
+}
+
 static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
 {
 	int err = 0;
@@ -709,7 +742,16 @@ static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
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

