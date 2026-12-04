Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87935606A322
	for <intel-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 01:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BZGSXjQC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23F9C10E6E2;
	Fri,  4 Dec 2026 01:03:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5F8A10E6E2;
 Fri,  4 Dec 2026 01:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796346233; x=1827882233;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=oqtgey4r8kj413hzAu808qcfPEENu5B86jFLHT5rPHQ=;
 b=BZGSXjQCq/o+1XqV3OPjlhyXgmcVRQA9koDiqFAWaGyJ/AkZYfWFoUYM
 9SzwxRtfhRy8M/kU4oGnqcmqb1j1edHaXDlvekCUVlWjQy5E5DMr/UDQb
 2fne1jH0512+NnlXTu0GDWeLZ3RX7jXsujh8GSTtx3opK1wq9H83q34a1
 MtYI63zb2s3f5tojI8jDGwfC6qfg6RU7nGR5FkEuResi0oL5HlkP8UlJn
 coYoxkWCdNaGSJC0DWUTCKiIpQG3JJFrJzAAdZThiBYo4UJR0E5BU9dKn
 XuLATnoPHMEYisMPVKA52TbEKf0CixmIUJZGK84zEuPOid4CDYsCKLQZ5 A==;
X-CSE-ConnectionGUID: OmX5F1YZTXil8xLOVhzj4g==
X-CSE-MsgGUID: VNEFPzm+Sm6I0ZyPhyq2Mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5332675"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5332675"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 17:03:19 -0800
X-CSE-ConnectionGUID: PLcj7J9HQy+2yM647/UwyQ==
X-CSE-MsgGUID: 0HqOutULT5ardj6s3XCl9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14320579"
Received: from vbelgaum-desk1.fm.intel.com ([10.121.64.203])
 by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 17:03:19 -0800
From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
To: intel-gfx@lists.freedesktop.org,
	igt-dev@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Sk Anirban <sk.anirban@intel.com>
Subject: [PATCH v3 i-g-t 1/2] lib/xe_gt: Add function to toggle efficient freq
Date: Thu,  3 Dec 2026 17:03:05 -0800
Message-ID: <20261204010304.2453454-3-vinay.belgaumkar@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This writes to the ignore_eff_freq sysfs interface to toggle the use
of GT efficient frequency. The KMD patch that introduces this
sysfs is at: https://patchwork.freedesktop.org/series/178352/

v2: Address review comments (Anirban)
v3: Doc fixes and skip retries (Anirban), renamme from
use_rpe to ignore_eff_freq.

Cc: Sk Anirban <sk.anirban@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---
 lib/xe/xe_gt.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++++++
 lib/xe/xe_gt.h |  2 ++
 2 files changed, 57 insertions(+)

diff --git a/lib/xe/xe_gt.c b/lib/xe/xe_gt.c
index 1f0b77986..a884dfd4d 100644
--- a/lib/xe/xe_gt.c
+++ b/lib/xe/xe_gt.c
@@ -345,6 +345,61 @@ int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq)
 	return ret;
 }
 
+/**
+ * xe_gt_set_ignore_eff_freq:
+ * @fd: Xe drm fd
+ * @gt_id: GT id
+ * @val: Value to set ignore_eff_freq
+ *
+ * Set ignore_eff_freq. Function will assert if the sysfs node is
+ * not found.
+ *
+ * Return: success or failure
+ */
+int xe_gt_set_ignore_eff_freq(int fd, int gt_id, uint32_t val)
+{
+	int ret = -EAGAIN;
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

