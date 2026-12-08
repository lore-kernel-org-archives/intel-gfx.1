Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A70606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ITyNkLw/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 613CC10F9FF;
	Tue,  8 Dec 2026 11:59:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F77710F9F1
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731135; x=1828267135;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UI/jwYDHvXW+SIm2I57R/f7YNALMi5HaRXaF43hZj/8=;
 b=ITyNkLw/t1a0sU+F6R1zPJMHk4H5wrPN2cA8SUQwQzE+7h/4etHSoPEN
 exj0WKQMyfZftyCuOkA98EMboUkSxl97uNY/8Ohp6vrYzb/Fnu04AU8iv
 BsQMexwakUT6saBT6N8ZmBWVVZlnVX+k+rg4eSkSRyYnF+5x+NdQgdyD0
 cKrCD3aUfbheqXWy1uPBwqe9+8n/5t3P3J9MbjHNWK4Q9gLU2dzEK2A1O
 DtYUDAd5et+WZ4hLJRpNJzeBDRKX9yaUtnRx7bObCd5lzlMUBiJPl0v3I
 qaju6qZ8tlfqbofcQ+6uXMxSeO/y8K+2Gs139FOLf2PGYucsKYv2wCGOy Q==;
X-CSE-ConnectionGUID: sa+t0sIaT3Wvrjwl7cWlBg==
X-CSE-MsgGUID: wCKRMwjNQbSuV+H3ybCFpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5780369"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5780369"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:54 -0800
X-CSE-ConnectionGUID: rhuictAdSdGL5KfrIvr9Nw==
X-CSE-MsgGUID: /mAdEV/hR9ObixGvNn0Zmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14745743"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:54 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:53 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:53 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NCNY8OXNRlwYKl6T4Z2zpc3aj1IlITbyUulrRh5R9RR13b+2riST8Xigd/HMa1hnSBKzpYgSNGXMUapIQqHVgiF2Pr3CeKmRjWe5wcXspCEPSRp36eyPn3cF4v848411iyx4brQgtZclsgs3r1L8IF+KCvmp9q9Kb6dMZtGiGug/ze7m8sLKlst9WAt5/1YTjftPnsr+JhjeYsppIC8LcWwIzVes7UduU1iLThssTSP78fYHHciuu8PLr/MME2xg0oV9sitQFp7dT08yY9GJoRYEPbDCIg9vsvQiLiWzpEr+UKQuMCrVTGyV3lsmlLvM6gZIS4JIu/1NoE3SeCEAxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UI/jwYDHvXW+SIm2I57R/f7YNALMi5HaRXaF43hZj/8=;
 b=pI9+hn/EnX0NZXQnpbuNFh7hgSCrWmwLkqh2xxx1Odb1/8WC7cq6dco6V70ABzy/+oZ+PM6XE6v9LUI0se0IXkyOt4a/LfHG13YqB0wmKK7IbZsKEVXuWcfWRWMhefARpaZkVVzDF7IdnlXvPtZ/eQJHAVn0Qya6N6qRVoABu1LqtvUiaXY2sTNH3hn2sfn+NTH0uHTwv/ddCvYjfsBFcNvwrVTKAAid0kz94cHVCb7mLdO9F3oC180A0XjKzM99V/LjeRssXnS8JL7WfrnBFUuVVOlI3Yf7xps6c820UW15izZtFe5K0wHysxQiPwMWFhQIhlLOMIrBf8sw38reDw==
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
Subject: [RFC PATCH v3 06/25] drm/i915/guc: Convert request alloc waits to
 poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:22 +0100
Message-ID: <5c0714a600619d78b676432febebc3a91e7194b6.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 866086b1-1005-4449-598e-08df55229dc7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223327099003|261009220027099003|261009221227099003|261009221727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: aCxYd9PL6/pI2FTTX8lV+9pveCignVFweM4ZyIaRwiiJiav6Q5JMf9yt/rX6mn/ktvgcWYbgxjaXBvQL/Ez2ZbfxdkAKPo4qefuOPd9hN6f+VWl4aJ+R5UijpN2mbG9OoU/FwmxjOZblPiUoODCGD1OXHLz3clJZWxjunrO3yHGhWDX/kHdGyhLYyctkh5bSe8RWNdU/8MptSprDUFi29DoWI/gXFlOxW81PzqplvmQHn1rGO86jDuGp1ncBG2v/SEkz3ptY4S4mrcZnuESQTRTtkYMxbEhK46oVXXyc3+vHLLG1XtlHgtg/KtGELXfztlpQUalJ37ewWBC5w9P3pctWaEBVq5GAYb8CaaN9+JpqdTopMbxPPKB7T9K3eenBeWN0HSwAYno9LR1vwUobFfwcku0RIPUizKja9eP2j8ddKF+T6S4BBjvfuhiKg5Xni7h15wlhx5icRBqXOWgFQEq+iKq0hFisECGtaMSXSEMdAFdhLD/HdkSIR0D+6Ncg5Ey80pZDRpPjmcv0ols5IdVhc4QmhQaHQexrY7wkxyKMs9xitHB2rAuSu4/AyOonYctnDuHZPmQXmqLH9hhNLBkWqWzAq3FSg7kyrIvAqCzo1WV+XBWcIIV1evJ8km5Cjuqg2w30Sv3n3BQAtNJnfZfMFm1UG4kq/WkxFkc7HWs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RzQtotlZoWweru3/CvZUopQEa+DpsVdBY1IGf3tetsO+CgKOcB0E2NaQ3FN0?=
 =?us-ascii?Q?f9ZOjvuJ8MLydOPZP4RsmbDGCjqouogZtOgkgXnuQaanmTXf9PxsQP/fEaNd?=
 =?us-ascii?Q?/QhtpWPWLVmd/xh8xc91l+qP7Mi6auLltb+HCIUDRXgFvVJEQHcWyjKmuQut?=
 =?us-ascii?Q?8HG7fL+4hUjFswkiySCsKVcZ5W+TJGj75BgmuotD3/Cm84JwRK8OLxehoOMs?=
 =?us-ascii?Q?mlKgMXUepGUpr2gb/2nWcQaDk9gdQI+lwjZyE7Pxpd5iQrr6L0PGDCC+UiAM?=
 =?us-ascii?Q?8RGQfUyPJZYbKh2ePEm7JcNZ5lMoCoCna8nSmSsI01h9rYUOuvKGa++I6dOC?=
 =?us-ascii?Q?8b5/kc1YxnSaFm2XSRKxo1P/pjRyUULSr0KzixhrfnAwRPt8/dcclkBRIIBG?=
 =?us-ascii?Q?cSVb67W0tCK2tfr9ZrH83ML1CBgydOkqALCtAiFzUtTigLUAsNwrnQ4EIgqP?=
 =?us-ascii?Q?/apLIWGpTsc5gPPNc9FdG7ZDb/ysCKTaBRedQCWbazJoOPCxlZ+dgK8iMHGS?=
 =?us-ascii?Q?UAaBEN6nwSZVrs/XaUf/ZSyJk6m7VjuMojnt1clZ/C3CqO9DruO6aIQwhvt6?=
 =?us-ascii?Q?fLVV915u4HAe2UtX4Gm5pSH/XSC0D7PMV1IDZRJ7WQ1ZLT2uBq+C6o7J8u/l?=
 =?us-ascii?Q?/oDr8pWYV08JW8s5jTspmtp9n9iztxgj9AjhQsfxY6+Klp9nY2ziY+5aF16H?=
 =?us-ascii?Q?8dAUlcSmGFBEvWOGdizx9F6LO1mBlDPcRvTfIERNyFLVwpkIFxmgux5CSxNZ?=
 =?us-ascii?Q?+WLkhRKK7yi2PgL3s992us7pYcSD0T8SDI1iPSCf+biqNODTjLX5goBHT0Nz?=
 =?us-ascii?Q?XdfuhOZWxu6OcYHME/NDIOIDFRg4couIMfp2pDqT0i71nlHXawcstfsFF2EE?=
 =?us-ascii?Q?uYrH7JIGHiL+hc9FYn08l1/5azG3UJhtQlHOjVlHHXsQ1yxzLUMfRlnjEHAp?=
 =?us-ascii?Q?dF28s1wz4xf2/qJPfS2EEvYkpQKUnzmINFnuJMEmsnk7R4lZGnEDMSsN3dgE?=
 =?us-ascii?Q?dWw9hfmcjArJ7owH5O6myQPnhAcEb+kgT6yMkXlfCXZpEjTnJpF/1ZT15pVc?=
 =?us-ascii?Q?oEUKEYTJq8RnUeU17t4gJGdtBPjHZ6gJLyIZ1QC/jiydmaNuQSa+Vfoq9cg/?=
 =?us-ascii?Q?FYlN8pKG763KtogimjO3MzHZgdyCkSy7aEZFyt4M5DHmOOpoH6HCMpYVUZ26?=
 =?us-ascii?Q?0AFrXw3p4MzXiIZ8sYP3hQ/Hj2XZzKk/esytfHGPhrpY6jc7mNQgDrPtg6TD?=
 =?us-ascii?Q?OsLeaXlsbzJFAhYfnE87/TLtTxP0HdbIxuXHI1G03Aq2svCK+kkzXKjBz88/?=
 =?us-ascii?Q?Lx+jGPmwRWayMPKrppEC8liDN8d0LgQNadKVNgwM8mfxiZEiPGkMvwQmKNe2?=
 =?us-ascii?Q?L2Q5/IZiho2YcTWH3gLL5hObznyk66zaYsPXanFOqn9BcKhxDEfnuK2W+xO9?=
 =?us-ascii?Q?C3szZAV9/GvHznCW9Hrt/GrQT0ZpjnQga8LmNFmXWbP7DgKHE1UAfPwQ0pTp?=
 =?us-ascii?Q?nV2S6/FoW2EoehB/GfNiG/Ct0tjOzcvJ+imOtaQczcszKjGZ1TLbrXTW0ZZm?=
 =?us-ascii?Q?T1z2VQgDjI65oMato3QgdNgwI1JSy8FWpzQZbu0sL9DxzS9UZU3Jg8wyRyrz?=
 =?us-ascii?Q?weWUO0nQLb6HQqc5RtdQIuK4e5f+fpcs6QreCc6supfv7xK31LrRcVizV4LZ?=
 =?us-ascii?Q?TB7t2y7vZ3c0GeWo2+lEkW05SV8IAjkBtG3/JgJGS+x1XEskipuf2/tDnhWR?=
 =?us-ascii?Q?UH0IDAe5+no2fXwib0fAqeP2dKZzV5M=3D?=
X-Exchange-RoutingPolicyChecked: lpoMkpdktcMU9Z0EmdirukNumlESus77QmNPaBOvTMRtyCHzTGQvNM9DmwCTH0IIR9Ct7M2sUGTDQsKywAAPITBkEP5UAz7XCFFHRgP15i8NUlz4fvccxT3YoqjnCQYLL0/kFnc+ero3V037vSX36Ud1u8ZOepicw8gMH8dJZcI4ErnE+Sfb+bwSbUz4EKjqApDxMPxl022bFyDizRo8L27DrkT4YVPKB9SpM3yXHXSCAHzldKFzztqOI8ZGEr8RSTteaEMBkZ227VfM0YcolqoCaAW1lJ1yQZBH5YHT1Gx5XDg034CmKHGBWyXNSNZbEyBZc+MjK/ZjCG84abau2w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 866086b1-1005-4449-598e-08df55229dc7
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:47.5435 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eEkCPryPP+pHpkFAm7HSp6vxOu57ei11xmnJAEVu41DVv00XeZhYa7wnvn8cb29345H+J9yOTAx0k2sbnS/Hlkp2KV5k+PytmFYc9DAeCbE=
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

