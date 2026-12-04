Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9248A606A322
	for <intel-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 20:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VVzy/lKJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E0BA10EC0F;
	Fri,  4 Dec 2026 20:49:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6436C10EC8F;
 Fri,  4 Dec 2026 20:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796417394; x=1827953394;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=2ckSc+bLb4JYwpUqvhp4TBuyPSgBVDdsTPNycYxmouA=;
 b=VVzy/lKJAo+TJcFtrFUl59HxhdMaTUCvGCSlLRCX4geb0JwyjIchlVyi
 KhixdjKhDeCYqzx5hlGh+K4HSPIcfFBETIr+Lf0urSHRsWrGd1bMeOY9P
 qQ7hFMnHlCcKmiZH5eeUrfHc7lkdKNUrgOrEToQByzyrJ7qWEIiPlqSuf
 1JlGznFejdAZ+pGWQzZ543qBzlnBGdsTesci+00kGJqiBvRMRwvV/xWPG
 ui11GSvuWUaFQeahAZw+Qx1Q4wKhHyXlsTzV0wgApKCt9jW+1mRORKtGJ
 r1xHbssImR13+Qm8pSMdc/V20rTAa6ZKzJB9i0MGIbp4ggHVZC6Ngxpxp Q==;
X-CSE-ConnectionGUID: Sm2xnitLTnafBvbAgK7wMw==
X-CSE-MsgGUID: kTOyg3nMT+GqPQObYFj6IA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="161218"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="161218"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 12:49:54 -0800
X-CSE-ConnectionGUID: IdWC28v2RTWP9Gfm5qTrWw==
X-CSE-MsgGUID: /DyBMmHIReyLBLuJbpum5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14325691"
Received: from vbelgaum-desk1.fm.intel.com ([10.121.64.203])
 by fmviesa009.fm.intel.com with ESMTP; 04 Dec 2026 12:49:53 -0800
From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
To: intel-gfx@lists.freedesktop.org,
	igt-dev@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Sk Anirban <sk.anirban@intel.com>
Subject: [PATCH v4 i-g-t 1/2] lib/xe_gt: Add function to toggle efficient freq
Date: Fri,  4 Dec 2026 12:49:25 -0800
Message-ID: <20261204204924.2529951-3-vinay.belgaumkar@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This writes to the ignore_eff_freq sysfs interface to toggle the use
of GT efficient frequency. The KMD patch that introduces this
sysfs is at: https://patchwork.freedesktop.org/series/178352/

v2: Address review comments (Anirban)
v3: Doc fixes and skip retries (Anirban), rename from
use_rpe to ignore_eff_freq.
v4: Minor comments (Anirban)

Cc: Sk Anirban <sk.anirban@intel.com>
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---
 lib/xe/xe_gt.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++
 lib/xe/xe_gt.h |  2 ++
 2 files changed, 56 insertions(+)

diff --git a/lib/xe/xe_gt.c b/lib/xe/xe_gt.c
index 1f0b77986..74ca28510 100644
--- a/lib/xe/xe_gt.c
+++ b/lib/xe/xe_gt.c
@@ -345,6 +345,60 @@ int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq)
 	return ret;
 }
 
+/**
+ * xe_gt_set_ignore_eff_freq:
+ * @fd: Xe drm fd
+ * @gt_id: GT id
+ * @val: Value to set ignore_eff_freq
+ *
+ * Set ignore_eff_freq sysfs node.
+ *
+ * Return: success or failure
+ */
+int xe_gt_set_ignore_eff_freq(int fd, int gt_id, uint32_t val)
+{
+	int ret;
+	int gt_fd;
+
+	gt_fd = xe_sysfs_gt_open(fd, gt_id);
+	igt_assert_lte(0, gt_fd);
+
+	ret = igt_sysfs_printf(gt_fd, "freq0/ignore_eff_freq", "%u", val);
+	close(gt_fd);
+
+	return ret;
+}
+
+/**
+ * xe_gt_get_ignore_eff_freq:
+ * @fd: Xe drm fd
+ * @gt_id: GT id
+ *
+ * Get ignore_eff_freq. Function will assert if the sysfs node is
+ * not found.
+ *
+ * Return: ignore_eff_freq value
+ */
+uint32_t xe_gt_get_ignore_eff_freq(int fd, int gt_id)
+{
+	int ret;
+	int gt_fd;
+	uint32_t ignore_eff_freq;
+
+	igt_debug("Opening attr: freq0/ignore_eff_freq\n");
+	gt_fd = xe_sysfs_gt_open(fd, gt_id);
+	igt_assert_lte(0, gt_fd);
+
+	ret = igt_sysfs_scanf(gt_fd, "freq0/ignore_eff_freq", "%u", &ignore_eff_freq);
+	igt_assert_eq(ret, 1);
+
+	igt_debug("gt%d: ignore_eff_freq %u\n", gt_id, ignore_eff_freq);
+
+	close(gt_fd);
+
+	return ignore_eff_freq;
+}
+
 /**
  * xe_gt_get_freq:
  * @fd: pointer to xe drm fd
diff --git a/lib/xe/xe_gt.h b/lib/xe/xe_gt.h
index 9ef15d7dd..4b7109e48 100644
--- a/lib/xe/xe_gt.h
+++ b/lib/xe/xe_gt.h
@@ -29,4 +29,6 @@ int xe_gt_count_engines_by_class(int fd, int gt, int class);
 
 int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq);
 uint32_t xe_gt_get_freq(int fd, int gt_id, const char *freq_name);
+uint32_t xe_gt_get_ignore_eff_freq(int fd, int gt_id);
+int xe_gt_set_ignore_eff_freq(int fd, int gt_id, uint32_t val);
 #endif
-- 
2.53.0

