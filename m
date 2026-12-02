Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DCB606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gLjclLqR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 425E81122B2;
	Wed,  2 Dec 2026 15:42:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A7BC1122D7
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226121; x=1827762121;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=YelI+ncOl7sywZEMnSGL+P0tSERiDkuYTGzFg1jhIgo=;
 b=gLjclLqRuw/TgwXtDpSVLlP4dvzjLlM31mo4dO6GvIIOfP7YFKgWMQWr
 luZ2dh4GGeRkNjIdwYGTJldgOBE0nX7OGD6H8PGx4Q1WTdX9Zmo2A28UN
 CnFxUBqyjPbQSVh0W2JHrWdSNzP4llz/jvsyYHeSgdpEe0rt+PmHo+xYD
 WeFwx1ERyz2Gjlvf/e973yXnvOE/6nHHL4BviJsFuAx0+nY+6LYVrh65C
 Oc/sA/kCMtYmvJCB6WzNXTEvMgE5z8q5Cu59MvU7ZIjBEt4NdLhwrlZ9i
 Ogy3//gZB6ft2ssxtuOj3arYyxzfVLTzmYGA2kfLxT2nxB+QxH2Opt2i0 A==;
X-CSE-ConnectionGUID: D/4oY6vESMSp7lisZ2IQNg==
X-CSE-MsgGUID: m/dF2/gBTCSw6miLLZBn9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198743"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5198743"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:01 -0800
X-CSE-ConnectionGUID: 1ExzU+0zQsS3Ami9T5GAMg==
X-CSE-MsgGUID: j2z2I3MgQ6OJpXdxUNRYig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15308244"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:01 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:00 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:00 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.63) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MyG8Lf29q82XdOFou7zAjSMAhdhbezCzKgXmIEleUvs3PvqGWcmFPUpqN5R1uVNbLMJf6/v0WZYxzZnEQrgl/j4OAEYsHeM7aXcE2FhhMn1LxyAoAgbXPT5esgrK5MiOXd40wAL4hTFCss6hhTC+E9sWYfjg2wYtBRYjgwmija52qu9TL8g6z0DN+gqUxz3AnC6z0nlTWwby4Qf4mbEaDD+dLRONIIYU/DL8ETSKqB2D23ZiWXf1RMzEepD8uvcyZkv+BQDdCgIB1h3SnVW2C9l8RoHT0S4EYymXds+Qs3uGfIIhB+OtP0D4+ozYTwe9EM887sK/RarRwfyDT8rIlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YelI+ncOl7sywZEMnSGL+P0tSERiDkuYTGzFg1jhIgo=;
 b=Um+zuwoFasOjxb+oODluEXr5RgXwuJb9X6rQkI9akpjLeJPmwYyo9qDyT6RTRilqexGI10+3SsH7MIitwFrCx97Z3/kY6zJZyiwPyNhuo3ebUbe+mpSpGgzFLVr8x2dt5D5rdFTqpUvNHACxYbUG2r/eCO1XBB9cwmBRbjpiJlYp9SMccDzdOEkxTaqm7B9eQbATJxbSbxNYwIKOk4HNnSeZDtssw2Qfq6sothxuZUymJUMbYNiEXS/3P2lIzNra8OIkibHDT9HDGVev9HHdhFv+rRAIc3xze/IooeeR1AHR74YMr2yvwo0oa5BvLbTJPJM/90UareOi40LsOT4lAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH0PR11MB7711.namprd11.prod.outlook.com (2603:10b6:510:291::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:41:57 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:41:57 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 04/25] drm/i915/guc: Convert CTB response
 wait_for()/wait_for_us() to poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:46 +0100
Message-ID: <db950e7d0fe9e4a276edbb44c1beb330228ea246.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH0PR11MB7711:EE_
X-MS-Office365-Filtering-Correlation-Id: a4f6e88b-4d20-4779-3cea-08df508acc78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: xIja8V6BIyjGB+tslAwuMq19bq6EI7/3ZjG2ES5VloW08NWnKzIHC2nLyr+Y5b4RbxOglG96hpqma+/eTv09J5AUwCw3rcwOM1zVXm2xIfOJacdmxsrvbb20DOj0sLHPRvvL1X+KN1+1zFhu752VsmhaCtqQlaELJUItQ6fp29LBD+Z0pqijA+wRVAbrxliG2PgecLtXIS3CYJJ6VeFZvkvGacC/5N7w2eq+rfEEczxU0vp9yMJTSKgVmegAf2D68GLzLEFe+XfoFtSoEdCWPFNmmiR6JqKbIS6rKsKDFSESZCO3gMEAhHfUKPoz+yLMOr1jXDgKY0swPSPi8WVo4nJIqTnxd08P0seKjquNKcGLg1OJ31qaSOFD4LHS3RMNsvZKYYvwUebFflF8kkLl1ixPoKVoMzxOOuAnWCNWPcO+mfHHMe6xxSofvo4Sp4PlmbEZNmeD45SKJoGOIgbJeMIuzzK741VES/+iIzuIhGDmZAQ3eh/eLr/baaZcevhKToA3jnvHLTr8Uwb4DwcpzCl6h5f/1n7zsBqQEAOyjtptU9jys/z9ohrgHCkGppIaaIL6PC1W6rE0k6ZbcDLJsN9Bg9YL//CUZfkaPfki5XOjiDCa0EBR9NlkK4FvWcxdZ76Q+DP2U/w+Qc9Yx8XUe5Dd5cHbMcF80FaGiIdvKPo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hLN64fgpkbrcyzwPiayqZRwWnVyU2ve9FzJ5gwkfrpz7G20g+X397ga5B4ri?=
 =?us-ascii?Q?2NlQUHZ3RduWzQsnGPvM/12IpXtg8dvvv0GwecFkjsslZ2or/1PhyB8sJ4lJ?=
 =?us-ascii?Q?/4ITU9Eo/OEVG7NBf7l5yaU4VePitXf7LgEUXg9uckDB3/bP748kqrjCmHAZ?=
 =?us-ascii?Q?R0ylexrQP4MhqlKLD5zYe1K4v1oRvpRvYsui8yFBPQLpUutG+uIBQk+T33dj?=
 =?us-ascii?Q?L42zGs7ja51Ga0YPJNXsfj7M5V+SYXuljvw9l/q+PlQ+qnt+YZaIYc0Zevq2?=
 =?us-ascii?Q?s72RtLxUNZ0iGpmD0wCaIvVRn1ttQrhyNF3/rQgok4Br6EVpHyee6i6tDy3I?=
 =?us-ascii?Q?W8rblURhSV+bpfs3vGdiZwOt6ebgdQEQtlMD8Jnxo8WbW8UX8iTcR+9ZgAwm?=
 =?us-ascii?Q?/Jy8PaySRHtBvlc8SgEI0nKMthpw1nlvksqik0yxWWt8jF1NcrlGP9zytUAC?=
 =?us-ascii?Q?NBtfWeYbRrNbwRes6an4hXyv1H6IGaK0B4T/C3rOG3BdvR84clsLHbx6kf+4?=
 =?us-ascii?Q?RkM83A9lHQNmD8Ak6kOnOZtTeGMy0qk3Sg3QUCVpp8MpFhDeW23ecxQTQSPE?=
 =?us-ascii?Q?WMeqYRbp9JxUJN5EUeh6MCwj7COy3bBIpaMJggwLD0YQrA7xOLqyIfL9j73N?=
 =?us-ascii?Q?glJchQ0vPtqrtr9maU/h1vdmi98GcZlvSGDcJClqoM2r7w3oYD/REavrDzIw?=
 =?us-ascii?Q?MQ6CfeOruwZQ/xrd/G06rBtjQcWE9Q4Z86ye/8QZqnFDuItd9HSa9Pqo4mIU?=
 =?us-ascii?Q?ICRLK7ru5iLxihFfOaQtE0hc1p+8UhAvFXH7fV0zf9vhQZgKdZWTqH/zODnA?=
 =?us-ascii?Q?fTJ3LaGRNjGtWG2sPEVw0ieUMssCGTF6vSBD6KD1eeuNuX02HhcZPWFt9wv+?=
 =?us-ascii?Q?Hhanm2O6efxu+lpeBPDvZCBlnKR5IkTClUMZQH9RTkXEDRmKDpMuGA9oWWvV?=
 =?us-ascii?Q?6J/mb/C+eWttRrASV91ZMHgC/bVL5jl8A+QV686YK3uWCLU51e8RCULL16Ru?=
 =?us-ascii?Q?DZKYl6KJj8t7zn+1ouH4+SieWFFkKD175QLuCff3d3l9rph1ymFTD9f7rTwX?=
 =?us-ascii?Q?Fwl9Wi4SQPNS+1mqNT8hSCT8533v5wcU0bunOw5QLdyYXXh/0ytxkxfgf/yy?=
 =?us-ascii?Q?gRitZIxRpjN3QyR5Th+QshQLyhcS4qWu6dUy90U7f54cCD6mNftmArXiJmXL?=
 =?us-ascii?Q?d8wgNwPREcZCoazBpfdag6kRhq+ReZZ0bFNQc1iJznDC4xsVpQhO1evwIJyQ?=
 =?us-ascii?Q?uH3MYlGEWEBQHsouiU9I6ed39zyHaTDCZh/W19rBJ38B6+tw6TRow7XjjYO9?=
 =?us-ascii?Q?lt4IPfnaRBxvCxyY6I/J+5iNIu38nVnVpz0J7oxu5ps7nx1smqpVrT6UuixK?=
 =?us-ascii?Q?Wym/GGNd5+cmiWE83H5Gq1BVGiq/Lxq1L4LukORUNv6WegGtDMMb7kFQsHW8?=
 =?us-ascii?Q?j6LSl9ARKe8ByTgtQXqGJJ5SK/QWubBkCr4eXTzvCqERA1puA2If33x306qZ?=
 =?us-ascii?Q?lrF02bNkNjDYvukISuo2xX4WD+DnGBcZ76CPL0z5TBCEnZKv06ssU0WpCWR9?=
 =?us-ascii?Q?tbA4vcKt32W9kD40UVRsNoEkSZkGl/tCmVlSEmY0sxczSk4N4VwXwFgPRZh3?=
 =?us-ascii?Q?C6xrWfKG9hL0zQtFqSdw/8ebDTpBZvxh5OGtVpu9e075L5YG5vw7d1pRkzKx?=
 =?us-ascii?Q?ydUxJ+O8Yrq1J6NHk+FalM/79KpQPdJkPkiQdbS/hgZB6pjoNBLeLbJyu+dK?=
 =?us-ascii?Q?utZmvaV7+xphGu1g8NLHQsuqC1PAi64=3D?=
X-Exchange-RoutingPolicyChecked: ZZ7aqhb9rQRsdOVQGzH/t3Z+IpNHNpDbvLuXbaD8ejga3/Cos4/IxCRCCaUgzj1zX049TrqhxtQ3lQk47mKdloaSbGUSBPZeUThZPu8EE7bZnL3H4iAVsoUl0uBSXJka2ziighzkn/GGuAILw7sUMt09MMNGIbBv6389hA8Lr7yCWvZKaX2/0ngh7YwVJGV8tVIfHH4E/RRQg51TnWdV1cg+CX7mYId1BWbZ+LQaGmpBQBNjzLu451WrWyNM4xIOzGBFUE5/2D2D+pDi89xi2/ntLCoqPWd0qpve0SgkmDpk4EXEjT8jRatlDSq+IQzDzsLx2XR0Jq4AMh38G/42hA==
X-MS-Exchange-CrossTenant-Network-Message-Id: a4f6e88b-4d20-4779-3cea-08df508acc78
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:41:57.7340 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1/luTw99365L38vYlYe0Mj/+L1ZDAdzio10TtqkZ4/i+Py5AcLr1hV/ZuoR/+sajghKhP7MFXmxOPrB8FuiJCqeKJMO56xLfRETPr+6KiWQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7711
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

Convert the wait_for_us()/wait_for() calls in wait_for_ct_request_update()
to poll_timeout_us_atomic()/poll_timeout_us().

GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS is misnamed: its value is 10 and it
was passed to wait_for_us(), so it is in microseconds. Keep the value
and the name to keep this change minimal.

poll_timeout_us_atomic() only charges its udelay() against the timeout,
so use a 1us delay. poll_timeout_us() takes a fixed interval instead of
backing off from 10us, so poll every 1000us. The long wait stays 1000 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
index 1c455d84bf9d..ee269c08f386 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
@@ -4,13 +4,13 @@
  */
 
 #include <linux/circ_buf.h>
+#include <linux/iopoll.h>
 #include <linux/ktime.h>
 #include <linux/string_helpers.h>
 #include <linux/time64.h>
 #include <linux/timekeeping.h>
 
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_guc_ct.h"
 #include "intel_guc_print.h"
 
@@ -552,9 +552,9 @@ static int wait_for_ct_request_update(struct intel_guc_ct *ct, struct ct_request
 	(!(ct_enabled = intel_guc_ct_enabled(ct)) || \
 	 FIELD_GET(GUC_HXG_MSG_0_ORIGIN, READ_ONCE(req->status)) == \
 	 GUC_HXG_ORIGIN_GUC)
-	err = wait_for_us(done, GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS);
+	err = poll_timeout_us_atomic(, done, 1, GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS, false);
 	if (err)
-		err = wait_for(done, GUC_CTB_RESPONSE_TIMEOUT_LONG_MS);
+		err = poll_timeout_us(, done, 1000, GUC_CTB_RESPONSE_TIMEOUT_LONG_MS * 1000, false);
 #undef done
 	if (!ct_enabled)
 		err = -ENODEV;
-- 
2.56.1

