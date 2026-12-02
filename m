Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85DC606A335
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BjbI1xvO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56A12112330;
	Wed,  2 Dec 2026 15:42:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18D64112314
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226148; x=1827762148;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=PIJI+MXPLc2fhWzl1lsWEXc8Ljz+7EYk1b2JkZme2M0=;
 b=BjbI1xvOQ3lknbGgzZoulBRyqN/nbYTgZIkuOFV0gon3M782uNfVLYLY
 bplKVv6PZullke7oayIiHFQOk2JRye3wosx+9kxPWiZQ9nK7CRfjrwsgj
 mS2EuA6WZvhuU7wMLKBcFQnOPZ7mE0tLOT43kJuVbkGaY19HfUiECNnHB
 om23zQT304ujY8nDvc0Z0TUANMhSjQA841gdg3xW9Yd0nmsge3+UuRlDG
 KILZ3f0xwGTBKronQr0ocLYeat4tt9jG3bXCbQHH9Aa1akJBj0ZzGzIwR
 byKesQvz/9xFHfPD51UY1GsWmzzB6O/G+0gAe69iSIAUXPh2umc5xx0UP g==;
X-CSE-ConnectionGUID: 0Z6RrUecQmOSbhQZl6OUag==
X-CSE-MsgGUID: eFxNkHliTGu8psXg73gkUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065104"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065104"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:28 -0800
X-CSE-ConnectionGUID: GzfMKemgQVqZxM691KFUhA==
X-CSE-MsgGUID: SEH/K3ocQRqyI4eUBQHs0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772242"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:27 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.3) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vv04nY3vbAdP9IFXnAICSBRJEEZnstDjWHfkVdqXN/H1Eu6Q2anjZZ9xV3a1xiC4cuAZe15F5Xhy/TJPt3fq/B8ICSOOHnFCe7gW+8dec+bdcG0wWkYw7x/xqK3dnbgXyHd84XD37cJMYVxZd+8Vuf3T4/CzT9PcS0upFYx+0ZvDxRvCEb3nweJ5Y+tzKzNhHlQ72AWsp9XZfmLFuCdPQoOK60PXRKwB2PKhXCOtRmtrZTJ6I2AhUiiTohwq4rlHf+jFFULvLeVl32lea7pEXQoOMNzzQRH6oLEji7XS7TmYVi8Mq6yn+SmO/H8IC9FQ/nivXpzN0JWWvfUTApvsjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PIJI+MXPLc2fhWzl1lsWEXc8Ljz+7EYk1b2JkZme2M0=;
 b=mQjJpSiBJby7ZZL81HzClTdOtoqNbq/igHyvXSbv/weh8A4XFbRd7lfZ+1d4uNGKDmYRj25fWSYtPzzqsiswHcN63e3CLuSgjZUbcpeEg4vmYacrK09qDC9zTdAy2vWvrXd2MTsIJ8lpSblQdBfeivs0A57+VNhCTcHiAOfCPydFyAWap17mecGw4CcZVm6au8sU7n90lT2GtwVrcNdqNpLQ6EiKMSJGnubZzykoo//8lnXpQj0NHrRfnoySixWlw1v+GTwVuJIyKSCkyol9/CyRAUUhHlL0cu8T1fJlAAwxuIJNmW8oBGVrlZqSDNjT5Dy7bh/gKnKE1LJTzpklPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:25 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:24 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 17/25] drm/i915/gvt: Convert wait_for_atomic() to
 poll_timeout_us_atomic()
Date: Wed,  2 Dec 2026 16:40:59 +0100
Message-ID: <a6c904362c187d6b67cb55544f3e8cc2185e39fb.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|CO1PR11MB4898:EE_
X-MS-Office365-Filtering-Correlation-Id: 0426d9ce-3d96-4a99-3158-08df508adc96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: xobcrFKwPOKeRf/PayHNCTRHWD9rAVAjZuPW2WbAotjICFTqj7m81EmkHnHlJ6yuh6w5CFyZRuhyv4IDJJpvDK+SkGXbP02FhxOWqUgnRTQlVI++kopB7wRmhL1RtOYJSD+Q4blVFbkmHdWkTXGUzKJjOnPV3zYxEabw72Xa7e5zvKd4WWRVxg35b2oEQa8WIO+sGrkPS+6A5q0lmjKpZQR6yht18czZqmiO7b8Cr0AqVjlmY3VrxLvzRFztjsEjOmfj36LrDAoXIcDhPRhTcCX9M4JXyQ3QYlk93ZieEUTHUzLIQpQADGV5+00B+61+qll+GwAJGBvE6XVQxwLln6lmxSExgADAkEZfN61pgqEYxIYuA1qOQODpc9ClAhnuKLzCmcKq2UnHYy87wNPacgZN7Ib6Jm4zhJRGFDDO1KAPSh49Yeu/lNqPfBZiOH87D3hqo2dyknGrspkWxFSdzERkxcGqJcBRDhcPJ/d4X50LUuhWjIQms0v9cZDC2GpS9RiF/m9WSgX78/Y3H5uBJQAzDEG/EvNLIcMWgccGrwEWhirJwXvcJEQNaXxM+69yATpAh0sW+R+uFB8AvykYqpnfz+vtgWNWn0BEBmMiVHH8+AifN9zu82pN5P9en5vFkhAipWIEthIpKV3hB3OfBUfBD8i/lwuwWoa5Sm6xyzc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2pVB9UVvdAdQzLCFphAhnwIyqycTxX88gktTNaClAAphXNILubMgsnQ7IX3q?=
 =?us-ascii?Q?dL96JyWHM2ufXwtqm6+VTCxdIACQHhYfrsTdBs9AhHNAVbJ7vM5flDxR3bH2?=
 =?us-ascii?Q?MSWXORKpeZRU3p9Xy2my29x/BrIphOes17mNwVej8sTIXaFVVC3UvESKevwe?=
 =?us-ascii?Q?0eDsKTQZ4Mi8fBbZUVGCo0B56QhbmGMgR5eipQXsIGeGsvNTYYgGUbRSykFQ?=
 =?us-ascii?Q?KprzGfq7jQxUpKNg+VLr3zXgBXxWAWPZmTQP5tHnjB2OZiaiAZhFWcccDMYL?=
 =?us-ascii?Q?4E0xgPJmVUfp43h5BlJhCYCeweXYHhzvazeVhMRbsjVANJWkV8oAKa0eJUzP?=
 =?us-ascii?Q?62oG2x/NxCKGFSmKQZieqLU9mbzXH7NPEBzRUMdVkbRMaqFen1OGOD8U4ozL?=
 =?us-ascii?Q?PRJdTFm0lZz+BYjSowqq2MEYsC2+JmSa5M+KiK/zeK2x+8qwMhnbJvyiZRHh?=
 =?us-ascii?Q?poiXEPnzKwZfIwx8cA2qgt/xo4JtpaYdT5y2+uCdorwYbNS+jGnaLX7nvnxu?=
 =?us-ascii?Q?2FKLz1YXRjtT8ueoY8JMmkj3i1dJBpRhNwAqh9bHF6Sp3qBBMCbMfRxWbEjp?=
 =?us-ascii?Q?EH/0fSsCITYrngFMlNgDAfSzDUGt5jTongQyJd2PBzBUH2zGiLSQUjlfV/8t?=
 =?us-ascii?Q?kuugXzEqFSDbBT8CigULKeK2LSyVxGTq2MLwX0otA09HESmZjQ+LO+fXc8pP?=
 =?us-ascii?Q?6R/HmzKtxWkzDM4n0mQasQA0OvI32XNj/5OtgM8d0xa8qDA8rYX9B/Skl4fJ?=
 =?us-ascii?Q?AqV5pNm0R/QBr1b4ZfyNamNGgmWtizuHK4EeNIHZJm+AhQXX3VrcRHSkJNA5?=
 =?us-ascii?Q?Ryu1F14ErY8t1VarPixlF877Ju0qGeAn00IHwzGEE71nZCo55CVHHsY2UU1/?=
 =?us-ascii?Q?2wqh60JW2sLqFHO95PU3CaaUysyfMsFi5jw1PpUw629m0Kbv+jjDwubB+v0a?=
 =?us-ascii?Q?QgD4Wqnx9DupbR5nFApbO6bzUoemjGfCx8cnyS/Z6mblGl4TrOdfCzI3npxB?=
 =?us-ascii?Q?66pcDGx3WDjMyGqmlX0z6iw7EC9Rkkvw0zBInkk33O5i+v/nEu0n1PMt+1zL?=
 =?us-ascii?Q?iLN1eIMycemtcnHukV15buTEkhVRdlzuZJO0KyJ4AW+Nq4rzZk47vKe+BHJ3?=
 =?us-ascii?Q?wol3epHQw/ZW7ATp+FkHvjbYKCVT0gjJHf3E+z0xc+NcQRB2g1lw3mJRi7u1?=
 =?us-ascii?Q?x8PiSVkVNPjxsyiTjpoUP5Lrj96JyotmQJaLHlyhGeFZPcHvwaDZ/KLcChcd?=
 =?us-ascii?Q?gr3mV9B9wjGffRAOkPkT9gU3mlVR0F+KPCaaRpJQwXtCxJhUnFEiIjXl4QUD?=
 =?us-ascii?Q?oirM5NnaHYFZJIp+rhT47h33KME0rsCXWV0MSOdRFcGvWljW7NxsboRVNODx?=
 =?us-ascii?Q?b7BjCZMobIyZCsjEGk/s6KDRYntYyC2BZWQHYJOZK1fEnocOcSv/RbunMCR8?=
 =?us-ascii?Q?u/G9z2wP6zEPC67atMQtBSU3LypZ5+Yz565rgheH3HCgCtefENb02zbzWugi?=
 =?us-ascii?Q?+YtA33BTUPi9ydhtq8tdZst4mLpDfZowpwV422U8weQPhUrTPnDW4DU4oAVM?=
 =?us-ascii?Q?cBobgcY1iKoqMwh0GSEC/kRk5+ozjL9YTkQoYbUk0TpObQnwrvOUYVXR8ldI?=
 =?us-ascii?Q?9CZChRFXrAIGhzM+Xozixgc6TZXgQz85MtNDLjD/8sxTMImJO5avvwYxOkV9?=
 =?us-ascii?Q?kyIbkMNuMYSJCWC7KqttypirJVAGwCTZzjgQ9KR64IT0hShrhhagTT8igCFf?=
 =?us-ascii?Q?nOmPstfXIeTmPST5J8NZtFEL1jZ08aY=3D?=
X-Exchange-RoutingPolicyChecked: aWBCaG4L7GWm3GJapAJ3+7Qv0JmzUBCMxP3ixJPpXY1r9VB+G0gU7flrL5SKerBrUsOCcpycYaCsyDASksdPXq8mr2Yb54tpSoEScZ4372QyfVcR/LvPX/dOy183i9uzrg8/yqbtX+PuMafxW1UQSsaIVIGlAHtZcvU2SfuAzECZ5ncZIgnoMtmmpjcL6rs1yaVWcqn3UjH+qgqHH/oBaRhzhAPQyAgm5OHcMGXaIKUhA0NRxejQcBuF0HyCMn7hc0MYs0tg3qndIPbYSh4DF6KtnI0LBWTok7DW/WKM92DPwxLGCnNK+INhkgp5nftApBCXEkZS6Luj7gibxJ1aIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0426d9ce-3d96-4a99-3158-08df508adc96
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:24.8869 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MOsg1WYNTy/Fa+IkXpig4Kp32ZORQg3+HB1DESIv6wDuO8knE8CycOUJuYv4uIm9GWonkUXQ7/dN59R27aryr6p9MrPb5+JmCaOL/Fy46k0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4898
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

Convert the wait_for_atomic() in handle_tlb_pending_event() to
poll_timeout_us_atomic().

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout, so use a 1us delay. The MMIO read in each poll is
not counted, so a wait that times out can last longer than 50 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gvt/mmio_context.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gvt/mmio_context.c b/drivers/gpu/drm/i915/gvt/mmio_context.c
index a93999ba8092..ffed5987d8da 100644
--- a/drivers/gpu/drm/i915/gvt/mmio_context.c
+++ b/drivers/gpu/drm/i915/gvt/mmio_context.c
@@ -33,6 +33,8 @@
  *
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_print.h>
 #include <drm/intel/intel_gmd_misc_regs.h>
 
@@ -45,7 +47,6 @@
 #include "gvt.h"
 #include "i915_drv.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "trace.h"
 
 #define GEN9_MOCS_SIZE		64
@@ -398,7 +399,8 @@ static void handle_tlb_pending_event(struct intel_vgpu *vgpu,
 
 	intel_uncore_write_fw(uncore, reg, 0x1);
 
-	if (wait_for_atomic(intel_uncore_read_fw(uncore, reg) == 0, 50))
+	if (poll_timeout_us_atomic(, intel_uncore_read_fw(uncore, reg) == 0,
+				   1, 50 * 1000, false))
 		gvt_vgpu_err("timeout in invalidate ring %s tlb\n",
 			     engine->name);
 	else
-- 
2.56.1

