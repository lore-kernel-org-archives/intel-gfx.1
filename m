Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A864C606A339
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bgWQFAcn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4568B112339;
	Wed,  2 Dec 2026 15:42:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8787711231F
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226165; x=1827762165;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Ug/eznxxupu/W+5O9ozS9wlM95tVH5UP2sNgohvWFaE=;
 b=bgWQFAcniTRWgCRLrcvkgeEFZn9smDlWVkkpvI6+1a0SLjJe6/Qpnjjg
 ls3pqY3Embq1VZmzf7+mfGvIRwWvB1CW+nnVxuJB2bDMki3PjI7/tu1FJ
 igHmvuLTPuFQKZQXOAg9XdKUD0+8BXGXUOcfVIIRZ6J+4Zu3puj2nvPYt
 K+xfA7o0B5hYiOWApfuzSSqwKCEeV4HjEpOBJB0+H2aPpAqvpzwuGXsoh
 iFgzHjxvK54fdmiO3Nb8njeBUcs7153VyOrgK2bJEK0v+QnWIycEWMEKc
 DBYXLjc40f+OzbruYjP6KrgOoL0F3wg0+yb0dTR+IKXoRN/6i7kLdZqvF g==;
X-CSE-ConnectionGUID: uOdBe9UPQ/S7h2WbLSaAsQ==
X-CSE-MsgGUID: b2R08r1pTHKlQ55+CToa0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5158024"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5158024"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:41 -0800
X-CSE-ConnectionGUID: 6dudoy4IRBC0WBKO82NxgA==
X-CSE-MsgGUID: /efaqueLSLCmUp/J4jUmMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13510179"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:40 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tdk/yczBdSY3VbmCFUU1rAxYSyK81G94owIm9OAjA9Dabiayhg3o603d1dY/EUqZX9Rx+wRyS1cCyNlGPr8ocs8ZZYP0n7D4SbI9D5hsk7NS5Ct6antwXUL8E+hgS94+CcSjD/T9gx/e6nhMTR45yEcgkhONZOKFVT15CUXIul+LaRiKcuNsDUlHgJKZeEPCJvxOUjbehoUC4Rne+vCRwZGCYJZzwjfoT/reFA+B7yMOBqesYTFrH4bxzHLkmCMaW1KZjenZxs0WTschuLzZHutmTXKZPGIerY2PlU36N+79C625AA35XWv0rDXQjnqICYEE1/0MNbJckWu9cLOaMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ug/eznxxupu/W+5O9ozS9wlM95tVH5UP2sNgohvWFaE=;
 b=W4L7jk5j0L4ousnpUAVbU1ZQIlIp1nQbO7L7eGgC+XoHi19Ed9iyfcqFkQzxLXYnZcKfo7jpaTs9skKrcSomQxWb3F/O96a8fbvXUO5QQ8l3d9wuCnDIXsdpTAZk6BZ7kC0T5HoVldmZ+MPzqfuZjdeL3R363PMAtPsk3S+u1TJmBk2Je2wXILnfMN3KqjT3o+/Yb/TPzuirVGjUEU9xLSq/tgaD+4QUwJd4JkGYTDsX0m+j/o85br93ejpRFbucNeRE/W24Nkd/0xgajbrFUO2WJCqipAb/THVfISwBVf1PQmsc1moZf/yWD99UsKWLNuWs+BhDf7Di+vm2U64vAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CY8PR11MB7244.namprd11.prod.outlook.com (2603:10b6:930:97::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:31 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:31 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 20/25] drm/i915/pxp: Convert wait_for() to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:41:02 +0100
Message-ID: <893e316786392efbcc6f135d2aa92f731699c2f2.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|CY8PR11MB7244:EE_
X-MS-Office365-Filtering-Correlation-Id: 266f48f7-7470-432b-9ec8-08df508ae059
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261022113327099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 1A8Kw3MMJS5xJYD7dKPB1pIvs8b+2UrogC2bQj3EUBV6cb4cCscq8l/qZYi8uQl4sDle/uVgurqFnUuNs/y5VlT+Bo8idhRP5ssBCD9s/5Cr4LZdQe4uOKL60hpeXZHacGqxDKvcFcNQ8nQyhO4lb9YDZ5Jk2SWHYMyfd9R/fRbyeFi7xUmM+PKdvZGjBHim4ynuGrbUNfGj1uJWswQ7k6C+VQLAMVcNXoduP9N8Y7iyXKtLQ2NgbDsnPWAzC6c0Zxsipu6VgXBGWhJpMb/k6aKZpt8SKULFsB7myENzd1JkyL3x9yPmsn/snCSP/zlfxi3yz8mJGfAEOf0g6MfZjem8Smz7ON+WqaZH+RqdSTZjiQShc7PbkZVQ2WDIGRdLAryeZ9Vd3+0b46k4AxRjQcreU6v9unEtT+bpzoP4FqzGDw/zFcChBZXm1pJKLY5gQO+awpzLASP7ZxU7pLuQ3kGQbiDUGm5FU2j0uRP88ZRp8jomoe4+tV3eusStPcJNm4HUinipGVyVSMT63Kx+HUQJM6m2Xzw9FBYZTTbFDz4SKXUoErMtQegAkisZjUUp7axZNNoP+Njkq2lcIAOTtgrUsOu0PNl820/DOoUAZVmLr2NqbeKTzHY0U7m9hLqFSQUh1FPhLHQITREMSrYuklOvxeIrVbJ59vN5+1pGO08=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?au81rdm+odkoPXEPgcUhpaw6Ll7qOJBRASO98eOPb8EJLyJ63lTgVnkAG1mm?=
 =?us-ascii?Q?c9Fe9v+XBB73uy/7PRDoK0f9yhj3DFxbiMjEYCcKbD/YE0GbwB0P9LU+YkIN?=
 =?us-ascii?Q?HxOhXYIKudQYl4c3P1vihTZTmru0JuN7BF7kG3DTF5sDFioXl7qelpbnoAfJ?=
 =?us-ascii?Q?e8X4o+APAlcGVeTmgH/ZoKf4+i/dsBPdwV6D2HJe2nziG/AOXOBaAKQMm8Bl?=
 =?us-ascii?Q?6UBMoij1cyydyl+WyVhJhBSgXmgHLaCwct5eN11qmzigZdjZfNGLb/Xqj5TG?=
 =?us-ascii?Q?XXzSpKF+kb2OKwCJhVU3RK/0hxljls01Fhn8FZidtBLKu0iixc9+mFQNN1n8?=
 =?us-ascii?Q?pENMXm6rd4OfuZiKNXw15rWiZPk+SrHUb4bTRP/1Zf6CN8ZuZnadF190AtSg?=
 =?us-ascii?Q?BZ6Z0TN8rDXNpBG1T64IGPFgZ0K4Um//DFp5BV2o48+EM+A85778JmF01zQe?=
 =?us-ascii?Q?YFchwyDEZ3ep6A9yf5trd2LvICPRtbqqybs3X2zPbezN0bMUOlTpbyn9b5zw?=
 =?us-ascii?Q?LDjN/2e0c6UH2MpjHQlQ2WR0225nPuhBQtInWHA4YkqweeRRwd1VBUEuvjby?=
 =?us-ascii?Q?p6nLVdgcb5IPbKp3xtQQT8vmjixGbrmaKKsnDDtXAXYIWz97tQhtAsKqDvAV?=
 =?us-ascii?Q?NGEbfGMxlpOVz0AaYnL247dkW0umZiuzY6FKTND55yLLUpjgF31KR/30XqQe?=
 =?us-ascii?Q?vSHOWQqUEsH+3dvvkNdN8a5OLE8ApKK8hpPxHy3xanKkEBMo4NJp6FUILhVe?=
 =?us-ascii?Q?CnLWvebneMi3uf9NLQjCDVxNAeMnYzWwKV8DolxrkeA8BLbmD7sMXnoiovFq?=
 =?us-ascii?Q?sjfupNm/e9z8VF0Rpl0Lx0tmnUkOrUEroacSOG1lhuidwxdtHPGlmUMHyIJ/?=
 =?us-ascii?Q?wjNkkG0iP7PDn7yyQSuVpJ/gPb2o55kL3ypy3dYW7t/h/Oj5/HXP8rRvEIDJ?=
 =?us-ascii?Q?Mvoa+AEQIX1E0G2bN6Gk8xMywjU4aQiBPQqYTUkiTGNJ/pmnZFepeNVuY2KD?=
 =?us-ascii?Q?IkCIIFr3FBadfOeAn4dR/9StBB2U+x0QasO7YBkvIH+mhufB8aEHrRZWpG1I?=
 =?us-ascii?Q?aQ/KzCh16/bzYg1MLS4vmyY6AWI6hrkEEiG9FJ7m2TVvJP9SExU7M1Tvxl+z?=
 =?us-ascii?Q?0s6H6R2dnA39N7uTeKvW/WrlNEZfsegCod5bGyqY2MMiUnX81yYzXYFzd3GJ?=
 =?us-ascii?Q?lwxikJoWXNwcdyR/VVDhDoe4+M2xTpEMJ7dRg5FnMQONkyb4BzylPTa6YcD6?=
 =?us-ascii?Q?YdF7BM5CB2mA8XBMVppCKjgWxZd75zDilK5ifKXlu1JcnILekr6mwUuw7xl4?=
 =?us-ascii?Q?CzlSOp9Tl3NQl+NTLM2AVtdpwWzp4RVroZCOq7gdsG5xVi286SNW5x5QNdWE?=
 =?us-ascii?Q?M6oMyUXbMTUgjlfOXWrD/DTaVSzxrHK8uEg+xqgYJvIOOvts4hkICNGbt5FF?=
 =?us-ascii?Q?3Rqib/DQPZucX1nGEXncBC3rff4T/RoHl3MwRab+uEcWOuuDZYYXrFSY+hK/?=
 =?us-ascii?Q?VewLaWUojfI6CcdUXGBUXg3ABqc6vGbYakgyDtr6/XBLSGAsQFdfy4/fSAdO?=
 =?us-ascii?Q?QszfIKFMpmwqyaFLJCdMK21azhJR5suqHQYVz6HVpXcfqJrHMkdKd6hGFbH2?=
 =?us-ascii?Q?843rHpZa87ZVzbMEhK2DMe1NvHVAAHT9Mx8UsN9wIDR7nk6qpoERJwukkO3L?=
 =?us-ascii?Q?Bu43DVw41Mn01IBNAloZTjHij0F4OZQ3E76BLLSQC7ldE5N/fG3TrbjbZpwu?=
 =?us-ascii?Q?QxRqqnllL0Jz+xEiIUljBBa3ZvT2dcA=3D?=
X-Exchange-RoutingPolicyChecked: O5DLCZLAQxeThOM/zr5HqvNf2mYHNXQq8XzHYZeClUuYC1EByTzY6j3ccuXvrgMmBmQg3pD5eWEOuMJwniYc1r8iKaoQ+tyAADyd5b08doku/DqfgaD5Y9sb6ViRMGna1Z8H1GXUgHpvBrh88Zbt6UgMPQVCNaVisF7GBcKFIyaaODS6FncChukRkXLKFjCGUbxCIlQju54z3Sdzxjc94mA9ep66PZo+ZM+TBpPBUOeGWl6AY335e+YMaYKoc1d6cNEUt1G9HE2mLEBMf5+r7mrStNVb03xFizkBytJ6omI5BVGw8QThYg86mGgua+0u3sotqAtbNR2xu/7VpWvtlw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 266f48f7-7470-432b-9ec8-08df508ae059
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:31.0741 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QdK+tHt7bGp8DltneOpDWW7dlR7ZfkIPZQGfLvvCVSJ9wbbiQfcImhM8t6IieW2e90PrKsOxsyfwEvTLPaXd4WumfV3pf015KKWp6Clmrcg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7244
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

Convert the wait_for() in intel_pxp_get_readiness_status() to
poll_timeout_us().

poll_timeout_us() only takes a fixed interval, so it can't back off like
wait_for() did. The timeout is caller supplied, so scale the interval with
it: poll every 1% of the timeout, so short timeouts still get several
polls, capped at 1000us, the largest interval the old backoff reached,
so a long timeout doesn't delay noticing completion.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/pxp/intel_pxp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp.c b/drivers/gpu/drm/i915/pxp/intel_pxp.c
index 3d7f045f662d..3db2368fed44 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp.c
@@ -3,6 +3,7 @@
  * Copyright(c) 2020 Intel Corporation.
  */
 
+#include <linux/iopoll.h>
 #include <linux/workqueue.h>
 
 #include <drm/drm_print.h>
@@ -12,7 +13,6 @@
 #include "gt/intel_gt.h"
 
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_pxp.h"
 #include "intel_pxp_gsccs.h"
 #include "intel_pxp_irq.h"
@@ -407,7 +407,9 @@ int intel_pxp_get_readiness_status(struct intel_pxp *pxp, int timeout_ms)
 		return -ENODEV;
 
 	if (timeout_ms) {
-		if (wait_for(pxp_fw_dependencies_completed(pxp), timeout_ms))
+		if (poll_timeout_us(, pxp_fw_dependencies_completed(pxp),
+				    min_t(unsigned int, timeout_ms * 10, 1000),
+				    timeout_ms * 1000, false))
 			return 2;
 	} else if (!pxp_fw_dependencies_completed(pxp)) {
 		return 2;
-- 
2.56.1

