Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B966606A31A
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 22:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J1S4iR/D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A7D710E11D;
	Mon, 30 Nov 2026 22:00:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03E7010E11D
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 22:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796076034; x=1827612034;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=HKnmIfONzgMmcwpTE64/yef6f/C+M73w4To0o3Tz45I=;
 b=J1S4iR/D2iK1bOGT9bFKfooSJ5ILq2O9+/uZ4N3nn7aEoK4sA4aRKIyz
 8I4SlQWhRWWHJvRLrekpdwoARB7nhmY7dpT2TO6AFaNhlkm0nRw4+QdtG
 E2kmWKawOATEWj/9WZiQ6MU2HTgl/tEiuUhEh3rJkuPV3I9HwUg5koHlb
 WNRXzjFpIde1sn6uWHYu8bomTeYaJ4Ix4wtcxdggh9WhSt8fn85iuTDTo
 cHn1FeaXb8eHh054cdCBOpbRZUUw4ycPedtMkoxEPjc1illkQwuMywGYN
 5w/gM+FlFVELnznQs+orHInTT6RoETNgV2JHveVNn6C8mD9CRCiNrBO/I g==;
X-CSE-ConnectionGUID: lBI1JEMgS5G5Xoz4Br7kKw==
X-CSE-MsgGUID: RD9Mhrg+QoOuLr9PM6p6vw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4834307"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4834307"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:00:32 -0800
X-CSE-ConnectionGUID: 1J40X+NsS+ST8Ix6biACYw==
X-CSE-MsgGUID: 5sPmd1WSRIaaJ08Spu8fWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13029722"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:00:32 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [PATCH 0/2] Only access the PXP component pointer under lock
Date: Mon, 30 Nov 2026 22:00:21 +0000
Message-ID: <20261130220020.278579-4-daniele.ceraolospurio@intel.com>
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

Daniele Ceraolo Spurio (2):
  drm/i915/pxp: access the component data under lock when sending IO
    messages
  drm/i915/pxp: access the component data under lock when sending stream
    messages

 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

-- 
2.53.0

