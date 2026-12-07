Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F21606A324
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TW6Mb/7m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F7F010F316;
	Mon,  7 Dec 2026 12:33:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3942E10F307
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646827; x=1828182827;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Dofj99CjPFx0zj73kXY1/s5cFP3EF7mVKQBmlFtyumc=;
 b=TW6Mb/7mHqRn/PgIB3JoBEpqHzJ8YioqIWnE3j9yYxnHsUn4BZF8Qen9
 g1i8z1nYI4N1RHarLY2z7lX4/VgT7U7xTnr8iv4bsOnkh3P7wwmOWA9Q8
 7q9jP1hIWucQgMwEhV2U1lc/t6i51RQzuMCE04Z3nZjyBpFBwct+dshA4
 lXUs95UzPqsBeOORcKYmbCXIhdCrM3GX58uBiv4ybFpLJu72rMlswuZX7
 k91WWlHw2XcY+V6ANNbzV0YB5KTWkY9cxHWuP2ZEZmFIU38WhuTzWNij7
 qp4Nw9jSsTMLomwhqVLpZDdeKfCjuTIDJ9LsKNjNemClS96POj69HWLVi w==;
X-CSE-ConnectionGUID: eVjiBShfSEOQ4X/Cq5zUhw==
X-CSE-MsgGUID: XIFCmu36SzOiJbtAZymsXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630303"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630303"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:46 -0800
X-CSE-ConnectionGUID: z5FNZzEHSZeeZsdE7EXTNg==
X-CSE-MsgGUID: J42PqNBnRISQ4oHGDoaClQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937155"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:47 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:46 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:46 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.19) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nVLcoUZWNLg3/fSHkHd+DoLB+cyXBUmfYoxVPMXES1G9fFbQb5rOuVq7BLsXPfVdLkLTOV/cmnIRjQKQbFlCC32m/K7AQObscsNYRCZkaLJ8tOWhDPgCRNHKlsTMzI2th8hUa4Vz9jIFa7MN+2qifpk49P0Ub8bGejggCbzGcuSY0irYfnPA5bKCo1CadioTvFmjBMPOw2+eFqLWxawF23AoKN2LY+JmQ6Umumf647SXhab1Gi7+qTZIro1/VFWjgl/x80N2IvfgWudfNL3u4xfpua9O30igTgac3FnWp4FDDXAJ05RKsDKRxrrJk21491DYR9JPzLvd2OucfVHi1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dofj99CjPFx0zj73kXY1/s5cFP3EF7mVKQBmlFtyumc=;
 b=BpaQC8+HEs9V4GOf1NyB0aemVfIDY0bOdkEgZ7dXUWc7xrnOjKMhLC8ay/C0tgk8xojfmSgzVovGTDaY9J+bIUUQD9KrCEXWbs0mImZDZcuqVdA94IEW6HxzsS3LPmti+6s2gLHP28/csbSVpiOJgKAvr7310SgVwJqmJ1c5Pps3zryeLkYedQxDisGUBMKWqnzdqyzVFvLE1mIndC4PkONA4/7CtTCs3U6tNW2lGe/f3mG12rul4+aam2i+UR4LTumVKiWZ0uZdGqchScDhenwCvU/agVY5IyhvB6N+uGi0Zc+h5Z3ne7jp5FoMHus6gogWWHt0QV0yZrpt46Yl/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:39 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:38 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 20/25] drm/i915/pxp: Convert wait_for() to
 poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:48 +0100
Message-ID: <f2ff2a251efda511693cb71cfd18b93db8833bf2.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 236a9dec-6022-441a-9f09-08df545e51e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: bxsF7wTrnC4Tvp6P2oAjD3kd6XkRpAFKam0W5LxdqAjL5pbF8cnj3ViZ6csU8pfMxE/yrN4hWabomZ8Aj1sBQRkE54oSUkSiMQE7F2bfvLFu17Ckcc2m5HpjBeKgX+ynerVH458xw2Y5Vvl7PW62hQ43USAUM1N6CSAuNsKRzROPeJJ5dKPTJrr9UWGq0MGStSIAMgpKf1L1HrzDEVi/6LH68gCQSHKla5/YodmiCb2z0DwA3w4dx9WmSSm6UYEFpt8oAb6YbvvvpkNVdR2rqLolKAiw4UYYGYSZ4sdg/7tRPfPg+n1c9EhFrV1kj5CuzSD5RJ5zHVwGOpeCO9i74366gKHBu0dS+hg4J5hu9KLgtvPoNP/dS2ESuK6rneyGWWJvHwht9VJS8SGxfrr0HxH4gXA2mRmhtINtgGe+qG59HUfu7+LpsU5kT0cqOx8W2qsmD3IYdNi5GsyVc6xNoKjiiUh+Gn9RaFMuWqwOehXbDKCKmTIgFSx9etnfvOZOWHPojbaP9jCVjMw7/u++Uf7TtU1w5UNcDrCEi8wWkLYt+XsmUXo8l9gQb/cNIWG9wSXXPM7DMfTcSojJvGqtw1w4zQI8jLIMf6sTlPiqeDi5nfbBoKT9auGGK0Fjq3WHIPd3mSy20HO9UJLCRs+vzK5HUKNjLJdAWW8nEjNqQo4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pnQau/qcq8nWzHfh4rEXay6/361ZVBoo8B99ulF+Gd1Vxr/yhl0X0PeR/ngN?=
 =?us-ascii?Q?GPZWeLXWFP0yg8LW9q3YZY+HKjOSOfF2FFx1Ca94/T7xJc73kAQYUwXRbqK/?=
 =?us-ascii?Q?+ERZQHR+GS36R/wzyPUYEP1h4N/aeeJ2OIEn49CZGdVnUlWi2ObBiD1LJHpL?=
 =?us-ascii?Q?Zf3aahZt5d0FbcfY1gpZiyMwd3xwOqlkgNuC7CVO97aRAtV2yUDeXq4m6Gd/?=
 =?us-ascii?Q?z54L7yjGQIlui0re4eH2vH2slNGhIGw46E+s8flJDCrtw8dSkGFlIfOd/jZB?=
 =?us-ascii?Q?ZioTggCWx7gARDk42l+tdFs6WG62xZLoNtLI9o6SovIZYulHv4kceyugs+D0?=
 =?us-ascii?Q?BAZh4ywCAlZJyRe65DLCr2mHkcFYocruYhZGq0y1bsJG/Tzy+Q49Ma+2eZP6?=
 =?us-ascii?Q?XEufGHEgRTbyBUGLJ03uAGxk8jpIVhTTnOR0duhfn2PgxA/MDmSTcL0zTMno?=
 =?us-ascii?Q?+Iwwd8memJCJEgL5ZDUULzaK7BnwsCwE/DZ3L/qpSFRIh/x6kYgz3PrVCkJx?=
 =?us-ascii?Q?3/8kuHXCSyxsF42uHxxEh6fEc/alwMlcN/mO14YhvdsItTfr5xetvWRN3i2b?=
 =?us-ascii?Q?JrN53STdA02acQlW3ceBNBzO6pygNCSTcL06pvdlKdvGsL/qJRyhYucz5vMJ?=
 =?us-ascii?Q?7Dh+gC5ajhgi1kxZupkfQ9HJTFursmt9fAKJpQFY1Qw96u3m8I/ckvVKHAcU?=
 =?us-ascii?Q?u04AdMslrAQVBkVuhwhtsJAaEsm00FR2A78um71PU/7KdGQ4wAkddZSdYK1c?=
 =?us-ascii?Q?XFbYmCMvyy/2pmXhyGvPKwPEAIyfGfOZRYN0flet1OKH+wY/Y2MAuJRiHhIb?=
 =?us-ascii?Q?bZuvP4R17RE5jIxRWxNM7HdOeX58iBj5ickvsRa+NTyZEqwDov+G6PhV8Tf9?=
 =?us-ascii?Q?LwdefIocV2hs1NxJ4W0COPWK8rnXT2WbWzdURHLD6rkacarlBcjfELQOA+WU?=
 =?us-ascii?Q?/iGdwdcfkWbmrckT4nslLHmhJObbDPB/H3GjyJsV0OLpXc8IQXaUiUAciu7z?=
 =?us-ascii?Q?jk/L91dREzVqjntqn346fxlwm+1lOndaBHJADF8cHuvCWV8+tcqlEewby/Dw?=
 =?us-ascii?Q?z6UcSx8ZtvhiV7zsomqIPo14pHw/Jvq3UIeZkgR6HD9RzGWOYjZAVgYZoT4s?=
 =?us-ascii?Q?VMGgp/xdAMJNYC+93oSPaeRqHtw8svWxzwUS+Ixxu1f8g6VYI7Lj5dE1KD2V?=
 =?us-ascii?Q?O5hqcSRwL3M9WMCn/m1Ln4G0PoALk7V/rgCX+geKGec01NViOmJoPni44r2x?=
 =?us-ascii?Q?joWPfWE3YHpDX6ZuJ4wSwJca1Xx0lvtO1Hv02QS+JpS1f5mAXePCyUtrd3Dd?=
 =?us-ascii?Q?YqTjHOG5z3ev3GjU8lBtoH3+eNSVYnNt/FamnG7nASxu0pmYqSxpH9C9sigO?=
 =?us-ascii?Q?CCF34y5Mgrq/PmtAwZf5Kle2Rv1IPx1EpgkBqA8RyW8Pp5ChWBn0DrFWkt7n?=
 =?us-ascii?Q?7UHKDTZgigt6MAPvpMAL9tQ0nVk8xh49o61eCLOUNtLmaoDJYK6Cah8AaAw1?=
 =?us-ascii?Q?E9MytswW5KpkWXDfDFBdKhooxc7PZdlPGdfdP9EPeBNlDQ0DgyTcZFWu0Hd2?=
 =?us-ascii?Q?x0yUY2f8sfqT/Ks+02MsuRI08nPEeDqZECKmd86BwzJ8qJAUEoILE/pPlQtN?=
 =?us-ascii?Q?KFo9+EUrFSnzaz+iHgS566RSmSYRGmj2fSYpth3xLJytjLY0zZu0TH4JduyV?=
 =?us-ascii?Q?qbai6GHmgp00WXE9wQdbDAObpb70YlLqIyREw/YgNyo5Wtbdabi2FvH3QmZO?=
 =?us-ascii?Q?rIZZ1F10OYS1Fx9VlzqwboEPQ/8UnzA=3D?=
X-Exchange-RoutingPolicyChecked: iUZ18zyPaAJdANA2gAxOzhfjD0LdqIPmiiOv/CmO8bREqzHJctw/p2XGY1+vm2h4DpgdQjFOcmoTFUunpYWGYeOY0KaDd5LUgLv4CoMkihJRRARVcOA4Dh4+J4ZHyh75sEtb7n2xPa/lk6R+Saa7jhBuCPn6gJexsBZuIpSaNGIqCoyr9A4OOmTNNDKS/CNEykZtxeavSHUT/CWC7AaClod4vCQbfgd7c+NKR8a/lbL22+cU/XJh4sicxFqUXiJQt7uvLl2eELC3mXgEPz+8sgnD9k76aKRvVsAx4JJpbexIVc/uxPW5fttZAoZMF9Q0Zr4+TVXzJhjhgBGpPRwF+Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 236a9dec-6022-441a-9f09-08df545e51e6
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:38.8928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L4eYPVOn30bjsfzmdIbF85YhOV2Qz2bKek2madjri4ztuBRlnWYkpjqtX0mS5Pv9S1YDhmducQyLpI2sI3/6mwgyB+vFifa0WEWHl2uZ12c=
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

Convert the wait_for() in intel_pxp_get_readiness_status() to
poll_timeout_us().

poll_timeout_us() only takes a fixed interval, so it can't back off like
wait_for() did. The timeout is caller supplied, so scale the interval with
it: poll every 1% of the timeout, so short timeouts still get several
polls, capped at 1000us, the largest interval the old backoff reached,
so a long timeout doesn't delay noticing completion.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/pxp/intel_pxp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp.c b/drivers/gpu/drm/i915/pxp/intel_pxp.c
index 3d7f045f662d..060e1a5647da 100644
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
@@ -397,6 +397,8 @@ static bool pxp_fw_dependencies_completed(struct intel_pxp *pxp)
  */
 int intel_pxp_get_readiness_status(struct intel_pxp *pxp, int timeout_ms)
 {
+	bool completed;
+
 	if (!intel_pxp_is_enabled(pxp))
 		return -ENODEV;
 
@@ -407,7 +409,10 @@ int intel_pxp_get_readiness_status(struct intel_pxp *pxp, int timeout_ms)
 		return -ENODEV;
 
 	if (timeout_ms) {
-		if (wait_for(pxp_fw_dependencies_completed(pxp), timeout_ms))
+		if (poll_timeout_us(completed = pxp_fw_dependencies_completed(pxp),
+				    completed,
+				    min_t(unsigned int, timeout_ms * 10, 1000),
+				    timeout_ms * 1000, false))
 			return 2;
 	} else if (!pxp_fw_dependencies_completed(pxp)) {
 		return 2;
-- 
2.56.1

