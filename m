Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8380D606A32D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cv8Roj1a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10D6710FA1A;
	Tue,  8 Dec 2026 12:01:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCACA10FA1B
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731281; x=1828267281;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=SdLYX3qq8etlEdTQVi5o08XnOe1fW7MTgiA/LazndfM=;
 b=cv8Roj1ane/Mi9hWu9E6hHWzCq+BsOXR51q658nVQNS6jpuhG+oxeIjY
 M4+kldCN4rgLiO/W2OxcirBhheJIRunfvdNe+MP7Oqgcp0ffaoIAzzTa+
 I8x+XSxH0L+C3ly+GWAAD4P0RRUhrUjc4qfw2XEwjGXdVdgPMpGvkhYAM
 z7XtXbY84krZMhs4DyEWKB0HOMI46dC3pRTAS/A1PoD6K+ntZiA5t0cUy
 h8aYvCpCu5IeJC8xaOKMho4goDwotbb74ZhEodWoKji5u/X5pHvvzTjRZ
 lkY9DuMoY19pRsILKzZCF676aaeYn7rvJHOaqjIAdQIZlf/Nnkxj+oLtN A==;
X-CSE-ConnectionGUID: 957KJTc3RH+TtfoPntRNoQ==
X-CSE-MsgGUID: JRoHcnQETN2tWoI4In7Aug==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5537034"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5537034"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:26 -0800
X-CSE-ConnectionGUID: TOdedN2mTnyWZKpJr6shVQ==
X-CSE-MsgGUID: BOAegP2kTCq+gXz/v1yYJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14999446"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:25 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:24 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:24 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.57) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XG9GxfPk68uHAQiQDstN8k1ba7i8yXdgPqlwTA9RJSP7X68o26ebpgaaRgIXH2AXEObJjpp6ZGi/3bxHV9eIa7akngndYslCEGjpkXGQx/k8FHSv0qbb3br+Y4xbxTb3csEmfchclMLVHCxseZbuVCptIl13DfhLR/Aea3CbMXvJILpHuUkfopfoyh7wT7brIfZlpURi86xCx91HdCrkvKOO5u1iAidt4TVhqS52Ufq4cASq+pVuZ6EIn8PL/UyR+scBMd22YHn/3Dg92tvPvhjE8Rtx5lIkNLXW3bwqJXc7i44ThiIXGBPoaSWRVY5WtRsgumrVyNyHmirjHoDfQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SdLYX3qq8etlEdTQVi5o08XnOe1fW7MTgiA/LazndfM=;
 b=PPKfbHOt0pP12RTjrxtyqtRtEHIH591vPF7gBKpjb8WcOom+9GMV1wkB2kecHqulvgAL1jiDq6M984eUi6Kphgrq1mlAlmWpyPMf56V88kYaHP4iI4EYoHX0kdHT3hCGs8Ue1/072h6d/Cl0Sj1oTMReFqTpCP4DpCyqcParJjN5UhHh/ilJjIjLnBptU7sJ0Hn8RfXIvQbpYKog25ChHDWDnX+toACfOxQnvkvTYYwijx0tO1anxaX//SfWyLBmHIuhCTU73WFkO0489VWUH1Nm++kA9XKoy10PmUGL4jFZK/4nM6kDWQL1ciu0VTOSIuWE4sOt9Q9xbwxts4LIJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:22 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:22 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 22/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in i915_request.c selftests
Date: Tue,  8 Dec 2026 12:58:38 +0100
Message-ID: <965128a1993f1a1ad12fb405cf3be35ec0b23a74.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: e5f4483d-b702-492c-43ff-08df5522b25f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: PxXZc6jFSLzZflzKV27ou+bnutU5u8ZLWg5EAT+1C+e/1eJtOJJUGXpEwWqH1k3DQqbSvXVf9OYndZmn5FhxOf/NJ81ggIZchL7wV5+ERvIPq8IVtqvZI27yughAcSvsL9Dj2DvKD2il5gwcRC0qQz0pzeZ+mFg/rz6y+8+bGlizYo5HthFJHa0OEKxQKhpdw56O3ecVdGLXwLq0hd70uuQV3swjpG2ReE7fbJSB0xijM/GSUbR/KmCCFoSZ16QYbM9Bl7w+76Wf6Ae40GG9b0FgTOnqesWDUfauxO4dPOf0iwC4+PmaJJwnk0iyt4qmV5XHtxytoaisJSkuaZQ5MK4iGZ0Shxn/BznJ0MlGcYh2Q5JEAdJxkW1WSXkISaOF9PQUACPvK+5RhBtZlM2fb/N76fsDG76PBbq/vJnYzSsrhA8q7Vnigh3kfn05npFu1gdGoiyMpEMK/1ysqny8rOH2jLAKP6qrzGLP6x946RMLbddRNU7j+LdeOdNjPXFY8MszI881j42TDSTO2t4azQ3d6uJO78ldqqXbuMWx21Cv8Dgf/tNMBjzdJQ/UzWBM8T5upDOOqvNKZwQL46bPZKeZgKOIoO4ZTIEL7KP2/iMoHbpmcxfu9gf0RC7tob2R0RB2pPvowGntDBotTShrGa7tLwPuGyug2EdhyCz7SnA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?v672sFV2lWnLlDjDFUOnHkKB4PBPBrsoKPcooEmTqME8LpdUniTJ7Ae6HyfE?=
 =?us-ascii?Q?EN97qcQlHnf9fwUZS8pT0GeMQqwtHHkSOGMbPeTRArYmtI4CRX+ZXk4K2ev7?=
 =?us-ascii?Q?T26hgtCMbzRgzmsv/QzFjuCCXF0z7f+y7GremRkEQ1qMttivsgbb58NFHD98?=
 =?us-ascii?Q?YqAedawPswkTwgcYl6vFlxSfmrVPzNgIPHrtXC79RHUMGEQXzjia3l9BSpPV?=
 =?us-ascii?Q?3FL3z0FQe+JmWcYK++Do4hduowDY6/mKPTNeIsyI7SrqLu2YKcMSoFBviSnR?=
 =?us-ascii?Q?J4S+d1uG3ito1JZufyih4+496vxgcQzWeOtn+f6Xr4SHHCYP1M3cg2f2PNCB?=
 =?us-ascii?Q?M7+QjI+9fGjerCB4r3P1J3N47r8hmfb9ev4GSc9tk0/qntnL53h5fchFi9VI?=
 =?us-ascii?Q?SGEMjWQFDAk6Zg63wb2wCFuhe6pR9jL10aY2U8Wd2EPoFTq63r/ILh9pXAuG?=
 =?us-ascii?Q?wgkdzdhkA/dIFIaQUqtvJkPcDc/h4RqTt2OhqWHjVM16721OHStZnq5y8HJQ?=
 =?us-ascii?Q?LyQkh33hRBNlYIbtvSmHEZaF5mwpj8PwkOkB90N/s5O8j+ewZWNoWzDVDJzU?=
 =?us-ascii?Q?Kf5Jeq8T9wImEcQ9iC7Cy0U8eiUKyb0vVbCGJ7+8oVcATXk8EHQDmmzKO0fD?=
 =?us-ascii?Q?xJp+jmBjSeMXQqnOoU4qIfbVxM003irY/ip+caBTqippRoUg07qGRNunhbeY?=
 =?us-ascii?Q?JGhYqkrlmthV2IB2pp8e4LXBOUPsg1hw8YW+cgQtBFJi21RcHXICvkP3+qzL?=
 =?us-ascii?Q?UnbcnIptbJqjiVAo3L5emoX8aTgv6YtZC42kHf3Z9CKKLAKRUvblpMMMt+QV?=
 =?us-ascii?Q?K52Unx+m4eNoyKnRKSUD7Ax3UqYjG54CVjORuYh5L9ZGELCSC1w7i7EYYKCe?=
 =?us-ascii?Q?M7MjP1aEwBPoPAhoLXf/qpqLYt6nky4Lw8499BTyI5GZwBFa95HSG1lU0lFU?=
 =?us-ascii?Q?50SlAYoLPoN2dLMgcAMmUYceTsZr7SwrDCN9Ez+JTpZt2eS+2RfHQNrcVsCc?=
 =?us-ascii?Q?A+iZdfdn7qA2hHT3zwVrG4K4JVfaY+TBLU2/WwMRKyxvc6VV6l7TaoiGKO0i?=
 =?us-ascii?Q?MFxnbxzSqbhuvdasUOm3tUk98iu545hV7N1WsIxFhCc/xww4kD6M8KeinCHp?=
 =?us-ascii?Q?fPJ93E3lUzH5mEgxWLnk4HzesGF8SnjnglzgHkop9b66Sj/HokZPZrIGA6ET?=
 =?us-ascii?Q?0aTXfpzcww8j1BgY5xpctY1cke/658/yLJQkXKpXbkMaO3djCDh+TT9oLnX8?=
 =?us-ascii?Q?C9VSGg0pvT+i7FIwtX/L5hGNpDE7hnPKbIj6ZOeZ7ur5HVWyGweZ67im/CIY?=
 =?us-ascii?Q?bA+8OXL7E3l8lDl+xLPF1oVS8fQkQ1g4BK6yX9kdLfcHU74Z8e+0FZcycr3Z?=
 =?us-ascii?Q?iYRVwvgf0yfBHD4KkLRvLoXSe3iDGkqRQWHRDPKnP0fZB43OOs1eilpY2myS?=
 =?us-ascii?Q?y9UVohyc6mWA0my0T7hK8eNy8xph4sLFIN6d0lhOFHkreP0IDrTeDOZUlfR/?=
 =?us-ascii?Q?Hr+ysJBLFxcXeunMFjIpJPGRFRiA0kfz1GShT6FxpjhyDcgmBVP3VI6J0Q6C?=
 =?us-ascii?Q?Zkz6e2G5cSskd4VrdAr5KKGjiYdl7kcjvE+IqnPv+c6excDUKxcY2lHEEVA+?=
 =?us-ascii?Q?eQMp3dF4R12Xb8VIQWNNdxMUWQN4ka+W7VOeQMNdiYALLdCvJDhDidolDDMK?=
 =?us-ascii?Q?T0iaXn56wSqbc43rpdaIl1HrU/v4HGOmItjHX2S/WTsv3YlDIGtuVkNXYkMX?=
 =?us-ascii?Q?ppov2GMzfWAl3vfai6V9pR+LMVl2Wx8=3D?=
X-Exchange-RoutingPolicyChecked: S/9MeuR1Nvsq/B/SIteB0r4v6AI66GSwMeXCw7J8zL9t/+JhjxduBr5WuwWxThJDTfMaAUhBUGfabZ+i3bY4Ng1E9/+9Ufj4uI1L6gRHZFeDyu00GSh1/Lnk90TFi0vTo9MgGKeskCSqWKBD+RDwBwOjSb4D/hT8lVPlsfQa1uNLVYuB71Zyk4GHvvlrBQlHxc5erzt6IWv2yg4KGjEiTKwFMyPFqjVivMavvNU5kbbTyELbqJ7DD+duNObHow5OED5xCeO/b0dz9NAkx4QZ6HIRGnX6QJbKfbbcTVJyBmXkTZrYMrlSaUxMCRUfPhaRffzpgTgZXq2fQot87+6szg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e5f4483d-b702-492c-43ff-08df5522b25f
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:22.1469 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Et2wSuMcg+4hcRR4GPtgkHYf+FtqihHfcW79Gbd+tHEgGbjB90KlXJmtfIZpwa2KvEo/qLJX5Tp8YN7pZXoHRMLq0lOtnI4po/xeiwGZWU=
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

Convert the 7 wait_for() calls in measure_semaphore_response(),
measure_busy_dispatch(), measure_preemption() and measure_completion()
to poll_timeout_us(). poll_timeout_us() only takes a fixed interval,
so poll every 1% of the timeout (500us for 50 ms, 1000us for 500 ms)

The selftest is included by i915_request.c, so add the iopoll.h include
there.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/i915_request.c           |  1 +
 drivers/gpu/drm/i915/selftests/i915_request.c | 28 +++++++++++--------
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/i915_request.c b/drivers/gpu/drm/i915/i915_request.c
index 0f4fc9cc0033..c048fd6a5182 100644
--- a/drivers/gpu/drm/i915/i915_request.c
+++ b/drivers/gpu/drm/i915/i915_request.c
@@ -24,6 +24,7 @@
 
 #include <linux/dma-fence-array.h>
 #include <linux/dma-fence-chain.h>
+#include <linux/iopoll.h>
 #include <linux/irq_work.h>
 #include <linux/prefetch.h>
 #include <linux/sched.h>
diff --git a/drivers/gpu/drm/i915/selftests/i915_request.c b/drivers/gpu/drm/i915/selftests/i915_request.c
index e1a7c454a0a9..1eed33f26ff6 100644
--- a/drivers/gpu/drm/i915/selftests/i915_request.c
+++ b/drivers/gpu/drm/i915/selftests/i915_request.c
@@ -41,7 +41,6 @@
 
 #include "i915_random.h"
 #include "i915_selftest.h"
-#include "i915_wait_util.h"
 #include "igt_flush_test.h"
 #include "igt_live_test.h"
 #include "igt_spinner.h"
@@ -2018,6 +2017,7 @@ static int measure_semaphore_response(struct intel_context *ce)
 	u32 elapsed[TF_COUNT], cycles;
 	struct i915_request *rq;
 	u32 *cs;
+	u32 val;
 	int err;
 	int i;
 
@@ -2055,7 +2055,8 @@ static int measure_semaphore_response(struct intel_context *ce)
 	intel_ring_advance(rq, cs);
 	i915_request_add(rq);
 
-	if (wait_for(READ_ONCE(*sema) == 0, 50)) {
+	if (poll_timeout_us(val = READ_ONCE(*sema), val == 0,
+			    500, 50 * 1000, false)) {
 		err = -EIO;
 		goto err;
 	}
@@ -2066,7 +2067,8 @@ static int measure_semaphore_response(struct intel_context *ce)
 		semaphore_set(sema, i);
 		preempt_enable();
 
-		if (wait_for(READ_ONCE(*sema) == 0, 50)) {
+		if (poll_timeout_us(val = READ_ONCE(*sema), val == 0,
+				    500, 50 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2162,7 +2164,7 @@ static int measure_busy_dispatch(struct intel_context *ce)
 	u32 *sema = hwsp_scratch(ce);
 	const u32 offset = hwsp_offset(ce, sema);
 	u32 elapsed[TF_COUNT + 1], cycles;
-	u32 *cs;
+	u32 *cs, val;
 	int err;
 	int i;
 
@@ -2200,7 +2202,8 @@ static int measure_busy_dispatch(struct intel_context *ce)
 
 		intel_ring_advance(rq, cs);
 
-		if (i > 1 && wait_for(READ_ONCE(sema[i - 1]), 500)) {
+		if (i > 1 && poll_timeout_us(val = READ_ONCE(sema[i - 1]), val,
+					     1000, 500 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2214,7 +2217,7 @@ static int measure_busy_dispatch(struct intel_context *ce)
 		preempt_enable();
 	}
 
-	wait_for(READ_ONCE(sema[i - 1]), 500);
+	poll_timeout_us(val = READ_ONCE(sema[i - 1]), val, 1000, 500 * 1000, false);
 	semaphore_set(sema, i - 1);
 
 	for (i = 1; i <= TF_COUNT; i++) {
@@ -2450,7 +2453,7 @@ static int measure_preemption(struct intel_context *ce)
 	u32 *sema = hwsp_scratch(ce);
 	const u32 offset = hwsp_offset(ce, sema);
 	u32 elapsed[TF_COUNT], cycles;
-	u32 *cs;
+	u32 *cs, val;
 	int err;
 	int i;
 
@@ -2497,7 +2500,8 @@ static int measure_preemption(struct intel_context *ce)
 		intel_ring_advance(rq, cs);
 		i915_request_add(rq);
 
-		if (wait_for(READ_ONCE(sema[2 * i]) == -1, 500)) {
+		if (poll_timeout_us(val = READ_ONCE(sema[2 * i]), val == -1,
+				    1000, 500 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2525,7 +2529,8 @@ static int measure_preemption(struct intel_context *ce)
 		i915_request_add(rq);
 	}
 
-	if (wait_for(READ_ONCE(sema[2 * i - 2]) != -1, 500)) {
+	if (poll_timeout_us(val = READ_ONCE(sema[2 * i - 2]), val != -1,
+			    1000, 500 * 1000, false)) {
 		err = -EIO;
 		goto err;
 	}
@@ -2570,7 +2575,7 @@ static int measure_completion(struct intel_context *ce)
 	u32 *sema = hwsp_scratch(ce);
 	const u32 offset = hwsp_offset(ce, sema);
 	u32 elapsed[TF_COUNT], cycles;
-	u32 *cs;
+	u32 *cs, val;
 	int err;
 	int i;
 
@@ -2612,7 +2617,8 @@ static int measure_completion(struct intel_context *ce)
 		i915_request_add(rq);
 
 		intel_engine_flush_submission(ce->engine);
-		if (wait_for(READ_ONCE(sema[i]) == -1, 50)) {
+		if (poll_timeout_us(val = READ_ONCE(sema[i]), val == -1,
+				    500, 50 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
-- 
2.56.1

