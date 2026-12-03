Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571D4606A322
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 19:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GrHmSKW1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E30D0112B4E;
	Thu,  3 Dec 2026 19:46:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67C91112B4E
 for <intel-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 19:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796327183; x=1827863183;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=zdzbjEUWu2zBzEg0mQY5drSwtbX25mPgc3mAni+VGs8=;
 b=GrHmSKW1iz0tdOocU2CXsL/AzOWmumE8YvOmsLTagpy0WRmjWBsTtcRC
 2KUixouv34O7BIlE2VAbqz2Pitk811otjBmrvpNf5G6aJ+Z5HQNVEshL3
 PPI77ae1QHXpkQqDdsqq5hibfpZm/ApKVwTa4JORtzPh870HhuiV4UPYu
 bIHO6JlGbr0T9BbVysyKJAXofhw2aX5h88TX0ZWxys13vz/rgWj4yjzhZ
 KBum8cYpdgLKUCNmXVzSMf3c9FUhx58ncTvd/TgaFoAsjmFkJqgB8ruDW
 ciJAJgpCWRYKVdGj2eAzM49rsjJPQuPs8cEffeJ2y+7wrh8Y+8gwDpEuX Q==;
X-CSE-ConnectionGUID: WjuAcQy1TdmhGRt/h5MD/w==
X-CSE-MsgGUID: 1bHpU2HBQyypzDqOKnYaqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5307758"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5307758"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 11:46:18 -0800
X-CSE-ConnectionGUID: OszdbcLBT9eYgjfjyOi38A==
X-CSE-MsgGUID: fwWQcdYbQyGmIpfF5C3cHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14084094"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 11:46:18 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: intel-gfx@lists.freedesktop.org,
	vinay.belgaumkar@intel.com
Subject: [PATCH v3 2/2] drm/i915/pmu: Use a delayed wakeref put in get_rc6()
Date: Thu,  3 Dec 2026 11:46:13 -0800
Message-ID: <20261203194610.2030696-6-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203194610.2030696-4-umesh.nerlige.ramappa@intel.com>
References: <20261203194610.2030696-4-umesh.nerlige.ramappa@intel.com>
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

get_rc6() has the same runqueue lock deadlock as guc_engine_busyness():
it is called from the PMU callbacks, which perf can invoke from the
scheduler with the runqueue lock held, and intel_gt_pm_put_async() there
can wake a workqueue worker via try_to_wake_up().

Use intel_gt_pm_put_delay() so the deferred put arms a timer instead.

The remaining async puts in atomic contexts (hrtimer, tasklet, irq_work,
G2H handlers) cannot run with the runqueue lock held and are left alone.

Fixes: 07779a76ee1f ("drm/i915: Mark up the calling context for intel_wakeref_put()")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
v2: Reword comment in code (Vinay)
---
 drivers/gpu/drm/i915/i915_pmu.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/i915_pmu.c b/drivers/gpu/drm/i915/i915_pmu.c
index 1c3bafda9c70..1cafe59168ae 100644
--- a/drivers/gpu/drm/i915/i915_pmu.c
+++ b/drivers/gpu/drm/i915/i915_pmu.c
@@ -229,7 +229,16 @@ static u64 get_rc6(struct intel_gt *gt)
 	wakeref = intel_gt_pm_get_if_awake(gt);
 	if (wakeref) {
 		val = __get_rc6(gt);
-		intel_gt_pm_put_async(gt, wakeref);
+		/*
+		 * Perf framework may invoke this from the scheduler with the
+		 * runqueue lock held. If we are the last to drop the reference
+		 * here, then we cannot use intel_gt_pm_put_async since that can
+		 * result in waking up a task from this context which would try
+		 * to re-acquire the runqueue lock. To avoid such a deadlock,
+		 * defer the put on a timer so that waking the task can happen
+		 * from a timer context.
+		 */
+		intel_gt_pm_put_delay(gt, wakeref, 1);
 	}
 
 	spin_lock_irqsave(&pmu->lock, flags);
-- 
2.55.0

