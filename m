Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678E5606A324
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 04:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A1arNhJ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F188C10EC68;
	Wed, 16 Dec 2026 04:59:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44E0410E0E6
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797397145; x=1828933145;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3iZJdoH8UU05gmFljzi2i2rAQRtq2pZT8dNJl7aLsTw=;
 b=A1arNhJ9eWULdMxSyV99HHH12IwTcjXsAlY6BchHAI9F0Kc6FS3yVc8v
 gtKCZk2MxnOPyABWKpU7bwgyJMQpU8pV4O+WA7VFj6cCuEd00MSKGLUTy
 1t/uQmGhHZAcZxlgzUE4abUV0iKPk0BmhJ/MkUbUQJ8Pb0YMHLU2LZvgl
 ljtIOXpG6Z8vvh5DBzEvgA2XjkbHhasbGsjqQlbi2phf0YUxl4hn3Bf4D
 kf1ajfvbh21NUe6UGRDkkXls5v+105B4EnbMcxTw64FO/Dn6JMSCc7Mnc
 02Vy8rCjOq+7YN6gII0Mbb9uPrVUOf86gQTbEAKLCSgaj5HXV4ZtBGPQN A==;
X-CSE-ConnectionGUID: DqtoiaPMSiCN0lkUH93LrA==
X-CSE-MsgGUID: lnmT/9EeQxuK2X2GtQiI0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6418796"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6418796"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 20:59:02 -0800
X-CSE-ConnectionGUID: k/vNdrq4Tl+Q51+PuwrLRg==
X-CSE-MsgGUID: c12Xq26iST2OvcsbwDLCMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17140280"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 20:59:01 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com
Subject: [PATCH v1 5/6] drm/i915/vrr: Don't enable DC balance with joiner
Date: Wed, 16 Dec 2026 10:20:09 +0530
Message-ID: <20261216045010.2314075-6-mitulkumar.ajitkumar.golani@intel.com>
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

VRR DC balance is driven by the PIPEDMC, which is per pipe, and its
programming and the DSB commit handling around it are only done for the
pipe whose state is being committed. None of that is coordinated across
the pipes of a joined set.

intel_vrr_dc_balance_possible() only checks for PIPE A/B, so a joiner
configuration whose primary is PIPE A/B would get DC balance enabled
once VRR is allowed with the joiner.

Explicitly keep DC balance disabled with the joiner.

No functional change yet as VRR is not enabled with the joiner.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_vrr.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index b828d99697c0a..d7ca4d6e65e80 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -449,6 +449,10 @@ intel_vrr_dc_balance_compute_config(struct intel_crtc_state *crtc_state)
 	    !crtc_state->vrr.enable || !display->params.enable_dc_balance)
 		return;
 
+	/* DC balance is driven by the per-pipe PIPEDMC, not wired up for joiner */
+	if (crtc_state->joiner_pipes)
+		return;
+
 	crtc_state->vrr.dc_balance.vmax = crtc_state->vrr.vmax;
 	crtc_state->vrr.dc_balance.vmin = crtc_state->vrr.vmin;
 	crtc_state->vrr.dc_balance.max_increase =
-- 
2.48.1

