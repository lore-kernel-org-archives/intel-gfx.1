Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053A0606A31D
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 09:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VySdAUg5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96E331120B9;
	Wed,  9 Dec 2026 09:10:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA24B1120B9
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796807423; x=1828343423;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=L2NA1surmYWSdvqewjO8HSyvpJF6ZnhnQzvfFhgbXQ4=;
 b=VySdAUg5VUWyHsdg3yHaWQt4Lz+LnF47Z2uQhNBfxajyWUEkPdufDp9K
 zwn+6ACJqIC2Yu0wY+MO7MbpOlzh3mTrG55SY2JnWN39rhLG93+R7WJnK
 hxcWSuTPaQsck5b3VojMwaCcUpoc9co8mYWHA9Kq6jZr3NARJlDjGJ1bV
 KrB1O88autri/16fNCrKRDPTpp88AsEI+XATjHB0rhu7ahXXSj0x9xppC
 3OILMmSq/ff9kpnAXXUhShpSI9xXCOQOy3zeEgfDDEsq90DhsespOZbZA
 otL3cBgCOe+ddozW2W3xvW5QgIm14qqnrFnCQglRUswhukmaNskK2dO+k g==;
X-CSE-ConnectionGUID: vWPjz16oTJKcMyPY1uPZtA==
X-CSE-MsgGUID: Qc4RnyKnRBGofEsm4l+pvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5659051"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5659051"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:10:23 -0800
X-CSE-ConnectionGUID: XaKUMeimTQu0WR6WZe5wYw==
X-CSE-MsgGUID: tOlxrRqjSTGc2cskw2ar7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15337968"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:10:20 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: jani.nikula@intel.com,
	Imre Deak <imre.deak@intel.com>
Subject: [PATCH] drm/i915: drop kunit dependency on DEBUG_FS
Date: Wed,  9 Dec 2026 11:10:17 +0200
Message-ID: <20261209091017.1371167-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kunit dependency on DEBUG_FS has apparently been cargo-culted from
commit 1598955dfce2 ("drm/xe/Kconfig.debug: select DEBUG_FS for KUnit
runs"). The right fix is to not build intel_display_debugfs.c for
DEBUG_FS=n, as intel_display_debugfs.h has static inline stubs for
it. Which has always been the case in i915.

Note that there's really no benefit in backporting this to stable.

Cc: Imre Deak <imre.deak@intel.com>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/.kunitconfig  | 1 -
 drivers/gpu/drm/i915/Kconfig.debug | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/.kunitconfig b/drivers/gpu/drm/i915/.kunitconfig
index 1b47fe62b285..65bbc16df7f1 100644
--- a/drivers/gpu/drm/i915/.kunitconfig
+++ b/drivers/gpu/drm/i915/.kunitconfig
@@ -2,7 +2,6 @@ CONFIG_EXPERT=y
 CONFIG_MODULES=y
 CONFIG_KUNIT=y
 CONFIG_PCI=y
-CONFIG_DEBUG_FS=y
 CONFIG_MAGIC_SYSRQ=y
 CONFIG_DRM=y
 CONFIG_DRM_I915=y
diff --git a/drivers/gpu/drm/i915/Kconfig.debug b/drivers/gpu/drm/i915/Kconfig.debug
index dc43dcfbadb6..4d366d007aa6 100644
--- a/drivers/gpu/drm/i915/Kconfig.debug
+++ b/drivers/gpu/drm/i915/Kconfig.debug
@@ -222,7 +222,7 @@ config DRM_I915_SELFTEST_BROKEN
 
 config DRM_I915_KUNIT_TEST
 	tristate "KUnit tests for the drm i915 driver" if !KUNIT_ALL_TESTS
-	depends on DRM_I915 && KUNIT && DEBUG_FS
+	depends on DRM_I915 && KUNIT
 	default KUNIT_ALL_TESTS
 	help
 	  Choose this option to allow the driver to perform selftests under
-- 
2.47.3

