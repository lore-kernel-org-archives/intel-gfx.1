Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB21A606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rf7u9F7T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 789BB10ECBD;
	Wed,  9 Dec 2026 22:26:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 007B710E231
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796855186; x=1828391186;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=HohPfSRg0A/DbXv6eTC8WDSIrgGnfyMwBWHrrE6na7M=;
 b=Rf7u9F7Tp1X4OuF+MLDjVGD4zwhpYgOZ9JYTMx66TT39W7Xe0yrjMCEe
 3/hYd9pK4GVnRHy9STPloH5Q+nNcFrjHqzWDQXAw+ILbqHFWbhI+AQ7wf
 lrUkqT+zpJn/nEO+u9uMqBrb7+ug3uE9/hSXl81pK6O3guyPEMxX0S4ad
 2Tdoq9W2cSj0CgUwQBTKFdoqJNi04rMx1KTjA82SgOM1qVjUmvHdGIRqX
 LkZq6GeaFdmc8oAURG7LSb0SF//g/GT+vJa7oBkVztao1q/ZArc8rSTj4
 H9jHSJ/DoKXf9KOeCralD+D1j+KC99GGvmXmAsAB+K+ASMKmu390QFJq1 w==;
X-CSE-ConnectionGUID: 9XosXkOfR+ODqOE1RskLsQ==
X-CSE-MsgGUID: JK6IBqWqR1mjr0JggL8New==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5751582"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5751582"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:26:25 -0800
X-CSE-ConnectionGUID: 5rb79tjrSpKfJw6XAWUnLw==
X-CSE-MsgGUID: gYV5rK6KSIuE0IxjP/szsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17151917"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:26:25 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: shekhar.chauhan@intel.com
Subject: [PATCH 0/2] Minor fixes to OA in i915
Date: Wed,  9 Dec 2026 14:26:24 -0800
Message-ID: <20261209222623.4080906-4-umesh.nerlige.ramappa@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix 2 issues captured by static analysis to make the OA code more robust.

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Umesh Nerlige Ramappa (2):
  drm/i915/perf: Enable the stream before installing its fd
  drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure

 drivers/gpu/drm/i915/i915_perf.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

-- 
2.55.0

