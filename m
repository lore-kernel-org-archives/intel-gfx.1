Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46FE606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bq65OS9x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53CA110FA06;
	Tue,  8 Dec 2026 11:59:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCD0610F9F2
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731135; x=1828267135;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=f3OdfHpSJI50x0TnUF1en3g07KuccvYw7rGBGNh7CsQ=;
 b=bq65OS9xrbMSBY+DV9KqNxdTYxGft1xQqWkad9ZDvn75Ovk4tSk/mUXi
 uXpKQiamFGg9nfSsC0JwsL9Mt7SSFEIcDTGdgGnjsn3I1DaI/dfymaZ+G
 esHh8CouuyLqYXlReC2N00z9KWEoFlMBwmFj3/IKCwhYlRx9BxghhcpHk
 g3Zw8SsVTxDfUgsX5p7KH2AErltEHAr643qFXP6tzsByZbmsLb+BsonIN
 +GJPIlOIc4FioKHzTNTdDKMT2Fsway8jWdJdGG4x9HeSUmLK451EKiRR5
 otiiKkK+e2Kwd8t3yvE9Nq08cenJXfJm3C4U59j/1CQmbJp6s6VC94R+9 A==;
X-CSE-ConnectionGUID: jns74cAhQGO/FKCpcMH8dg==
X-CSE-MsgGUID: ICE/cibOQtOI/NAPoibhkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5717232"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5717232"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:55 -0800
X-CSE-ConnectionGUID: kQndywMJS5eemK3kNPxkyQ==
X-CSE-MsgGUID: rMKcX3Q5TBy14YYzo/mS8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15503171"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:54 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:53 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:53 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=au8oiMlrt/qZXpaOUGbBzAA982enCJ7syAbd7fgnU1Dd2dzWUViuFnyz4CD1ZJVKbx7OVjcRzlLpyjtM11U0TA3fIn4rAVlbOvKLsYZ9mb4klm4arwqegZw3bPYCFb7sm0cgdIf8GZVnyxjgpo2qpxRM9eNMj9eurHCGkkFYYotFJ81NKD666hv40JTl7cZtJ6Ps+ecMGRGPCjDBMOXv+TbUMXc11g5zsJg1SCO9fWDkqFyQLK03hBr9zjiyDh9DChaO336/36tnEGIw3Hr7adjb5OlhczDpKaZGwgpnN1biJyLCL1Z+kVQ54k6x+Bj2w6Jt4TiQKHjNIvU5DexEbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f3OdfHpSJI50x0TnUF1en3g07KuccvYw7rGBGNh7CsQ=;
 b=mH8e3/E/lMXUk0q6/2cD5JzPRQqIESFrhv18aoSriioGm/aap9BZwF4ezEKAgsYHnZGOD76Qx0o7S1aKqzhWqdU0KRuGEyujzc9aSDjwQDK8/xT592vVlYeDBlEuFghzZciQD6i4WgyPZEHf7y+NZAXawxnnZFOITjPsEjqFO0aIJ4RmTEZ2Fc9KdzMTvsKw4qOfzIOqIvD3PLPxtZaSTrjhj0P1VmkLQErvdPLqOG8hzI/D15/6CdnnPviMGZZWKEfRC99q3ZEcyuNFPO9F/cJ3nDjQwlTW/Lsf5l6LZBWa7tGexkGgSSz2pSb9NVA4QEVt1zCpdYWq3aqZzVk4jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:49 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:49 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 07/25] drm/i915/guc: Convert guc_wait_ucode() to
 poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:23 +0100
Message-ID: <fe46598910433e73525c061df0aef1e158cd7d61.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|MW5PR11MB5812:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b3982d4-4fde-4258-5f33-08df55229ef7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: l5EZyI9d6rV0O9alDEUpld8Ox6VUy/I2WLYtC35I/4SzNvngxgvHJYXHsGIbZvSoKfRSpLFYyCkIMnJGtIsOYTn9V7Opjz9aHcKAAZ1iPUUWyH4eDzSoPdMY3r10J+hmpib5ckrGyQTFEGHc9RZPTRuPsvq5KCGr+OTh0zRruhtnSH3a9lLIIKVXiCnxlm4Nkx+63uhAHPeP/Zu8uZoxMMpDo/Qpb7ckZhmJNuV1ezfRucOwlbFtxcZeI8dSIiKKvpK8dhLeeuth3OtpqhgtWRkOoT42ntztOYyI7L9WQiOouR+5CVgiRgz7t73KCY2IXwaaJuf3I3zsOYGkk0wGFq9OahDFj65QHB9oR5iHsQrO61vwHEZQtpX5oJ02AzS3/mA5ZGpowjp8qtGep8y6W71739uu7gesdEyZsHtXOPxx1upgyom40YtOBhYnJSqMkWJ8CUChdyDn5DboB3AYpemGYs7FHU9omjlW0UpASekyseLvZ6TCXHHDhvKqzvwt5mIzOSE8/Qif6JYnpqQ2DcRw0XK3b8iUBA+AxlO82BQ1Qk6TuSPX2N155YMEy/LZu8env8Pron5pHMbN81JzXp/tyn+uzuBWi3HSS8R1pVNzxEDj6BgczqITY9xePMbqcP9oPTXyF7xRfvKc6avLefzfKM0aJ3eNBHqL4LtJkNU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yZKIcMwSPVSlQXhpZf7qzbdmaX60Jued87Vi0EkULgxrEPg7JONduUA932Nw?=
 =?us-ascii?Q?S1ioeafTzXh+tvlSY19Xu4/FuteXEQB8eCp7bevXkP/O4DGcGIj/RzL+wuad?=
 =?us-ascii?Q?7eSaB5gEoTFibpZDnRc4jOCcJR4znw1LrlaG/bWYC8+sG1cy3xrSW8SefGQi?=
 =?us-ascii?Q?6DuCceZvz5ogdVtds269uGQ2pVMrSlEP57NOaaEC8p2IoCvNQ3LMml5vsQdU?=
 =?us-ascii?Q?b5LrYeFd4TZeG6QoFi8drm8S+pQM+YH3HGMW3Og0jnzrzjErNiYzC7+O5Dk+?=
 =?us-ascii?Q?NPY4TAFjeqtzz/6ppX0LBJTU3Gt3ZaJXPJgcuvBRmPJQjFX41OXVyLKvuiQu?=
 =?us-ascii?Q?E3zoJJ8YkOGPD4Q2MK3ENtiqdIoYU1EH+LWqowrCIhhrvkWrcaFs5sl9IQSv?=
 =?us-ascii?Q?aTgFkkhL3BOEeN97+JGystlMJdeDHtzFBU5fZ73m1YBLaLP9/INnYb3M5lGv?=
 =?us-ascii?Q?/Dr2E35BceMvTyxreF51jXU3JxT22qjFUYDKZe2lTORL+FR0DlBzyIkyXPEU?=
 =?us-ascii?Q?sGgmjNfAVvmmqArwH2EzDRZa8twa6R3wpxWlGth8RS/hfyBN3TYkDSoihzBL?=
 =?us-ascii?Q?dnggacImghNPTQ/Tu+UhJCiGCCQCl6yaLhgrIFIwkdogpvQqoH6ru/d4+j/H?=
 =?us-ascii?Q?dTIyoqAb3E0BcAHdY/V9vZmCV6WcUop3JmiOINMihRV+OBTOeC4CdKgAwUkl?=
 =?us-ascii?Q?+CCdUFeP/R1j4GJ488GmQDD7WXpPp8lStGZ7ouOJvSYjtcHENfjamAF/mpEK?=
 =?us-ascii?Q?7/XoTLLLvt4DBu477be7jaE7cLTHs8lSurkHtQx6HBsQGRpIKrarFCJoICGS?=
 =?us-ascii?Q?XclvAt9XWMdJQlCbRCnv3BPTdA2IJZNfkdoxY2CuKM54iGuUaFzU/7WuM8Ox?=
 =?us-ascii?Q?uDeEepTJmCN7btRCH2HoyJJjRKJjdnNXXNgnqyjUZ4WU/eb5d4cbWj1MDd0w?=
 =?us-ascii?Q?dQL0uNQNFohm4hOCQg3KnM+weOSopoGu2S1YjiODtIgKkxrj4/eucuzSU+yD?=
 =?us-ascii?Q?+mcAtD/mdKNM80NyVV7BQ4zHxJm59E3x77h4z5LX+13dTUaQMjPFlDk4eNsn?=
 =?us-ascii?Q?zPR5q9SmNlKst831+3AgF0JmMgN7O1WJSCyqeod75pfZWbNdloxWbQoHBwXn?=
 =?us-ascii?Q?EMJZ5NueA4pvazp/X/kUcTkSDLrUghJsipXl75sHtejD8zPNAXb1ICo5mDAp?=
 =?us-ascii?Q?BCz0kDOMg3LhZQ3dO9ZpBI3jWq5K7DUX5C3eVhmxbnhFkhW/E8tQuE3k/Pv2?=
 =?us-ascii?Q?XKOukvipzrzQ9tYB6LGFQVvT0QkF3SUnhbh7et47BeCDegGgD8Te3dkFCzam?=
 =?us-ascii?Q?nLCUwlS/GLis7BdYiUqV/RjJE69inPyz6fyND2C/ZMLl4zRaEhc3etNAw+nd?=
 =?us-ascii?Q?PUw2wFhAWt4C1yWcDbXvWUxLvv2tRftIOuRHhoERHGFGnUVy1Zkzt32YL1bU?=
 =?us-ascii?Q?kzZOjOLypZEKmvE3xUYmaNPqeQY00iQJmqZFpkciuAFHldq1gxnz6/g4/Mrw?=
 =?us-ascii?Q?cCffoamY/6fx/852RXPvqI14Q2dQcy9hrQRuElzDgczDWr2XHz0Eyoa136e4?=
 =?us-ascii?Q?8IXiXaiX/kmcP3s/mYvWGQ7zKtPMlQ1JcOpesPsPVFb2eRphVkAhvoD/zf7R?=
 =?us-ascii?Q?iuq1ENu/GVmzMYFn+r2OxeixUAYfpOvuYxyT0Af8hvoT3WFi6f2ZGH6TtAbt?=
 =?us-ascii?Q?eWynf2vOAYmxnYb+Hmj+kkpNd1z4NNcSNnPen6H97uKRc0XGvC2a6fAonh74?=
 =?us-ascii?Q?J4EgiJIy3NUij5jhMesLIEfdQwcppr0=3D?=
X-Exchange-RoutingPolicyChecked: NJsfDVUV1kUEr67vOs+ZbVMWAiU0/gqoRphTn9oEUCjE5cj2mKW4ImPjKVWCrDzmqN4QqmhTROnWFXQSPLWLKJe4nBFnhcGWM8uORCWoQLFZZcJXUYd3RGpW029Rw296O/VRTlgDD6g1+gvdDpen8edTS+axQ5F7Mu2NtDBXWfQ1fpt/VmR492jvgQjMB59ZC3OIURY/WMp7l0fhte0oSORsYpgi/3RBI6d/Lxw6cx5TLALCLLe0FVzoaQa3LMEBjRupuGWAGC5r3rap3ZK6j1Cj0INob6Yz6ggWLOp0fBMAUU9KVOTNwXj7Qi1fh5xUCr4dmTnzjQNqSq+WBIippw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b3982d4-4fde-4258-5f33-08df55229ef7
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:49.5377 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hz43jNgOhLjwTHRFr0ro2QtlGCize5nmYNmikds7tAV33sLIpK7+Io0zy4TjkUJAnZ+2IxZkMeUfegAdmHYqc12GgoPJIaFGFuudyxv/obo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5812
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

Convert the wait_for() in guc_wait_ucode() to poll_timeout_us() and
update the comments that name wait_for(). poll_timeout_us() only takes
a fixed interval, so poll every 1000us instead of backing off from
10us. The wait is 1000 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c
index b1bda1b84f0a..9a379ddb012d 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c
@@ -9,13 +9,14 @@
  *    Alex Dai <yu.dai@intel.com>
  */
 
+#include <linux/iopoll.h>
+
 #include "gt/intel_gt.h"
 #include "gt/intel_gt_mcr.h"
 #include "gt/intel_gt_regs.h"
 #include "gt/intel_rps.h"
 
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_guc_fw.h"
 #include "intel_guc_print.h"
 
@@ -101,7 +102,7 @@ static int guc_xfer_rsa(struct intel_uc_fw *guc_fw,
  * specified location; then return a boolean indicating whether
  * the value matches either completion or a known failure code.
  *
- * This is used for polling the GuC status in a wait_for()
+ * This is used for polling the GuC status in a poll_timeout_us()
  * loop below.
  */
 static inline bool guc_load_done(struct intel_uncore *uncore, u32 *status, bool *success)
@@ -166,7 +167,7 @@ static int guc_wait_ucode(struct intel_guc *guc)
 	struct intel_gt *gt = guc_to_gt(guc);
 	struct intel_uncore *uncore = gt->uncore;
 	ktime_t before, after, delta;
-	bool success;
+	bool success, done;
 	u32 status;
 	int ret, count;
 	u64 delta_ms;
@@ -193,12 +194,13 @@ static int guc_wait_ucode(struct intel_guc *guc)
 	 * the requested frequency not being granted and thus the firmware
 	 * load is attempted at minimum frequency. That can lead to load times
 	 * in the seconds range. However, there is a limit on how long an
-	 * individual wait_for() can wait. So wrap it in a loop.
+	 * individual poll_timeout_us() can wait. So wrap it in a loop.
 	 */
 	before_freq = intel_rps_read_actual_frequency(&gt->rps);
 	before = ktime_get();
 	for (count = 0; count < GUC_LOAD_RETRY_LIMIT; count++) {
-		ret = wait_for(guc_load_done(uncore, &status, &success), 1000);
+		ret = poll_timeout_us(done = guc_load_done(uncore, &status, &success),
+				      done, 1000, 1000 * 1000, false);
 		if (!ret || !success)
 			break;
 
-- 
2.56.1

