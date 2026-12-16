Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBAD606A31D
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 04:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gl1Amyz8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB6A410EBF4;
	Wed, 16 Dec 2026 04:59:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FD7210F544
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797397142; x=1828933142;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pf5aNcl4McjLpT715ypNqKTUiJRkG7pQWrPJN8JSTxg=;
 b=Gl1Amyz8PnnmEGP7dw3jWhEJbFK1P+ZEv41P0aoyI0y94YqiH0xLi/Zi
 5ajMt9qrsM5kfVxLpHjUlwky2D73TSKo1/cf0NALqtQfgbdC1JShCqp+N
 PPzMJ0+zIpJk9mTBMQArG8p+3S5ujFV/dJ7/We5ScPOnuMDBlqoXqMly5
 4ORJdsC8GL/aqZP0LFBaqyXliHJSZAzexGhzK6yRmk1jsmO3ImpE218ci
 QuvFh9UyzYBg4AD8nu15AyH8OjEyNAgVP+rANedcstyCaGyl9NrFXUQA5
 3j6cdr5m9Had4wk2gLh9nhwpjG6mwpYh5Ep80hrwRWrXK26pkpGaEa3Es Q==;
X-CSE-ConnectionGUID: YWLxbjmxTzedFn6UFbl3Dg==
X-CSE-MsgGUID: vZTFP0jdRaeTTCGnSUBlTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6418789"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6418789"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 20:58:59 -0800
X-CSE-ConnectionGUID: VANYTh9mSiyXaZ3+BXDCsA==
X-CSE-MsgGUID: N5VPGO5ITf6BgnvyqUQrxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17140271"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 20:58:58 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com
Subject: [PATCH v1 3/6] drm/i915/display: Use MMIO commits for VRR with joiner
Date: Wed, 16 Dec 2026 10:20:07 +0530
Message-ID: <20261216045010.2314075-4-mitulkumar.ajitkumar.golani@intel.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261216045010.2314075-1-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216045010.2314075-1-mitulkumar.ajitkumar.golani@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With VRR the armed registers of all joined pipes are latched by the
single TRANS_PUSH on the shared transcoder, so the push must only be
sent after every joined pipe has written its armed registers.

With DSB commits every joined pipe runs its own DSB asynchronously, and
nothing orders the secondaries' register writes against the primary's
push. With MMIO commits skl_commit_modeset_enables() updates the pipes
one after another in reverse pipe order, so the joiner primary (the
lowest pipe of the set) is updated last.

Use MMIO commits when VRR is enabled with the joiner until the joined
pipes' DSBs can be properly ordered.

No functional change yet as VRR is not enabled with the joiner.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 2e6b0a7de5bbb..7447f5cf89e14 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -7521,6 +7521,10 @@ intel_atomic_commit_type(struct intel_atomic_state *state,
 	if (new_crtc_state->do_async_flip)
 		return INTEL_COMMIT_MMIO;
 
+	/* TODO order the joined pipes' DSBs so that the primary pushes last */
+	if (new_crtc_state->joiner_pipes && new_crtc_state->vrr.enable)
+		return INTEL_COMMIT_MMIO;
+
 	/* TODO handle VRR with flip queue */
 	if (intel_flipq_supported(display) &&
 	    !new_crtc_state->vrr.enable &&
-- 
2.48.1

