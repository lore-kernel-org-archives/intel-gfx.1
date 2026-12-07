Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B788606A31F
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VTg/ZJzj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FE4D10F2FF;
	Mon,  7 Dec 2026 12:34:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCF6310F319
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646839; x=1828182839;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fYzqq8My0cNfody7fckwvUOacVU8RNes6XtXfLLstT0=;
 b=VTg/ZJzjlbRunVAYy7nbJ+zeR9LxqJ6wdQYta91joeRnDqn8rmNrZP4A
 b13qqh0Ti2EkbwfvfaKqKzskQjjWcphTc1QZR1y2t35AovD/lmWjHreE5
 GgaDzeeWcOeBKMiQa3ewOPBeiYE0TcZCH4ipZrR8TA6rNfOvI7+w7dTgm
 zsDupU7SQXQnfEks52eWcZvlq0DNtLeO2ouw3PA5OEt2tDtIeHaE8QD+X
 ormB1fygvemMr5Se60MFtXNczGGL+OR180G/TJl4EfFDyOtdJ2Gsy3zLz
 ND1/61ZFQf1zdpHkEU9CQv6CpdqpMEL8aite81FiDbN5+5MW8yj7mXeYZ w==;
X-CSE-ConnectionGUID: g1Zoa32VRRSzv3ZniJ+y7Q==
X-CSE-MsgGUID: M8whu7vsTzK/+ewU7RbC6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630323"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630323"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:55 -0800
X-CSE-ConnectionGUID: YQuQMps+QeyBqjhepvYlcw==
X-CSE-MsgGUID: y/13s/GIRFWeB62IAPfxXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937240"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:55 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:54 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XTV0azzci9gjx+eyMwAsjumtqDyVHrM5RlRgnHhNHN2A0PaGzhNQoFZGnU3zJJseV4Z8Z46jtaAdI2oGGxdqWRRLPdck1wpoMM4AxggSqOk7DfxFR83SkojboLnjfhWH4oPpWLadgqErYIahYZ+MArKGqpM25t1U8teF/M25pz/wbOo6WUGcUOz4erIJTcRAIml+fDVY2ohvM+6Vh5AgC+1DsIcg4binw+jLhJal9p4vf7HVAq7rU+NA1ojXpFpmZ1T6+88LOt5RlXioRQZ8KDHUYpmsw3tjNl94wbRvC1Eyhvt8RJfiBnscJSBRDib1ROtEVo4t99qFymjlGinJug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fYzqq8My0cNfody7fckwvUOacVU8RNes6XtXfLLstT0=;
 b=rVWAvLJzxrCTtRxXfFhyuwsOGfuOcrXgUnVOnDf2n/6H09iReNPmruSyFo7zaD7/Oa+juW4ogsIZFU9MwaGZYQQVXDuZIY0DFF0Z0grIE6Wp2eBnRJ8D4YcxSQoHlSLv2XwQREbAYopwgud1olv9TKqxFiNVWQ7TSFPNiWdLksXKB5xYcGuids5ro15LgfUkr07xfZi6IwZZUr7MnxE5+Dl91NvO4RapUfYU68kJp1NHy1omB8Kh4bOBwdg7lPNO08cDJ996GaWo9BlMUyGv3mkAyN36oIbmhzLV/+g1woI7VZCOVcAKgRxTmNaX7NapbbcWL/0q56TALnp2minQSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:47 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:47 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 23/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in i915_selftest.c
Date: Mon,  7 Dec 2026 13:32:51 +0100
Message-ID: <618bbb770c83ccceef95a51e81c181049c13276d.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: c4cd53fd-4be2-4548-8ca2-08df545e556d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: INpIrLLqof5OliTYzoWsZ6TOVKq9RR0pIG66qvigs+fClftIW9LcFW/FRjGa43ZTejhlUTOFVLhkCfxdxvLaJna7NukzN7ovwldO45ZNtu4G1R4rV1X+fZ86w02Ji6k9ZA0EbRuFKNgCw4loVFv5uomTorw8fpWhS8L81D3gI4VFb6aE6ZjABObMbNCvCDHNpLp4FcdF4zEjpsuAS3TjCYyH56u9aBPacpE90r9nPl5xUsKe9Sqa0Q+TeuY1+JbBnvBWbeXc61/P2v6jyczDPrVAIXr93jKMHgMB9Ec7o22VS8knao0oIlWjRg1a9WuslGL3t+kmlKkTkwuw56lh5AgVzoTgbpbYkhUdGVYbF0qLbtIuqjYjNvzF/myK9wshruxA4MlXRgtwnmWZSiScyprkYUwsqvSWfe5dEQEejTXUKiDFYu/HWTgcsv2pZHignhrUGtY96sVqqQaABie0+Fla2mGsKMDXZV1d4XQ0tYlf+XgZpHTS8ZizvRQwLeY+nHweFuQwnK2J+36asf/IhnA5ES1A6RyTXCwdf40DEYmpjFG0uS0NJ8Zzd8sgGP7iYoR2Sz0pEChokAed1UOSGVwELguDdIsIXW+TKBASP/APqJBGDYs83cpmD3H1eTRl5DDIh8VzSQ0fHJaJXLxSeSwOL/TD/PjOg7R+in6uMC4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VR6KpA/12wt+LBBvajUsC9rv6Ypla227XlNQ6//zMCsoebjYiIcs/kh6q80Z?=
 =?us-ascii?Q?HR7NlaNDgdJ1efjB4Wf+DHGsAjYmX/RoNUZf70EBTWARQmK/07xpXaQjCJ0n?=
 =?us-ascii?Q?lJCsy/lNx9N/3hv9RmBZQogHuVIqlLk1iV2aK3sCGRBxvX6I5vWxEB44+gVv?=
 =?us-ascii?Q?StU0YP+hdIC/eMnv7FCE2hOhML0bHEu7P45yKOMed3OE/SwltDoygrgRwAHb?=
 =?us-ascii?Q?2AVWHLHMMvVqmJF1jFB5tlcksazXNhpvuIOwXDC7uL0x21Gl/byGKsWPYht+?=
 =?us-ascii?Q?42wtPYQTCflOiBVJvpOewXEtR34kPXxrm4hb9L6r99w87T0tlOGMDMta9NRw?=
 =?us-ascii?Q?h0EOMdnQ8t/hPqyWV2T0rtr6rne7WKmNyLHH3dcLvWkgQQOCPXi8O50fgWpa?=
 =?us-ascii?Q?kTTLMLiRPmvEmp7/qXO7VxYpjnzqtcxQP+63GveZHihhB4rA1J3aL30Gct1g?=
 =?us-ascii?Q?nsOWY05Ci69Ah+GonRq8zmCjgbd1d1oSf+shBW5Z04WAzf92TfhsPiBoSE1I?=
 =?us-ascii?Q?e34sMWmvEOuw1OSNXg0Q3PZrDG7WkOMvhwM6wlX0UpBm2na5ekfWN8XzWAWp?=
 =?us-ascii?Q?WRUBNaxZE+EScKNIRqGmXlkM3gtwWP9UaRI8X7MZfFUfQmlYWMikjI8r5s7g?=
 =?us-ascii?Q?YqNt5hVx8mRJp5jc0VveprClt/WuJebLI3sFfOIiNu0mXOQTmudCHzwo2Uud?=
 =?us-ascii?Q?/ldVVC251mst1+ETpBWyJhcnHa2lOfbrx/52tnGh8aSfkXao/S9wVrWySuDQ?=
 =?us-ascii?Q?csEkg7vQSZlv/iHJa2i/bD9bFsuUSW+i1tTvxf2KpeHSRDjsGu+yNC+kjyNV?=
 =?us-ascii?Q?s8DjniNOisbg7ku/Pqt5LTNid2MvkWUbjkR72LqIiNDQEyRAHZKa1xppBA+q?=
 =?us-ascii?Q?FkAqQZ6cPti2R6oUlr7ZNER5w1aJyenitUqQJeB5dSovk7/4P4JLt5c28H7M?=
 =?us-ascii?Q?bTkS8T+S3mwaFmzs77jJB1dReAv9U1OBUo9nYE2BonNnILdtK7y4dSPg1Hbc?=
 =?us-ascii?Q?1eqOv2VLU2cpmF5UAglCxykn5np6F2wpJhkgYqsxFOWyWEEp2ds3OaaRx/eI?=
 =?us-ascii?Q?e8NQDCZK5b0Yk55IQvmUyD5RbMfyWzjF0b93ExmMc6215ogm4vZ2lT7mjKES?=
 =?us-ascii?Q?b7nC8sZtKbcS4iHxPCzYReFDwdDKKKcQqdFTDA8YkKwmHQaZ03jsLbo/S6ee?=
 =?us-ascii?Q?WVEtp4mrd6jowoYsgas40o2TSxOu5W61XKEOBNT9u5A/jKkCNCUA4zoHTcQ8?=
 =?us-ascii?Q?eXmnlabbCCdJIpbbUVUJdgy01HvAt+4PWUYHdPuMdMnb2FOqKxiNL5NLsZy0?=
 =?us-ascii?Q?tULXaEsKZTeddSJpdzhoIhvjtN1JMcZqpXukMT72SxWEeA8zRbnq+5X7BVu7?=
 =?us-ascii?Q?j5H/P41r7DpbXS5YvE09el9oHnFtV4NCDbRH8j2bfqZ9A5uLQwsTGRmi/GTo?=
 =?us-ascii?Q?2TkxzACPboOF/ILfBd3VhdAdmeNQwdb5aJTvnT0sjq/nVnQFI+muZqxKeyvv?=
 =?us-ascii?Q?xe/1Wp44DXWekNiUBnUDOWI2ekW1AL1wegztm++srEfXGJ17V60FT/2csqm0?=
 =?us-ascii?Q?hvSb0go0yEohrFGZdhoEjXYTfNKQO8hswYZBOIVF8Ao2S6FRMqD5kWGdxrQ1?=
 =?us-ascii?Q?ILQZyE08fItcB6yEa5kkUHJUEbRZE+BJ61uAxR/xUEyF2qlR1AE66E+I7mCU?=
 =?us-ascii?Q?xDozcfELKJrjUBYK0uR4+znKjteIWb3gYwifxrsd7Yzjtib6j06rJtJeRHZq?=
 =?us-ascii?Q?sUClWMQWx9q9zkmO61izQeqbsif0mnY=3D?=
X-Exchange-RoutingPolicyChecked: AEuVaznuxq3cCUl9l4J4X1DvZNHel6bsBE0XgSk/bpK9Y3i7fDU6rOWeBGMq3mEZ6jCDTkAbMRuuaUlOw38YNf1zgxjMcRazkO8OggQwi6tpiCeBOClxspaxQsk82eLtGvTsWX/90k+9DoQCqcssdGR4VCQqgr5YJpY1JLSQ+3DFynaiEgpB3ZxgdJca0np92Rt+/v8R1p27a5p9g9fFh80lBvDV29mjKN1VWs1p5MssjzOq+3uOgT6D+sTtIMtaWB/OLYt7NF5MBHA33eez2OpRgtqTGaqRT6EFYz80s87S0r/jxT3hq47XzFU4KZ8hLSzaSvMICaaQS8z/xKWu5w==
X-MS-Exchange-CrossTenant-Network-Message-Id: c4cd53fd-4be2-4548-8ca2-08df545e556d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:44.8038 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tD4es2Xz+A/tj0AyppBY1DZL1WkqFukGcfZiJSdw4OSHkjmiIdC2VbOzmwcOXSoVnImvnbXwGkp+mNuk2NysEPMJ4SEQxtwz5eaBkGYNXZo=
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

Convert the wait_for() calls in __wait_gsc_proxy_completed() and
__wait_gsc_huc_load_completed() to poll_timeout_us().  poll_timeout_us()
only takes a fixed interval, so poll every 1000us. The waits are 8s
and 15s.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/selftests/i915_selftest.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/selftests/i915_selftest.c b/drivers/gpu/drm/i915/selftests/i915_selftest.c
index 3adcfdab75ae..0845fee83bd1 100644
--- a/drivers/gpu/drm/i915/selftests/i915_selftest.c
+++ b/drivers/gpu/drm/i915/selftests/i915_selftest.c
@@ -21,6 +21,7 @@
  * IN THE SOFTWARE.
  */
 
+#include <linux/iopoll.h>
 #include <linux/random.h>
 
 #include "gt/intel_gt.h"
@@ -32,7 +33,6 @@
 #include "i915_drv.h"
 #include "i915_jiffies.h"
 #include "i915_selftest.h"
-#include "i915_wait_util.h"
 #include "igt_flush_test.h"
 
 struct i915_selftest i915_selftest __read_mostly = {
@@ -151,9 +151,11 @@ __wait_gsc_proxy_completed(struct drm_i915_private *i915)
 	 * firmware flows take longer.
 	 */
 	unsigned long timeout_ms = 8000;
+	bool progressing;
 
-	if (need_to_wait && wait_for(!__gsc_proxy_init_progressing(&i915->media_gt->uc.gsc),
-				     timeout_ms))
+	if (need_to_wait &&
+	    poll_timeout_us(progressing = __gsc_proxy_init_progressing(&i915->media_gt->uc.gsc),
+			    !progressing, 1000, timeout_ms * 1000, false))
 		pr_warn(DRIVER_NAME "Timed out waiting for gsc_proxy_completion!\n");
 }
 
@@ -175,9 +177,11 @@ __wait_gsc_huc_load_completed(struct drm_i915_private *i915)
 	 * both components will use their full timeout.
 	 */
 	unsigned long timeout_ms = 15000;
+	bool done;
 
 	if (need_to_wait &&
-	    wait_for(i915_sw_fence_done(&huc->delayed_load.fence), timeout_ms))
+	    poll_timeout_us(done = i915_sw_fence_done(&huc->delayed_load.fence),
+			    done, 1000, timeout_ms * 1000, false))
 		pr_warn(DRIVER_NAME "Timed out waiting for huc load via GSC!\n");
 }
 
-- 
2.56.1

