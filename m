Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD5F606A334
	for <intel-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUzoALx/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 115D310F203;
	Fri, 18 Dec 2026 14:12:36 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF41710F203
 for <intel-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:12:29 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38a456f1491so5698629eec.1
 for <intel-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 06:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797603149; x=1798207949; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rRAcEpiuERYx5hVfmEk4jNXiMsqG9G/m+B6Us1zRcNE=;
 b=CUzoALx/omAopQIGXYRS1r8BqepZorPBwLeX5uqn0Zb59E562zEXaxs9WUM1AYUy6c
 NQXThkJKGEmRIMsPBFw+stOOv4RoyIdAOcfXfn2Oku7n6r4sZV4Jhe+Id77H08dpXhyg
 aq4v+G8NJ2aOVym+23AACJQdEuvUDM8++dGW9XwWH6vFEqC2MHScs+OIppgSFaRv7rKO
 y6/tGPWsU3T6RYGVCNV5FNBaaf2y4f7ox8UL2iInKBBT2T8EYpntrP+rX4HUpewcTVRJ
 IB09zEWUCiGNJT5VGUNCzM4jyFsgyO+ja0EuBf1oTMeEZAofK9xRsKYPP4ts8x20o5Ai
 RnVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603149; x=1798207949;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rRAcEpiuERYx5hVfmEk4jNXiMsqG9G/m+B6Us1zRcNE=;
 b=iJefcfXKMBy25YCBIq3ZS4cLollk6br0AyD94ryD/Be6uq7zmoup173EULEdG/TzqZ
 QT9QokZsZFvlJC+OPH7cBwsEIIxXPQTIZUSI/NdKplFMkkecOLh+8FQ+XRer4pxlkVTG
 Gfb/bS2ABa0nS17rZm4OcdK5rs8sjyT8R6xtYHs1xulSIZ2iuRr08cP6G2D2juBwjhKp
 SFXlrBvMxz72AJBH909SjXJgmd8C8X4sYh5IBjbkzKHmse6qrZq81J0Syml1qYVpV44i
 ssi5CNQ91DP4l/B3dhbXQ/YLD4ZlnH+ngTKFp+lR2XKP7CSf6+ghzG016edzDsZ8uqnT
 Cx0w==
X-Gm-Message-State: AB4q+uF6NepqwKRvu7c34wO91ujLOstJ2/n9QOwzqg1fYyaXgtmYh4/0
 YlzjozAmmuWRNzov63uYhASx7ts7DMew5xYwTAunGSucuS2JuhWF8fXqB1qlmQ==
X-Gm-Gg: AZFdTZfu/2MUYpSO5Z+Gdn8aawHkTK9NYPSontxKlWUiYJjOdKjgEPTD67/L5wPjsJr
 F0pt/8PD52X072GeBOIvw/qw1Zy3lcH8bwXRvki2j9DoPNTtM5gZXnAZTMWf8/xwQmxeeCFKeVT
 YkulNjJjkebSGi8USbImIF1VYGdP1cGU3VpbMQ2/uwEJcFo1sY2zjMxaNZYS7Jy3tfdAci2zlWF
 4R6+A3rMG5wiGIUKJuzusE9epRQn6/Ml4CvnXssJFvPMzqup0DPszfUfmZNhSvvWRH5LFLSnQLK
 b9Mg8AXD+leIEEGFwcJuTSJjKwg7AZS3zasPf9w1QSyg/83K97Jct4yTTPtBF5fVrkrz1MqOGPN
 dugiWNItzPlRtgVr4u1mc/K2ZR5KhcFGc3agz3of4e4OzSJP63onvqgrl7AFa4LdH3/0xNP5wYy
 nshIDSYbJbE5OImRWCEeCIgDBO/mzRZ7Xd3NUeq1T870KawKtVQ0peT9GxEzBiYR3jyvlL8RPIp
 YZ0B2CSmo97TwsLHFTfPIurey8csf/x3ZS1Ay6ygMlJH32Xnuq/QqDLx3tFim2qnFAzf4WicbWW
 iI8YlNZF/b2+O7kGke3vUEF1QBu42JK0prPGVH9OyVR5T+cpC6XfHsoKvPtSWZiTUT5Xj+ccrss
 =
X-Received: by 2002:a05:7301:1686:b0:387:49ca:50e5 with SMTP id
 5a478bee46e88-38a725f2a8dmr8160561eec.20.1797603149012; 
 Fri, 18 Dec 2026 06:12:29 -0800 (PST)
Received: from cachyos ([186.153.252.80]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm28201996eec.28.2026.12.18.06.12.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:12:28 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, matthew.brost@intel.com,
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com,
 jesus.narvaez@intel.com, vinay.belgaumkar@intel.com
Subject: [PATCH v9 2/2] drm/i915/guc: Don't unblock a non-schedulable context
Date: Fri, 18 Dec 2026 11:09:35 -0300
Message-ID: <20261218140952.64425-3-javiermv@gmail.com>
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

If a context is banned or revoked while guc_context_cancel_request() has it
blocked, guc_context_revoke() finds the block's schedule disable pending
and leaves the cancellation to its done handler, which clears
SCHED_STATE_BANNED. guc_context_unblock() then enables scheduling again.
GuC resets the context at the first preemption (1 us timeout).
guc_handle_context_reset() ignores that second reset, as the context is not
schedulable, and on ADL-P this ended in a full GT reset.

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
index c1b6008605af..e91f9e8ae599 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -3210,7 +3210,9 @@ static bool context_cant_unblock(struct intel_context *ce)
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

