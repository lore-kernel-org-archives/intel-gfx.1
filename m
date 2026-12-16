Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964C0606A31D
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 04:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdRbLFSK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30DB510E896;
	Wed, 16 Dec 2026 04:59:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2562A10E533
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797397140; x=1828933140;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qFhripk+e7avW3/SUiW7eQI4ahT4aUsILhmB9JHIw+M=;
 b=mdRbLFSKEp/sMZxsGmy06Gz4+jLqpwse8uexdkWewNc93djD/wM/kjij
 8KV59f2niYRU9NuJNM8ykoyeR8Iipu9KTnnAW7a9pxLSJbWnDsIM1d5DN
 lHUUc3AJh1xslaK8gXjOWzs/ru5QpMbZqqw5XEek1jJ4HpuF9bCROrgz4
 pHzR+b0ty5GVEPQm0mf0vubCFTa+8qvLpyiKoaRrWlZdh5Lk2oyDUdZ/1
 3oXq4Hwyc2vj6Io1e7RqGZy2a+esibI5KLp8Eah2X+FlTCLcRT+bGnclF
 2Oe6rT2Xv/MutVqJpsZkvgQRWbl0A/eIv1ucPxc6SSxbo+RzdU7h7wtPR Q==;
X-CSE-ConnectionGUID: 7uxCDRMGRpqjyfW/9UQysg==
X-CSE-MsgGUID: k4Ipsg30T1ObQ7LvTsc1aQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6418788"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6418788"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 20:58:58 -0800
X-CSE-ConnectionGUID: qy0PG3puRjOqW6bbQkj7nw==
X-CSE-MsgGUID: TbnKdmTwRV2cx+DPoz8pHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17140268"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 20:58:57 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com
Subject: [PATCH v1 2/6] drm/i915/display: Skip LRR transcoder updates on
 joiner secondaries
Date: Wed, 16 Dec 2026 10:20:06 +0530
Message-ID: <20261216045010.2314075-3-mitulkumar.ajitkumar.golani@intel.com>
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

The update_lrr block in intel_pipe_fastset() reprograms the transcoder
vertical timings, the CMTG timings and the VRR timings. All of these are
transcoder level, but intel_pipe_fastset() runs for every pipe of a
joined set, so the shared transcoder gets programmed once per pipe.

This can already happen today on platforms that always use the VRR
timing generator, where allow_vblank_delay_fastset() may set update_lrr
for a joiner configuration.

Only do the LRR transcoder programming from the joiner primary. The
per-pipe uses of update_lrr (vblank evasion, active timings update) are
not affected.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29f..2e6b0a7de5bbb 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -6882,7 +6882,8 @@ static void intel_pipe_fastset(const struct intel_crtc_state *old_crtc_state,
 		intel_cmtg_set_m_n(new_crtc_state);
 	}
 
-	if (new_crtc_state->update_lrr) {
+	if (new_crtc_state->update_lrr &&
+	    !intel_crtc_is_joiner_secondary(new_crtc_state)) {
 		intel_set_transcoder_timings_lrr(new_crtc_state, new_crtc_state->cpu_transcoder);
 		intel_cmtg_set_timings(new_crtc_state, LRR);
 		intel_vrr_set_fixed_rr_timings(new_crtc_state, new_crtc_state->cpu_transcoder);
-- 
2.48.1

