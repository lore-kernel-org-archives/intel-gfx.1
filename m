Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41363606A320
	for <intel-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 01:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzyyckLX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D424310E4FE;
	Thu, 17 Dec 2026 01:31:52 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B0CB88284
 for <intel-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 01:31:47 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-33fb4680717so506820eec.1
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 17:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797471106; x=1798075906; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qVSoFd3MivNrKAqDMWhaDKZpXbtk0hg3TQbmqexB/xY=;
 b=KzyyckLXCwpm/zGroByugvIV+XovuwomMr/dazEA9ja2r5Whuwz3yQmQAQ0jg4zSz2
 br0OHnsDvqt2AbS8/O6XG30OGqI7Bp2f3mLDZpRhXg9DwKGtoXW5Psx0iXopTm6QZgfl
 Mz8+zlwfdTWKGuSqHA+Hi406/OEA7CDoKSk20xa6MiYnfZ/+uFzgGLl9pajBTJPUaCzk
 j/fvxNbhnxaJsvhmEjpNpiIRvcZoSD7RUj695UAoYZ732fTac+XMwnjFzxoJ+LV+ShG6
 Bvhdy9mrFlNvsuf/aicJ6sXBnSxPriae7iCJwN9/5NY1AQerqYgzp28cFMazTY/QopSw
 8zPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797471106; x=1798075906;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qVSoFd3MivNrKAqDMWhaDKZpXbtk0hg3TQbmqexB/xY=;
 b=lCf7jF9HS3pIT5piT5tKBuW6RLPnYol+YAR8bg0SHf1qXri5lex3EKM+sRqJii2hQX
 JYWipxUNrur1pdb/kVRchXJZOJEFr1/y3XJDFv3nmpenFnluIr0Yvyp/8WHuePrvCUMN
 1M35CMO1lcdhYeEof3Xr2Cm/0c/eHnMQPs0ZGeYsbDd9bzfl7/SYSfAlzH9WwPEn8Ykn
 ODl4Fdi5ccC56MQ4GmKqVXp0VygMdtCw/RGLCnRmrEUwHfhFJ4QxQWUDnbY7hH4Hgpgs
 qqC2aLR4PQxKoXNmpVSGsE+n56vR+teuEOCo90roeyZnrxdCGcMcNVJksKbx8NZJZayR
 3DBg==
X-Gm-Message-State: AB4q+uE4pKVpONBorzQbkf6JZ6sir7naD0W85xbQ0y00Q/cAF6aaucL8
 zwS20cdHt2NsK/FFb1hRMNCXe2w2vepxKhI8Or5KsUHXPUN7VWmww5V68+BR6A==
X-Gm-Gg: AZFdTZfVO81z2W5839VlNebXFIPdvpV/hHqn2jM8+Rtv8yTSGh4XP5uqBDnxiQN3+ci
 aeGyop9BhQC+vbYwle1njqqnk/jolTr5V3O36oy2qEQzElNIhy8MNoeFwjEsAAJOW7MuYy1838S
 nWf/FR9gSoKwe3NTmYUBLFlM8B+gwT7A6Kn1ZY6uqZ/YtbFWWnrWWRw6WXU/018WYmJ5AITudiZ
 4JQ+0fGliRssvy8ft4/UhHKgOcxuI8WHzob+CANRq5WiqUVqMYPXF7IWtAYpCbzj2KHVIJzhJ4N
 h9R6cGa0buUr5hEQS/+4mHwrfEzlqmz+XobZBUUEfG6j9RV8PwmZFMRrsGmw5g9mc90EKCIyejf
 gg/kUC9ElcEUmUemHRVpnrdgs/N86Fyu2tR3fv2C1BHOie8Gw1O6QUMxCTtAxnqHI2KH1nDSidL
 L3sVoabhSCRaSZ8CRu8DyKhEglhN4nWukrpYhKiVnxUM8bbzLNYFFokjzzBqQpr78G697NTrYFB
 adoQqmWFYi/x8NHVuEXLFWCmM17NqK6d5bU16tSE9nlA1ejAk5QQYFzxW4zLVZpSnHdybjV3vR5
 B7kEVha318ZQBO7PFZ9UM6jhkMuX2FvGoeKcCPp3GAQirfcxOgfKI3MEiYzElEPNIoQbCcoHteI
 =
X-Received: by 2002:a05:7300:6da2:b0:386:b826:3f9 with SMTP id
 5a478bee46e88-38a7259ef93mr191069eec.7.1797471106196; 
 Wed, 16 Dec 2026 17:31:46 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a5e9da03bsm6426827eec.3.2026.12.16.17.31.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 17:31:45 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v8 2/2] drm/i915/guc: Don't unblock a non-schedulable context
Date: Wed, 16 Dec 2026 22:26:56 -0300
Message-ID: <20261217012703.54272-3-javiermv@gmail.com>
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
index ea7955277d3c..5df70c4d08d7 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -3195,7 +3195,9 @@ static bool context_cant_unblock(struct intel_context *ce)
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

