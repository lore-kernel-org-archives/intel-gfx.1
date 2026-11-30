Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF3C606A325
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 22:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jk5newdj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F32410E32A;
	Mon, 30 Nov 2026 22:00:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B85410E32A
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 22:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796076036; x=1827612036;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ga27+ooiZKNyc6sl46+j1sbBqIBw7DemPEiampvJqgo=;
 b=jk5newdjSnO9pvlPZufKCBjEYFVgEWcqM7vaXDX8UvAl4ABVzV743KwT
 tH5J/xPE4t1glZJFXmezxcq7VeOOWybreNRUpVM9CZiztIMJPhXPwXvP7
 g+T3HV3KO/5nWuF9sjopDC0fkcKGpp0gfOWuaV+O9fdpCEgd1cGKp/rI0
 gb8lrfLCqiuJ5ckVZYeSAtNJXbhbfjOOkr5BY5bN7mt072thQPx0fD7ZG
 UiBYMwnOvYHtW7TXTkuAZIjszpfSs0eYKbocEzrs7K0CgxtB6mTWx+glF
 pe6GWEM7PG3jEPsVox+x7XoSDvoftXbczUeXQzHOxRNaEWmz+p1iSE5eC g==;
X-CSE-ConnectionGUID: Ll4pLpDBSKS3hGcgSYTMCA==
X-CSE-MsgGUID: b1UYqfCoSqKNE1UJwFHR3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4834318"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4834318"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:00:36 -0800
X-CSE-ConnectionGUID: ExKxil7BRpyNcRIfxBZaEw==
X-CSE-MsgGUID: dpcgzzavTVeK1Ex5na1Lug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13029743"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:00:36 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Martin Hodo <martin.hodo@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
Subject: [PATCH 1/2] drm/i915/pxp: access the component data under lock when
 sending IO messages
Date: Mon, 30 Nov 2026 22:00:22 +0000
Message-ID: <20261130220020.278579-5-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130220020.278579-4-daniele.ceraolospurio@intel.com>
References: <20261130220020.278579-4-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The memory accessed by the pointer can be cleared if the component
module is unloaded (which requires a privileged user to do). The
component unbind flow takes the lock before clearing the pointer, so
accessing the pointer under the lock is safe.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: cbbd3764b239 ("drm/i915/pxp: Create the arbitrary session after boot")
Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
---
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
index 1784153f0cf8..a42b786b5612 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
@@ -61,11 +61,13 @@ static int intel_pxp_tee_io_message(struct intel_pxp *pxp,
 				    u32 *msg_out_rcv_size)
 {
 	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
-	struct i915_pxp_component *pxp_component = pxp->pxp_component;
+	struct i915_pxp_component *pxp_component;
 	int ret = 0;
 
 	mutex_lock(&pxp->tee_mutex);
 
+	pxp_component = pxp->pxp_component;
+
 	/*
 	 * The binding of the component is asynchronous from i915 probe, so we
 	 * can't be sure it has happened.
-- 
2.53.0

