Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA78C606A31A
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 15:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWAV/E2W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D6EE10E7AF;
	Sat, 12 Dec 2026 15:16:08 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FC7010E7AF
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 15:16:01 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-38431138772so2550168eec.1
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 07:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797088561; x=1797693361; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vq3iWQ1RHoiC5UoZ1AE3QF8n7PxmT5Zkas+7MnDh7L8=;
 b=KWAV/E2WKH1CTn4JNEhLWKnZF8kOFUd64xNT60geapa+WnFYt2pX7W1Sx2jfw1dR9H
 SHn/7IxkcXlWjYiSpOlqo34Zr4dH9Il9d5Qr6EVT8yU2dmF6Mk6GFQtwrsy1zculhGO3
 l2Sr3gGc/dHCxlSBNYTesn3b3coNsKXRGZnkfxwpRxUfaqCUl4amebET5RNa4l8/mPoN
 7xaMz+ipcfVoM5s7QY7Iqm/lGqytbtZrquw1cbg+Yp8ZNMHGpoptMCAecfVtvLlVRgTW
 0HiNiYSM1pTl5vqNssJmuhxBGCjSe3YLiUsJ3KqINS4aBMghua74Gtw/CVl48RULgpSZ
 vuBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797088561; x=1797693361;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vq3iWQ1RHoiC5UoZ1AE3QF8n7PxmT5Zkas+7MnDh7L8=;
 b=CtN88Sj7Ar26yN8qb3MbRhIw8WEcSUePvzlU1wSnaMIFCvJJ8GveL5IAeQBX6I0N+O
 u6QIu+j1K9nF4qFrubj5opK8B4/gq2CgFPXraGWfdtZIytbVR1Gy6ujbgFSNSBWoMw7E
 mJS+KhQcdal8mhvepisVv58D9jpD+J/U6bnu3BHuglZeTWG9oeVtW4KwjC2bqBBRTNoD
 XyYXse2VhMcrr3B/zUFFohq2+UGHMyhsMjOPuH8IS8k8R1+fPnCiZBkRI+XXFSOkGD6q
 MvPv/JP+Lkwk3wzxWSMXzshx8ewJoTTa7/X3//UGVG12zuy3aRoQsMPsu2z8IbCFgrmW
 UiYA==
X-Gm-Message-State: AB4q+uFnY2Il1K8zEzSnWOlR6vXTPs+I08xdmNnzjI4QcLQHJrlGrzBr
 fDcVrJEoM100HLIufmcwaXQC+D6sbtNevfv2CQPMHFdL4jPBXqZ5AkhSEC0Pzw==
X-Gm-Gg: AZFdTZfSpNxY4cvnTM8EIr8P8GsYy+1zLxNo7YgW61f9a28wLOyopQ8SwQjEnshp3py
 h6/dxKdIvFjXPdPo4/kGqMXh7kfgoXgYnnL3037I3gXDH0OOLbx8QTivJVtiyO4NfCfykcFiVCT
 La5ryQV7k2EcZ1YyO6aafDnibkuOE3rK6d92DTesrY9x1r0+0PQ8KSUjNibYytGqAjp4EsBvUso
 kiWkKvCPfkkEzdv43QHaSDmlh/91zxQa2b40NnINQo3j/kkmMlxfJfkfZJ9biT6hID6sEsa5SeC
 BL8q8B6EvXnwJwR7L3ysMUQH5E5MkoAZzyCCwo6vS1tTE5D8P0l4mS7ud3a4x2wh9pGi8vqawDg
 Tw4rPHIsrhRETacsDWD7nm8xTWsz51e1MsaEPYWZsVKp741MAyxGc+t9J2SJlC+n6tuTqO5COrx
 CTdD0PwAgkKlH/Wok1YkyeuH8A1klQi19Hnu/AckIWQNZXa8tnHVAv592YccRREY+qHS8nt3lm6
 hFVjCcMqSirESHCdGe2zkDSAZplbxqxAUaFqYank3FtGdxlV6MsrjT4JGPSNmjsPxwAU3poASUZ
 w8pr1uzo+FVa3FFUIb9ObVeXoUqHoN3p5+ApGF7EyqWjqRrvu26qWw==
X-Received: by 2002:a05:7300:190c:b0:387:4f69:3c1a with SMTP id
 5a478bee46e88-389f61ee98fmr2162337eec.1.1797088560806; 
 Sat, 12 Dec 2026 07:16:00 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62215cbbbsm6488756c88.12.2026.12.12.07.15.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:16:00 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v5 2/2] drm/i915/guc: Don't unblock a non-schedulable context
Date: Sat, 12 Dec 2026 12:12:40 -0300
Message-ID: <20261212151251.34606-3-javiermv@gmail.com>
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
index d837e1eea3b9..9334cf7d66aa 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -3186,7 +3186,9 @@ static bool context_cant_unblock(struct intel_context *ce)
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

