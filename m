Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C875C606A334
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lm3+gsN1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60E2711231C;
	Wed,  2 Dec 2026 15:42:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39AC011231C
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226150; x=1827762150;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=88m3oP2XNZf94SL5WSu3+v86nbY8ZefN+ocKTeaCrDE=;
 b=lm3+gsN14QrmygcIZNOHz8MMQseZXJ8C/RjIxMydHe/5PFtEtTf5lWP5
 cW9UUAta1RSHAqxlSGwdIrxaOCzu7w0Hi0GecEZWviJLbvkyv72W9qaLM
 KmzK+Av3xE75gtk5cXp+2bq8XWHtBeMfOPABmfZ6+a1jrvFa9ECYcjtrU
 qTZEcU9RdI94MJHN5ZSyHH1g7lKlknPFdeqITIUQITSksuas6WxWZtCHz
 XNbwN3VDDWN1+DimxaYCYwcaUKuC6Xc+k5REbeOMXgTsaKU7Cvca/wYkC
 /0a3c3LRx+KXspKYz66yhz36cz/FqHDk9jYysf//g1FOg2A2REA7wGFq/ g==;
X-CSE-ConnectionGUID: YUQRrnkbSiGDJUvmvBYlaQ==
X-CSE-MsgGUID: XLn/fFvERoKkHNLI7E6l9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198779"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5198779"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:30 -0800
X-CSE-ConnectionGUID: YzPjEABvRSGxEjGqane93w==
X-CSE-MsgGUID: LYnip6sBSSKrTzPm91qhrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15308311"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:28 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.60) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YvmU0yGbRtAte1wSlHZq60tQKan+HYXw5f0UFlPAxtZS+9A+pLIcD7pXtFzPIkNAxwKQqAA3g54ENV4pdPK4wFNs4dSUNiKsoclNAYhNQhpI1jSV3+JmZv5PGUeMKH3G84/QK8J3bQTT9ce5uk6jsqziktZwIxWqUSah3adG76FBdmqJe3rfpU1x0C/m3TLDzEBjHoc04JtWpQqEGUBQjp6Gm6gxyrUdOnk0JJuV5jm9idSgBw+YG/3VoW19DvO4QiPImfm02dl79CWSTuV7v/GGiOn/T1oaRp7PcyvaUOLLukq5PyMX+RbpuSUu04R0VbaBm7atYYnBgllFSOqHcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=88m3oP2XNZf94SL5WSu3+v86nbY8ZefN+ocKTeaCrDE=;
 b=U+SdgKv1m5Eu4x5GneFsuKou8Rw6xK4h4bKrVYJ/GbogAU0Fs2KQhfEKPXjrlSKDbuEtVrxGps/G5LgBaF6OM/WT6Yrsriw/2GcjjiQN2zr0BSx6GliyfFPilXzt/SO12hpDDZR5V8dWfNopQFtq3lPNPeHril6w+1LhyJZWcZo8KDb2Oiu0uB3OT4jdIWW6EZfUISY4ZuGurF9i98kAaVLoTzUoJKt00Op4fJXChOTIjXdpBXoaL7TzWak6N9g3OoknxdaI5/9ZABc/SVDULO1V+4ERhPC5FWskHB1O2fuCHCO+6E3DrULtUohFjZ0x349cLLr0rDnVJG1IBoUsWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by IA3PR11MB546668.namprd11.prod.outlook.com (2603:10b6:208:620::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:27 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:27 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 18/25] drm/i915: Convert wait_for() to poll_timeout_us()
 in i915_debugfs.c
Date: Wed,  2 Dec 2026 16:41:00 +0100
Message-ID: <f6de8b10be006edea0d9632f781dcaaa436244e7.1796225423.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796225423.git.sebastian.brzezinka@intel.com>
References: <cover.1796225423.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1P195CA0038.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:802:5a::27) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|IA3PR11MB546668:EE_
X-MS-Office365-Filtering-Correlation-Id: d88ba811-e7fe-41dc-9c92-08df508adddb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: +3zbLO+W1jG11fRj3sLov76b9h1qs4MN+t5bRm+pGx+aAD2xNFIf6aWPZ/G4Zf8CVNBz9n4eRSKG/cOWPAF0hvsvYAwHirgvB8qyO65t+knuLOd+NGo/8TWiczINCibPD0/4hq3mDUwxBGtP00TsZasNWm/IYJ502SYu+Qp0+extZS2sXNHY1/vtY6cwwgBiq2DdHLks9kgYpvmgYIJqkoDkzBxOnnkAJNiJk3X19WdrvzVFDG4RGj9FZazKklR95ZXgvPsUtBZ/sWvifo+sAx0+B8e9DKIQFaGKcnoh5ApBc8RpZ/fy5YMPIIqbBQfv1Wx6U3oWZ2kJkPEakDDkUrs0aBzPz28sjnuZ2lvuXbHmZuJ47c2B1HYZfmVy01ltfMKJ1YcpGzL7iDW8n/H4BKlwD/DXThZM9PGv2lcrRiwmqFr9iIj5QtyAD9ZFBpaaJ0r5zdC2O2q3hM+AAKE0noxYzn0w5LJ/hFWSPlot8u3VwSOyZ/Fl+WUs2LWU0tdUfN4Srbm+n8GfGt+1AxAS3bb3WTrHb9uiIV0nbN4f9RS6S0EzBXmMPg0DxiQeaiz+B337x2DmQNYitoSRsfhaKLRygtRJ4aGhiQTdii1uwlK1wIW2fbX4Jm/vYSkAS/9mlsqOypI/0urik5Jnz5lXe47DAC6FM38rDXNLO15Mq+I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nMZnE63C7Yv9Qfbhp8CvFl2ukuKZWmB/6lqFFyrDTszz7JAHnMMBZDT/2MaS?=
 =?us-ascii?Q?LvwRRhE/juVKH/2ZU2rv7lOC7wl97xDjYE4Fkb2mxVD6C17erZN3NWtkZtH+?=
 =?us-ascii?Q?zMmVDCwgqDlgxx/+Q52voVNdcWobaJAWkp4rAUV8bBfuN7LYelrRHuolUJmo?=
 =?us-ascii?Q?6Zcjlb3HQw+EYFmCIJ5tFzLsO0MY3X5xBBoOtm/7SXxaFZa0lQKsyojUqEBX?=
 =?us-ascii?Q?meY1eO4co7n4VTHLhFLYGKkYQHkilehDkqKyJxDg1qDVT0O+9PLkEkAC1zix?=
 =?us-ascii?Q?arEw5wlwHUUczfgvbck6AjX6G4moLM3evI8DhjBXqa/d8mcDa1mJHMp/uYrn?=
 =?us-ascii?Q?HgP72g1fQUZ5jiDzoLneEOsqlIb9Kxx12AkL/2PXX1V8J2N3cXaNfxFriyAI?=
 =?us-ascii?Q?DoJjqEM3rKyx6kLmwWsZhjxEX5eyJR8W0Opu3+f2KNarC9fogy5t16vIkGPp?=
 =?us-ascii?Q?9E6WrDEwJKqWwiRH/lR5Y5fcR3a5uoypT7VZsxioiMyBerY0/9oMevAhXpoS?=
 =?us-ascii?Q?hZSFLCgdEoYczjRf8JNvSHx1qIaHltynYcDndxJpgdVspVP61q0JEKAE+7p1?=
 =?us-ascii?Q?QbfXxA68A/wRHg8PYfRgK0E9ZfafhcgrXyRS94zD9bA3gkohUxxe6pQADON5?=
 =?us-ascii?Q?POAprWJaDnPwFZPrz57fnvzPKm7qb3iZ+MRMqLwNu7b9NfRr09V0rxlEmWls?=
 =?us-ascii?Q?hBIVEr5D+axL7jfi3bTS0+x5AjIl+axWtNwmVnbGEwxCstWySi1W7oJ2wj1z?=
 =?us-ascii?Q?8Tmv+U5aIhnRG9g4q7cqb7i9OTFakohOkPksoO8kkKeCddsyWmQa3j3P9QJA?=
 =?us-ascii?Q?kptCd51OEzAxmLz60ESKYJY9r3TkKOeNSrhioRNHTUg2c8BDkNBsYq4dHraD?=
 =?us-ascii?Q?t4XqPTdynE/yo9vrE9sLPiu7TrqzX6xTF3W1VwOK/yTEpu+Ose8ue8Kfs4tm?=
 =?us-ascii?Q?BW4oOJjyvJudRZzzIKHJHwgjegaS6agkOvOuDY+0u6cjIZsuMLDCxJ45K5lW?=
 =?us-ascii?Q?+5fc/HXqsParOR0xLoEQQHNP8sgmhUE/M//acxh8r46KVykiMAnvFWZGJ4M/?=
 =?us-ascii?Q?BSKDi7Pyy/bxNmQm95BNtBUzMK+xiYgAAgvCjHkbz4ZsTNuS0ROWNv75NDPt?=
 =?us-ascii?Q?38elT1IzgMmokXPdorEDnUw9dyuwCNgGLf6LaV/R36aMrja9GvRcHDh4nhJj?=
 =?us-ascii?Q?/o/74yBxR2EwzInQtCRN/LV6ByNelQbuPgIhzDPrdKmQXRiiCVpEfaC9+6vG?=
 =?us-ascii?Q?XlqvR3nNOX8CkcMeELpOcJURhCnV09OfcSrtRNswS45GkrY25U8rlyBdE5CA?=
 =?us-ascii?Q?e0uenFCbI7pStsc3dqbxL5GqXQ71GgIlXNZFgq/JMXFOfUwczpt4PADLZkru?=
 =?us-ascii?Q?GPFZhpSjYdlMnQ0S4LvaRWL/QIBB6CR/gePdY5xgTznIP1gYclYo8TT6wSRg?=
 =?us-ascii?Q?geDqHwrZRQW+YfOPhPbJxMsD/EVeDBiAjnCbW83UlY0loin9Z3/VAogAGHul?=
 =?us-ascii?Q?XtbvbJTRZQJpsnXFhOV2l2pIZZToJnX7qz5xh8gdHGgknMcjXf6ZVJM7vTfo?=
 =?us-ascii?Q?Sn4+2nM0BXvMpF2WKWQQg60aytBYnhvKMQDnTfUB+7tKhfhUhLfJyPompl8s?=
 =?us-ascii?Q?jgv/RLntNE9RT10Ai9eSn9LsmZt/5MuoM3hf+MLxIr0L5p2aL8JmhYtbAccy?=
 =?us-ascii?Q?/veT3U+xnqVLkI6xzTsLMTW4abIz5gPIxw986gI13JnbwFRD4Y+UEQBozUj4?=
 =?us-ascii?Q?sld1CPZCTYkerVSsq4WcopQCDptuTJI=3D?=
X-Exchange-RoutingPolicyChecked: bOLgxB2wFJWdX+4WAfkz/LIrVWy+0Llp2zTQYiaY8NHwpIyXXMtCkDgy8z9orLEAGbFZjKfxsYpMNJPpKddfvEr7FbPToCZHQtpdxNr5N5tnVyxtBfROKIyTRgGNbxxwb4jczyyvAyIexg41avsl4P7vLX1GQ3eFcm15DyILMa4zHYKDq9OurQlNS4FbHM0skPIPHp/oEwnQ6iGkOVRnuSQoT7gNaHYizb5oWSMhpMza0LPjEcZBqRHVzDsbI7MzR9wX7qgcvldAtMh/GKf1nRKkI95C3o4tofy+UfnibDO54Qt53ldedeDFDsEQntY4byLH0f3H+N0hqhBrcQmO9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: d88ba811-e7fe-41dc-9c92-08df508adddb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:27.0137 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NhW7ScJXsfNbf9oUGmfuTPjygFoFOkgOb96ony81DncO7EMdV+Fit2gr+Ur+uJx5iVFfL3EIPc65uWDICEQCeASr0nF6dN3id2XAGInF1sM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB546668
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the wait_for() in gt_drop_caches() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The wait is 200 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/i915_debugfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/i915_debugfs.c b/drivers/gpu/drm/i915/i915_debugfs.c
index 04bc3d27b836..2f1254a3a4b4 100644
--- a/drivers/gpu/drm/i915/i915_debugfs.c
+++ b/drivers/gpu/drm/i915/i915_debugfs.c
@@ -27,6 +27,7 @@
  */
 
 #include <linux/debugfs.h>
+#include <linux/iopoll.h>
 #include <linux/sched/mm.h>
 #include <linux/sort.h>
 #include <linux/string_helpers.h>
@@ -57,7 +58,6 @@
 #include "i915_irq.h"
 #include "i915_reg.h"
 #include "i915_scheduler.h"
-#include "i915_wait_util.h"
 
 static inline struct drm_i915_private *node_to_i915(struct drm_info_node *node)
 {
@@ -583,7 +583,7 @@ gt_drop_caches(struct intel_gt *gt, u64 val)
 	int ret;
 
 	if (val & DROP_RESET_ACTIVE &&
-	    wait_for(intel_engines_are_idle(gt), 200))
+	    poll_timeout_us(, intel_engines_are_idle(gt), 1000, 200 * 1000, false))
 		intel_gt_set_wedged(gt);
 
 	if (val & DROP_RETIRE)
-- 
2.56.1

