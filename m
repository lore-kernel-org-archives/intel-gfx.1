Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDEF606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mcm9GEUc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DBCE10F2DF;
	Mon,  7 Dec 2026 12:33:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7984710E424
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646787; x=1828182787;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=iJEx1/uuDffSaNd+8/gkmICAvkQAKVu4679n+0XKNE4=;
 b=mcm9GEUcuTzIi/bVIZC3Y6OXfqmrO6hzh5dzMgYosuMP4X1uAoTzlO+Y
 RV/9CIg4eqEFQeF/0zNVATzvEovrq2NZpvK3nuz4ZisMStkXpQcaV5w/N
 RaCnvVHQ3QZOL89FL/lrSehI4SAsy3ijCxq4gZ9pXvKW28ldEtuJidejv
 rP6ORR9ULOFPCV6vRxDWtVIcWxVfY6B/rAAmW8YpORFCKktv+NijrDW0+
 cntFCafaPx4s6ZpvfhrGaDBXeRDqwmqcNKXDwX4zvRos2Mje+wOb8Epah
 hHr08f/umE4A40v4Msyabrf8EMbyzzV3ROoik1ORyrn9zmyOQ1MCkPFSk w==;
X-CSE-ConnectionGUID: hbdrwyEdRRmLfmv8nEDubA==
X-CSE-MsgGUID: nCHLhHsnS+Kqc1wXiT9ayw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5567639"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5567639"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:07 -0800
X-CSE-ConnectionGUID: tK0HCaXpQLOo7GVo3EAPUQ==
X-CSE-MsgGUID: Fz3YZ8V/QFiAcLPiPMu1+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="6154579"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:06 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.32) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=of1MpK6YA9RP0eDe0w0Q6a03PypH68RU52gjx7Wxarbr4veYDpG2cxKC9ll4zTI63YuY0IxVGcjBQvesnMHxJKFv9QuJq3BFYPJn9x4h8iadDPdM8vcDCsZyJCYIj+/B5pBvEaWU/uEeQ1HOqMsPPMSRIxF846vvchwH0kjGVG79si3wVxBeB9c65wazdVRskTjj8HhU4yftugUtN/54Rdi6fEflQFIRMBpazWLHABHvuxe+yj4ITmPhkFqqKsECePmEfrzhByNBz4N9YyjtKLTwqP3Lgtu89sGRwnugX22IEyte+h+C3px9nT+TI1z5qwmSAW2HkJwspmlbQgHdOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iJEx1/uuDffSaNd+8/gkmICAvkQAKVu4679n+0XKNE4=;
 b=cyuM+J8D1LbQe8WOOq151OZ+TqziY6UQ/58M/ozBogQuKo9hTmfcyB5IqAK0TaoeXtHneSEMRjP+qfm2D4n/H3GOPnyR16WgsnwQ8uusxb5uWQKf2xlJgSSoisBW0Gby7k9qK1e2Z31yasP8xljgfuGLtzAcNpQNknsH3hfvSW/XC6ztbQp/aWXIN84jAMRpz8GKeD2hina5h+TtlRJWd8XThd3OzUCFQrf0vOpt+PpXvIgj9f0UOxKRdSe3H4G3WinOADnkiS0YljN+LIZ3fWiBFoF6HPZD4G/OXepgMz9N3f0GCbG6GBUrESZHccDWpIP9d1mdzjuZyqS6pgjB7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:02 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:02 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 02/25] drm/i915: Convert remaining intel_uncore.c
 wait_for() users to poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:30 +0100
Message-ID: <2bf49c39f35dc1eb51d7954b64fc1ef0f2866f96.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: f05b05ff-a8ed-47c2-a206-08df545e3c2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: BkWlx6TATGA1v/GmLKbAjHwH8TUbSizNcFVywCxfQiC7zqh7qm9Ra6BLCpMTnQy99+yd8IzbW7ZzLCVLKZyacm5G9SEFv3ZKEsLulcZQdY+qzHFdL19ykJevrvhL+BzXJxBhGP3Atot9+he8i0myFwAFQdzMPcVgg8VD1ZWUWVdF4sLP2x217fSLjuO8pFjkZG9JLdGNMlGEdpemWx0JBXaPyzAvjGQLEIeUBvI5soEMXaHipPe2SKvhUGpjQ6/H8MHMfCGvI93bSzR2WE7tPFmdLR6dhGaE/e7VEXcoZlUc6Ulo349zLrx8D/WpwIAP0Qi9K+2tQKcuBSuTulsDDiSlbnnbhYxF/7xVoeEjxgSA/39QhbXI8MhU8I8bCURZSvDANuHKe+wwbrBt8GJMlMFIvlgU9otrHZX0pjSHf85MXdkloLQhsYOuTwA0YKmYbK3TGx7EdOqGrQ2hcErZXHL6fxwFXff+73hrNq6ar+Iwidib6ysw0uq2m8KJVN/UcXyazHqek1+0Bw9ZlL1gGFLWHz575Gq/e8cgJupvPLRSVSKZpTGSk8IQQDDtdUntFh00I6PgzR4K1IujfXhLW2dR9Ocs9xgd5rAL4Mx3vP3ZWtNaERISIwEiPxmp7keYPFaHWY2ra+QzxFh1oyxH0S1Cm2D84nY122tLw93wTV0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?d83MSCvoY8jpWdWvq2HZj2FZMMP+gJvZ6qsdVW/G9utw9MLHWe1CqLJu6wwK?=
 =?us-ascii?Q?z35h0gdDqOlHThcACKFmNX/lB9wB4lzzfnlotNAAD1fLZKyau4OPTP8yPKRf?=
 =?us-ascii?Q?MNnbMjqqJABuTuHdefJtAYc9pBIFNjWAmUAC0Qc/OdmIkhpulg8uXTCZS8f9?=
 =?us-ascii?Q?2FnPJvny75ydiUG+PCU/5WvUB/ZkjiTv+tL0Ie6LDLoMjlrRomJblfl+l3hR?=
 =?us-ascii?Q?b/Sormgy/HG9L02tt4bJ2r0kDnSALuwtJSLeP3WyyAbyXl6BeqxevSG6XZ/N?=
 =?us-ascii?Q?e9SWEUN6cejyXkIT4ayBpCzmUBVJZ0X1iCHQZKqfaqxYYECVNoG22+RTDUgM?=
 =?us-ascii?Q?8bqL1N3W51vWXR5Qzwf4mGfYwsddgFWLaUBlhrIiuT5jJ3wXuSVFsW36B46x?=
 =?us-ascii?Q?04H5CBo02DpdXX+kx/M7xQK8bf+pZYBG/DRdZWuNeKzyHNIMJ5nDu25q1nMT?=
 =?us-ascii?Q?Vjis7t4hxlCGPwI6EwYloyWCOZ+ZbKvZTXo4nDejIFmHUA5NsJhJUIKBRINY?=
 =?us-ascii?Q?s8va6DbfXZGO1pWUuObYhfj8rOH10i2YjsYPQUO0SiB3n1Vv860bGpz0hYyE?=
 =?us-ascii?Q?GKLWw2bnrhQjmk1ZAvyZPhazhqAbQyny6l/5d8wn1X34iBWlCvZI6KyDABtk?=
 =?us-ascii?Q?mO0qqo4NksMid4JuJtffcjIn3JRAm1Bw6bZnRUkSaw4/blRgvVlgCpJDwRx5?=
 =?us-ascii?Q?QE8DtsTUL1USlYZXO/2YeS4fxctxqVa2kprlX4pu9KylN01Knk1R2tvIx68Z?=
 =?us-ascii?Q?O6J+/KpHwvsWb5rX6O+NbLwltJBdKF/8G5Qf4MU+SgLDwMBhDX6U/nOyvmeM?=
 =?us-ascii?Q?uViQ5tFZp1GtAQw5eo9c2l9h3mK4O313xt3exPatP7AF3hO1rTFEogJ3EGvh?=
 =?us-ascii?Q?x2CCgvRiOTnLT9fhPLRHBlRVq2uccRslDTq5yC0lVO7e3CczOOIQJqL1ZqnO?=
 =?us-ascii?Q?iROeUoDW6KH/qAa9e9KuQH0xR7m7z6GCljoTOZ5cc0Lg7DTeJw5BZOKzmh/u?=
 =?us-ascii?Q?rNgMVNpi1L7ucN88OEsvKAvaztUjrQzh7sIXKwZukPOjLUCWjkQA3MFfxEjB?=
 =?us-ascii?Q?R1FooaTFzeDJ4KIgmgzxrpQ8LrIb35Fncr0AGpy12PdZzVzeJ9jmsJbS9AT1?=
 =?us-ascii?Q?rnvLCkYTmXfrBk39e9nSQnAsBtHWGXtYG/aM4YvspeyfQRAfOCy1yA4ZDpMP?=
 =?us-ascii?Q?6CG2oD40CoBn2CoAExKfXgxDpBiidpPtZjLNXAh7TRf3ZqnaYtuHdxeOIPt5?=
 =?us-ascii?Q?BXnYj/x9O5xAR5CynEmMbm2DHjVUaTgejohg4xIYuaquXAGaDLK2GoZ/as1s?=
 =?us-ascii?Q?XZvdjgyl70jNWUwWfOpuS2ld0FOmZB0MykUMI4tm4wybJ4GFi5I1ILieOPyZ?=
 =?us-ascii?Q?w53jaFt8rMqW1PEr1yUo3e65R4Gfg8c5M2L2Iozf/QVuvzlHocDM+n3a6NBy?=
 =?us-ascii?Q?Xlbpl36juRA8GPMdVJdTZLpAlPlGDeOq5AB7Lg++lVeZmqwhPv8eHd3YZxl2?=
 =?us-ascii?Q?1aJ1yqQThPzLvxZXpLlu1kyVwIrKQxq7K5MuUeru7amHp4WEAo+YPeh5S2lX?=
 =?us-ascii?Q?OYQGkGxnmQrujDrSeqihabdu3ghri0OjvqYfiDD+iOwWGKJ92yTHxKY+JWbV?=
 =?us-ascii?Q?nZFc96L2pRR3xYu1xeJ9nIHr2QxG5XyTowG/50OB/NfQHqSHjOtLFm0QwSl/?=
 =?us-ascii?Q?2+4lWAr/TK+5rRwQoL1TpDqpGoVjuhxyK54Ngldp7N+KnGZz9wD5U7BUjV7i?=
 =?us-ascii?Q?vpfzBWWh1ZzgKB8D73/2b8dhb853uw4=3D?=
X-Exchange-RoutingPolicyChecked: jHJt4P7hOkMu4vPMz8qje9BrjaGeQuxh3vPhlgvPFdQL8fCzgoPUC2QDmAWfyBfLHu8hUNzY1bewor6UxnhTqwEBH+YfqnsSjEfVYfbn+U2Yz2OIOMJnzW7L3GD8eRU9twsTFjrft/YwgpRwLCY93P2uMk14rHyGoR+8h3jqSXdh0QHbLTBZd8afmdJMqzUpqkCDx61ypktE/LiMAiXDPBO4dwXpCx4Yx+xNl4E4nU50zGucbFgxhpJaqaqZ5CDMaSlc07yZPZnmHg1cOdn8N9+p87souqk++Of+lTNYwR37aBODMGQBTKmihiD6UMkAfJ4H1pKteHdCsp+gcz/nuw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f05b05ff-a8ed-47c2-a206-08df545e3c2d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:02.5395 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YEP4FiMM9kr5Ogke9QgBBnwnGBo8KkZQsekGBKuSLau0scHlU1srPq4kl8wGDtHd4s5BGTeRfLqZKaE5Mi7T6G8ElPwcF1amDWEow3OP3Ec=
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

Convert the remaining wait_for()/wait_for_atomic*() users in
intel_uncore.c and its selftest to poll_timeout_us*().

The atomic waits used to busy loop and measure time with local_clock().
poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout, so use a 1us delay. Register read time is not
counted, so a wait that times out can last longer than before.

The sleeping waits backed off up to usleep_range(1000, 2000), but
poll_timeout_us() takes a fixed interval, so poll every 1000us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/intel_uncore.c           | 27 ++++++++++++-------
 drivers/gpu/drm/i915/selftests/intel_uncore.c |  4 ++-
 2 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/intel_uncore.c
index 77dd1bc435ba..91b2aed2991b 100644
--- a/drivers/gpu/drm/i915/intel_uncore.c
+++ b/drivers/gpu/drm/i915/intel_uncore.c
@@ -36,7 +36,6 @@
 #include "i915_iosf_mbi.h"
 #include "i915_reg.h"
 #include "i915_vgpu.h"
-#include "i915_wait_util.h"
 #include "i915_mmio_range.h"
 #include "intel_uncore_trace.h"
 
@@ -168,8 +167,11 @@ __wait_for_ack(const struct intel_uncore_forcewake_domain *d,
 	       const u32 ack,
 	       const u32 value)
 {
-	return wait_for_atomic((fw_ack(d) & ack) == value,
-			       FORCEWAKE_ACK_TIMEOUT_MS);
+	u32 reg_value;
+
+	return poll_timeout_us_atomic(reg_value = fw_ack(d),
+				      (reg_value & ack) == value,
+				      1, FORCEWAKE_ACK_TIMEOUT_MS * 1000, false);
 }
 
 static inline int
@@ -382,12 +384,16 @@ static inline u32 gt_thread_status(struct intel_uncore *uncore)
 
 static void __gen6_gt_wait_for_thread_c0(struct intel_uncore *uncore)
 {
+	u32 thread_status;
+
 	/*
 	 * w/a for a sporadic read returning 0 by waiting for the GT
 	 * thread to wake up.
 	 */
 	drm_WARN_ONCE(&uncore->i915->drm,
-		      wait_for_atomic_us(gt_thread_status(uncore) == 0, 5000),
+		      poll_timeout_us_atomic(thread_status = gt_thread_status(uncore),
+					     thread_status == 0,
+					     1, 5000, false),
 		      "GT thread status wait timed out\n");
 }
 
@@ -439,6 +445,7 @@ static inline u32 fifo_free_entries(struct intel_uncore *uncore)
 static void __gen6_gt_wait_for_fifo(struct intel_uncore *uncore)
 {
 	u32 n;
+	int ret;
 
 	/* On VLV, FIFO will be shared by both SW and HW.
 	 * So, we need to read the FREE_ENTRIES everytime */
@@ -448,9 +455,10 @@ static void __gen6_gt_wait_for_fifo(struct intel_uncore *uncore)
 		n = uncore->fifo_count;
 
 	if (n <= GT_FIFO_NUM_RESERVED_ENTRIES) {
-		if (wait_for_atomic((n = fifo_free_entries(uncore)) >
-				    GT_FIFO_NUM_RESERVED_ENTRIES,
-				    GT_FIFO_TIMEOUT_MS)) {
+		ret = poll_timeout_us_atomic(n = fifo_free_entries(uncore),
+					     n > GT_FIFO_NUM_RESERVED_ENTRIES,
+					     1, GT_FIFO_TIMEOUT_MS * 1000, false);
+		if (ret) {
 			drm_dbg(&uncore->i915->drm,
 				"GT_FIFO timeout, entries: %u\n", n);
 			return;
@@ -2502,6 +2510,7 @@ static int uncore_forcewake_init(struct intel_uncore *uncore)
 static int sanity_check_mmio_access(struct intel_uncore *uncore)
 {
 	struct drm_i915_private *i915 = uncore->i915;
+	u32 val;
 
 	if (GRAPHICS_VER(i915) < 8)
 		return 0;
@@ -2520,8 +2529,8 @@ static int sanity_check_mmio_access(struct intel_uncore *uncore)
 	 * If MMIO isn't working, we'll wait up to 2 seconds to see if it
 	 * recovers, then give up.
 	 */
-#define COND (__raw_uncore_read32(uncore, FORCEWAKE_MT) != ~0)
-	if (wait_for(COND, 2000) == -ETIMEDOUT) {
+	if (poll_timeout_us(val = __raw_uncore_read32(uncore, FORCEWAKE_MT),
+			    val != ~0, 1000, 2000 * 1000, false) == -ETIMEDOUT) {
 		drm_err(&i915->drm, "Device is non-operational; MMIO access returns 0xFFFFFFFF!\n");
 		return -EIO;
 	}
diff --git a/drivers/gpu/drm/i915/selftests/intel_uncore.c b/drivers/gpu/drm/i915/selftests/intel_uncore.c
index 514d2200751b..f50734283fa9 100644
--- a/drivers/gpu/drm/i915/selftests/intel_uncore.c
+++ b/drivers/gpu/drm/i915/selftests/intel_uncore.c
@@ -22,6 +22,8 @@
  *
  */
 
+#include <linux/iopoll.h>
+
 #include "../i915_selftest.h"
 
 #include "gt/intel_gt.h"
@@ -259,7 +261,7 @@ static int live_forcewake_ops(void *arg)
 		}
 
 		/* We then expect the read to return 0 outside of the fw */
-		if (wait_for(readl(reg) == 0, 100)) {
+		if (readl_poll_timeout(reg, val, val == 0, 1000, 100 * 1000)) {
 			pr_err("%s:%s=%0x, fw_domains 0x%x still up after 100ms!\n",
 			       engine->name, r->name, readl(reg), fw_domains);
 			err = -ETIMEDOUT;
-- 
2.56.1

