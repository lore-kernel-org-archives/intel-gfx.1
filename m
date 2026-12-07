Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98A7606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jigtZGO+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68CD210F30D;
	Mon,  7 Dec 2026 12:33:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAB4E10F30C
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646820; x=1828182820;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=6FStSRLVe63iGEx61PAmCgcOJoT+LIzPrmvz3q7ReL4=;
 b=jigtZGO+N2x+3X21aN8/nndW3eHN1pq/yfXiXDQw7sC5ZPccqzq4db/v
 A4hGspVe2Us/PkL+Z3tqi9MQPBJOrprLpT21s3YmemL9QkDPYGDJVI8Qs
 kAFkqba09WJhscmphx5R+4j9Hz01T0qucJ0hhqPHevCab9BmmhjqTBFGx
 YpIolRFzrDauDWX9qG4BLJLtP5uql7eEy9x54setQR0PN52eYOu10/Rm/
 jvpTGb7sgP48KWIfSzrI2ZQOK0WFSn/FfXNHEkUoIs4o7C+1T9UvOmtxa
 OCME725Gi7vBTFe1hEYj8EwdSed9HvwC56aLlpYhhtxwJZwhXzg0SIHs/ Q==;
X-CSE-ConnectionGUID: Tm+gGKY1Q/iHnRq/xPMlKQ==
X-CSE-MsgGUID: HRa7HbY/RM6qneCCt6mGlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5657455"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5657455"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:40 -0800
X-CSE-ConnectionGUID: tdPolI47SRCr6YTsTYPI3w==
X-CSE-MsgGUID: 1JjOBRQ7QxOj0XATeBX9lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14493521"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:41 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:40 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:40 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GGdbio1NlgMZJZXAu6363P/7xwcZYnYvnK8MPDA4INumqOLz9whg6fXs1HSY61ugrnExSKUgEK4jK+3eh89ghi5iTgWZ5JPWrewzzkptYtdzzOMKLjJNa34zM52m9+EwZEr+aRrS9/b59qdDfMYIKqGgoZQhks/WEeLpsHC4+5NIlyKOSZqfCSz5ye+KwHcFpHujmrTDKvSQ8uMtC9MwCAydMwsAZ5CB3W7QcOdIURJ0wcBIVCJW390M4EhnT250MpLSGbgVV4mMOZRhMiWW9qEfMZWiFdL4QLjCDL0bqg8kruNxFpR4UMi0piTTLbBYl5m2iKeYi6W7Dc4oRf/Erg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6FStSRLVe63iGEx61PAmCgcOJoT+LIzPrmvz3q7ReL4=;
 b=c5u/cIhuz/RuYVHn773TRGYSd7KDDpJbMwTEQrj26XXn+hHULq/wUSr+HoHIEmPktd3yC8gsZe7bFoBfR38IZiN3U72h3h1jv0+XpJcXR86141UFad0rYww4TrrWGflN2yE9zfidBFkXQ+SrSQoRvx3NowQc9XykYvqSZINHbcn0AxdYzxSWH8FiyDYFZL0d6mqRlEvD/EbhLhbtroMNAUrbbGGlRO/Fj49tns1lL6SL6NjR74nAvNdqGr8nzngys5puf93oDD1gg81Vf+d3GHLp9ATLnBcSU8IJWxPH8xW67++Moo8qaWSjuMo1R+COC9gCHsyhTZs85eImGFKM6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:34 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:34 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 18/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in i915_debugfs.c
Date: Mon,  7 Dec 2026 13:32:46 +0100
Message-ID: <5dbede27cfa0a8bb8f7ff053601a1ab936f128cb.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 03746b84-9071-435d-fd8f-08df545e4f5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: PUgaeXnqlxNb8l2/FiM+PAVH3AHnEJbwv10AY+V9rfvE0SBfnOlXLAfKVIsV+1yb2n+gogqu+rRtaatQAQP5k9Z0BMeRsC9wfq4e47h7A956GTQxk7YGihh8wpfYdEfGb+a3OtwqvBYBqlMfodAucOhPyi7RUHWq5e3/+I/5SBIItW+Im++TfZJwgT03mYMKQP8UT/6NLjqWv22xYoSmHAZiyiDio21c0dhzEagxQOmKoB8/VQEg8llClbu6MtSyofOTjFraP83rECCbhUgvwTnDxaXkzEQG32t8WJBGIyX2tXlj8MldRK7T4OwM886vrPRudf1NbJXTU3iz7i/J82MGjbdenbTBC1exy+4Wzs8L3k6UP/LWhGG9R3yJNE5aYWOH6xqqLVGxzjo6+JVICAoLUgT3UB2oXjjyvFJj3h+rIsdELMslntZkwLQRO6sHXVrV40p3FH/ZrfRIuvYZGM5n/wms/7qTWY+8FThp+0Jj610K99aEdqmxTtkNBP7nQDc+Wx2D6hdp3CoFWRp6PAet8elWRtOkveklWG7ZCGbYi4ng5TcFxMylKWvHJq7vbvyxtEgXxyyHT4h1EShHVUjaYDZJrErx9wfPHupr3pnUMmAxHOIhuw9VaS7Zb1H49yrkll5yh997E1vapV6Ng2V9+dy2SbNohdLiNqEpbrw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2iiKOo6Xa6168suXYoxlEJLdUaG42JYZMZPVhRX6+VVsp8faxNpTZvYvI2j3?=
 =?us-ascii?Q?0VDTwEP2DzEqlSk086uEoMaBP+dCB3zNPI9L1uONBAvH1c7MQ9J55Uu/O+KA?=
 =?us-ascii?Q?gNdV8VtYMMmzkBeoxbP5phXpQtOq1FrLYX58fXZspnQmj2nG1+CBe1foXr6v?=
 =?us-ascii?Q?zXYdWA995fdNf4B+26udvLZg3f4DpJMryduGCFLc30KibY5iL0RBrbqbVqyI?=
 =?us-ascii?Q?UVhtK4YFNqkVaSHRP55Za9x5Mg0P7W7SdCOqV/vXItFYXg00JbjlyvRWUPU1?=
 =?us-ascii?Q?LKCMxmDXJxFtyUlueNU9p5tPu8HPMPK7wbEyIImthF/3oXwny/O/Z/Y/rv5y?=
 =?us-ascii?Q?PcMXdMsGndqWiZ4jnXREw1b8rMAWEFI/sWNpqfuLpvYG6Q/Fbr+5bNFlKiGT?=
 =?us-ascii?Q?QoLzQuzrbrQahu8fYnAmlqBiuxB6P1xN4gADstm3+0gFGmXSnXIbRMMmwRep?=
 =?us-ascii?Q?qcSTOlg0YFivJhnCrSk/GiOKE2wYjPyGzpl991z0wwZJpyOIfjPA/e5xap83?=
 =?us-ascii?Q?75US9K7tR8DFEuZaModiqXGPdsBWK5LUZW6HU829j2l4gw24+/6ZDpg2EUc7?=
 =?us-ascii?Q?Oe3M8/RRO7gQDmWgidWCpdF8L64+f2dUnJCp0UzkRf6N26aLBWUiXrgbPHuv?=
 =?us-ascii?Q?UGMoLK+aBohjceZ5WNs0ZB04iQBK7SQBZgVzNPA6A+8Gx1MRWr5Ojl7JthOw?=
 =?us-ascii?Q?3YzmTVxuac42I3vmZbP2JqjxRadhq3m+JQ0/ByjKSS9heWB7nESCM1F8VytU?=
 =?us-ascii?Q?T8tik42LCv/xPhiwWsadTRcM/eChKcW7dyHS++brUxzUdhVj6bI8Z09ltMiE?=
 =?us-ascii?Q?xyS9FtnGEcDzxnXcFKSIsyIvFW333lAJzwMQcYyY4/KehUFIB1Ij2IaFz3TL?=
 =?us-ascii?Q?ev/TG581fc/qUb+6iTRGEuNIztOChH49DX9x+QoPDDpGi4pgweJNcUBWyVws?=
 =?us-ascii?Q?yXj9x05TmNx7UarSHRXIRJ/76TViYfq7RPQxjadH6KzWRqbjMOySwuPjPSYP?=
 =?us-ascii?Q?mPz62X6ibjNUkU/uuMPEj9U5Q8Ak/XhvobYmm+4cILLDMrv4c5IpQsfipPFw?=
 =?us-ascii?Q?bfqwS2+ukJv20ZBecAeF+o3culZOYMntuYjSdtwjeNkNTxcQSnoxgd62YCzx?=
 =?us-ascii?Q?mW0SzdSwmFd7GWGYuweuNEHRAfu2PrNtXxCXUOmGVzQnLzqS/Ocza/GkQ/RS?=
 =?us-ascii?Q?wIW2JnKj5dMM4mogIrrN8+PgPQyvtLYo94S7Phur7i5+mBz58jpw6X332yXZ?=
 =?us-ascii?Q?9mSp5GwGuBuUL17es/UeJ40DPiiHOrD6A+e56xaYgakcrrRlDWxGQqDZ4o8j?=
 =?us-ascii?Q?lUTGLXBIm/4jV1n+6bfGYn8OkVkV+J6lXYBdNjbAfPfqoIoL/6sTNDBDBAik?=
 =?us-ascii?Q?03XuA3yS811RvvLgHN8mfIlNbFpLJtgEa3XQAupmNupDQpX8itYu1flTQtTL?=
 =?us-ascii?Q?6PXS88ZsM1e57o9RIzDbuEMs4SfnTbrqVs+TPKHF5m3Xsjxyvm2V24q1q4+f?=
 =?us-ascii?Q?wEwQKtkDTtJqnagjUGBbuPznt4rcX6Gwp2QON3g88YWtuspt9elxixdFd2WJ?=
 =?us-ascii?Q?cPDNV2xnQu+S9REtnV9S3njS45mrk2mZ4Qulpg1t5o6H9CvIj2RSQFozz6EP?=
 =?us-ascii?Q?ytAjMpxo6iZqHpXdXpJZHEHRKtjY2jLYSN5vu+eTyAPNVlrPVaf33cvfh7Y8?=
 =?us-ascii?Q?A1AZaic3PSJ9x5dgbv90oukKs6u3J07ax/0bD7zQ1zjFnp/jceOrkecVYPLO?=
 =?us-ascii?Q?GROPw46YF5grp0de8FrlnXZgKnMEAzA=3D?=
X-Exchange-RoutingPolicyChecked: ZpVK+0bo3e2fyfx8UhxR2dg9QrXyO/wWkf7pBDiuKXW4mRSsWhC+RXCA6zDBEuaFeyx/WobeNZUz5rGvZlWiedBJ2tLcyR/92wsRwaY0xmToKXT+M0+Be6/pyZW/2ocre5YDdl3mOq0ABAdqSQSAjfUxcrX+LeHgm+gUAnR1/DakEeU9sktCeZ2ATDbsxw/99w47SJFsLWzMwJ+3sYMQv/K93IH22Qvy43LzMXeIYugfGfATvZVM4kz3m9aO0KMMixzobVAzEMF24Hg6o9KlywlaYM0L6f+FnhEKoj/ozssISO4Dc/92+V3EdOlBab+J7QDAb+QjpOx0xeSMl76Thg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 03746b84-9071-435d-fd8f-08df545e4f5d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:34.7591 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4R3yjo64/dEDqOp4J5eVjAJdTRStLWR3cgo1sUGf8sqjNzWdzBd4GfbCS1XrjlKihbDY5eS/wTqaBsMOI84aOlFiirDuBaqOYIQBg/goBsU=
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

Convert the wait_for() in gt_drop_caches() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The wait is 200 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/i915_debugfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/i915_debugfs.c b/drivers/gpu/drm/i915/i915_debugfs.c
index 04bc3d27b836..0a629c007407 100644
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
@@ -580,10 +580,12 @@ i915_drop_caches_get(void *data, u64 *val)
 static int
 gt_drop_caches(struct intel_gt *gt, u64 val)
 {
+	bool idle;
 	int ret;
 
 	if (val & DROP_RESET_ACTIVE &&
-	    wait_for(intel_engines_are_idle(gt), 200))
+	    poll_timeout_us(idle = intel_engines_are_idle(gt), idle,
+			    1000, 200 * 1000, false))
 		intel_gt_set_wedged(gt);
 
 	if (val & DROP_RETIRE)
-- 
2.56.1

