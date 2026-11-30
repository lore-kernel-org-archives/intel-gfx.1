Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0F8606A31A
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 22:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lUvBKXMu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1408310E340;
	Mon, 30 Nov 2026 22:00:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19F2910E340
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 22:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796076038; x=1827612038;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3SxaaTeoyQIiaOih9ahCq7MDmfkqvIKClU2UyjXWczM=;
 b=lUvBKXMuTIKJe9KQVFmcQYvZaJToCXzMRPPg4tWlLn+gJAhLzXJvtyjw
 QfNTUqcQWmIiReKgwJhhvIU7IkxbGi6lc/1qHblIJMAk29BMGQwfH+YDQ
 3b6FVJnBpOFje3nRJyxJ8f3SQ6AS+tFfB7MhB1F6fbd2Aq0wb+Uial5qd
 p8jdbeW3j8wb7rufy1LQ8fbuTXl86ELLLRZJICybo3QTDJql9s6S2kY/i
 500G7u2tNCoFOmuXAuQpYRgbxWIA1m+vrYJnQvHVsolRXY92ADIVKQTdv
 /dhbXuuHGKyoZwDlVxKqnm1cRANvE7zPA7F+RJXbJURZlqOpx38rZ0a64 Q==;
X-CSE-ConnectionGUID: /o5wKXrnSjKWyFqI8wR+Lg==
X-CSE-MsgGUID: AP2aJuawTYi5t2Pondby/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4834323"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4834323"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:00:37 -0800
X-CSE-ConnectionGUID: Yx2UfQo9SqqH3nxINpHZ0A==
X-CSE-MsgGUID: 8/so41StSd6Po3XMvWpyGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13029750"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:00:37 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Martin Hodo <martin.hodo@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
Subject: [PATCH 2/2] drm/i915/pxp: access the component data under lock when
 sending stream messages
Date: Mon, 30 Nov 2026 22:00:23 +0000
Message-ID: <20261130220020.278579-6-daniele.ceraolospurio@intel.com>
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
Fixes: 9058f9d795ea ("drm/i915/pxp: implement function for sending tee stream command")
Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
---
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
index a42b786b5612..b5c5f8f73123 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
@@ -115,7 +115,7 @@ int intel_pxp_tee_stream_message(struct intel_pxp *pxp,
 	/* TODO: for bigger objects we need to use a sg of 4k pages */
 	const size_t max_msg_size = PAGE_SIZE;
 	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
-	struct i915_pxp_component *pxp_component = pxp->pxp_component;
+	struct i915_pxp_component *pxp_component;
 	unsigned int offset = 0;
 	struct scatterlist *sg;
 	int ret;
@@ -125,6 +125,7 @@ int intel_pxp_tee_stream_message(struct intel_pxp *pxp,
 
 	mutex_lock(&pxp->tee_mutex);
 
+	pxp_component = pxp->pxp_component;
 	if (unlikely(!pxp_component || !pxp_component->ops->gsc_command)) {
 		ret = -ENODEV;
 		goto unlock;
-- 
2.53.0

