Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7970C606A33B
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJEEK0v1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA8A810F9EF;
	Tue,  8 Dec 2026 11:59:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9580A10F9EF
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731133; x=1828267133;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=N1Gr8lvtHtDcf9SufJfTIney2d1TE39jwA4gC58FyYU=;
 b=PJEEK0v1H3hNw3ebK9YCP2e6SkMxQvi40GVmHjC2JRqzHrXVncw5ugSL
 G7XyRZHK+WCFveXW/7IVTHR8WD7KqevSlJS44xWAOqj2j+vmvzYH5FHO6
 KalNkjQtTEB78J+OTEdo7i9Idj30ptUzWr8ETgwAwF77HtTR+7Hr3p7zd
 7Xb+pGd0Hli9+i6t0U1SXp2TjxDKCbcV7RGKz5dY0fhQrAucPEynfYsgM
 TQGqUEFEin7nbsvornrfyxhG3ibvqTjJd5cqCXYwneoj9DD9ajnGRWtTL
 tHud2UXZs0FtW+VyFIr4STbh/+cgEneDxBpT4GJ18ZI5faIzP3C9f2ZB3 w==;
X-CSE-ConnectionGUID: MlTxi7vDSy2Fd93BvOjNrQ==
X-CSE-MsgGUID: 3B5QXvg3Q+GCnKQ6wtCreA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5717227"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5717227"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:52 -0800
X-CSE-ConnectionGUID: U+a+x+FrQ96gljQdAXvbmQ==
X-CSE-MsgGUID: cu3pLAWcSXGGc06Pgrii1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15503169"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:52 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:51 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:51 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l2aJO3fMd/aJR17wMggcATQ7hc3ew28u3KWu9PpOf14J5Akl5HbsT4dGqWRc13rrfId9j/zt4mNSTxMK80B215IJmgXFOLHxuGwCtbI4CBecCTDGJ/m4voXJdn3MIU7MAyRCelBRBCE/o36J6NsgdnGJ5qKqCamlhnmXS5xYo196kQwfCcJRNNYOh9sokMQ2s4Tk5ZPndGTSXwZwS0a4fmbPEYzGPvSHWpYucDzsuk8/aaE0WRyw4wfcVQnxOB/lHMyS5Y1P/ZgJpwIOUOdXzMUgpHw0KUutGKrcMWH1p3P4fhYbbmDS+Cq/e9tuunzpSVQSzSmONLBmtrvTmfwjuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N1Gr8lvtHtDcf9SufJfTIney2d1TE39jwA4gC58FyYU=;
 b=Ab/1RSGlx86xvesUmYwr7DFU2b4FZ7rvsquREEBwpov5z9V0SoyqHscENVsJg31qZ6GxHPBVXuX4/W37DwzNe6fBxXDrWEM0/5Lp5LiS9DzE9RzViAJeIpRPTF9uzZsTghV1AaHunwEPuZW89hHjHg74hY/JU/lKKeO/aCiRucRKrfLUbkpmLfKaXvEukMo9v3uo3k/HO5PXf+9sOJBmc9az6KB9JiNYTRyBgWepg3fL+aLbnh9FuYkG91eO+WomVw1A38WzDErFo2hoykRwy5Q6GgcOebzv5qeyQ4FPn6J3R2uoK1R0G2f1Kz7QI3mVLj2K+i7k3+dPxUaGI6wgxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:46 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:42 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 04/25] drm/i915/guc: Convert CTB response
 wait_for()/wait_for_us() to poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:20 +0100
Message-ID: <af25c9b1842180a9c82c42fa9382bb4732449164.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2471d163-4f99-4c00-8509-08df55229af5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: K8xBhFwYVivycz70O/C1b7eOuhW4zIfp+O2Yk64ORG1pL4mAkJW3B08kB9G7VG2s6ChREryidwUkVAJm/+tdls8t08E9lBLFPyATzLudr+pRc3C+xOTtCZ8VL+bJfTd5xOT2DLmx65mV6XWBzIy9J5VRax4LJxmuGiC2LleGoHiOpxEkluOaKBP3ao41FsnwvBSd6Bs/sPr98dXTLxhtuVpAXtUhAZrJC4oVIn502cjVK/CgW2LPPWfbc+vxopN4L3xLVtv05mhtSQ6DV7ebV1Tyo7T2HyGCHsh3ZR16Ih0Kn8zJApJEHbk0uFw0i+Ftv4kwtSC6+0A721V6EIN8v0F2VJasuBz+jMyOvzpWs3dSc1xEOwvxWmqCDylJMC9AF0oNmNKRBmH8jjqsCq+FGfzDkMyxF6S4qZWim/70oLGC7UyzX2byev08LYQHKLMkrYK/+VlYzDbG6rrpQM7bd709k298EGN5QnS0ibtgKsK7hd3Pb9ykSrn1YswZsiltb3pDSnKR9rO+XxSJtgHl48dS8EARJZ+q0JZClROlXo6iUl83PAIsuePoKgjzcXJW+Ju9VwnylZl6BaSjuAtDLynPaG+oeX6prwcWRoc5FvFQ9W5c0FvRjIdUbjAiU9muCFtZv7jCTZ8q3oFr3JWZmvrbqD+9Qj5ujwD82m7TiY0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?x6/ZSHTr/fEoXgShFmwFvmd1e9i6rsanluJzvHka2f4jCxJlcFDDfeqEe8zd?=
 =?us-ascii?Q?GkfRCFY8s4IYNn2UVSyPh0cGKG3N8rEJ0yRqidEKoU1XCyb3kCTwOs5hTtjX?=
 =?us-ascii?Q?uYvIFnOXq+nPQZnQz7YNUGcOBlVwCil/KVwiE1azSgSAbiYyfpYyWsKE9PbU?=
 =?us-ascii?Q?gxzfYkcJBZNklkYoNH+KfdjNziyoKEcIvNf+NOEbY3aWDKFUDUFsioBU4J3+?=
 =?us-ascii?Q?OUwzE9uHFa+aQTZ8hdvBgVwGmYeESR642uqpwjs+wbicx7BZjsQnq/I3Bt0s?=
 =?us-ascii?Q?tg7pTkMiazBYgf3LcrONQ1H1+OPKzuRuJ7Nq0FW4T32IFuTbKbreYkD6KqZZ?=
 =?us-ascii?Q?XkqVKM7i6GqFsO9tkUPExMzSAwezyHzm+eGaESIKObvei9V7BzGfJdZLBsrh?=
 =?us-ascii?Q?PZIq9/vsfckOw8+IUcvxARf0ysZRtl4DOOcxUN83Oyb2X9d5o2Wk5o0IZK7B?=
 =?us-ascii?Q?lRf9pPZrceoVLpQcoWC1J89FmWOhN676wwJZSla4SEWpy/xphmrMaa6e2NOo?=
 =?us-ascii?Q?vkftgGqm/bEcm4hq+pbBWBjA2C/KV9d1cK/clprGwqcaG3r/a6XMKuw6by3B?=
 =?us-ascii?Q?Ovkb1PDN++cHqlktvyRxfF7KAri0y+uoJsuPXzNzS9GBWsFh8jW7ZjPUnvae?=
 =?us-ascii?Q?PKX5+XDZ9hoOjWVbIoecSCns6MMnQku8NR6ZHsOZkiPSyioyW+fBd3fpWPKb?=
 =?us-ascii?Q?N7sB2IcGI/uHq/daLuuSFGlm/bJZ9HaEl9jYX37Zr1Xsa17hZqDC2VJuVGTM?=
 =?us-ascii?Q?bXpigrWXtpyb/DgFwJheUUm0KU5do6WAddcYTv17V/v4E6ySmuz8m2xPYgku?=
 =?us-ascii?Q?useNgsXSwslmPmsi2opOKQNNkAIe/VDr43ommsHdkwhtXHVIa4LHjTbqXJ0h?=
 =?us-ascii?Q?Qf9r0DQAjwo1YpVhDtzYp+tzDdRwc2aJPaDLApeDKviQBJrIce8PVcNf8d4/?=
 =?us-ascii?Q?EpLqC2zJa8dGj+sigYrgV3ixX6sYCC4oXqolvCcpEk4CnE3bs91vhoOBzKGU?=
 =?us-ascii?Q?eTw7NRFFjy8dm+JwokqYbX1UsLMlUG4MNUTCT14OClOuwTBKlNB/Ia6xhY/4?=
 =?us-ascii?Q?C1ILy4lBBBN1pP5oeU1J1Vu6wlDSTS+NxPnA0qCJ1/5qt7jlMS/GZZP2DAj+?=
 =?us-ascii?Q?Dl/1g1bs2F5KQ4+fjGhtFlqOnhT2dOORliaZytEXPWvl/teFO0hprdVtHmCq?=
 =?us-ascii?Q?zd8P11vtc6HL0KaMYdXEKtNy3AkDHiK3N23fhNJI7OAvru7npTpwxunN2KrM?=
 =?us-ascii?Q?0PIt8g1OxE3dv1xyfaA9tqMvCma04Rkg18gbOvlnt7CsedyJPbLMR/TGqnQN?=
 =?us-ascii?Q?7OUdYVHf/iDuQT17Qg84FB4abj8BPNrNJIn/nIu+3vW/ZZQs/9wt9kwOnHPg?=
 =?us-ascii?Q?uOZpefo6QwjxJit4khLO/sNf9Hrwu8QmWS3MmzrXySfUbaat3/wGeG9MyRq3?=
 =?us-ascii?Q?6dmmOIZTUld+z8TdT2h38N2xYWz3FCRf+m+sVBNoSJyF92NNo01wJeDJUQiW?=
 =?us-ascii?Q?RdRIvJcnNUm9DAiWae8zvIK4GIQabhbZT3DDzYZTTI8nh96E31V/hZEjoC75?=
 =?us-ascii?Q?mmU7y9jWLBZ/IjCywNsMy76/NXTyTU9PpqlhabPFL/8XYO5SsuTnaBd/JOer?=
 =?us-ascii?Q?jrRNhDqySeV/hFsByAtVxjQ/RJtTEGAeuD6V1VGRXKMZ2ex0+fGhSPjH4mPV?=
 =?us-ascii?Q?TwWefBY8KAJP7N3IoyIdoKp6HmHRkdEElt4CejKryUoJv4/yB1+ub+nI7O9e?=
 =?us-ascii?Q?BK3ubX2028OjGbgELyCkAoJJfh4CylM=3D?=
X-Exchange-RoutingPolicyChecked: cxLOHKz1Tg4jdu8+1+DfJHdFT1MoEKUD2N9FOeFfxf0FxWvSmtdPA5TixMd0S+c0m/LTXidApGkWhWSAWlpWgjyGsXrzbM3ZorktsZ91e2Mv80JIr063bXQFQlFJ/NDfRYTicOJk5PFAa5znrcJMVE/dbogo8+GyZuHN+eAnwWbE4ZD3Wl1TthZeiVvyHs6gwLtKQJJ19peCTY6OOMkVKeefMUzcVeJs8/VwVBoqBTCN4G6gq46bJqYpw3b3zG/IQBG5wzy6ZwGNJ3a21HqqRTjhlRyL3UlfjDuy06HJyWjVHeShO+6Vp9pesXrd05a+34go7FLlOECBUkNk+6u49w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2471d163-4f99-4c00-8509-08df55229af5
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:42.8165 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xVUWqKWk54ZKk/kKbo71M8pw4jmdxMdiM5iYGePWQsSdJv47/gPd61qjdxhMtR8iShMeLg58bzAp+B8hSlKbYVS213mBeQijfk+WNinHigY=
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
 drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
index 091aa33f624a..8be594085b64 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
@@ -5,13 +5,13 @@
 
 #include <linux/circ_buf.h>
 #include <linux/error-injection.h>
+#include <linux/iopoll.h>
 #include <linux/ktime.h>
 #include <linux/string_helpers.h>
 #include <linux/time64.h>
 #include <linux/timekeeping.h>
 
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_guc_ct.h"
 #include "intel_guc_print.h"
 
@@ -550,12 +550,14 @@ static int wait_for_ct_request_update(struct intel_guc_ct *ct, struct ct_request
 #define GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS 10
 #define GUC_CTB_RESPONSE_TIMEOUT_LONG_MS 1000
 #define done \
-	(!(ct_enabled = intel_guc_ct_enabled(ct)) || \
+	(!ct_enabled || \
 	 FIELD_GET(GUC_HXG_MSG_0_ORIGIN, READ_ONCE(req->status)) == \
 	 GUC_HXG_ORIGIN_GUC)
-	err = wait_for_us(done, GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS);
+	err = poll_timeout_us_atomic(ct_enabled = intel_guc_ct_enabled(ct), done,
+				     1, GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS, false);
 	if (err)
-		err = wait_for(done, GUC_CTB_RESPONSE_TIMEOUT_LONG_MS);
+		err = poll_timeout_us(ct_enabled = intel_guc_ct_enabled(ct), done,
+				      1000, GUC_CTB_RESPONSE_TIMEOUT_LONG_MS * 1000, false);
 #undef done
 	if (!ct_enabled)
 		err = -ENODEV;
-- 
2.56.1

