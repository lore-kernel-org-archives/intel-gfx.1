Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4396E606A324
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OljmnOlq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4C0310E424;
	Mon,  7 Dec 2026 12:33:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B6FA10E424
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646794; x=1828182794;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UI/jwYDHvXW+SIm2I57R/f7YNALMi5HaRXaF43hZj/8=;
 b=OljmnOlq5iKS7Ui1x7r/pUy0AVRKCj6kUSyjll4YpawvWlfkvfy1QP6D
 2g5JR0s1NF8xMnJ4YHqBUudrHTT2tptVNs9GUNuHNJmffdewO6Xb+buJZ
 AJR1kJ9OTotUVGWY3NwlTBtqIHbUQtCp1Sd9Ju9yp5h194yXJGpMz/N9e
 qhcADxFsTRE1L2ZG8Z4ZOBT8HjIqWUmbcumEmFrp49AYU0KRkSMZaGapW
 4eYUDx8DlQHX1pi7ra3g3zDCwxZZsEixY5L9PCPk0G35cgbEDsCpNX20Z
 2as/gZlwLvkgS3bKHMRhDkPw0mRiB4RLBmwgi5oiNGMQ6BZ8RfM1oduxM A==;
X-CSE-ConnectionGUID: n7txhKQKQlCW6nYWBw7+Yg==
X-CSE-MsgGUID: +w0MrrlVTaOUbJYK47UPaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630258"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630258"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:13 -0800
X-CSE-ConnectionGUID: RoQFky7RQW+mDjYdl/+Fhg==
X-CSE-MsgGUID: F73s4EQYSiyXYQ5PydPFqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14936986"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:14 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:13 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:13 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TTMWVrJl1zBGv3sNElJvwunK5u5s0OkWxfGaewcg1mQVfiRFQUSkgmfjwq8DjsVGzU6QajK5IfyY2AtBv+keRqbcfapkg/EixaU1F5ZtZ0LLp7aQyMFG9SxxvpxPVQKv0qmUlulxDf3leUL99ePNyOpZi/MOp7NCbxOHGDgw/Q1k4RoH3/ogkchheZIImh8868JhE2aZNS2O4r9HKzZLxnr9jl0rIQoYmaxk99k1j4LIi3l6jZpebQS2HaKQ95CNKCXQ0/n53zW2NA2YsT8I8lHtThc6I7Ji7YpIZCv+CqNR12I5hpgdyCfk5qEA31XYPab9Xc3fcsn+4bGncJteGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UI/jwYDHvXW+SIm2I57R/f7YNALMi5HaRXaF43hZj/8=;
 b=Pi4f9D1DYc6KQG3vXcpQyBKfW01CuXJfjxP12oScAFrYRjkq4M0wS338/cHyarYcIriNzdpC934bu5NttLjca2ID9bD2ueS3/QLH9ZgbCuIVygY91oRfqbTm9HjdTt9QUQQbFInP3pnbuavV0gHhjCD1gcpXb4s+NArU3kmezfyN2bzCz20z4tp//TCOK0tuKrEl/+81UmSdARFaJRhP8NTIpd6Xe3kIegzVVzkj70urNsY6DRyTcP6TPA+fmLeAHhrUq/TrQ1XcCLocFi/hGccbXFonrSSNq/lHAJiVy2FXl4sxm4Efi4UeElzJOviXe4CXPIgJgc7g0xuaR9zFrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:10 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:10 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 06/25] drm/i915/guc: Convert request alloc waits to
 poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:34 +0100
Message-ID: <6b6c47426d091d8a11b5bd476e94ca034759a5bf.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: d55e767f-2976-4bf5-dabd-08df545e40ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 5/sTm28Y3rBtU+AEE7/Cnr6tKTaX2lA7El3z+mb2V3tnrW8jbQAuuHsyGnTqo8Yo8fR1wo8aKiRvRRbVERz1sGjteelIO/Wk9EHbvLN6j9Fj3YyShe2VyFZ7B04sPSnJnUj8X7vQgkE1iXgdudHe95f0Z94HHSkIsvjtI/i/JGjGACExFeFa8z3uao1EIlMX71ZrMJQHfEOBI+Bavmps8G//iZK71ZtMHeYAr0X9wj+rVSnRLRrf/rnu+bryYe8oNLXO7dpp9ayNEpobQjFX56zecixMhrcI+PWu+zVVkMOrjQ1p6/V97SPo3GvjU97SCrD6cL9XM8/tbTfg3R0BOp1DOKOp4AIFQ6gDwwSCbsjfErQCf2R81z6eIWEkkbgS/40F9qyf6gOjGrCvm8Q+KzHj/kq6tucEQENh9KCZYNd6yvgu6Wf6zQNobrIYpRyPg1DsJ0c7mIw1vMvg+e6QZKFaRPuinfvn7U7Ih3xpCaUJ7n2SQyati2dUa70v92aJAWhbTLSJuYsbp67vphVYoi1azyf5/me5ePqsfdiyUEwytjLWhukyUX+Rm7o0KZYQhj2RZBtsv3dJSDejy5TsaVSomCkpIetZlqpvyIDL7CAcaAgAxpJFb+hzVzklW/v8lkgV+C7QJal0cucNs6Y8rh/6rIYTfdTIhsrFZ/pcmGk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fcRj6nskGd9NaA1ByYX6zf4gmHbcrisc26fYros3MrAoVDMqTPi6bTZCJQ+L?=
 =?us-ascii?Q?tQ6QDn8wn9PQw/8KuZnHTK0FdNPzWvJvf5zCOdM8Jd0RsTHH2maFjaaprive?=
 =?us-ascii?Q?ELBIAVFS5ZKWKKmpWDywbzGGOnT/ogKBZENZGHmDzSRdZ0i1oWUg2w58pJzT?=
 =?us-ascii?Q?iOEyKGoH2S3oxToyKKZr+TMYUyCqQVKm/FiKACo8gTJyKGuFAmkc3qwP468L?=
 =?us-ascii?Q?k5YJWjkFqDpTaAJv/o/1W4xxil+ySc/DujiowWporACqo05RemYnTV/ilzAk?=
 =?us-ascii?Q?pNH9MLs0iYJMVLPARM02xA5g+5IIVxeysSbmE1hmxln+wO6PWPqYedxK1NuF?=
 =?us-ascii?Q?wDOG3nknd327HLPzaSNwP+6wSEkc1RzvQwtKgtKjytHVpLixG0LbmxScKy2E?=
 =?us-ascii?Q?Isp5ljbpRwe1vn1YZWRmSpz7qrpYjpB4YQW+QDX+RQ5WP+iytQZRRhjoKMho?=
 =?us-ascii?Q?Xek47q6myrFQ21/A7e9BTzA4Y6Jda38MT/21+eK8VAjouuuNPXUVtJkooYSd?=
 =?us-ascii?Q?FIO2oRl38bwxR0uCEjUnFEv8oElUZWvb9sXInul0ibYIvI8x9f7CoxzgGIZh?=
 =?us-ascii?Q?D3ffsYq2Jr352LznZWxR0UBKHOkbPj4xNNRZoZhjmn6cEuZch6RPxSv1To+L?=
 =?us-ascii?Q?wW4ytSJqLSdRUn+1Lgn0vuwKezcvGBL1FoLk6jNDzWZ93ADYdwgyomBv3XpO?=
 =?us-ascii?Q?VdDu2QF7J6nY4TtaXcTC+J10B1M0ouMX0ma4yIB/YLBB1pPXcL3/0gqdPUMW?=
 =?us-ascii?Q?2nYNQsKBHr1//j28mEEOsnVcGnzSExIMqEICbJtqhXqiMivkBHHI4IvoZryg?=
 =?us-ascii?Q?dMudujZl+tWiIm9Y0O2CPXUcB1Q1jRtiYkip8HEMM2zywXFWQ622h9MuLKWm?=
 =?us-ascii?Q?o0TehHMxDxpB5TjuChElsU3T4JS+cW+fxjitUrBOEB+2ZDEFNBmMCRS8Du9c?=
 =?us-ascii?Q?w3tCwAJ4mJYS/7itH5ks/s8R3mAhAgjKGumI9CYE8uSbPn6wiaAKUKLSk45S?=
 =?us-ascii?Q?2rk5mZwnIKN88eEXSqhqRvOuYiuTI7+iLv4n+Z+xlVf8OpTN9BuMIns8+kp2?=
 =?us-ascii?Q?e+rOsLdq8Ve0KEyAhDl+Vini8dpb3gCyvGvB5cVvdB8HQZ4AGd+3skOPNawZ?=
 =?us-ascii?Q?69suMl7xJ9M6es/utMWUe3CqOW59tyGLjHBCOeW3G0h3Pk0Bvycf8nTF9xYy?=
 =?us-ascii?Q?uR/jkNK35vuYSMnG4pkx2uEk9TxQhMJ4RcouJv+k3CdFaLnDPYemblgx2qUp?=
 =?us-ascii?Q?FyN5V83WxhYMhTPDk1Jm20apE7Qzk3c+mlkeuGMq6kmUokR5sIH+UXTHRJcJ?=
 =?us-ascii?Q?tys1AHrE96qqGvOBfGObQIrKS5CuzIPe+5pVGdTEPP5LJN0VdLqpZ59UtP5f?=
 =?us-ascii?Q?IR3Wz5/TnHWc818ChuIhm90tbBnxn8A9X6YVfehIH51rFTszXvEWHmaEA4Gb?=
 =?us-ascii?Q?cnq+03HmLkxEV5wpJB3UybiNST0kWQObaIgBd6HQYLN63RJ82rNHzihMIdiV?=
 =?us-ascii?Q?yypqFO3FIqnz0O+ebELTza55BoP0gKYxZjqNVWNs1qwcwMKpqhgw7lf2twb2?=
 =?us-ascii?Q?ofgscRbkH0cGmvTAVJYYk1wf2RM4p9HrK6TAHwaH+10s8ahBfsA4cgnnldwM?=
 =?us-ascii?Q?RFikHbvEmP4GhKWkFX4Wi4okzqKHs2lQ2HFOlJnhvNi+QsnJgF/K2s+SOMxC?=
 =?us-ascii?Q?sckzGZCLbSXhw8MitKnMnYRPQKZQxXmJJlwKaPANxtL42X+B6MbCTSCrSQHF?=
 =?us-ascii?Q?G1BxKxJ5fdtaS/jKY5kDNcYFRibLuN4=3D?=
X-Exchange-RoutingPolicyChecked: E6wvxT0VW2iAiVIaxuz+47+Bk3YxWhVXQQDen1ZWDoeem7gPmnhKW+5x1rDssLigfoVj+bDqPaC6chlq3/zjwwzKG2pVfHcZdwe+5PuDS1Ubk8GokZ0BX8//j94bmS9dT31Z4KZkYw6ZSTym8JvOxxOoMz9LQsUHBoZDfXP7ER+fqs1ch7sBLnfr5Qi6kgvqMbvzsN02FoCnSD5BXP592IbiZeKQ2JwL9DlADoC4t5pveroblH+QAhMnJct0oorokv4wvigSSJMxQuJKuBfw6kdVHj5kc8/mVfm2FB4BoeVXz7C4rv16ZxKKOv2ITTHwdgfAEEJ/kZB26IqQcmSQoA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d55e767f-2976-4bf5-dabd-08df545e40ee
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:10.4316 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vclOsFoUZ6+4E5bTJIuEk0y4ToFRrySYFpVSE1Zp6/AYl4EK/ewMA9PwUsXjVa7EoLiNcf0sPxWYiZLAtaErpsRiW6jZtLfJZesp45JxGVU=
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

Convert the wait_for() calls in guc_request_alloc() and the
intel_guc_fast_request() selftest to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The waits are 1500 ms and 1000 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 6 ++++--
 drivers/gpu/drm/i915/gt/uc/selftest_guc.c         | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 788e59cdfac9..6105c590a6a8 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/circ_buf.h>
+#include <linux/iopoll.h>
 
 #include "gem/i915_gem_context.h"
 #include "gem/i915_gem_lmem.h"
@@ -29,7 +30,6 @@
 #include "i915_irq.h"
 #include "i915_reg.h"
 #include "i915_trace.h"
-#include "i915_wait_util.h"
 #include "intel_guc_ads.h"
 #include "intel_guc_capture.h"
 #include "intel_guc_print.h"
@@ -3879,6 +3879,7 @@ static int guc_request_alloc(struct i915_request *rq)
 	struct intel_context *ce = request_to_scheduling_context(rq);
 	struct intel_guc *guc = ce_to_guc(ce);
 	unsigned long flags;
+	bool close_done;
 	int ret;
 
 	GEM_BUG_ON(!intel_context_is_pinned(rq->context));
@@ -3925,7 +3926,8 @@ static int guc_request_alloc(struct i915_request *rq)
 	if (cancel_delayed_work_sync(&ce->guc_state.sched_disable_delay_work))
 		intel_context_sched_disable_unpin(ce);
 	else if (intel_context_is_closed(ce))
-		if (wait_for(context_close_done(ce), 1500))
+		if (poll_timeout_us(close_done = context_close_done(ce), close_done,
+				    1000, 1500 * 1000, false))
 			guc_warn(guc, "timed out waiting on context sched close before realloc\n");
 	/*
 	 * Call pin_guc_id here rather than in the pinning step as with
diff --git a/drivers/gpu/drm/i915/gt/uc/selftest_guc.c b/drivers/gpu/drm/i915/gt/uc/selftest_guc.c
index 63a75272924f..96c1d06a09de 100644
--- a/drivers/gpu/drm/i915/gt/uc/selftest_guc.c
+++ b/drivers/gpu/drm/i915/gt/uc/selftest_guc.c
@@ -316,6 +316,7 @@ static int intel_guc_fast_request(void *arg)
 	intel_wakeref_t wakeref;
 	struct intel_engine_cs *engine = intel_selftest_find_any_engine(gt);
 	bool spinning = false;
+	u32 response;
 	int ret = 0;
 
 	if (!engine)
@@ -359,8 +360,9 @@ static int intel_guc_fast_request(void *arg)
 		goto err_rq;
 	}
 
-	ret = wait_for(gt->uc.guc.fast_response_selftest != 1 || i915_request_completed(rq),
-		       FAST_RESPONSE_TIMEOUT_MS);
+	ret = poll_timeout_us(response = READ_ONCE(gt->uc.guc.fast_response_selftest),
+			      response != 1 || i915_request_completed(rq),
+			      1000, FAST_RESPONSE_TIMEOUT_MS * 1000, false);
 	if (ret) {
 		gt_err(gt, "Request wait failed: %pe\n", ERR_PTR(ret));
 		goto err_rq;
-- 
2.56.1

