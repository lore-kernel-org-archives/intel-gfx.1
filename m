Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249C7606A32D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JYOEpR/N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA40910FA0B;
	Tue,  8 Dec 2026 11:59:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2299910F9F1
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731155; x=1828267155;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ltEoApjoqeQ1VnA/Q0S/fhhlR0d7S1O83fVP0C656uA=;
 b=JYOEpR/NPT8fHUz/9Txc2RA17yiEccQ6HCDtWgwZkct/EiTBSZhp2y/d
 S+Kei4s7Kot6hnzTgj508zKvxvba/QGw0e62vw+tWjroI9gIJdy7eZp9n
 EpSQMwnU+KaAMQ0bBcz8JYU7mR2h2qL4/m9lTNTJn1sJnJtGWTao59lX8
 hVd5O7DFWQv4+9rnF31r3yVBIDvpUCTjy8Wj8lj6VKbZfWScqhPHRfLf3
 UEvv8QxbsPcqXmGqIgF4xVe0DM2QxrTte4DtyxIew8a/IdPWiVeotH0ls
 6ojkFOwsb5p8VZQcDwz1wwASriyhu1eJ7mp+oxPUNgCiG7cntZ4NP4/vR A==;
X-CSE-ConnectionGUID: pQACVpEkQayXNYLsMjxrWQ==
X-CSE-MsgGUID: rup209ZPQoyYX2xlerur7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582281"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582281"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:14 -0800
X-CSE-ConnectionGUID: ki84bkUvQBOnL5RFnxfS3g==
X-CSE-MsgGUID: CL+kKRUlTxiGR4FAg17PfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557527"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:14 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:13 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:13 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.18) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hW70VccbkqIDUOGdnkc2Ed8sqvHrA2k3xTpLDv8VlfSznrJhTYiNlqbYcey7ktrHv1dL48rFfTwOtZp0m3cDMUCE4CBjs7ZiFck6eVci67DAQEFmb3F+Y8QZCOJcOAUwVCDEpYeYJlz1CqxoXzRWx+ctBuat/bhvs7NyG1L9s8im9HFHV6mPDbXjaoJXsdDvn3AZKSBTnnNITjqUzXc6ehAxxppM2mRHFJE0EuhutFqancc5qEkeyL99OcYkLhmKVblwoYCAWj9Vj9o3DGuX7YeYohj2zZxnWmNU6oMbmIQ5Cpdbkr49IbOZIeXkgFcSrezSvkkLw7bLC7FH6ae9Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ltEoApjoqeQ1VnA/Q0S/fhhlR0d7S1O83fVP0C656uA=;
 b=pAOARIe4fNepX0kwAESScqaj2MF+uuVIURVmtUKA2O35PpmOfBSdh1NZnAT8KzciJaSzTyXcyI7zndpv/1+dZWzLI0y4Kw0QxQq3xCquyje3QuguoVixj60KLOwVgznPKSMKT7UdWC4FPPvjoCZ3pwh3N20YxrAR5Rf3ed69Z9W4wR1mZ5RH4lEJBGcIpoNhibXGXFh0kE3/CPrBlV62jmaEGoHn0vZcWIrcboDqZz4MQ/8kl20sTPrVN6GYeSgzk0e3rxb22brSrEtjPC79WlpB55iKJL7eOwdwSL9MKf+G+66DtnaR1H4iUWeZXDJe+p+OYRBhM7Cn+/E2Gqeiaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:11 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:11 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 17/25] drm/i915/gvt: Convert wait_for_atomic() to
 poll_timeout_us_atomic()
Date: Tue,  8 Dec 2026 12:58:33 +0100
Message-ID: <b5162e8ae2422439a9c93de51340c72c2b9a4c49.1796722009.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796722009.git.sebastian.brzezinka@intel.com>
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2P291CA0035.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::11) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SJ5PPF8F93806F5:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ff9f128-bd98-4d63-240e-08df5522ac44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: zrc1l++aLOCYbtkTlquc9PQu0QMA3MR6p82ztT/VnOgHaiyOTgUMUKFvTCEjnaKrHwMXRQlgjTJc+gSkWXtstZkEepilAxIHopvF0hBtpD1JyzPw9JJMK5eKV0cIy12dg06WWwRjdaQfz3Ow1bXDHZ/FYvK/9NHDc1WmF/EA5kWT0kRTdpXgyxsf2yBB81vvU8svcbLsVG4rsO+iyfe0txtc/cGorMT/QHSCU/VI/c2jHMWkM7T66AOYfTNERUlFFuK8ljgjHGMdCkTFZeW982LGspmfLR98N+8rK3lywMVVLmYmVlS64uNpYq9uCxphVvAcKgmgUf8OA+3DTA82qwWSySa/QKoLNMYPo6fbx33XzFI69HUtAxIFQlhZVegq1orETzPVCAvPnmYpagxhY65PppG7ZNqDQavWvLBMdGxQvEwhiSA94VixoVHdd73VevWT3DUcvAZruz71ydtSEopgyHC5vk7KIuhCqApYaPNSQB5JnwBf8RrrIGv7R6+/3WWATKVWQ+4tDmS0JMuifyXdGhWJxHK6YMhB0FiOqPQv/LfUnwggZvuiEQ041uip2FPOTtlsc6woa7bJh0MOkPMJSfEAehLVkGjdrAxNSUXMuRBPOfLwkA+b6a36JO2ZlqhgN/rGXDL5Pvmjk6Pcl3T/olp7D1LgGI7etr2dy2M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GlcfD+9kouUsVfoV4eGbR4nM7x/zdZ1IfylCgUYZHqwHpZAiy9Mq/Ywb2P5r?=
 =?us-ascii?Q?h0IBvw4YYxPReHxX+RA8uoyxDgP0ulhGJ2dL2a6xnWGf2YxTQ4MrYOchG3jj?=
 =?us-ascii?Q?TXDlkxuuLoy3A0GQ9ahe5CCVAPv2xPdVRoMiNxnZLDZJksvdeV0LULY9Jv7d?=
 =?us-ascii?Q?Nnn8rYOeB0ivVqVtwmPStTM9gK3UU3hMPuVrnhUdwPQCI5lR2ExdZRED8zk1?=
 =?us-ascii?Q?Ow7BOh7GyHUvJvNlrhSSFvB5ptoeFRypu5ynNUC7KmS+Gt+wwv5VgOl++hxY?=
 =?us-ascii?Q?Wq54g1GbU1FvX5HNaaFAo3rRoKG5s0vgaYaUm9J8at16cRGciByqzXDurWHv?=
 =?us-ascii?Q?6yanKnQFMQqevpEXZqbTTXZ+cU8Km14Bb/mUa3iHLCv1dPcvhmBanVWdOMqj?=
 =?us-ascii?Q?xyEZRWJnsihBfduJzfsVdd58WFkiojKKovPls6g0w9FaP7vNX6VVcSGH7lPL?=
 =?us-ascii?Q?xOGUhfnmUCgaTL5vhLbfHN/8iZ7A59+eSjguBIFMs7XIkveqFIG2mxZ+fG5v?=
 =?us-ascii?Q?OftpEeytbmw0+8tQiZZZx4323ycpFja+yMwHd0Tn3A0B8W3a+TbL9Q/y/4zx?=
 =?us-ascii?Q?aAn6375zKVNcxXBijX+YI6fOgOoZDmsi5cwvo+jHz2MkJlANfjvrjdmTnfEH?=
 =?us-ascii?Q?1XB97Cpj6Pae/rWP+5rr20tlXEco2Z2kTQj6yvvTWH5zEQUiKURsKj5nLVE4?=
 =?us-ascii?Q?G28ivZ8EEkqqZawoCTlnHI0YroZznlyk+FCwzvQvvjU37DNo6wqMAH7dpWUu?=
 =?us-ascii?Q?2nMFKGvcmgwx+13iOy990FjreXzNCUNaSLxWRbXKl7pCtzaDWS7WW40n4QW+?=
 =?us-ascii?Q?p1QBqO7Bt8iS9BMz4daJ0SQsExg8f7VZhp/954PRnKwFJTUptCHAJGpkgg1O?=
 =?us-ascii?Q?kPQ26mVmtRZLVmjbA1CfQ/94bQl6+gW3o5Rjx0S8WgMkt6TQskeGIYEb3tgy?=
 =?us-ascii?Q?/iZAk+U1/dmyVxhemABGYMPmkp+GGhrQ8vLdBk7NEHXfpIk6J/RwH8bkomqG?=
 =?us-ascii?Q?7/XRYpqKo0MrxuZWy5vNByGqZPdvpKAua+Zrv6AggCb/nc9+xAUR8EzLBc9u?=
 =?us-ascii?Q?o5NuPFrLvLmSMOncHEQQLJvPffjoBGuifSV6r4C0pwK9a28e6CX6l55NOaQ2?=
 =?us-ascii?Q?zODIy6Li0h12+tC1ovy3Lk+tgFUzpI0jlazhYb3aGdaECGLPK7gIo7c4FzwR?=
 =?us-ascii?Q?hZY5Zlschv2hWgb+FPq+IsVfvEfyfjF/snGQ2TTdatv4d6hKuYNFHoJsv5mm?=
 =?us-ascii?Q?1S61jxzQ8Xh+VESgkzc7lticefLKq6YaQjJsD3MLz1JmMJx2PtlmmZy4Wja+?=
 =?us-ascii?Q?a47ZdMqmV+xwUU5OHFw3sxahrZ0W+u7ARmPOtwVMnpPiJsyYXNZHIRVF3WTh?=
 =?us-ascii?Q?PZUMte8M3dpDzGv8dspHUYU3/W6F6AMasdjzI457rStykcKQWNSvQoYL25Fu?=
 =?us-ascii?Q?fmpQgkFv1t11PcHVObEEBVRatGbmHhxJv4o7/I+9ZNkQZu9DYKH8283GeRKn?=
 =?us-ascii?Q?4cLbwafVGb9/aniWHviIgpgNa/aYEMqYNzc8DtBZG+w/+EXR+P0x8qeWZcqe?=
 =?us-ascii?Q?3OSFjOaHBYZHVjMxuihpBPKRMqzLPtGal25b/ypz+9JHtajVr2JuLhwng9Y5?=
 =?us-ascii?Q?/j1y7OpwgHg7C7inwAOHGInN13eh40Sywuzsfg9NX45Ik475rx3tcd1goWgG?=
 =?us-ascii?Q?H/8G0uFIfjsiZQzxF0d3CG0lahL98eSJfCtxxV0gycPVAsLJLo5qpE7xh1LF?=
 =?us-ascii?Q?CUiVr9id2Io7JDhC20Z5zKD6zVJfmHM=3D?=
X-Exchange-RoutingPolicyChecked: ARmSTZGoZepQDQc0SGHHGt0hpKlJy1PGn8EmZ2HgU84SgM/kXSBCeHQU/chkvvTBHYhg6SNmm0AB+uj5+xWouxVPDkgHn9F9UijVZ5877CjoO4Rx+hg69DPyVq3ivcrOYYZZrJVinpyK7eFKXg9UR7ExCzPqHMkmYmegFs3i3CTQLpESqqZL5CbfQEecPMNg5nRtT/JfFP8DwX+ZhpNv458AsoVkhrtApen6YSn7otRpx1CsAZ4PPT5X1XMHUD+MmQ9uDHet86H+/UWfPBrQ1uvScj2gkW+KYxSjk+gby1p9AnGP8MtQs/TO9gOCuJ3F+pNgCmw154MN33GsEsEnQQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ff9f128-bd98-4d63-240e-08df5522ac44
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:11.8572 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: peMY8ue2odLiXmrv/zzOO4+8K1fksZG8LYcXC62ywE316VKgKKCHQ7Lh0V4zAuC4TFK1QDwL24wzS3Fv6IuDJ2cp2o+HrsivZZ/+Tcn1U/Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8F93806F5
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

