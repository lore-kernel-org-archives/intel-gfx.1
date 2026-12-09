Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51530606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I1cWUe8+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB9E510ECCB;
	Wed,  9 Dec 2026 22:16:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2379112718
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796854596; x=1828390596;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=mGFMAoCUXIXBD5CJrb+CrZzJ+TpcpD9wUFZnfl7x/+s=;
 b=I1cWUe8+sIgPbTmgIcC2mbLkfL1WMTV5PNMZrMGVGLa4wqVOTIW9Q8kc
 /rVvkFoNvu9Zp93ZBb5OPV1WXRKkWdQi2LHTnJutPhH1GJ6gbcfPmMP2x
 JHtV72ENbcsp9kvGyis5kg9buCInI38emwLSuVACjukBmlVedcLah2gFG
 ffbgQIXjUUsWCD0ATV/AXK5JRvH74XeieCEM5OY5a63tvU1T2yUCDWxvz
 GEa8DXslFnEgNp0JqpLAbUPHRzopz8gcZyfpuV22FXPssMy9wgRYm7cZY
 ZJ36HaJNIgwyDgvFCQoe69RAs4sy3Hhf0WloF9rjP0piKyG6Gi7ItNmMS Q==;
X-CSE-ConnectionGUID: s55rcUXgQ5CF5Yj5SvqDTg==
X-CSE-MsgGUID: lAWu26hFQiiWhwO0tb9+Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5691824"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5691824"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:16:36 -0800
X-CSE-ConnectionGUID: bayDvmR4SAGLsjfQJ+uI0w==
X-CSE-MsgGUID: WHoys7DbRfCHk9nfykEUzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15207259"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:16:35 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: jesus.narvaez@intel.com
Subject: [PATCH] drm/i915/guc: Sanity check GuC-reported hwconfig table size
Date: Wed,  9 Dec 2026 14:16:28 -0800
Message-ID: <20261209221627.4079385-2-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The size of the hwconfig table is reported by the GuC in the DATA0 field
of the GET_HWCONFIG MMIO response. That field is 28 bits wide, so
theoretically the firmware can claim a table of up to ~256MB, but in
reality the table is much smaller. guc_hwconfig_discover_size() only
rejects a size of zero, and the value is then used as is for the
kmalloc() of the local copy, for the GGTT-pinned VMA the GuC writes the
table into, and for the memcpy() between the two.

Use an upper bound of 4K, the same as the xe driver, to check the
returned size and fail hwconfig init with -EPROTO if it is exceeded.
The existing error path leaves hwconfig->ptr NULL and size 0, so no
caller changes are needed.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: 8781f0515247 ("drm/i915/guc: Add fetch of hwconfig blob")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
 .../gpu/drm/i915/gt/uc/intel_guc_hwconfig.c    | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c
index 868195c33f5b..a50002326ec5 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c
@@ -3,6 +3,8 @@
  * Copyright © 2022 Intel Corporation
  */
 
+#include <linux/sizes.h>
+
 #include "gt/intel_gt.h"
 #include "gt/intel_hwconfig.h"
 #include "i915_drv.h"
@@ -32,6 +34,16 @@
  * The attribute ids are defined in a hardware spec.
  */
 
+/*
+ * The hwconfig table is a small KLV blob, but its length is reported by the
+ * GuC in the 28-bit DATA0 field of the MMIO response, i.e. it can claim up to
+ * 256MB. Since the reported size drives both a kmalloc() of the local copy
+ * that lives for the whole device lifetime and a GGTT-pinned VMA allocation,
+ * sanity check it against a generous upper bound instead of trusting the
+ * firmware value blindly.
+ */
+#define INTEL_GUC_HWCONFIG_MAX_SIZE	SZ_4K
+
 static int __guc_action_get_hwconfig(struct intel_guc *guc,
 				     u32 ggtt_offset, u32 ggtt_size)
 {
@@ -67,6 +79,12 @@ static int guc_hwconfig_discover_size(struct intel_guc *guc, struct intel_hwconf
 	if (ret == 0)
 		return -EINVAL;
 
+	if (ret > INTEL_GUC_HWCONFIG_MAX_SIZE) {
+		guc_err(guc, "Invalid HW config table size %d (max %u)\n",
+			ret, (u32)INTEL_GUC_HWCONFIG_MAX_SIZE);
+		return -EPROTO;
+	}
+
 	hwconfig->size = ret;
 	return 0;
 }
-- 
2.55.0

