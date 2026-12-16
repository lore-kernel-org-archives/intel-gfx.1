Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4834B606A322
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 04:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ls1Jhvil
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D019510E55B;
	Wed, 16 Dec 2026 04:59:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 223D110E0E6
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797397137; x=1828933137;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ZkrBIokmiPaJLFPmrpEkAVPrQs8IDuQ0I2WMdPqFXLo=;
 b=ls1JhvilTF8gCR9v+ErX/L7sCG3y3tk4g9+QuN2A6xe9mQjuguHyofeU
 OzRJIRRRd56vtEFQ+GpmAU6HagCs+FIPFu5HDL2GkWkX5Rb1UF3eyrphC
 NYuVc2oKJApVqFJw2lMWLqzjyhtyFhBXcyXh4pCHl+2b5gEKRGVJp14fY
 9Ht7JqprFaam+JpxkWUTX37dHQo/PmFAt45zOO8Ll/OrWf6+AzugEuF1H
 HNySg7GGYdGU26dANs1tB1aRuCwdu4ZSsT0cxKOR4F3mqEKPYX50rs+xR
 dJ0dj5Y3HPsvbf97TjEQimQdHE7Jbbs48qd97TR8KUaCEtfe06NFqXgj6 w==;
X-CSE-ConnectionGUID: I55Z3FwUTxySmu+v+CS5Ew==
X-CSE-MsgGUID: G1UPEbQ2S8Ca9ZMRQsdXpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6418786"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6418786"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 20:58:56 -0800
X-CSE-ConnectionGUID: Pi/0T/X6R36Ed8lUsT4KlQ==
X-CSE-MsgGUID: 3hr2euABQ4meS7joOS5Hug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17140261"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 20:58:55 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com
Subject: [PATCH v1 0/6] Enable VRR with pipe joiner
Date: Wed, 16 Dec 2026 10:20:04 +0530
Message-ID: <20261216045010.2314075-1-mitulkumar.ajitkumar.golani@intel.com>
X-Mailer: git-send-email 2.48.1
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VRR is currently restricted to fixed refresh rate whenever the pipe
joiner is in use, because the transcoder level VRR programming was not
sequenced against the pipe level programming of the joined pipes.

The joiner splits the mode horizontally, so all the vertical timings VRR
cares about (vmin/vmax/flipline/guardband/SCL) are identical on every
joined pipe, and every joined pipe's crtc state already carries the
primary's cpu_transcoder and vrr.* state. The remaining problems are in
the commit path, which runs once per pipe:

1. The shared transcoder gets its VRR/LRR registers programmed once
   for every joined pipe, and every joined pipe sends its own
   TRANS_PUSH. A second push in the same frame may terminate the next
   frame's vblank early.

2. With VRR the push latches the armed registers of all the joined
   pipes, so the single push must come after every joined pipe has
   written its armed registers. Nothing orders the per-pipe DSB
   commits against each other today.

Mitul Golani (6):
  drm/i915/vrr: Program transcoder VRR registers only from the joiner
    primary
  drm/i915/display: Skip LRR transcoder updates on joiner secondaries
  drm/i915/display: Use MMIO commits for VRR with joiner
  drm/i915/vrr: Send VRR push only from the joiner primary
  drm/i915/vrr: Don't enable DC balance with joiner
  drm/i915/vrr: Allow VRR with joiner on platforms always using VRR TG

 drivers/gpu/drm/i915/display/intel_display.c |  7 ++++-
 drivers/gpu/drm/i915/display/intel_vrr.c     | 31 +++++++++++++++-----
 2 files changed, 30 insertions(+), 8 deletions(-)

-- 
2.48.1

