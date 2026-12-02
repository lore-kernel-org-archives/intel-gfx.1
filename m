Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17990606A322
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 21:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJYau4+O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A528D112541;
	Wed,  2 Dec 2026 21:59:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3539611254E
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 21:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796248771; x=1827784771;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bZGcr9x6SYh3x6+PpXKSEZ663o5njvLtDufM56ohi/s=;
 b=OJYau4+OYGRMzy8fe9eHdQwIN9Ay8nbDnE1HMKqePNFEDY/WT9hJSGQq
 l8+kOuCYawhzSHkuhYJkquAI4Gzlh+HdOOUOaNVkIs8jXRlGg1AM6T0ds
 8Swc3731OmoL8tqEJTK1DdxP0/YapikBlLL5e/rQgNslLajmKi77wr8GH
 lglNk4XoP8ePHlAzUtT3gT0z4buYPIJ5PJqpI3hHcSlVevrgqSwHAa+zx
 scR6Bc7XFO+40eJBaCey8m4CcFr8o2ZyxFBvB/CevtqckPCCLYSDVFoVx
 H6ESUj6t3gzZEflP/AQP0bevYSVxXQ4KjlYA9ohrvR77pgKLgZoq7Zdyr w==;
X-CSE-ConnectionGUID: aK2IDTk5R7qg3+DpUdghqA==
X-CSE-MsgGUID: /7ArBjC4RleyJUDmB0jGRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5125764"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5125764"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:59:31 -0800
X-CSE-ConnectionGUID: efmeJStOSK+6CKTZqQXKBg==
X-CSE-MsgGUID: U88sYvGNSwyImOfB1+mMZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13422386"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:59:30 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [PATCH v2 0/2] Only access the PXP component pointer under lock
Date: Wed,  2 Dec 2026 21:59:21 +0000
Message-ID: <20261202215920.420788-4-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both patches fix the same issue (storing the PXP component pointer right
before taking the lock), but since the fixed code was introduced by
different patches we need separate fixes tags.

v2: Better commit messages.

Daniele Ceraolo Spurio (2):
  drm/i915/pxp: access the component data under lock when sending IO
    messages
  drm/i915/pxp: access the component data under lock when sending stream
    messages

 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

-- 
2.53.0

