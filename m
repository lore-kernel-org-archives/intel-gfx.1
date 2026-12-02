Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5EB606A322
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyURpIXq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4DFB112335;
	Wed,  2 Dec 2026 15:42:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52F6F112336
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226163; x=1827762163;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=YlfetU8Z8xBHsPCODKs/i4RuqSPSwg2QavpMBIadi48=;
 b=LyURpIXq8KZxy76cGo50YwKQOcZSUwyD9Ipx0unmyDiHOnckTdFhdejM
 tUublvXL0+qTC8qdVeaqvIhneWmrKNBfslhTUWI6XBargQQ1JEEWx7tv6
 Fa9Qb8bZa94zZJDmF/pAOR3KMIX4PHbTc3EynoCn40LV2pLq60xUNlQiD
 5a3I0kBv5malR/m1QDMgFrXyIfPwMc2QaxsaUalaeIePueLNlyTHppJSC
 ockM3lqLkuOSJ8ZFgpsrmgqJz3lqidklhjGpw1j8crKy+IOdgPLzWkTso
 I9UPWgF7sXI2uC1KZ4B+GRHAwWnBTrWo0w5ueASHSwUTOpXzFksLIKSMj w==;
X-CSE-ConnectionGUID: NE74ljISRu2WJRH3YoeO6Q==
X-CSE-MsgGUID: vIrl/vWwRSmNH6mYA5L1/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198803"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5198803"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:43 -0800
X-CSE-ConnectionGUID: KutQ7u3rTzONlU7yJIpVZw==
X-CSE-MsgGUID: +wrLf2OKQLKZxK5zTunTJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15308341"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:43 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:42 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:42 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.71) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A0k9VphvPn6Jxk27VD1gR/AGXWsWL7hSosl0NCWUIkjE2EqRWHDOKAKuzQcqncL0bRa3FV4ZWiQnPpRz1rolGGKNCJ/40hOOn9XM7W8BShu8FUs/hX7cg2/lHDdaRc1F4Suj9Xap7gn6O/4JZpzTB3vkrX1ZqwBdoh2H4M8yjho759ztgirDBGOX+ag+mG6FSbcyRPAqAvvoQoSDcjiICncCNEwoDaqu/SADgwZGSaB9YHh8eK0d/PqKSGBEYis7vSvOCZ/sYuoxiB0scp7v2Ifsfba/AcXw75QGjvyJcz0I1T8WDAGvMYg4wX4PfFg6oL1aT0zwITCwptyM8M6TWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YlfetU8Z8xBHsPCODKs/i4RuqSPSwg2QavpMBIadi48=;
 b=k5MkixQi4kkiqWscLCFCCetEnGNBHkb648oocX8tgTRf67awO4ho2/bWkmrKpNRET+zpq6fBLLfBXqW/MM9EUVjoWfAnmONiQrSskDcbAaZmxWmXrc2s/ghx8c2AXz6QwgADvPSMVtCD9fsLZsPsOLTUC/Q2NiVnGuBHzt1Sp+TutcV8760/dkK6H01TlC8MAog+37J/uaSvxJlOlu5aXOnkY1Ztt7uocjnLytDZCGRK6FPYU05bXE1Sl3zvPmaivsOUBIMaQGPxk7wyIhjqotnwF626Vd4bHGUzWQeX7hNoU35YvpxrVZkVJFOqDoqdLv4xe0GVgxzMhfgHD0Zinw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by IA3PR11MB546668.namprd11.prod.outlook.com (2603:10b6:208:620::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:35 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:35 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 22/25] drm/i915: Convert wait_for() to poll_timeout_us()
 in i915_request.c selftests
Date: Wed,  2 Dec 2026 16:41:04 +0100
Message-ID: <f8662b640cfeebc792ba3931a50e069410c33be4.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 0c300085-b710-4633-f1af-08df508ae2e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: zvTrAY4iREGYwAw4vwfysw3rJFNlmbom7xgA1qxpDFD11PaL5ON0vsFaWWuqyDXLi7aIt8sYIfsg1PV3u6LaJCeb08+flxCzvC8f+QVfT9k8O30KPxhFuiGHDijhOFvOmbI93M1heGof36MjbMaqqrCMR/vtLiDeS0xyc3MwrrAiXYUsDzx2yuFYvFjTZX5/X8ltXnhpEcvRVz5LNq3Y6W6EadSzv8gXWE6zbe7L8YOaAho0qTw0LUjD/QiODJK4/O/A7aKO2OpKwIsJqL0UDh/aALJOMUeIT2/huh+1UMiToh8knk0Yq3bqpcZjaEOsA+rFRvqbFX+kwXV2eiCTfG3LrQPf4pBtfijl6O+CzfkaU651J/6VtOePssPNasHdJNeRRY3cDkCyniYfLViZXMC/rfyIV0CAmwf+hH8UuWJFYuvh9GgpMSFMa3UMJksWuFitQIEfTx46FQseslASp/NoMCfpv75cG+ea+QVY5lskSu0JHSU9NetsA92N1Gf2U7NsPO5GHmG6XTNQWAsglwwSJiVrV88WPY9G5hjbRhRAUPz3FD56XWzF7mECMa7rItRuzaW4ZZ1DSRhPxqNwu/tB4wMv6wm17MktDRXYlcMsQfyYml6MNjqQWCKqdMKs+pbEzK6r9MYCCsJZYolGqokM42JP0YVMaNOdq0A++F8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?q32PtsJ6RgfXSDqy0ryxkUhjAl2hNVEONFJiESFTRxmv9080HWw0NWloOOXa?=
 =?us-ascii?Q?AxmO22G18umIHzzaZgW3ME2FffPtdkFG60vM6bPH6xcJJDlzUR7mOKDCoFC6?=
 =?us-ascii?Q?KbduUh+DJIHswG4ZP/CpzPHRcxmXP6yXqCUY5BmzqyU7Ar5z5CFI99UQAOlD?=
 =?us-ascii?Q?axRHEry9ESU82l76mzDm6+a+d/k4+1iCxdg5hFLWFBeRqFpvOFZKlmXZGIZO?=
 =?us-ascii?Q?iqYZnxsqp+Y0bHSAM98ogHHC+/3TpXWdtx11pH/oj2vP0KoQTMWKXY+/0SuS?=
 =?us-ascii?Q?XrvC7wdiOYejK0hZYGpR9VU6mE8EgZsqo/60XZNwUd2EXnQloo/HcHQwPrma?=
 =?us-ascii?Q?0UkdAGiovin54KuonxI+r3AZJkLT3JLCRf3u57qhxYBwR9BNqgGns1t4P7/w?=
 =?us-ascii?Q?8J8rhRfaYLn+jtr0uqq6mlL3bUkFdDOz6gzeNHBtrtovJvpbR5KSH189Nbu4?=
 =?us-ascii?Q?F0HyBoFwuBNETl51d93zvsMZgWOT0UKEX08NDolAIf1K8ijXVEDUVBYFMIUN?=
 =?us-ascii?Q?ak+FLnk2Je+9MhbPAIzg32tYRWdAjVdLAmLIUVKEWNukSwFpEcp+nxee+x/h?=
 =?us-ascii?Q?j4kg/15gctpIS53kzBNJgEXDRRQDLL4FZDwKrV5VwI2wSJZYGGjvNA/CESq3?=
 =?us-ascii?Q?EjSm+a+zsjz8/cpuN6/NVuwiXHvIMbw+dmBst8A+jVhtsq6JXuSUWN4bnTDK?=
 =?us-ascii?Q?nsdN2rujuRgAvqpRXLLHRoGiLQCCp317Ci8ys9/TpZeHxHYQfv3ZwzAL8lqg?=
 =?us-ascii?Q?dknxrLoOCk/+kBUP9kA+UQano+P+GWXI2rYPf19OEmnPqN4UWhZDvhrW5Jtq?=
 =?us-ascii?Q?2hHmSxuLgfjwb4QWB2hCx/mQUnsht/Hktqw6Dgn4w6udyhsHzFpq0/5HMXCn?=
 =?us-ascii?Q?3hkAZapMlekUPfWugLuFG3e1Dp9dBQCDugDB5oKTzooZMAcUoifaMinnWob8?=
 =?us-ascii?Q?nrCFj4ZDtl6Tfer75UOI0WXcP7txq7LK8xox7HBgutehlMIUsUjDm6IvxVQ+?=
 =?us-ascii?Q?gVlEFRf+AkIdy5LOonzYcT9/rdc7yCslul133MkVFFYmGEi23g5oP0jxxbRJ?=
 =?us-ascii?Q?hONpJ/zmlmuVxj7/FA3/xsS1Hm9kqQQxr+RIe0l6t2zsyanVJm7J3lezrDeo?=
 =?us-ascii?Q?Pw/JmNJ0ome0Z42eKV4adZU3iHyBIH79TQa9HyrGGbQtdUN44iK3YlnHZP8G?=
 =?us-ascii?Q?R1YInTDPVLfW5e2i5pWsN5IM/2Ys/ddcUefhkt8KqkCUnakFPMYWk81fmajG?=
 =?us-ascii?Q?cuojyf74fL5GlRBpNBv6+JL8YhU9f0C0em5HPZYnOSq+udHocAI6dT7cGnJ1?=
 =?us-ascii?Q?nxaYtA0qLbBuGfND+jD1jA3LgoxNMcDbP1VPeVv5eHwLXUi8Zm8CuzH/FMpa?=
 =?us-ascii?Q?+jlSXJU0odHMpYzBeIk4E+dxHVlyTvDYCBjid7TpirrK2zEfNMl5PuzFyw9c?=
 =?us-ascii?Q?X+no9hIihIy5WviTela43XdPrky9KOWVknQpgxuiWRWhSwfn24lCvlnx76Vj?=
 =?us-ascii?Q?i08QMbvhLkIFE+KeQr4TxTDMTWwLPKoIMiBMyfjetC+MDyw0W3/7MaZ7FXh/?=
 =?us-ascii?Q?prswyu0t9cSL6ZFGxwrvBcP5WBfrUaeSGiQuJ00s1id0cvi/0Q+CmcBYSJ+i?=
 =?us-ascii?Q?AzWZvm8X+6UlWK0xt3m6FKZDsWgj+OW9WRsuirTBAoQbgHZMAXESozq+C15a?=
 =?us-ascii?Q?I2d5p4PUAZ1pEoL91mMx3YgsnvQBLV6mja+MQ0oK86B431wk9BwmE7OeLYTT?=
 =?us-ascii?Q?pRzAEHzHPaV15SoPeGBXAj7fbj/Lcfw=3D?=
X-Exchange-RoutingPolicyChecked: O+o9lrNOsz63qxcx3gxTqWHTr2AICi/GoJvhzkHjYe/Jqll4Mh5ZF5ko3CEmKfzMvAbA2xMysV75vt3oRNVSLWoO4geWuJFZenf3tptRXS2BGNVkZtTtoMBAiRZZ7vUnKiKJdMx/k01NCg87aBiYY9+JWKRQR1ogRdm5qobmaMy1xE7KSJS1QNR/3PD8WqXj26VsGcNf2y2oPHm1qPUzN7Xe3qxPFZeKadIdlE0eHHRGYtFzwTatdZ1DghqvLvmrLoxyCqliBPfZueEhOrwP9Qi68Ud4ElaRLuRRsCzSX5X9wisU5X93Z1YyCpZWT14T7XxefQr/roTpVT+c8CjmRQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c300085-b710-4633-f1af-08df508ae2e1
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:35.3328 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /ZeEl02GzTaSQYAWOnQOUighvsMS+No8oFm/FyZVucBXRXyOsf6OFbfceMFKWG3mgJtN7z4gDEmFF+VchvRnSPKuc0CzrVoFHOYAwLYVwdk=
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

Convert the 7 wait_for() calls in measure_semaphore_response(),
measure_busy_dispatch(), measure_preemption() and measure_completion()
to poll_timeout_us(). poll_timeout_us() only takes a fixed interval,
so poll every 1% of the timeout (500us for 50 ms, 1000us for 500 ms)

The selftest is included by i915_request.c, so add the iopoll.h include
there.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/i915_request.c           |  1 +
 drivers/gpu/drm/i915/selftests/i915_request.c | 15 +++++++--------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/i915_request.c b/drivers/gpu/drm/i915/i915_request.c
index f66f8efc7062..a8ac2070e135 100644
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
index e1a7c454a0a9..f300648ec296 100644
--- a/drivers/gpu/drm/i915/selftests/i915_request.c
+++ b/drivers/gpu/drm/i915/selftests/i915_request.c
@@ -41,7 +41,6 @@
 
 #include "i915_random.h"
 #include "i915_selftest.h"
-#include "i915_wait_util.h"
 #include "igt_flush_test.h"
 #include "igt_live_test.h"
 #include "igt_spinner.h"
@@ -2055,7 +2054,7 @@ static int measure_semaphore_response(struct intel_context *ce)
 	intel_ring_advance(rq, cs);
 	i915_request_add(rq);
 
-	if (wait_for(READ_ONCE(*sema) == 0, 50)) {
+	if (poll_timeout_us(, READ_ONCE(*sema) == 0, 500, 50 * 1000, false)) {
 		err = -EIO;
 		goto err;
 	}
@@ -2066,7 +2065,7 @@ static int measure_semaphore_response(struct intel_context *ce)
 		semaphore_set(sema, i);
 		preempt_enable();
 
-		if (wait_for(READ_ONCE(*sema) == 0, 50)) {
+		if (poll_timeout_us(, READ_ONCE(*sema) == 0, 500, 50 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2200,7 +2199,7 @@ static int measure_busy_dispatch(struct intel_context *ce)
 
 		intel_ring_advance(rq, cs);
 
-		if (i > 1 && wait_for(READ_ONCE(sema[i - 1]), 500)) {
+		if (i > 1 && poll_timeout_us(, READ_ONCE(sema[i - 1]), 1000, 500 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2214,7 +2213,7 @@ static int measure_busy_dispatch(struct intel_context *ce)
 		preempt_enable();
 	}
 
-	wait_for(READ_ONCE(sema[i - 1]), 500);
+	poll_timeout_us(, READ_ONCE(sema[i - 1]), 1000, 500 * 1000, false);
 	semaphore_set(sema, i - 1);
 
 	for (i = 1; i <= TF_COUNT; i++) {
@@ -2497,7 +2496,7 @@ static int measure_preemption(struct intel_context *ce)
 		intel_ring_advance(rq, cs);
 		i915_request_add(rq);
 
-		if (wait_for(READ_ONCE(sema[2 * i]) == -1, 500)) {
+		if (poll_timeout_us(, READ_ONCE(sema[2 * i]) == -1, 1000, 500 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2525,7 +2524,7 @@ static int measure_preemption(struct intel_context *ce)
 		i915_request_add(rq);
 	}
 
-	if (wait_for(READ_ONCE(sema[2 * i - 2]) != -1, 500)) {
+	if (poll_timeout_us(, READ_ONCE(sema[2 * i - 2]) != -1, 1000, 500 * 1000, false)) {
 		err = -EIO;
 		goto err;
 	}
@@ -2612,7 +2611,7 @@ static int measure_completion(struct intel_context *ce)
 		i915_request_add(rq);
 
 		intel_engine_flush_submission(ce->engine);
-		if (wait_for(READ_ONCE(sema[i]) == -1, 50)) {
+		if (poll_timeout_us(, READ_ONCE(sema[i]) == -1, 500, 50 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
-- 
2.56.1

