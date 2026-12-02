Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E09606A33F
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rji+SRVy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82411112334;
	Wed,  2 Dec 2026 15:42:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 952BE1122F8
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226163; x=1827762163;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=2E17I1qUX+Yd6cmhzDgrgovH0Tu3sBfbcwY7IpJUaeE=;
 b=Rji+SRVyycXpLRzq7iuRM2ofVP6jzF1N2edwXRLZZStcLwLYchQAiCRI
 PSiwH0BIudy29NsjDOuXaOItaRbNm9wfByr3+CMTI3b7QUNxDcFWwNPgy
 6SEXiDU5d2nTmK48wLXn+z2qMB0j6kH6A6VLvndvwtFQutVRyhWxRkO1R
 UHmfZoYsUKOZPbKbokii3Odf1iVIWkFxWjWpePlhLXK12q72FF1lBnfdS
 DO55y4WiK6XZ9LllE4zW3EPsylOFSQRlsg6dO6VREH2Lo1atdaygTRnW/
 2yG29WJ+VaBbHHzWCrDQKUUFhqv+Luojob3qoUkAsDakt7YQnYkLx1Pol w==;
X-CSE-ConnectionGUID: PxG5oGWfTXmY/bVPqeV9RQ==
X-CSE-MsgGUID: saFC+//hQuaRUvA4fjZ/sw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065127"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065127"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:43 -0800
X-CSE-ConnectionGUID: 0MNFhmmhSPyOTb90cWcN+g==
X-CSE-MsgGUID: KL5hCXvBRVqGj/AnfI2N3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772282"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:42 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:41 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:41 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xz93brMYT3IOaplDRZKPcJADmLVhwRAq3ZOhvVzXH0z4gFLtG/26/H7L9L1hhUXsb0pW0ql0tUaenou45TDZ4hEKKqsxlctelnCITyieID8FtW2nvaD7cQWmKYFdXyxf2qtwhy95iY4t4LXDe3yD5lPNx5jjbrpqlt9wmAU5k6CajHG09LdPkd0Snhykk/u0J04n1jj6Zlp4N41FOXkhh/ZeAgn/A1/2XLIpll8dv9ERRk7QVM0eAQZOUDEhZNZGyPR9fVIGwIsR2NPMJcQDvbQmMirCerhSJNcLDqAcvXMAkJwlNBAHO1TUwQMWG1KYv2WP1a/EhrYBHWnwqjbpTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2E17I1qUX+Yd6cmhzDgrgovH0Tu3sBfbcwY7IpJUaeE=;
 b=D1UrOVky7ofqp/cZCrR4XOvB0C3oKFKyQUgU1xH0P1v2r2mmeFxT4H/x3QOKZH4Z8499gQKomuNY109txk5/V2hh7W/mMvK7Z6dq25iBXws3p0RetOsEtZI9RGac9GF/5nl4YV8b7Rwfd1wuKP0WOV2hXhyMKy6a3dNUb1s30f0erANzdWokbp1RMGuN1YGqZhUdzWATe1z1TCS8TbwIra2r0fLFY1Gb20J5xu3/Vb4UM1PLyaCfG4xPLihiX+6SB+A8neJR67p/+3kguGzc0xNwERlYJgEL2kq6p7odQ7JdL1Kv780wmE6xYzdteNiIvvazrP0F2tDHEnlYvifFNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CY8PR11MB7244.namprd11.prod.outlook.com (2603:10b6:930:97::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:37 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:37 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 23/25] drm/i915: Convert wait_for() to poll_timeout_us()
 in i915_selftest.c
Date: Wed,  2 Dec 2026 16:41:05 +0100
Message-ID: <d32ea8439b69bdb097f7fe08fa03071f71beaf85.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: f428c7c0-64f2-4755-1215-08df508ae418
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: CIsrx50ymEWfFY5owXvfCUPRzSOdbrr8ATG8SRkUXfn2NvEs3rKCErSmUKXM1RqiHSLs6VWDF7vLo3suF5L61DEWcC/iHDVIs6Ks+O9Nz/2/sCbVSD2p8nI5+ZImmMOFPM4SKRuVaJKomfIXWLD/hAnSQpRc1qCBrGD/F0xMC+aY8oNS0HMzN5d7blX8TYGrM+071PK9mZM1tGhqrzBaSdB4j0tCy9EoltdLdLK642BZclHeYQpaw6t9jdqifLq/Sa/nV29Sb6+2WUB3JszbPzWT8uSRLOZ2DaicKhPHLI0Kl8oXPL7lNQCnElQ1pLycccVxxZe/gy8XUiwR7/lQ28GmuM5B+5C9d0hhoR+5JDQONvDovUkM16qQh7dOOydhLDhFyh4PA1ZcB2AoKXosaWyNrDuwuKKhOeE9pvQMIGG4eDizn4/d6MeEI3tQTs9LruwzekOGT2a7a00eE6iZvIz/ccmgUFbwSH6ZhEgPm3QEYoJUbC8kF/oPqV5BAo3/8DxYW7ezktcRJFavwj0yff/2CcGQycly6OHO7K0p7UGAvxC3YNU3zo39IZIaDEhtbhAB7zz3vavy79lezZxzuYfnMQp0/ttNnXp2+K7lUpogqHub9oPgy26I7v2goXm9E04TPxPvMDbOqdtqmvNgkL0DYP/+N7r1F0iYqAVeyqA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?q9ttRhQ1QcdRxAf0O5X+qko1lkHI3OPcNYVzZhz2vO1MwuRNuz8ej0r94OLm?=
 =?us-ascii?Q?Jo3CHcHqQaFfySqfeDoWtH7sQ/bRTiGJD9iVJZ2UNWSsWXmJaLK0ZEJ9N2oK?=
 =?us-ascii?Q?JIbv3XOfOlNSKmQkyGlQftmfjz0W458qukKUHCt5pSCxy+kvxAaRpzSRL7hq?=
 =?us-ascii?Q?9IJG65k00tllHykiZwa2N9RQnjgagCnD6wmQBfV5tZNoYm4DrWJEFZa9BTd4?=
 =?us-ascii?Q?QZwXy+tIaRe5eml7HfeLONo2STT3xdPXiXCkHAaiFNGfBCe3cI59LNkq7eAz?=
 =?us-ascii?Q?p4I9tcqwAUpTyE8QChXFvGht4Y7CUsP5YQ7l92AjzAi8TBvD+KCA2E/Ub6W0?=
 =?us-ascii?Q?aMeMIdnnJNb/izaL2WSCkvcF6b81GNbB7rRdzpOngDZ7iMKOhOyWO3omKacv?=
 =?us-ascii?Q?qMcyKajuzzMduMUCIJyWOA9VmOuD+wtLAa9UcIhzTcaYlsgE3h68Z0N6v2Dr?=
 =?us-ascii?Q?QQlQD8IyqPAsA8nbzIgjvETyrWPX0nETx1cam5g32FUeuY7SLXCQBiawWNc2?=
 =?us-ascii?Q?pbbAZbE/v2TfG+E4AvcRFE+RRdC1LCtMVla7w//TO6ORp+RIF6MVffmfdvv7?=
 =?us-ascii?Q?YdA4Kt+SmP5HarZWkHcJubdKIRe6yl8GB7DFYDn7ksogUSU4RIcqIUjtS9ju?=
 =?us-ascii?Q?Ondmo9OC3U/fn9xgJsBKiBZCX+2bmFCeAw6NjfwFwtzleeCK6P3pFQf1mddy?=
 =?us-ascii?Q?8NM6cGUcS0NO1U1iDf4tyo0ib66VBIVnzorGr3y82fSrGI1K0L4zLiQRLVul?=
 =?us-ascii?Q?OLmOxMGEK1ewZ5Hjr4zeiGzxk4cuJNIuxMrViL/lyeSrmSz5v9plrA7svtvR?=
 =?us-ascii?Q?3B8abnJKg3SQEtZYO1QWEyrCgRaD0Vbh01benqyYgS5DdTqVSoOBR13wmsbH?=
 =?us-ascii?Q?+Fmo39DnzB9IwDX/AjVLd4ziiQBcUtSWzxuBrnpSa6UQCMuzpjTsgO+BdVBb?=
 =?us-ascii?Q?41G16EoH5rl/n5uQC5rLUCiFsQpX0sD43Isb8MM27lrmzzrExbgecjSzLRVL?=
 =?us-ascii?Q?tAhyt1eFeKj/VaYoNdxa8zav8dUb1P1SOs1pC6ibgqsUN3O3Dv7AhzMg3u2v?=
 =?us-ascii?Q?EBg3f5Srff7ScJkeGwUaavh3pa+EJETCQs4pgXe3op42uH48XiaDHJrfAbLZ?=
 =?us-ascii?Q?0bsPr/o8/w1349o7L8h0CRO/SF6/33a1PlCzxWR/aCvkep4x62+lBns3aTi3?=
 =?us-ascii?Q?rFX+Sd47jIM8jEd6WEFWykgRo5+xuuApbBV2ZVBcFNQUK2hmQhUcx9wVrH48?=
 =?us-ascii?Q?CKBOHRyaz7EAM3D5U4A6jCO5Um+/9IUpn89pFOpxocFauLd/NYkePcqLdpup?=
 =?us-ascii?Q?wq1IjtIiRcXF781bCR4r+ZQ/lPi6fBv08ZXoE8spJnFmaeykcDTSCsfZVBNr?=
 =?us-ascii?Q?4mTYeaB/ZOHf19Fvqmq8SI+Sc4NFPndEbOmcjn1n22KaAFt7R+PZBelQ38D9?=
 =?us-ascii?Q?l7QUgvKSDIxZJYTIYe8zotFPrbuhkhgk10fJJLATDAKQup+zcUZy8ih6Bhgz?=
 =?us-ascii?Q?BgkCSAF5wDuFcCwKKnL7s29i9O5b+rTUUHaVKhwf8GJwMVBoWijyliKBeuXi?=
 =?us-ascii?Q?1Men9kkhQNA9V/0FwPMqpmSbt4mi12UOiKDnoyRr8H89b6m33zUlhuJRhYDF?=
 =?us-ascii?Q?2pIAcz6vN0ohKWTOU6YL5gwDYqo2EWqEKOrxX6HzCG8fh9dgmlQxlye/UqXF?=
 =?us-ascii?Q?8qSy8jbMQ9tJzTotEPWmTdAJh4QJBNaJySaXuJ2vas5Fwn9uh2FB3AHOmFVu?=
 =?us-ascii?Q?l+7WRLwFTCAW52uQqk4/K3smiUu5Viw=3D?=
X-Exchange-RoutingPolicyChecked: THot0XnHYzJwfsBuQvuueQiOjsdighWPVV584nB+iT8i6ZYcSjAmsw1VrY6A/FREKjgXpndenkJa068jOfdbVFNOdVHBTKfct9hrmrjupTSo/LhWF+ZQm8QoMk3YAFkXqslTxVZzjNe+A3V385Wz52y54iwhvy6lbJXHIKM4ezos/ecNQE7sDoQX31416b/PdJh5he9xDBe/iUX5uiDu18byin1qmO2lBrFA37BeKlfNJM+BEVo6CCIkTsVz94L9IltELNNESkMWizmI2xrTEatshpCVtzM91RLqX2qMZvpEYCnmxxHDLbp1XZVyQ2D4lChU9KIftFoZkagXHNlN3w==
X-MS-Exchange-CrossTenant-Network-Message-Id: f428c7c0-64f2-4755-1215-08df508ae418
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:37.3730 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aoNcIBsQaM98pm3oFsCvqnPr6ZGjxGem6bZf1jJvM8rk4Ozf9hwsldJJqsS2IytRgyJdwTfsuC4FjVClCv26hyAehpzPYjSiAUJJDsvPB7o=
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

Convert the wait_for() calls in __wait_gsc_proxy_completed() and
__wait_gsc_huc_load_completed() to poll_timeout_us().  poll_timeout_us()
only takes a fixed interval, so poll every 1000us. The waits are 8s
and 15s.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/selftests/i915_selftest.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/selftests/i915_selftest.c b/drivers/gpu/drm/i915/selftests/i915_selftest.c
index 3adcfdab75ae..9681ab6b94fc 100644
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
@@ -152,8 +152,9 @@ __wait_gsc_proxy_completed(struct drm_i915_private *i915)
 	 */
 	unsigned long timeout_ms = 8000;
 
-	if (need_to_wait && wait_for(!__gsc_proxy_init_progressing(&i915->media_gt->uc.gsc),
-				     timeout_ms))
+	if (need_to_wait &&
+	    poll_timeout_us(, !__gsc_proxy_init_progressing(&i915->media_gt->uc.gsc),
+			    1000, timeout_ms * 1000, false))
 		pr_warn(DRIVER_NAME "Timed out waiting for gsc_proxy_completion!\n");
 }
 
@@ -177,7 +178,8 @@ __wait_gsc_huc_load_completed(struct drm_i915_private *i915)
 	unsigned long timeout_ms = 15000;
 
 	if (need_to_wait &&
-	    wait_for(i915_sw_fence_done(&huc->delayed_load.fence), timeout_ms))
+	    poll_timeout_us(, i915_sw_fence_done(&huc->delayed_load.fence),
+			    1000, timeout_ms * 1000, false))
 		pr_warn(DRIVER_NAME "Timed out waiting for huc load via GSC!\n");
 }
 
-- 
2.56.1

