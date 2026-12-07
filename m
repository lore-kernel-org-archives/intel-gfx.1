Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567FA606A31F
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Axw8LOw7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE31410F2EF;
	Mon,  7 Dec 2026 12:33:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C569D10F2E9
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646791; x=1828182791;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=B599X1iozBmunl5brRO2bBlklBOU6nJYLsvR1ApxEek=;
 b=Axw8LOw7jLtvzl+ABEBxOukWUoVYg6cWiRWOu1aZyD8LEMJgU2dKUjoW
 zZWu94tngzZHGinPrffLAoDlFr/Yc/NCAAHoHOltSMS2+HKx+5x8REwJs
 +RJAY5mHoQuQRcOdt5jTCQyIUigI++8A0onMCRwHttN4UX3wWMdT5eiv3
 Qquoi4lNWRB8eSKCFVDP5KGgXwDqkf7H8TFXpY1Y3MtO0lOPS2HBNBGnr
 nwgZHlq47V2wuc9Kpc4+tUKYsrPlTLWi16Hw3xAM5PBhVps4fsBC31v9Y
 Zuuh7tyofFuRyXIPRELZtpfs84TH8ZxvUhaK7d9BFmT+07Ka4IlBxa0fy Q==;
X-CSE-ConnectionGUID: /ReCU2mqTfqy0+3L6QllPw==
X-CSE-MsgGUID: V/dOqjVURjymWRpumPG4Tw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5567650"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5567650"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:11 -0800
X-CSE-ConnectionGUID: 5MXpuVRKTvyQ8O1H87ksog==
X-CSE-MsgGUID: Ix3o0TsGQXO83fKaXp7/2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="6154589"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:10 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.41) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IXZ6RBcmcg2mXF7uS7iHS+EGmp/L12QUKfCNoYNjlanHcgeZkagcdOo02IABWDPJkOIYdS4ur3JIm5uxl9xoAmkAHBM3ic0thFgShRWGR+oflHEYVSzQlTwgiQDn23aCB4Oqnehbis0SbXl5l1YzS4lN+bqwpygC5DSwqN5YpemS6TrJO9HMPj4pB/RWuVwZgVozQD22GEvlYum1A4+z5UmbRIu+WqGTOs75S/CSOMdz12HALYtxM1Z+L+8TpEfGehO17aH2a4GAQjcSn4PFIEf0PZBGHT5hXFvtChi6tQys6aWxBFYnvtiZ1lyQjqZy5h3Cgxz0m+Gw0k1FCWFldw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B599X1iozBmunl5brRO2bBlklBOU6nJYLsvR1ApxEek=;
 b=pQT/JtT7AprSzDr3TQTeyMLtXFsI3mnIp8ptAPRy1nWj16Ijzi1RgfJGsvetS6yPj80nZ5LEGemGOQdFWBhKMt2ZE2JKyjTAc1cBuq0WYAMjeEa3pCuvpcpJWuesXhhx2xGnIQvI5iZ4ptxskbjaRh9iKv15DXsEG/DYZEJ12vjRhXdhkEeDp9zpfYpgZn8OH2lUzH9tjnvswEXFXBfXAeNPYfuWzBhHgZtrSROCEyyl1/nFfxxfDmWVn/F0SU5APjt5690xrf5vgpfmGKBN+YOp3YHhgtha5ZezPdQfd84ArEdKHNfCrOY1fE9DjjPUj5SLEvHTGO5SnVQHrYNWQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:08 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:08 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 05/25] drm/i915/gsc: Convert proxy waits to
 poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:33 +0100
Message-ID: <4e668bff395f58ed97c6221642e4a3f705fff832.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|LV8PR11MB8608:EE_
X-MS-Office365-Filtering-Correlation-Id: fad0afeb-c0ad-4c28-a8fa-08df545e3fbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: HDO63Aj+Dbfg5JHA3stt96oT6Tol/hUR4XZy+4C3C1WL66l/E5mQUEQYk6wDwCnWvVtlzq7f8HuPvbnqLFOJekn+v5jrBjjbngaqqVEGMvZoqCSTQnWX7T7QDzQ3LXrtLSadv4NbTIGtCVrpTAQ1Cw3amg7K/Q6/8dR72FSbVvs0wDQQ8sW5S6Ugl0WeGVpgqsR2PkLWurDy30u9mcRBdjrUuR4bql8JnOX7xThaFHhK1UNZIsGyctPNl1UL5Dm6RKkJjjKfK39yckAiWK8wmZS9HT2lewb9x4swSdAMnb8I9xFXmQfiIGDoap2wDIYfW5tjry7BP6VMM9Au9i7wTmr3lx54gpeHRV+Flx92LWOvbusMgZpWJGGRk52tR0qUXM68ETdAPSmL4SWcPgljiA+oHdnhP+JvWQ9BPM8GQJZKhykiE5u1dHSbiDS3yzEW+oagFz728fEfKHcQEbpGqh+p82HPJs+iwDxcN42Iv8E4sgrfNYcOvh5W31vbmguQ2pmLfMzRSFEN4pi0WFL6XzRFSdZQLehPVsECv04l87BnMygsGjcXJGmYsXY10yZBKFlNqIHerwAHzm4nCBHx7Aawg5xUr1pWQQSfj1BE1m+lOM4DRTSyOP/qPmXySg9b+fGsIoepQL6QIteEPnBtqVIg3O9xQ3kACTmBjV8tFgI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?T20w1D7mk1pnYRkevqfMgCICUFsqer9FU9BgKLtirIpelreWJWnH2aocXVYJ?=
 =?us-ascii?Q?rA/71Hj3C5GxmeakNu5rDOBfkfm3oTLE6PU65skzP++xWL9Z8f9l93NMk9Dz?=
 =?us-ascii?Q?8qiAKauzqjyLOj3pFrcHTxtfg7RqQv/P26fh1eufB0/XJ9bDrhr6HATnFZsB?=
 =?us-ascii?Q?RblhP7BBFoa8ypjg8CLoIlnsb6AYzdOBE6WmjIF4k5QuS8QzGJlk9Qlg8B0E?=
 =?us-ascii?Q?duDBR3aNtLliuVaYosEkhA6JFIrT1DcP5sxVvw2Y/Ghb7PZMiLFOQaDDqjAd?=
 =?us-ascii?Q?MvoFtk1Jy0Xw2rTmUPnC9mKi71IsF6z7l2hly2UIAyGB6FnbKXwF69rJQAO/?=
 =?us-ascii?Q?hwg7JToOg8ma5hDOWjggTMWNFzctGZqkrzQCCb08PBPSEY0VD0sxqcV9Qny/?=
 =?us-ascii?Q?75U8YZFClKzERnMLI9n42ASh5jJ3Bkd4U1m5V9/LSqKE0QUXF4YdtwG8JCW+?=
 =?us-ascii?Q?DYslBRTq1T5H2MCoPvl3LPbqglryL8FYBiv+lXpZVJtZ497PhPomVe2yQ0DA?=
 =?us-ascii?Q?P96Y5xVY3WTRBIc5x+FIn2l+gvaz5Z44dcolwWv7o2M3f5DsbujEcJfFvFcZ?=
 =?us-ascii?Q?fqqf/dBZ/0SZeULvqqUgxk9xaxoLn+4KWdXq/Dx4N4jqSqmJzfKUtaZ0le9b?=
 =?us-ascii?Q?aDLpYO8AFrxIy2mIdEG+IyUevcM1fABgJwcKZkKkACiVaKJVWXAU1wTVuyPg?=
 =?us-ascii?Q?8KjTioCPILx+TfUzgSPOnjJ9XHl18YL3q3ilUKuZrhMGdbyt2WyRcc2MnUnM?=
 =?us-ascii?Q?vpQxGnJFBWeJyHHy8QEF0QIMblgZbPip6ekesKMLqIXDEJHYwTznZWHU0/p7?=
 =?us-ascii?Q?eeT9gI59wD6ggoL/7SgmsrqvgjfFq0GBl3i5s4GFZWK7vpkVK8+csIP84jtm?=
 =?us-ascii?Q?TM19SyZrv8rEHbTYy95aqv+qv6quXXPIU9Qup4R971Iu1WLJ08g64B9ycoV6?=
 =?us-ascii?Q?MknI8dZawCq3wgurqklmptuv8I6R+8bPl3kWFGeBkWdWboixarFEVylSE4aE?=
 =?us-ascii?Q?ROdqmejAXa5HTX7rAydRi++NsuB4pLPpBKSxkqj6Czayp+3x3qvhI3uCuzr3?=
 =?us-ascii?Q?yJgXroI4FaQhOv0n+2OIxqAoMPCW4C6e0760/8++ffEOkZTbvXMO7HhAzwOj?=
 =?us-ascii?Q?ByG5CJFgp3HtWp4FmI7kSWIRkr4k/jw1aLggnoTLtOnLVG6IkeVg+6jKzViD?=
 =?us-ascii?Q?oNQ6h13dVqbCdzYe6u9hdUbvIoCfg2vk8KIwy9FCn5K7IdIJlVoVh+mQaWyb?=
 =?us-ascii?Q?0UalCso0mHsvB8OKLkp1ZkjGbWDKPdQc+u4t0jtMN4ZmXMDJNgnHYqr3YlVQ?=
 =?us-ascii?Q?ZdM6Sy2qr6ce1DxabhfEZPYoLY5EUOo0jcpTnRHqNqjbGQJjKULSHUofXq2p?=
 =?us-ascii?Q?9FZzGuv83po5pM43MF+FdJb6stIBXA+oGBVLtyQgH56jjr+f6+p7JinvLihS?=
 =?us-ascii?Q?EhT3ZRs8X4lPF2mVpx/BtWoGtcrBaoqSY+KjEGQXhHo3aZk6A/PSJ4vDW7QM?=
 =?us-ascii?Q?mjtl+idOm6fTm1/xgyqQddO2mKt1qpg4sIq9Butwad5Uy9Kf+jOwp4ddS3wl?=
 =?us-ascii?Q?Ei43tIjiHHHOXHisGwPqFTS/VG8fyoatdRAuf6bGsrpnKd1Q4zbu/Uk2qZ9z?=
 =?us-ascii?Q?+7JOd0DvsbwHf1n3Jb2HjEF4vBskMfxkwuRDWDxjID/mkYNIOeVf7lRQ97Hv?=
 =?us-ascii?Q?J0Owt3MIbmJx+bqgPL8iWbwHOsaeYUQGizxHBEWdBtvC+GqOXMhQd0sUpUJa?=
 =?us-ascii?Q?QhLiV3w9Iv7+uKQFj0pIjNt6QOxN9HU=3D?=
X-Exchange-RoutingPolicyChecked: Mb1CTb7V3CpYA4wLWrx9avkDjY693p5+Z6TFpPkhsnyViRAbJ0h+8VawTXWOrVYeLTS4APQOaWlqpt8qSBxidzlz7FSrY/364XLjv1KObmqfeO44MtT0226nRSyyR0dfHva+In464ah34Wtg6raEzSrEyCGQFykVSCQ/HDhM+1ly9QRmKCtmYiKf0Zx4QQqnESDGQibai/GgfNh8IgT7gfcSUzHZ8qvpqnssxnaJwD+kMMTY76CdLU0/q8XD+eHBuoWH67ksOtl4ktO3yLWA5LnEB3c83sW56tdr0zXeUhwVeEPKC0n+WYMYicZrJ2IS5pjRFBUQZkA0P48cGRGldg==
X-MS-Exchange-CrossTenant-Network-Message-Id: fad0afeb-c0ad-4c28-a8fa-08df545e3fbd
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:08.4717 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sAgNWXWkUtIy3DpYKzC0V2Y/vY/P06A7yz1+4E6r0OwTz5WsWBJkDO/Roq02Gmj+9ypkc56Do3rCFuEp6U5TXzUhd2Ut7yVco9N/3v5ZsN4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8608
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

Convert the wait_for() calls in proxy_send_to_gsc() and
intel_gsc_proxy_request_handler() to poll_timeout_us(). poll_timeout_us()
only takes a fixed interval, so poll every 1000us instead of backing
off from 10us. The waits are 300 ms and 20 s.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
index e7444ebc373e..077a31bceb8c 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/component.h>
+#include <linux/iopoll.h>
 
 #include <drm/intel/i915_component.h>
 #include <drm/intel/i915_gsc_proxy_mei_interface.h>
@@ -13,7 +14,6 @@
 
 #include "i915_drv.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_gsc_proxy.h"
 #include "intel_gsc_uc.h"
 #include "intel_gsc_uc_heci_cmd_submit.h"
@@ -129,6 +129,7 @@ static int proxy_send_to_gsc(struct intel_gsc_uc *gsc)
 	u64 addr_in = i915_ggtt_offset(gsc->proxy.vma);
 	u64 addr_out = addr_in + GSC_PROXY_BUFFER_SIZE;
 	u32 size = ((struct gsc_proxy_msg *)gsc->proxy.to_gsc)->header.message_size;
+	u32 reply;
 	int err;
 
 	/* the message must contain at least the gsc and proxy headers */
@@ -149,7 +150,8 @@ static int proxy_send_to_gsc(struct intel_gsc_uc *gsc)
 
 	if (!err) {
 		/* wait for the reply to show up */
-		err = wait_for(*marker != 0, 300);
+		err = poll_timeout_us(reply = READ_ONCE(*marker), reply != 0,
+				      1000, 300 * 1000, false);
 		if (err)
 			gt_err(gt, "Failed to get a proxy reply from gsc\n");
 	}
@@ -257,6 +259,7 @@ static int proxy_query(struct intel_gsc_uc *gsc)
 int intel_gsc_proxy_request_handler(struct intel_gsc_uc *gsc)
 {
 	struct intel_gt *gt = gsc_uc_to_gt(gsc);
+	bool bound;
 	int err;
 
 	if (!gsc->proxy.component_added)
@@ -265,7 +268,8 @@ int intel_gsc_proxy_request_handler(struct intel_gsc_uc *gsc)
 	assert_rpm_wakelock_held(gt->uncore->rpm);
 
 	/* when GSC is loaded, we can queue this before the component is bound */
-	err = wait_for(gsc->proxy.component, GSC_PROXY_INIT_TIMEOUT_MS);
+	err = poll_timeout_us(bound = gsc->proxy.component, bound, 1000,
+			      GSC_PROXY_INIT_TIMEOUT_MS * 1000, false);
 	if (err) {
 		gt_err(gt, "GSC proxy component didn't bind within the expected timeout\n");
 		return -EIO;
-- 
2.56.1

