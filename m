Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DB3606A336
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 03:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqIgQtsY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 354ED10E476;
	Thu,  3 Dec 2026 03:48:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D5E110E476
 for <intel-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 03:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796269720; x=1827805720;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=9twzGGwdFBhpVQVUTowmVY9RMtGlL4vgYlxgDiJnZ3U=;
 b=YqIgQtsY0UeZA8jKB9rgThw2WZsPknqHoGHiPyxNYVxkTZPI4OI2owi1
 EcTWgJ8Jeuod6pmyxuuXaF9nYKfTRcNqokUg/uwTCGzW6fTlqD0kmphdr
 sFE6V8qP+4iyE/RlhPOOsepD/G2HB2iUBTcwMo16AHNQppgZ7saX+8VOu
 9bAqc8aokuR262l4Ecf50xM+i4FPTAelsojIGmb0GSftab/T6m5Z7GqmB
 CaJ6TqCpzNaE+fVfmgB22NhwQkcf8UpawEsOZOrnyqrs3fbYuEfnPImLA
 TNd1g839PwAlc7J7nF2LYIxjrNA2iOEnnUUNSfuHMb0Aou8amzfUd7OKk A==;
X-CSE-ConnectionGUID: phSKnQ+FQ66LVt4giwD9lg==
X-CSE-MsgGUID: o8GMctilSIa/DOm/uaTzMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5123162"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5123162"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:48:39 -0800
X-CSE-ConnectionGUID: 50LTPigXTnyAQBocvV8U1A==
X-CSE-MsgGUID: arDtmZLcRFyJ4/08w92UqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15446676"
Received: from shawnle1-z890-eagle-wifi7.itwn.intel.com ([10.225.64.208])
 by fmviesa011.fm.intel.com with ESMTP; 02 Dec 2026 19:48:37 -0800
From: Lee Shawn C <shawn.c.lee@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: Lee Shawn C <shawn.c.lee@intel.com>,
 Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
 =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>
Subject: [PATCH] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time
Date: Thu,  3 Dec 2026 03:46:45 +0000
Message-ID: <20261203034645.582597-1-shawn.c.lee@intel.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

eDP 1.5 Figure 5-8 shows the CDS period as 2 x t2.
Use it in the wake time calculation instead of 1 x t2.

Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Cc: Jouni Högander <jouni.hogander@intel.com>
Signed-off-by: Lee Shawn C <shawn.c.lee@intel.com>
---
 drivers/gpu/drm/i915/display/intel_alpm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index 105006ca6be7..897b24c7fafd 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -92,7 +92,7 @@ static int get_lfps_half_cycle_clocks(const struct intel_crtc_state *crtc_state)
  * The tLFPS_Period, Max term is 800ns
  * The tSilence, Max term is 180ns
  * The tPHY Establishment (a.k.a. t1) term is 50us
- * The tCDS term is 1 or 2 times t2
+ * The tCDS term is 2 times t2, it can be configurable
  * t2 = Number ML_PHY_LOCK * tML_PHY_LOCK
  * Number ML_PHY_LOCK = ( 7 + CEILING( 6.5us / tML_PHY_LOCK ) + 1)
  * Rounding up the 6.5us padding to the next ML_PHY_LOCK boundary and
@@ -111,7 +111,7 @@ static int _lnl_compute_aux_less_wake_time(const struct intel_crtc_state *crtc_s
 	int tml_phy_lock = 1000 * 1000 * tps4 / crtc_state->port_clock;
 	int num_ml_phy_lock = 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
 	int t2 = num_ml_phy_lock * tml_phy_lock;
-	int tcds = 1 * t2;
+	int tcds = 2 * t2;
 
 	return DIV_ROUND_UP(tphy2_p2_to_p0 + get_lfps_cycle_time(crtc_state) +
 			    SILENCE_PERIOD_TIME + t1 + tcds, 1000);
-- 
2.53.0

