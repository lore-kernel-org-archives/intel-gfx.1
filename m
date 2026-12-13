Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BE2606A31D
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKfr+WHg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7444F10EB40;
	Sun, 13 Dec 2026 20:41:34 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AE6010EB40
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:41:27 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-33fb4680717so6808685eec.1
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 12:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797194487; x=1797799287; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rpp68go7glnwhelXBdBGAh8mnbYDCYpbD2KlIUApX1M=;
 b=dKfr+WHgY63TCl9+d7azoexy9GP5fl7AN0GzsYiManK46sWzaihdBe+bkOhfKvSPyy
 As5e2XThki8Z87Hh36JsY5Oj3t3/xoD28xMekzYZ5QJ3+d65WEBHAo11C06r9x1Ovz2t
 0lHnw8VCy9oDU9n283aGh4pzludpLkYKIvTOG+9nmZO62byQ5lNDwefE6raJMqKc4Tup
 ZRSTLEXxJammRw+RfoLzTYst7rXJ9FDURXvk+Pck/VTul/stGq6ADE+EaaUmZ/lyZCjc
 WksCDXLmnzVsq/YfGQ+hIpAnxlDDWTiEcjMtWkFEZBRcT6hQ9lmtavh9CMRniBAuzb/S
 vVZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797194487; x=1797799287;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rpp68go7glnwhelXBdBGAh8mnbYDCYpbD2KlIUApX1M=;
 b=i5KcJP4GC5NwQ24IzglPbrSbS5RqNJjdJLQI5X01XWkEMZqOtcq1kDVYSkD+zxLWrN
 y0wfi0ex1UNLInFbYDQ76xQf2Cbuu8kLA4h/zeKTTJ5d/JjJqqsO6wBmJi8VE9eDAi7C
 CCg5+SSMSnnRyC+dE2pjhxsh0/j7uKAPpjI5rVtfbaGMMnOeSP5sgBaJU4qMKqh0bqKf
 d7sr7Kn6CVTHo7hS2ywJ0OTwe5V88BaA7bYpPca/+/LMuhEFZ5IjKzmP4DMiwFms0EWT
 jPur1gbkeRJU8dxb+pz7ScK5/aSPIEkWM7e2iBSZeBHY8mxwZcQ8IPARiLMefzhTDA+B
 Lyeg==
X-Gm-Message-State: AB4q+uFMwDs47PUjl4m9j3mURdIeAPXqGNJ4ybqsiAStN+Bd8iX19sxH
 JSNfyKW2wF8JzD6vihQCf3D8tQNm4RkeaM43TZeX6VRErP24Zoa7Gt3qFroGtQ==
X-Gm-Gg: AZFdTZelNwnjXhWUpAEe//Hw+Jh7rlFyNJr5LApIJS7SK7X220KIY817CcXl1lEhuQK
 QYe1NEf1QKON6ij2fxewIdZmzjuNqHVEZUVvW9pLXRCOWklwe1T7bPW9gYH97woghesLYvNrRh3
 r7/9fuycNuosoL30NVlV4yEBod0vJgDtjQT+6rs9n1Di/qdGgRDkFtfb+jiDKuv3m9mtW7OMHze
 UlGPeaakMod9O5iB23yv1ZVHNuo1FXRVrxaCzF0mwo+4eeIwKu7WSBvq82YQVlgtKMG8elyPvJe
 jF9Lwd4+s4k30+PdiFaNZOYdi6Q//RoQ39afN+PcHfeGfj0aPtvs1+JNksKAMXcqELaWYf+TJXy
 WCMZmgNtoFZ7b4HEpFJqTfm1EK5oLQyZmrPtGInJMVEO/CTqD3rJQuUGiBXbejmZS/Gyu4CkUoi
 k5LZlwpU+p18b/gNXiFiqwWWZbZma5GdbhgE4fQEr6QWg8c489UNPpDHCYcKiNyce82pU2mVgGF
 BxaKTyrjM/x94K/nsiINkqtfY/uWPe/YI1E14f5zKnzkUyWxyEUMixniQzXs+q40BhoOlLDwkwY
 cYSokpmKsPJZtWFxIdtEXrdrpz1BFRIY3pm6dgks58mcH3zNwSihOFLh+uhMbHZYDOsFu/z9DZk
 6
X-Received: by 2002:a05:7300:818b:b0:386:c990:c5a with SMTP id
 5a478bee46e88-389fc99d817mr5583662eec.40.1797194486777; 
 Sun, 13 Dec 2026 12:41:26 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76ad6d9sm32017152eec.15.2026.12.13.12.41.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 12:41:26 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v6 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
Date: Sun, 13 Dec 2026 17:39:29 -0300
Message-ID: <20261213203942.26168-2-javiermv@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213203942.26168-1-javiermv@gmail.com>
References: <20261213203942.26168-1-javiermv@gmail.com>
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
the same test as guc_context_revoke(). Walk the list from the tail and
stop at the first complete request: the revoke, or the unwind of a
reset, left no incomplete request before it, and a full walk would cost
O(N^2) when many requests arrive for a banned context. Otherwise leave
them to the schedule disable done handler, which cancels the whole list
in order.

Found with the help of Claude Code.

Fixes: ae8ac10dfd2a ("drm/i915/guc: Implement banned contexts for GuC submission")
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
Signed-off-by: Javier MV <javiermv@duck.com>
---
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 788e59cdfac9..8b3633cb9dd5 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -709,7 +709,27 @@ static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
 	 * request resubmitted after the context was banned.
 	 */
 	if (unlikely(!intel_context_is_schedulable(ce))) {
-		i915_request_put(i915_request_mark_eio(rq));
+		struct i915_request *pos, *eio;
+
+		/*
+		 * rq and the requests merged before it are at the tail of
+		 * ce->guc_state.requests. If the context is off the HW, complete
+		 * them here, newest first, up to the first one already complete:
+		 * the revoke or a reset unwind left none incomplete before it.
+		 * Otherwise the schedule disable done handler will.
+		 */
+		spin_lock(&ce->guc_state.lock);
+		if (!context_enabled(ce) && !context_pending_disable(ce)) {
+			list_for_each_entry_reverse(pos, &ce->guc_state.requests,
+						    sched.link) {
+				eio = i915_request_mark_eio(pos);
+				if (!eio)
+					break;
+				i915_request_put(eio);
+			}
+		}
+		spin_unlock(&ce->guc_state.lock);
+
 		intel_engine_signal_breadcrumbs(ce->engine);
 		return 0;
 	}
-- 
2.56.1

