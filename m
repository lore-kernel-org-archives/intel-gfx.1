Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7247606A31D
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 04:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZbJ7Z6Fg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E343C10EC0A;
	Wed, 16 Dec 2026 04:59:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 320F610EBF4
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797397144; x=1828933144;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=OkNSNWKTG76u6tqPrPp1A7e+3ZAz1OnUdW0y+syUSQw=;
 b=ZbJ7Z6FgZ6LjVMDCDZotgO6vsttHVqfu2zlIXurIz9+PSmsw/0myNt4E
 zKNmNAm+2h7+t0yK1J4VnJ3oYwBXo8/P3ocPjlBMmfHpCA7Gy+xb6dtnc
 CDN+xfRv10NiSuiPqpwnho9XjLY5OUcU8PWcCHjzhvm6UPII8J8vyeMyQ
 c9ajRqYs6s6tLjQR1OMOzsvQ0Z1GEe2BW/xqta6PAXpu34Vnd4cVUHRux
 Av6eVc/J/Ip3aan82DTM/aDoSW1C5u1UW6P/jRRRNIAhMcu7GjWCkG8lb
 kRHVU1Qo2f7UBiyEQE00CixpBVMFtF8MHl0ITgQNal8OW4blD2AZJbQ94 A==;
X-CSE-ConnectionGUID: 2f38C2lTS+ijScUBMtlz9Q==
X-CSE-MsgGUID: V3aECaBKRXCsgieusoWS4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6418795"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6418795"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 20:59:00 -0800
X-CSE-ConnectionGUID: Nxm1s3FVQle+14oMskBSlA==
X-CSE-MsgGUID: S3QeU0evTFCNpgJo2JzO4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17140275"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 20:58:59 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com
Subject: [PATCH v1 4/6] drm/i915/vrr: Send VRR push only from the joiner
 primary
Date: Wed, 16 Dec 2026 10:20:08 +0530
Message-ID: <20261216045010.2314075-5-mitulkumar.ajitkumar.golani@intel.com>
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

With VRR the TRANS_PUSH on the shared transcoder ends the vblank and
latches the armed registers of all the joined pipes. Currently every
joined pipe sends its own push, and a second push within the same frame
may terminate the next frame's vblank early.

Send the VRR push, and check that it has been sent, only from the joiner
primary. The joiner primary is updated last, after all the secondaries
have written their armed registers.

The push used as the PSR "frame change" event without VRR is left as is,
PSR with the joiner is not affected by this change.

No functional change yet as VRR is not enabled with the joiner.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_vrr.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index d7267d7b722f8..b828d99697c0a 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -776,6 +776,10 @@ void intel_vrr_send_push(struct intel_dsb *dsb,
 	if (!crtc_state->vrr.enable && !intel_psr_use_trans_push(crtc_state))
 		return;
 
+	/* A second push would terminate the next frame's vblank early */
+	if (crtc_state->vrr.enable && intel_crtc_is_joiner_secondary(crtc_state))
+		return;
+
 	if (dsb)
 		intel_dsb_nonpost_start(dsb);
 
@@ -796,6 +800,9 @@ void intel_vrr_check_push_sent(struct intel_dsb *dsb,
 	if (!crtc_state->vrr.enable)
 		return;
 
+	if (intel_crtc_is_joiner_secondary(crtc_state))
+		return;
+
 	/*
 	 * Make sure the push send bit has cleared. This should
 	 * already be the case as long as the caller makes sure
-- 
2.48.1

