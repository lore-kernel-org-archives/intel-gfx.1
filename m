Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D157C606A322
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XN4i+L07
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68E9D10F30F;
	Mon,  7 Dec 2026 12:33:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5376E10F30F
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646822; x=1828182822;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ltEoApjoqeQ1VnA/Q0S/fhhlR0d7S1O83fVP0C656uA=;
 b=XN4i+L07TWMnge2KOaPvMPneFtKYZ4nu+udBj5MQn2x8QcrbDqDImBbt
 LHrAK807Os4Er6vFS769N71p2fh77LBwoeaHI2eFxIu5AnG98WMbe22zH
 yFTRUUgTLNfkyr1PPnPxVFPqVB0NEu4XwLWHDcnrfYMSVfzF1wfzpMpA7
 nQh085gdxzAeXnvV5lRLyV+Zej1BPdKAFDTAwZDAI5VPeZR+eXWYojh4B
 O7McjNKgs+KYmmwq9dLdKKOc0mlA+RMReVxYVt542Db6B+5T6RN96BedI
 JBomgqfqY+3W6URurPfJMnVkeELGK8HvHcXN9vxMfKOpFk5qT4ESJQROP w==;
X-CSE-ConnectionGUID: o/JLOqAOS+S6QLdgqI3Y8A==
X-CSE-MsgGUID: 8HnPhjZJS0aPsEGWGUgDjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630292"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630292"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:39 -0800
X-CSE-ConnectionGUID: hxQnReRWRaKuxDCeJfcwOg==
X-CSE-MsgGUID: 1l12zV2OSZuaKRP+Xm8zlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937101"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:39 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:39 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GIzDaChEJxPzpyWN8RrWpSpt5O1tzXBbAGlbi/9Xb+a8LyyNKO7dpC8pt85xJvoGzHCeqkhXPFSB6lJIrFbEEVoy2k0C38Pn21usAo2fiT0n27yidOh6gBgWKOgTIkSjp7Re0soKWJXWdP9Eex4KcNtdieLDspxV9Ft+DZ4U4f9DlEQW8irau+QAMTAUgG3oSOqbriNvbCDBzGyx/ogFA/RlmaROXDVF+NAEutfyVdu8IkG7ZdLmryKTBsFR8aYLqj55w7egOlKS6rJ8nI1zM+Fyp9zvs2RI0QEXqgblg1S8+KZlEUhA9XR+Jc7+bezoOMHfiQIQ7VAhwmk+WzWYDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ltEoApjoqeQ1VnA/Q0S/fhhlR0d7S1O83fVP0C656uA=;
 b=zJLIZ1CCQbyEC5FbBT+O6Bvl/kL6VXOt88toGr+MkR0g/KYhGovI+1Ykb0j/oC2+ro/5q0sapqeOapczPwhAy5jxQLERI7j/X+F4xhRFkCfqjZ75Aq5k6YrLVR6znUQwElvTIuHj13LYn7NsHHm/FyB5sij05JnGlyP16wiSioWwCw4+FNpkzl30C5reGJvNY32eIJLHaBj+2UAXS/FKhMssaLC0r9o21x5Rb7Jo9ERYhQkp73c2MgKNDyylQL2RB3YqhYKRxjVF9Noew/Plf+WKDrVCK93Gwnm/XzfTvIZrna9Z0s2bJbIcindx2KzCHq0CP22vwd86nogBWTKIzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:32 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:32 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 17/25] drm/i915/gvt: Convert wait_for_atomic() to
 poll_timeout_us_atomic()
Date: Mon,  7 Dec 2026 13:32:45 +0100
Message-ID: <9aa5aebd4a3646fda3eef27d45428266c61457f1.1796632862.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796632862.git.sebastian.brzezinka@intel.com>
References: <cover.1796632862.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1P189CA0002.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:802:2a::15) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH7PR11MB6427:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bf1bb42-98db-4b17-02f2-08df545e4e28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: GKP5kHiqI621yRXhFvZeoxJV8TxJVTzEiIhb1l2mXfddhBY5H6C6nwViIDmuMxARbQGsRA1UZJkT5qlJfFkMdZFva0QI6f9fvMEJNq5ViBGK8k5a+k1kmRw5zm2HbVfYZYV3Z3uq29Q2yZBM/vJKko2kyN7kf7JrU3U470vjCVg8LGtaFFBr65cgvQOR3wlQFHQ6mUYCatto4/gDSz9pb8x13BLb898bah2tW60gIH1B8s4RoDtIrnlYk6fJd2bNRd4Grjb9innnRP5JS7UfiZ5uuulzFSsoVy/U3VT1u6HtGhMCLHnRG60Ouvv5up/+aPdrQigFLGjZKKvi+4vDaJfWrIzJTNuTBxghnP0eGEIxw5ksoGg8k/xrKm42eSTqXdVAl340cD8w6lnKmzpOLgEqDV3+E8HnXres0U2fdUsDQ5akW8rB4qaCezNjjvoUaMAYlLDbwuDvh0av/kPyWdHHDUlm0GwRiKjG0uBX7/UBtJcUooZVCV5nqJI1FKvuRsndCAgYoUJC6AR3yslWDtuvIEttSJGamHaIQbzJv5Rj/I0xGchJg85wKGqXD+rl4JzuWyu7YTnOmukhyq3tTT8eV3VEFLWcHeScMG8Xih788WHg2liKejvMamuLaS+KUMMw7ZzlfRmORtdaHnsYW5RCRE8iZ7dagum2tNgDRbk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qBT1KEZ14x0viZRd0ODOXTZYnC+/A45W76p/Jv8jtPHzyWsfoyVr5Hj+0adH?=
 =?us-ascii?Q?Upvv0IzIdJzgumEfk3+UdvoZKbCvCv89i4nfWVJPudUPQgFOuRRuqgseG8Xw?=
 =?us-ascii?Q?4oMzddVZtFOiTbJ8eu1qTrgEwSk6pKL5VTmgjBFt6XlVd8h6Ptvh+GJF/9E/?=
 =?us-ascii?Q?DcvcRNupsRc3quViT6i3pIOkv3qLVRgxZcGD4eEMDvreiOMz7X6w04lNgNUB?=
 =?us-ascii?Q?l9vRrN/fdsqz0tXeGs2CbvVxZBJnB4g2FsZG32ZdDOvmbPu8cx9Aid8Ya96B?=
 =?us-ascii?Q?hrpvHHWJrRxVbHIvl685ogwzVoqIWZOobJ5yPboCbdjD73mIIlFGjIEQNKBy?=
 =?us-ascii?Q?P2laKernxRHG76C0gvPC9m8QTdowJmadfeJC+PGRBb9KrKd7bJtbD/H/hdZw?=
 =?us-ascii?Q?H7q3dcUtvirdjuFZPgQjyp0/nMqXv7b1wCdnqVk6LynjkpkxTyyFtwDpwEcE?=
 =?us-ascii?Q?TyyT41Ut7feRyr2BXll5BMOdpt2er0z5lhl96/UjM7uSofe/6fKyemAHgq4M?=
 =?us-ascii?Q?1uQ3JEKiPOxxrH5vEBmH6eFR5OWqxjbDG+BMfbbrtFDPsXmJz5xA0Wutjepq?=
 =?us-ascii?Q?AFhuwTgQh/ktu0JBqzyiU4MIospz2j6Bqzh7RhMAAGg1FODnrWZ7bcLXAvf3?=
 =?us-ascii?Q?/i/ctH+jY30fZRyQL7iDDTc1XVxJuSmZQrL2WIckGfs3ztaC+SWL8oqattNi?=
 =?us-ascii?Q?0DqCBQHHzF6bpoZZpheAQEbQXoEO42oQ7jx0zJjk5/69TsKQDRdLl4GtflXr?=
 =?us-ascii?Q?atOZF55Jx0lQ+5sBAMKFg+8ogaqTlyetqozoq9I5xzdS760izFztzE88m8H+?=
 =?us-ascii?Q?TJcVKRAtKiTrLJxmyYVIKoDIAHIpzUD7oZf9Su+PpzGFFu9imdlItSuT6sC+?=
 =?us-ascii?Q?jqA82Ydp2OkJa6jhrNvFMzkzbzTGcgB+7r5NXMPNTTe26zXqOkKEpmeC+eb8?=
 =?us-ascii?Q?pvsGLk7tQMKA01umAzQ7SMyJowiZkktcrl5TcN8eFvCNfBOmjBk1FV119XUU?=
 =?us-ascii?Q?TvK2ZrjDQKWXH7Z0BipUn5CZ6GgdjOegfjtk0h02DLRET+TPxqeNaNq9zCzn?=
 =?us-ascii?Q?si/wi94iYRHAPOvQG5P4bgXQG1VZMeyQwhxg5CmDiETwGnZaS5LMGCVave50?=
 =?us-ascii?Q?S8DeSsjweQ+/WD/PTnD+C4CpWcYKYl1EfLHQrnfryMUeBMzjBeK42/Z18d3n?=
 =?us-ascii?Q?tbfEiOJVDDlULlM2lLk5K8R+11DYeKQpRo3hqfnRLGDhbLpTMeVx4vCLyrQZ?=
 =?us-ascii?Q?vkeA5FW5ZJyCaAWGEWRxLZMnl58n9EP1mQaXmEOG3koCXvSw+VhfNkpdwHrb?=
 =?us-ascii?Q?jzrKQerQzWlhUl0js9KYMhp2jFYD1EM0E038w89fE7k+dClSM1XzobeiqeQl?=
 =?us-ascii?Q?izbU0yb31aYkoNN9fNAy5txKX5D4mcEbzNK86lmkccrOYEGht54iqYQ3wCG1?=
 =?us-ascii?Q?XxqoAb9Rk2LQjs8pTqyvVFsbQfphYy88+4VOLrjwEq9wf3dgpYHh4xZItKD8?=
 =?us-ascii?Q?rhUxuPbjmOWoGKlsOfuocZJ6y1FEus3w0vPF9wNPA8crq3tfS0MmGk5zwFp2?=
 =?us-ascii?Q?F0w163lNXX2V7vhvO21SbIEH/cdhMmEIsLxwHDyEVPq0LUsn9hAsobD17K6T?=
 =?us-ascii?Q?Utd/wjijFq58HyPECLMYlbKJbSco1+vhgNoJwZqOp0L+aqiojLCK+SJ+5FTg?=
 =?us-ascii?Q?/+Usk2b2uPiituJk/HsSd0P58UV2/0MP6qTcA1O0TFIPxG/r6ch5xWeDXxub?=
 =?us-ascii?Q?j9kETGEtao4xzIuk0e5LyHtXfsGHAs8=3D?=
X-Exchange-RoutingPolicyChecked: Ta8/SHIG9i/eE71jfv6oGF2A8vMClzk5wbJZDE8VUE5M+i0qj9pVIYg6y542VPPlD9yCZpOBznxHbfawC0PIifZfz8bEzUDyZgGWLTbKnQHZ01YR7f2kvdXky6Bb0PamFxFbE5y5b6XPyuhM1HtZSg0tiEeqlryn41XorCWo2e3z+EJd9Uhk9ufi2jvK5Xk1otrLGI57wXZkyLwi3plkZ3T44OjspU86/fzBzdFHBmle3qaTZvlaph003mjy8oNB9RJZ7ZxgPBCbrUNxtygODdtmjHvUFfpvPwzjNqkA77zsYTTmlxyhRqlWLklIMbd911rVNfEl5PXE7DKFXd1n1Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bf1bb42-98db-4b17-02f2-08df545e4e28
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:32.6340 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YETDunkkw9LM5bE4l4vm6kSbAdz4LbBOMEfF6EquhBn6nu+LgPTF5sBYSdCTAc5VZIVqK3Xj+5JjzCNLmwXvyd/maDThTWPvyoUEhuWl+eI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6427
X-OriginatorOrg: intel.com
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

Convert the wait_for_atomic() in handle_tlb_pending_event() to
poll_timeout_us_atomic().

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout, so use a 1us delay. The MMIO read in each poll is
not counted, so a wait that times out can last longer than 50 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gvt/mmio_context.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gvt/mmio_context.c b/drivers/gpu/drm/i915/gvt/mmio_context.c
index a93999ba8092..b871dd2f9510 100644
--- a/drivers/gpu/drm/i915/gvt/mmio_context.c
+++ b/drivers/gpu/drm/i915/gvt/mmio_context.c
@@ -33,6 +33,8 @@
  *
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_print.h>
 #include <drm/intel/intel_gmd_misc_regs.h>
 
@@ -45,7 +47,6 @@
 #include "gvt.h"
 #include "i915_drv.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "trace.h"
 
 #define GEN9_MOCS_SIZE		64
@@ -372,6 +373,7 @@ static void handle_tlb_pending_event(struct intel_vgpu *vgpu,
 	u32 cnt = vgpu->gvt->engine_mmio_list.tlb_mmio_offset_list_cnt;
 	enum forcewake_domains fw;
 	i915_reg_t reg;
+	u32 val;
 
 	if (!regs)
 		return;
@@ -398,7 +400,8 @@ static void handle_tlb_pending_event(struct intel_vgpu *vgpu,
 
 	intel_uncore_write_fw(uncore, reg, 0x1);
 
-	if (wait_for_atomic(intel_uncore_read_fw(uncore, reg) == 0, 50))
+	if (poll_timeout_us_atomic(val = intel_uncore_read_fw(uncore, reg), val == 0,
+				   1, 50 * 1000, false))
 		gvt_vgpu_err("timeout in invalidate ring %s tlb\n",
 			     engine->name);
 	else
-- 
2.56.1

