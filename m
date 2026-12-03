Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C130606A322
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 19:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IrSeVPqQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8581112B57;
	Thu,  3 Dec 2026 19:46:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DF3D112B4E
 for <intel-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 19:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796327178; x=1827863178;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=wswHP8NzcQRWFW7xXy1GrJCtzpgdYgmWew6NTWJHhQQ=;
 b=IrSeVPqQUGCNR0us7u+Qm5rGHa1yAkUDyiWuDbnpyVtYMw1X4XJZgqbx
 yJCsfdLk1KZskEUZmkHYnGT/z4Ysyf8VHyOtOBWqp0fs5nfg0SE7eSX+0
 9+zU1OECR2/fb+42ZVxZrdTz22N+nSzhAxdrSA9UVeAtEVYiE3ArmD1dE
 BSAaIYhfdhl3TAc2xaNj70lrr6Ky04vWcDdZw/0Q70uSALy2sZpBePx01
 uGVLQ1uS1OKCKorrtqbIowU/c1omuOd3AllA578ICC8AnBLN7iAS+tonl
 /YMhkO6EDjvPWNygB+sOSDKjMN+H/WCRJXyBCTySSE4XrheFwglUgXTwI w==;
X-CSE-ConnectionGUID: FhBN8DL2Tn2gnARsFj0FhA==
X-CSE-MsgGUID: d7Gpt19SQDO2B/7/H8+QSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5307756"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5307756"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 11:46:18 -0800
X-CSE-ConnectionGUID: 5x3fvo/DSI6KQaJ9QqxXxA==
X-CSE-MsgGUID: sfcVoH50Tiyrp2UiK9lokA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14084087"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 11:46:18 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: intel-gfx@lists.freedesktop.org,
	vinay.belgaumkar@intel.com
Subject: [PATCH v3 0/2] Fixup deadlock scenarios in the PMU path
Date: Thu,  3 Dec 2026 11:46:11 -0800
Message-ID: <20261203194610.2030696-4-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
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

Based on one user report bug regarding a deadlock in the
guc_engine_busyness path, this series fixes such scenarios.

v2:
- Disable pmu on PREEMPT_RT kernels
- Review comments from v1

v3:
- Drop the PREEMPT_RT workaround and post as separate patch

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Umesh Nerlige Ramappa (2):
  drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
  drm/i915/pmu: Use a delayed wakeref put in get_rc6()

 drivers/gpu/drm/i915/gt/intel_gt_pm.h         | 24 +++++++++++++++++++
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c |  7 +++++-
 drivers/gpu/drm/i915/i915_pmu.c               | 11 ++++++++-
 3 files changed, 40 insertions(+), 2 deletions(-)

-- 
2.55.0

