Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A859606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HwFLWb/0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF5AC10F301;
	Mon,  7 Dec 2026 12:33:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA62210F302
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646804; x=1828182804;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=f3OdfHpSJI50x0TnUF1en3g07KuccvYw7rGBGNh7CsQ=;
 b=HwFLWb/0VXD8zk5x1n9vrT345h5CeA13acb8MmnQ6JBzYhXT2+03AhxR
 y3+jN2Ys42/1Hm4Yi9m33lq+rA0tLWpKzyRDN2uev1f2+T2QIoHfH8ZNc
 fIAUDsYi9nRGE1+lGxiqlRAzEKOeUj1ruJ/BM4KWn/6d12A5IjrNMJa7w
 SxHeBUG42jkQgmnvvKkq83BRacf1b+f6vmlojvbuaUZjgO3VUTe6r8nvJ
 k4ezMAwXRuxi1WiKKrqrK65sCE6C2LfsaYeYKUh7iAbuK7ImJnay79gv3
 41LEXfVFoWq9PnwNtpw01Lsb4iVTxdy0cRuLNwpCDLlmJzjsPtlb1ynRj Q==;
X-CSE-ConnectionGUID: uVZpJ2aKR5mbI39FKfqVJw==
X-CSE-MsgGUID: tppPwoWiTPKATetAp8nYVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5657438"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5657438"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:24 -0800
X-CSE-ConnectionGUID: PdnqxPCMQzyRftMi54iRCg==
X-CSE-MsgGUID: f/+Eo3UoSR6pxk3N/ylYqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14493454"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:24 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:24 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.12) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P20jCqSM1ePP2uCcHP/7+p/nznWWDirQ43Ucu4cVVEsJgqAc5xW42ZSuhjC4jH113cEjEjlCgE0c7zw2IEgvJvoimh0uueUj3s/0m+1ZgnC6o2WFNRiIKtr3OFLLbJleLwPBJZHCkjZYjznPbh4gsEt/gt4omCNDiH0me/oHcFx69GX0I6kfkm7SN1Ps4qgoQtUuH1S+g6yCu+irGiHT6suVm65yZ5WrLpRTcAq0hRQ3TPJUtwgUiAVxPoYK7HMYMNIIWKX7YxlbK4gO98YzGquPhv6YRTsnWCMoI8rU5HhblkC4DsxxKMvJqSh+egiuPN6Z75YQn+MTVNwYQr0OSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f3OdfHpSJI50x0TnUF1en3g07KuccvYw7rGBGNh7CsQ=;
 b=TccU1YzcG5qWP17E0W5TqguqH6ec0qQH7eGFbb9To36MNoH13BQkblfXw3EvfLEvngy+6C4kQ+keVb8f/ukjPZQO2BNUFKHAkRygA1o6J6Up1M/2XpTdylzT//4/SGvjNyToNiw09O1qInyW8GDHWuLC5l4NOfp+kwLsPMpuM9lpCGbNWyfsEvBuT0qRFpF55FE3I0IJW/YPFLiHYkrlZmJLXJVvIJw13uy2LLeUlH5iK27R4CdlXfNWq59CePAHNzTjzOIYimNyeXgXuxeQcqdbxvzVM9RjJMlv2euSUococwz8ouI6TsHuMHxUSvtQjwWjGDRhFH8v4WttHXQXQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:12 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:12 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 07/25] drm/i915/guc: Convert guc_wait_ucode() to
 poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:35 +0100
Message-ID: <6e3e9dce35bc0d63a275d2877bd6ddc1df333e72.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: f8f4f513-ff9e-4bc8-685f-08df545e421f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: ZUc411clptiZ1FVNRcxd5xPndHOT0viOcYHeH9dszhte95N8D7/nnEKHlrmpye1VkGWpIRMMFl+twB0H0gxI6CzmTMWV4LyGt9uMvCATTPs/Fo2piFb3hHiFLCRJK2kWtZd28CoNAmtVL/dyTjZUC6Mp8ZeaAojxwgTGYbTDOeqf4dkwviduUkzG7L8xW3Imqi1n7zicj8GCzTsL39f89aCECVL8aIlBnmEvMrRnWyZn03YBlgMyto54K8ZbJB0hN6RGybOnekp5u4HaNQjtnqlHpMBBgcKczaPzdY0P3kCLtwe5eFrWL88wON4+3nhN9HXokxL49nZK4f+Rety5mXdB58vM8WH1ZnSaFtnYo/ymevYFnHDrEPZlyMzPFtMq/rmI11figiQb7YKS0QjHu6cHOvTfeF4qmQMzS8BB6k+B6OECQ/ghNwIHH9o1+v0OkCSNNKCNB9V/vLtlcS2Q4T59XK4XSmtGV7+Z7XcBdALUo8Int+6m0084IAWaGpMumOWgkH0mfpf4rn6VWIuqufu77QhJbK1H5OUivxz6Xv0DGJI/IubIFP199kGRn0468M174nEC2Oz2DaX8P7Am5eNwjIGZBlfqE4UunrHCgZs3LNJMv7PbN9i20PiChwQUd0Gkf8laPJ+f4drG2s8Pc0TuB2aBSmb6jrOun7K3FlU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xCb9LO5a4ZHttW5DHbMiONJk0AZqIOyKpCUdEg4707yZJurJgfyyNXGuFC7a?=
 =?us-ascii?Q?kr7h9KFBNVJHREnmsoUcByIE5835wpYftcn+pR+uj5JgVmgsHTfgn6XSAck0?=
 =?us-ascii?Q?j+dmGpo+0Q4cEds5gnzawEftNFk0qgNcEJgEl1SDoUMgUwV/q5aU6A522e+5?=
 =?us-ascii?Q?IwuxzNCrGbTJmB8Ok5vSud2uy1cnB3w+ndQf7FfjzPXpGpNltr6j4PJ3nHKS?=
 =?us-ascii?Q?1S9xfNm1ph1sIxSOIKCsMXl7LK6VusXOGBzAD2NLECpejGU4YKS4USMRFzAE?=
 =?us-ascii?Q?pP7MqPh3DfwTm+y2KMmHVo8g/einyaXRVOjRltqhM02XkGUXFbwaaKR6LDGO?=
 =?us-ascii?Q?XEsTyQlIn8o0U4P/VG329CCcmRvLtGMND7USYNw1rfUBPdvEGFHkRg+eCfNz?=
 =?us-ascii?Q?ExyWZgmlFDQ1JJNLFLTJbZBvwWwZv/vFKkiVBvgU5GLOn/ofb2QPm/cR/irI?=
 =?us-ascii?Q?LDkGU4e1ez9Etftu14pbiXhuZlHd/7Ykmi+8DDzhsvI0U6gd7jDftafXk34a?=
 =?us-ascii?Q?0f/9SkJIek92nd6NBOlGovufI8wuAmLrgCKMxVP6Yfpi0kebRx2gsEQtNo+j?=
 =?us-ascii?Q?gfvB19oOcMQUSTyHqf5ucXbhyHzRcPojF/mig+iuSdE1+4df3V84cKkGkpC7?=
 =?us-ascii?Q?U0DLaK6d2SXBOJWB8WSD3Jzmdva3Aw9Hkkjy83Y3KRxRX9H2geuQHPr+9CNv?=
 =?us-ascii?Q?Vrd8naOq/jEU5Ti3Gzy/9amneeduHH4G9kcKyfyCis/gFIOdfj5GwEJF3p0r?=
 =?us-ascii?Q?RjpqpFBy7TOknSCcE74e10hsBXp03s7LZQZPPcOGC0M5r0C05JfbJTrLXhNg?=
 =?us-ascii?Q?wD+AS2oxYOELQdCn/kQJUJ6LoL4i5e4Nq+4XyEgFF0ei2KUoeCr5Siur4REw?=
 =?us-ascii?Q?SXeVki3VRBxa9iiWwM65ZjNnFyAXWVS1uq4GtDs4nur8wKcBQXnjQ12XML/W?=
 =?us-ascii?Q?RxBXeSu7qK96WwZXAwPOK08TWeOAXwMdgeDLGydxTUif71ebkbSTmUqlbX6/?=
 =?us-ascii?Q?RHE90ZtcepMN68bPaYM1LsuYV79kTDXic9vANZzAIzFXTfmugkX/9imCdfFM?=
 =?us-ascii?Q?TYSwZZ7rHHl9//my5fzHs/i+sHtE3shMYxpSznQlcBY5SuUb5mmieSas+XFr?=
 =?us-ascii?Q?Mh9BIU6+63R1jDUhmhpUTSBPq30yNErWk7KEtw9oh32ePU57AbJ5Z1xPrim8?=
 =?us-ascii?Q?kEL4pZmFp7FffrRwfPqootpIG3uHVz9Vd+GZTrJx3SL5vI1k3bt1uOwQIGpA?=
 =?us-ascii?Q?NAOtdvcvrgwSsDJ2c3Pxyl5CeqFmuRMccehUSiaLmDQIsmQ+Bft3VkG2+DBp?=
 =?us-ascii?Q?Vn4XOyiH1zAAXMJyboAYIANl2eRhc/WU/zy8DdkCxuu6XmtmtixMDzx8MDVf?=
 =?us-ascii?Q?xB1TpPCRNRqnSiF5YuKM97Ue8O/PZGX2QbGwaChAk8ktUW0CRmAj0JLBUC9N?=
 =?us-ascii?Q?eQ4nrDx484SPt2YKFXj4wqk7+WVRcQ+K+kDISnIxqLE783lMx0rfhnlGdwVc?=
 =?us-ascii?Q?KWR6/f0zdpGIS2LIMMuBAOlBoLp2IHilcs4ZU923tjY4pNX9sD0iyx8ZmBCM?=
 =?us-ascii?Q?fgzQMBA1jKg67d2LtQhvfulVcig5xnfZmGhmaajh+9T71WNClzBADJgN+okg?=
 =?us-ascii?Q?EZ+54nKUXwpPMVh+r8WLc8RwQPx6mbfWkCt5U1e/njwWjingZ630hTm2Ji3B?=
 =?us-ascii?Q?W5W2mUqlpsPE3UJvllFkjyCyLw0SS3FiNULOIJmO1Vfq4tM5JN74cq2FTY/T?=
 =?us-ascii?Q?/BxYFuLtNDBjZRkl2FqvPGQhGtA7HeA=3D?=
X-Exchange-RoutingPolicyChecked: ghMNRbPKYKdAOyV8scGLcjiJpqjwrC614QGiaHIVQ/Mj6ZFmX50xioIdAXCK7Mcolt5Ox7gFyVqIfFjMnSBWst4ZQPPMbulUDTK1XwBvN3uHxR+swP7NBxJXugYZzGfiyoy/1uVziGgny5fIfs+Ln4lgKVDgzIa/jnXNPfQevb2w8jtJre73QAQjfowyRBanEDmTEXgZnN5gLLefhhlqkFGurzIGBgb5ZvzSW20bXG/RFWoTmVN8sV/KrX23lBdAEiZuzh9WrQfTb/07eo5AupqZEbkPXjDxLq8+T9giQ/D6/0E3mv4KWhcw141ClXVZVioxkO3JAL+ni2ROo2ty8g==
X-MS-Exchange-CrossTenant-Network-Message-Id: f8f4f513-ff9e-4bc8-685f-08df545e421f
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:12.4444 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2O7tdkyUVBhbjew9qWdwwajWv32MMwhBz2SLsKtqsRZaDpjOYZeVIUgqSTvB776CRhMgpQSSjVinlKVqnMsf/qW2DDjULzHhpfwrZwqGqbc=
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

