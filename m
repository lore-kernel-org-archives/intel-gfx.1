Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6D7606A32D
	for <intel-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 01:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I8XRn4OF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E08F10EBB2;
	Fri,  4 Dec 2026 01:04:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ECDC10EB80;
 Fri,  4 Dec 2026 01:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796346238; x=1827882238;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LAz2RzS/CeKnBK7A75ay4u1XkNdG5NFnzVB8gHW231A=;
 b=I8XRn4OFbd8eNmqSX2WgBqfgL2d9IBkngZJKBwswwZVA3irhVWTDj0Sj
 hpdJThxFc00dFC8YhebEqSFMwL970MeFPhYKibyyQEa0gyL1l7FKjkseI
 8LqQHxEBH3NWYNtRvLjzNwC5pIY03amCp70sN/Fz0RR258m45zT72yUUC
 0bfpo7/PPpbGuJr7T72tU/gPiTOMuOOO42Qqfe3utJqxhHGmel8T3F0By
 hKRuvKETqRkRw8DuyrAMVnJ8gLqCRIxW+KrrhHFXTzfO02W3N85YEW8NK
 t4ySwzxW16ch2YUdr1EnaetRlqXrdxRml9dCmZfHw6v+qcZVfSpQzsU4H Q==;
X-CSE-ConnectionGUID: qC1S0SSFQxCtUscli1Cunw==
X-CSE-MsgGUID: +izYSej+TT6qbv9BCPa+lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5332679"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5332679"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 17:03:24 -0800
X-CSE-ConnectionGUID: sCGfOImfSa2vYO94XV4qQg==
X-CSE-MsgGUID: UK/cQsJdS3akj7Ms3IqUag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14320586"
Received: from vbelgaum-desk1.fm.intel.com ([10.121.64.203])
 by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 17:03:25 -0800
From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
To: intel-gfx@lists.freedesktop.org,
	igt-dev@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Sk Anirban <sk.anirban@intel.com>
Subject: [PATCH v3 i-g-t 2/2] tests/intel/xe_gt_freq: Disable efficient freq
 using sysfs
Date: Thu,  3 Dec 2026 17:03:06 -0800
Message-ID: <20261204010304.2453454-4-vinay.belgaumkar@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204010304.2453454-3-vinay.belgaumkar@intel.com>
References: <20261204010304.2453454-3-vinay.belgaumkar@intel.com>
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

With a sysfs interface available to disable RPe now, we should disable RPe
and then proceed with the test. Before this sysfs was added, reducing min
freq below RPe would automatically disable RPe. Now that we have a dedicated
sysfs interface, use it. Tests that reduce GT freq below RPe should now
directly disable RPe instead.

v2: Init ptr to NULL (Anirban)
v3: Rename use_rpe to ignore_eff_freq

Cc: Sk Anirban <sk.anirban@intel.com>
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---
 tests/intel/xe_gt_freq.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/tests/intel/xe_gt_freq.c b/tests/intel/xe_gt_freq.c
index ab1c30ea1..a54b32c9e 100644
--- a/tests/intel/xe_gt_freq.c
+++ b/tests/intel/xe_gt_freq.c
@@ -387,6 +387,7 @@ int igt_main()
 	struct drm_xe_engine_class_instance *hwe;
 	uint32_t *stash_min, *stash_max;
 	int max_gt;
+	u32 *stash_ignore_eff_freq = NULL;
 
 	igt_fixture() {
 		fd = drm_open_driver(DRIVER_XE);
@@ -397,10 +398,17 @@ int igt_main()
 		/* The defaults are the same. Stashing the gt0 is enough */
 		stash_min = (uint32_t *) malloc(sizeof(uint32_t) * (max_gt + 1));
 		stash_max = (uint32_t *) malloc(sizeof(uint32_t) * (max_gt + 1));
+		if (xe_sysfs_gt_has_node(fd, 0, "freq0/ignore_eff_freq"))
+			stash_ignore_eff_freq = (uint32_t *) malloc(sizeof(uint32_t) * (max_gt + 1));
 
 		xe_for_each_gt(fd, gt) {
 			stash_min[gt] = xe_gt_get_freq(fd, gt, "min");
 			stash_max[gt] = xe_gt_get_freq(fd, gt, "max");
+			/* Disable use of efficient freq */
+			if (stash_ignore_eff_freq) {
+				stash_ignore_eff_freq[gt] = xe_gt_get_ignore_eff_freq(fd, gt);
+				xe_gt_set_ignore_eff_freq(fd, gt, 1);
+			}
 		}
 		errno = 0;
 	}
@@ -481,9 +489,13 @@ int igt_main()
 		xe_for_each_gt(fd, gt) {
 			xe_gt_set_freq(fd, gt, "max", stash_max[gt]);
 			xe_gt_set_freq(fd, gt, "min", stash_min[gt]);
+			if (stash_ignore_eff_freq)
+				xe_gt_set_ignore_eff_freq(fd, gt, stash_ignore_eff_freq[gt]);
 		}
 		free(stash_min);
 		free(stash_max);
+		if (stash_ignore_eff_freq)
+			free(stash_ignore_eff_freq);
 		drm_close_driver(fd);
 	}
 }
-- 
2.53.0

