Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268D3606A31D
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdZzjd5y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8E4710E17A;
	Sun, 13 Dec 2026 20:42:04 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 328DC10E17A
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:41:58 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso6971138eec.0
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 12:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797194517; x=1797799317; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N2Uv+7WTU0VnmWgGoiqtScaWVL58cnoPFEF4YvwD8lY=;
 b=TdZzjd5yildx85lIG7GLE43u9jsJE5XcJuqdZYWT6MxzcqQjrPmaVoFdBwUf3PtGjw
 V8StF10/YVFbYawQnwi0Q8ErhQD7v2kYW64s0klMf6KFGr7ww6CwVrsVrHyEF0/Mz6PS
 jNbm1RJ39dSlw9UYkyR5eiIZeAXo/gNOyZSgB3E6y5r7fK2BSW93tustSVMfsT4ONUjU
 g3KZ8uMBSkP8EVFElyjwCQsFlTi8HDdfc2rJ4SyY6k4HMP2w/as6mB11Al9ZwpE4wTPU
 8r8pGm5TzGicuHt6IRetFH04+rEUEsgY7YmG2KvxW1K3S5RR3QyXBSwtCvKHoEJDruTu
 rB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797194517; x=1797799317;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=N2Uv+7WTU0VnmWgGoiqtScaWVL58cnoPFEF4YvwD8lY=;
 b=PRkjVqqk1v16B+HCfZ8G8HUlSAQjvEPFCdH9P90lLc0LN4B+XV/SFNlrioQKWy+7N7
 vTN9wkx2WOIYS96XXonbj2yCcHEmx0kA75YgkVJeCo0Pu8RI7xT3dXogc4EyMHEjabpE
 /RSxBCKlzKzUSQn8NOqft9GkVLMh4xxso7pzIanoPcO096yOhCz9J20CZVsa06wGdTBD
 /ySmEEju0qhCMr1DylfcbIT2iNLuMEPPbNO45dr81pXk1Uc0CSpg8bVauO2b0h7ug90O
 ODKzGD8HKbBJL9VQaOo7G7/BhzeZ1gY6jtLLCJCswSMd4bX6887Pk05VguBu7cRyrOxY
 OKuA==
X-Gm-Message-State: AB4q+uGS0wyJM+TYkvGan5Z/4mPoFPwxQK1CqOMUTTZrQWArpl8oTlO4
 VJXWgbGZsAgxVu1lek+qLi2HhBUbtEub4cv47Ku5Le9yLhv1Bv0zBNamrTqI3Q==
X-Gm-Gg: AZFdTZfnaHTC+3rnGrK9YOWWW6DzhZGwFGcl8QhHzT2h7UMf1z1xk8sysD+vNyCSX2M
 rZ2Z2OtVvxQZl/jUMXOV08fiszdurp2nlj5CzqCKJW7MocsP5JfmeLdpan1cquo3ohz6ZqIsfuW
 iwYinKGNtzRumFTAFR6UUmpKCO3RRIHEQEOwYRAdlZzA9DVsGakZBqm8N/yEvq5/uOG6SF8jdWC
 8F7dudBg9dP9LB/PzZFeW81aqsGzqxbuawF6+sTX/Ba7tg0KK4HJJ7w7zR8kJC4t9XpU2TJ5djS
 K6GH4isZCcx96u8wf1dAxtQCV5c3GeegoxlPtBTNITtxzJnjCHM3kGzHnCQS8Scl7Dx/222/0nn
 Rxm+P8V85a5ZBxOFnlFwdlUkqgA1N6Y2WG1AszNhYbTc4cRZzgdCxsqpoGgkn0PdmYLzXwfvF28
 AhhI1+8uf20ZqSWCLEeinBKiiGT+YRlMHwXMmi+ejn8wkeS+5eSLGNR7XAes3dOF7s8iBCZcJCL
 c/fBDytiYPxZ91NbX4lmPm/u835EccGD32mEsds827Ty9JnZKccmU5dQEO+in6fg1WHcm07Km1L
 DTwai8imB9b9OHbCqp3FvEq1KwioCvmQOt2O5+eE7hszrXMvRFjAGQ==
X-Received: by 2002:a05:7300:1488:b0:389:d1bd:4585 with SMTP id
 5a478bee46e88-389fc98f94dmr5712209eec.40.1797194517464; 
 Sun, 13 Dec 2026 12:41:57 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76ad6d9sm32017152eec.15.2026.12.13.12.41.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 12:41:56 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v6 2/2] drm/i915/guc: Don't unblock a non-schedulable context
Date: Sun, 13 Dec 2026 17:39:30 -0300
Message-ID: <20261213203942.26168-3-javiermv@gmail.com>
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

If a context is banned or revoked while guc_context_cancel_request() has
it blocked, guc_context_revoke() finds the block's schedule disable
pending and leaves the cancellation to its done handler, which clears
SCHED_STATE_BANNED. guc_context_unblock() then enables scheduling again.
GuC resets the context at the first preemption (1 ms timeout).
guc_handle_context_reset() ignores that second reset, as the context is
not schedulable, and on ADL-P this ended in a full GT reset.

Also check intel_context_is_schedulable(), which stays false.

Found with the help of Claude Code.

Fixes: 9888beaaf118 ("drm/i915/guc: Don't enable scheduling on a banned context, guc_id invalid, not registered")
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
Signed-off-by: Javier MV <javiermv@duck.com>
Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 8b3633cb9dd5..e4205db334d3 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -3188,7 +3188,9 @@ static bool context_cant_unblock(struct intel_context *ce)
 {
 	lockdep_assert_held(&ce->guc_state.lock);
 
+	/* The sched disable done handler clears SCHED_STATE_BANNED */
 	return (ce->guc_state.sched_state & SCHED_STATE_NO_UNBLOCK) ||
+		!intel_context_is_schedulable(ce) ||
 		context_guc_id_invalid(ce) ||
 		!ctx_id_mapped(ce_to_guc(ce), ce->guc_id.id) ||
 		!intel_context_is_pinned(ce);
-- 
2.56.1

