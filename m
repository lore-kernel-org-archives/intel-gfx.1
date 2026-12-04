Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031D0606A322
	for <intel-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 23:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LQhRgu6G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 931EC10E26A;
	Fri,  4 Dec 2026 23:17:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76F8E10E26A
 for <intel-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 23:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796426245; x=1827962245;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=R1tfPz9s/TcAkFsdPa1c116W31AtwFCGFuA+E0HlEuI=;
 b=LQhRgu6GkI1DvnLI78CASk/EDRhSje1/iT0Y3vLiQrIcDHEfK9Q9JqWj
 dXnW903jtCvUsjtCXyLY+4L+2lA43CaBiFynwhzq8+zDpb4vZ93ohX+iT
 cHnhSLFzKp4y4R8NxEJXySYfX33co4/nBKU4wy+8ICYhQf0j8JTcBs6Id
 SPfWbB0sNWvDsxHiRmDpD2kC6ZfYxuPkKYwxHHbwFOWFVg/carmDwX3t/
 Tj+79ZssbnOZ07VBagXTu92jd9gs85ZZUPhZrWc1FM6EppyZACWLBSqgn
 6vtyESJpLULCVTZivg5Ct3kt3Oazk4kAlRASlGWLQnLyLtllToujML1TG w==;
X-CSE-ConnectionGUID: ZMYp4OvcT7CfK/Tup4Cdwg==
X-CSE-MsgGUID: 1LdBZdIcTfm6RSz1AhgAvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="22298"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="22298"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 15:17:25 -0800
X-CSE-ConnectionGUID: mV5i1AfdRA6CYMAIV63Z0A==
X-CSE-MsgGUID: rT4BEgHQQXe00rq+UJ8i5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14680072"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.245.100])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 15:17:24 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org,
 =?UTF-8?q?Mateusz=20Jo=C5=84czyk?= <mat.jonczyk@o2.pl>
Subject: [PATCH] drm/i915/cdclk: Ignore the DPLL0 override bit on
 SKL/derivatives
Date: Sat,  5 Dec 2026 01:17:20 +0200
Message-ID: <20261204231720.922-1-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Apparently the GOP fails to set the DPLL0 override bit on
some systems (eg. HP 17-by0001nw). Based on additional local
testing that bit doesn't actually seem to do anything for DPLL0.

Ignore the override bit during readout. This avoids triggering
the WARN and CDCLK sanitization (with outputs still enabled)
on affected systems. Continue setting the override bit during
normal CDCLK programming just to keep the code otherwise fully
in line with the spec.

Cc: stable@vger.kernel.org
Tested-by: Mateusz Jończyk <mat.jonczyk@o2.pl>
Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17997
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_cdclk.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_cdclk.c b/drivers/gpu/drm/i915/display/intel_cdclk.c
index 0f2f693c78d4..525b37e68fd8 100644
--- a/drivers/gpu/drm/i915/display/intel_cdclk.c
+++ b/drivers/gpu/drm/i915/display/intel_cdclk.c
@@ -1019,11 +1019,14 @@ static void skl_dpll0_update(struct intel_display *display,
 
 	val = intel_de_read(display, DPLL_CTRL1);
 
+	/*
+	 * DPLL_CTRL1_OVERRIDE doesn't seem to do anything
+	 * for DPLL0, and the firmware fails to set it on
+	 * some systems (eg. HP 17-by0001nw). Ignore it.
+	 */
 	if (drm_WARN_ON(display->drm,
-			(val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
-				DPLL_CTRL1_SSC(SKL_DPLL0) |
-				DPLL_CTRL1_OVERRIDE(SKL_DPLL0))) !=
-			DPLL_CTRL1_OVERRIDE(SKL_DPLL0)))
+			val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
+			       DPLL_CTRL1_SSC(SKL_DPLL0))))
 		return;
 
 	switch (val & DPLL_CTRL1_LINK_RATE_MASK(SKL_DPLL0)) {
-- 
2.56.1

