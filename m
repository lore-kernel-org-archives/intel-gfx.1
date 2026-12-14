Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DF8606A31D
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 23:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdgGGot8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBBCB10E300;
	Mon, 14 Dec 2026 23:42:55 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28FB710E300
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 23:42:50 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso208410c88.1
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797291769; x=1797896569; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tbQFrLHajfPdwnKTRIf/b/gHzD3nC+QVSlQ1q762qMs=;
 b=rdgGGot8E/yYYGkoye69WmOuhzkfqPpvYALGqxDR/3UL+yEoQKB6DVqfc3lnmMK7wh
 2twON8SHbMq+Zohv07CHP31wjRNJh5hmqZrjpkS/3HOZer/g5f7UK8ySmIa3JL0fbn4K
 LzKNLe/c0IWnaEudOdY7AbWNsTlWgghpumc5enaxxsYSdmNb4SLY46gp7usW9HpnRCD7
 surnMfcjbRWLiewRfKPE3TZSlUX4KSweY0XBeXf0EAjITFOIAu3kKrInc5Whqb0vxSHG
 9UqbsqDUuQueOxUF0Pw0y1X95X+jqsC+TNrjEAbnjWZhrxAB4zLuKqiKzxoHiIVESQNM
 G4vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797291769; x=1797896569;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tbQFrLHajfPdwnKTRIf/b/gHzD3nC+QVSlQ1q762qMs=;
 b=dXJ13jf9sRX8pwPJRUrm9a6LfwL+0T668MEhLWNjbGgiQMcXDsUin3hN3U1ruUKEBY
 HNBb7U1hhKbBGUKcTGC3qc+ZWLJUumvstDHhOoKgn+lpUDAu+iFqUxHmDkyBktbRoVvP
 2cihkMy9YluImj4iJjJXP30HBQzRYEAnTZf7CziXVhDcc3OxzStdXisyFsW8Q7Effrvo
 LDGyArUDX+lr4JDHnfKuXrPfAKiXpDvVPWM5I1o7UblW6YZ2d9T7ZrXfhjVqmDh59Hdq
 MvZokoeM7pepNEW3MljfQhTofYdp02+NQHKk0uyDDP2d0NQ+hs6VO/AADLrP0cCpcaOT
 cALA==
X-Gm-Message-State: APuU4Z8O85P+Vyn3hyuvlz/DyedHuC8A+FMObtHgxsqVySNz7gEirRbc
 RHDbYsrn/d5XPoOVIMeTVOB1AXaU8NCw+lFz9b1Ma3RnKvcQcnWefSiwxDRf6g==
X-Gm-Gg: AZFdTZdxs4w7mQ9CCHtXrFa2KlwUMq33AmXv50AWVgm6Ayapq0arLq9DTfG/VCx8SKw
 lsj50nt0BmBAkNRyzdxTQjyO6zPwLpdvQHjaG0BUey8EQRQAQSwinMYyRtysG1Yu5SvSNqeyylE
 Q8jj2VBZRzqJpF6DOiIFIVHwscyaZ/mn44/C0ihKiiayxJoR5gYKP4LeN0UseysipLj3mOFO+ms
 HShGKj1MNzh3zLFV3SZhTsSJWN9+LOvC4TzaRcNDTf5Hv5Ark5697dmIVT7iTJJo5BQ6mudnK9/
 zRggUIb4RFRQTmpSZ6Qc1Hkh0HbgS4EvnWudE3UQCPMnkCLzQxi+aMrQR6FzaB53+o3xf630z2p
 lXTWv3LyHJt0tTEXAGKUTSO5fvT1O2R+AoGYSoED5De7uoCfOcMmv34yYkuwaZF6Y0OYbsJhvB6
 EjFVjr5e+Y9UHC5X1nHFSF/JEHTtj5Q8MdqrTkyxLqd6MizwXlAfoaMp3WB1M0sijO+mSqZSPX9
 EG8VIk/utCBKEiWxLLXP6iY9Ry2Mk1Yj6fxWz6Klp7zjatKoibNqvIuRdIHmrpvMiAc62UjvzzA
 Ucc7cnEUxlN5mtd0OIEDT0mjRen6Ce8qWaENbmUrbvwhZAxMZ2MQ5g==
X-Received: by 2002:a05:701b:4503:20b0:1b7:721e:ebeb with SMTP id
 a92af1059eb24-1b783beeaf8mr162523c88.10.1797291769289; 
 Mon, 14 Dec 2026 15:42:49 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm256416c88.2.2026.12.14.15.42.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 15:42:48 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v7 2/2] drm/i915/guc: Don't unblock a non-schedulable context
Date: Mon, 14 Dec 2026 20:38:56 -0300
Message-ID: <20261214233921.100738-3-javiermv@gmail.com>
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
index f968d68aa21e..59e369c48798 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -3211,7 +3211,9 @@ static bool context_cant_unblock(struct intel_context *ce)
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

