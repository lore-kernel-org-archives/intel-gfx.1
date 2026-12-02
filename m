Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88878606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bfvXoYWT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25C84112304;
	Wed,  2 Dec 2026 15:42:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEEC31122F3
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226120; x=1827762120;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ZAVa1JL9G9R8iFUDbTvM5HasuxPAMmMZrTMHV15Tiok=;
 b=bfvXoYWTe+jwrydCENkxUp7M4tlkl6t3OOS0Jv89WWTojx0+rvLMH5oK
 vQqiMqaz+VA5HFBDeGD/bJYMzbpjl48ZUX66kikXj4tGv9aA+eAc780Kt
 0Fkqror12hm9utsN8rkI2UFblQxj8W2LwsRHiBXFXlIwiL+PQuEiVxoG9
 JOCeAo3WHRfgHwil3PJPGn1LQa267V7OwzD1fu3EGErsOOAhHdd5fx9BI
 cIQzZuFL8DyozgrKOE/41xaXEAbsVhRRTOoOlIBuB6UblfSzrMH80rlGp
 c4d8tFn4Px626c7HxyI71KkWZQmihKJkK91OuDs9W7TqRI/eFVjs0u20S A==;
X-CSE-ConnectionGUID: oPBIojOEQ+uTAIlBcuYhhw==
X-CSE-MsgGUID: nojkdcrhRdmTjmLoAXBQ8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065066"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065066"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:41:58 -0800
X-CSE-ConnectionGUID: IWMiqnyjTmSaxpoNPsE2Aw==
X-CSE-MsgGUID: Vhlulz9FSRG5FJaBOb4jNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772094"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:41:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:56 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:41:56 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.44)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fJ5TTvH7Kb0Ec7oSi4WV0fs5597eNej2P3Q6FbiNPfGO0JTcpMbngWRKVUYz6FzIodJehuYn6Jog8oPE0x0VfEpT6ZJtESniJ+L27oyYNBNnk0Rhqt3e4yEpH6bZbkbDNQlWUvoNT0dZ4KbrQO06cQjQ/491trprSLETuSyfM22ZjNKtEaPy0DX/A8LblvEVPpX9spbfQUDZYyAlnI8BJk+rdy68nqvFE6Kw+3vl1a12Kn5Qbx2HRSdUa1Au3gJmVWjmFEYjxOutec6q2zvfUZA6IZcYmBG89nTK9l2st5GWPwHeLrvWxLAZXOQ/mMkS6MqZpwgnxyi2EHbk1G63vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZAVa1JL9G9R8iFUDbTvM5HasuxPAMmMZrTMHV15Tiok=;
 b=uqi2PsZeklzyPH4fHAZ9Ro+jYJEQgF+5/eR+rtJrNkmFMoaSYHMVaBTn/fG921QFKxzMwo/hoWA33dcySKP67LDluft1H6V/sLXqGIgWTOgoJPsKPRJNzfjwHbLhy/1694suXlFZRp3AnFVfLd9U4iKOpHM6LT5Tu+xpLnggqp/ejI8iGvRAlEHMfgpkbXCasy+TUsKkPbSQQIytbEBShq2hil7cOTQCcmhzt+qydk+jKQY2COtKTYeVW4yR8TfOpZ4kJlntg6aBWGoYRLUguD3QFNwecGxf0xUP224Im0k09bYHb6r5BD7pyPp5Is6rOiqqv35neFCRsByUo7Bc9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:41:53 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:41:53 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 02/25] drm/i915: Convert remaining intel_uncore.c
 wait_for() users to poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:44 +0100
Message-ID: <376420dcb8dd6ace94f448c9ed8bd14bf8305dd6.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: a82da10e-04a2-4aa1-d690-08df508ac9e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 6aYt/zm1o9RR0hPHGPxeyoaNwtsCR5/OnCDFd1aj50OTLZv3oa5bMQ8+eCLNLJOatZ6V2LZWxmtNuK3nzu8FK1sJFN4A9rZzPO46Rn3sESou8cD5zOnqBTfuB1vsyJOZD73oqqXiSMp5+OSLImfkdaISCZWkPhxIbDK/7ntHnTqScv9iCChUgoHPml/ZirQ/s0A+KhKE1VELC+yD8J3c2oQ3oVrWqNHObxujiORzY6umYj8X3zo+PDTS/ixAsiia/LZK5GUSm2scW2AxsPJvE51XMMsYBpbhWBrtNHwrPLAYy1ziwTlcYrJf2yBA/tU2jPEyYyfM+j8OzwmByTo7vn6exY6DpMYsh3UeA8vbAF7MacpIkIzkhgytLITYGbYIVusrBGfUNqtZL8V0dzrpAzrkruw1/eV4rl+bYqAszdfcuUrHoO9x9h4eN/GN+mGO79DuAWYXY3A7iC5Muefv9b78nABpU4Tkbdvmv4hHTSgXcMPJxB22v7tlkLlQlGHQlMFY10dXuNzdjf4Xvg9sBmTQM9XxoONGtrvJb8y8VyeMRDSIa3v3sqZ/UKilLGcuNfbuJvg2DN2Bqb7vnRf1enI+OTc24Ewm84/iTQrBoBxeYxP4mZv5DMFF/2RCoPhY5TZBaryEUKQOVZ/1TKC/cn99zak3GksceitXm3Sp1J8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FHV1jZV1pDBioRFv1CSmF/yDLrSfDeJ4ay7bmnaWNeRCuwrr3ICw0xi2HsA2?=
 =?us-ascii?Q?RhZwL0nvj8s+Iiq9G2jZbNr8wn5IgvB1g1GdXLrA0hqmAdNmPH9+kbUdz67l?=
 =?us-ascii?Q?trYnf8yl+FYJwRZhIRpw0tLSfMqiWxIvBUXJsnd6gvEgphSgAH8NKOchmEi8?=
 =?us-ascii?Q?G1G1kaXMyLOG9KOwb1oQTIpQIQEcWOoaqtwxEWKgREVoYXeqho60cdpBgyrd?=
 =?us-ascii?Q?A6DK3mivDh2SEQX1HSZD22ou8hYO0j+HroixhuPsgRfpHTQC5dkUvyX+lpVX?=
 =?us-ascii?Q?cGtd99g+L00qZLU8ZLCjUcshU6xI+URSDC54efv1PXbwq9qqPUEx6GAUT047?=
 =?us-ascii?Q?rJa6dReVal9fPqsm0nTUMbpMdP+yJ5IDvyVJZd63bPM30+IAWECw65EzNbbQ?=
 =?us-ascii?Q?10+6tJRDOVFGqlH6yi7upLlwfLaXsuDX/2jv3Xi/swqTWmLCOcWMzz2L3S8d?=
 =?us-ascii?Q?nSO5lSVL9E2tdp/xhinOQQoxwDReizotkXHlZqwwoIzeqiFw7/WNsEMjSsYA?=
 =?us-ascii?Q?5PbF9gvbjalL1JyjVMMUDzyksmvHhW+i2qQSb6BXqazA+A3r1psG6zfVnh6s?=
 =?us-ascii?Q?nuFGuBDPO9hDigi/lARJef9bu/dy+gErwHctU2ImZSYfcvkylyY9NvHqKiyd?=
 =?us-ascii?Q?8XR+M3yE95MYiMQljQt0jiNYREpJsqtvM8qIobNlRoYDY1+y4vFIICfyRaFU?=
 =?us-ascii?Q?pjw8x4xsC6XbB1gaB789l/dvH+lNfYFKeifi86r7HyBXZSgJrnncutrQeWgI?=
 =?us-ascii?Q?UGdWX5iAA2Ukw0PMJUay/s89akW4VmA0LPw4r33YHFl7px0lMQV/jinUMtO3?=
 =?us-ascii?Q?lxE7hGCKe6KlQ9L/nxKyUqcYqOW2C+Z2Cuk1Qg6ZoUL5Z7ww3xQtasQWCaWy?=
 =?us-ascii?Q?H/4/zuC8jJDCnSiFU3flTnd7Lfd5r/b5MsiYA5odC8+LIiGIltOPBN2/nHYc?=
 =?us-ascii?Q?JlFvefZzo23QbIqQxYmYxJRPkO4JV68jnk9qFcdYLQCHsZz7wO1bKaF4B7Iy?=
 =?us-ascii?Q?D/4tf3naoyQfSuB4rcWgoXHOvgA6Hkle1EcZaBnAWOeYdTdVceJnHLUPfvqy?=
 =?us-ascii?Q?rQ7UatvOCCu46i/3p7sfbGM5H45MkLaxYBdW4dFg5JIW2qHgw4COTjf0K+Bq?=
 =?us-ascii?Q?cgqDep3gD6+mLBYkOdkwJygIKJeQn0kZneGL6iej9z0U+hoSwVlZEylw6R1v?=
 =?us-ascii?Q?0QCJ3EQiCxbHbfhDDR9tHgUZkU/LZir2zeCS2qHAGvKNt1lc6lvhLDqPCws1?=
 =?us-ascii?Q?m/U25dWC80ErwbUSDGph3H5yM2/n7L9exuH0m1LYS9yq2dPOKruSHdfCjOmv?=
 =?us-ascii?Q?6NyT5uvPZJGxCpaVFcDkfqZAkk654fS8XGNwDraQzkTcvK/lRrU7EumR5qBQ?=
 =?us-ascii?Q?v21OBha817/SoDrsdY7U9Hxrkc7xjG6YNkIwDUH6Cjun3lo8vkyevrMZE86Y?=
 =?us-ascii?Q?m2YCkQXVGWe+hKwApv7EbV71OE69UjhkXiyrGYdG8HHn7d9j+Ne8tISsalKT?=
 =?us-ascii?Q?gSHDruJ23ByxuLCRVdoUyxi2QGPTdgdFaD6BcOtQ1lSB+f1TbqTmtC/HgZ5A?=
 =?us-ascii?Q?A+pDr3A1plQb8R5O6FJDd05MmPes8PlzDmKJs95CEDkjrTtfNaB6kkpCdJJc?=
 =?us-ascii?Q?K2NrKr8rqJgPBtkiWNJCIXyr3JHhw+QRPChPXCeCBQGmHwH1y1EYnouY7DMf?=
 =?us-ascii?Q?Fg+p7wnRDlRNQQSsPgYx83s8nnO2plbthMo4Lv2kX5tWFNtPS44c5XkZP8Cu?=
 =?us-ascii?Q?/pEy2ga7BfbIseYtpR7wSK4BOwFup+k=3D?=
X-Exchange-RoutingPolicyChecked: kAndodznUkrntFBEQf0HunUz+ntJaJLrOzx/6NAT3iUOIA1IkqEJgPzrBNhAWAby3ANFH4L8z6LVimXf80zUUwvFp6UcUhvoEivlhZij0A66DheRr9LTbUyuEucHl8MOJS08S/r+EzomMZgO2ONGFntxJtFGDPCYn4lHjvkjlt0Mc2FHpTxmGzmM/PpG8jLzxkZ53+5bcdPiinlSHkoywFGf0GbilV4+Fw9sCKoHl2K2fOzSf9FbVZvhfIsiXPd3mGuPxWOxczegYyWUCsVVO5W3erkPfn3sLlsM4FznsqdXIbUgwoKzpPabezfmlqZXJ/fSmRE01DHNXmU96+B9Dg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a82da10e-04a2-4aa1-d690-08df508ac9e7
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:41:53.4188 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jl5f6+0A5PCbTLSeZKnE+mOJam5HFXZa+5R1G/UGAHxeD6IuRFqrhQu2QDVnzbw9SX4qZsYWrOaLbaRiJIt3X6ccrLF6ywY6F+rWZG3cgBY=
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

Convert the remaining wait_for()/wait_for_atomic*() users in
intel_uncore.c and its selftest to poll_timeout_us*().

The atomic waits used to busy loop and measure time with local_clock().
poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout, so use a 1us delay. Register read time is not
counted, so a wait that times out can last longer than before.

The sleeping waits backed off up to usleep_range(1000, 2000), but
poll_timeout_us() takes a fixed interval, so poll every 1000us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/intel_uncore.c           | 18 ++++++++++--------
 drivers/gpu/drm/i915/selftests/intel_uncore.c |  4 +++-
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/intel_uncore.c
index 77dd1bc435ba..23837b7277a8 100644
--- a/drivers/gpu/drm/i915/intel_uncore.c
+++ b/drivers/gpu/drm/i915/intel_uncore.c
@@ -36,7 +36,6 @@
 #include "i915_iosf_mbi.h"
 #include "i915_reg.h"
 #include "i915_vgpu.h"
-#include "i915_wait_util.h"
 #include "i915_mmio_range.h"
 #include "intel_uncore_trace.h"
 
@@ -168,8 +167,8 @@ __wait_for_ack(const struct intel_uncore_forcewake_domain *d,
 	       const u32 ack,
 	       const u32 value)
 {
-	return wait_for_atomic((fw_ack(d) & ack) == value,
-			       FORCEWAKE_ACK_TIMEOUT_MS);
+	return poll_timeout_us_atomic(, (fw_ack(d) & ack) == value,
+				      1, FORCEWAKE_ACK_TIMEOUT_MS * 1000, false);
 }
 
 static inline int
@@ -387,7 +386,8 @@ static void __gen6_gt_wait_for_thread_c0(struct intel_uncore *uncore)
 	 * thread to wake up.
 	 */
 	drm_WARN_ONCE(&uncore->i915->drm,
-		      wait_for_atomic_us(gt_thread_status(uncore) == 0, 5000),
+		      poll_timeout_us_atomic(, gt_thread_status(uncore) == 0,
+					     1, 5000, false),
 		      "GT thread status wait timed out\n");
 }
 
@@ -439,6 +439,7 @@ static inline u32 fifo_free_entries(struct intel_uncore *uncore)
 static void __gen6_gt_wait_for_fifo(struct intel_uncore *uncore)
 {
 	u32 n;
+	int ret;
 
 	/* On VLV, FIFO will be shared by both SW and HW.
 	 * So, we need to read the FREE_ENTRIES everytime */
@@ -448,9 +449,10 @@ static void __gen6_gt_wait_for_fifo(struct intel_uncore *uncore)
 		n = uncore->fifo_count;
 
 	if (n <= GT_FIFO_NUM_RESERVED_ENTRIES) {
-		if (wait_for_atomic((n = fifo_free_entries(uncore)) >
-				    GT_FIFO_NUM_RESERVED_ENTRIES,
-				    GT_FIFO_TIMEOUT_MS)) {
+		ret = poll_timeout_us_atomic(n = fifo_free_entries(uncore),
+					     n > GT_FIFO_NUM_RESERVED_ENTRIES,
+					     1, GT_FIFO_TIMEOUT_MS * 1000, false);
+		if (ret) {
 			drm_dbg(&uncore->i915->drm,
 				"GT_FIFO timeout, entries: %u\n", n);
 			return;
@@ -2521,7 +2523,7 @@ static int sanity_check_mmio_access(struct intel_uncore *uncore)
 	 * recovers, then give up.
 	 */
 #define COND (__raw_uncore_read32(uncore, FORCEWAKE_MT) != ~0)
-	if (wait_for(COND, 2000) == -ETIMEDOUT) {
+	if (poll_timeout_us(, COND, 1000, 2000 * 1000, false) == -ETIMEDOUT) {
 		drm_err(&i915->drm, "Device is non-operational; MMIO access returns 0xFFFFFFFF!\n");
 		return -EIO;
 	}
diff --git a/drivers/gpu/drm/i915/selftests/intel_uncore.c b/drivers/gpu/drm/i915/selftests/intel_uncore.c
index 514d2200751b..c80e923b2745 100644
--- a/drivers/gpu/drm/i915/selftests/intel_uncore.c
+++ b/drivers/gpu/drm/i915/selftests/intel_uncore.c
@@ -22,6 +22,8 @@
  *
  */
 
+#include <linux/iopoll.h>
+
 #include "../i915_selftest.h"
 
 #include "gt/intel_gt.h"
@@ -259,7 +261,7 @@ static int live_forcewake_ops(void *arg)
 		}
 
 		/* We then expect the read to return 0 outside of the fw */
-		if (wait_for(readl(reg) == 0, 100)) {
+		if (poll_timeout_us(, readl(reg) == 0, 1000, 100 * 1000, false)) {
 			pr_err("%s:%s=%0x, fw_domains 0x%x still up after 100ms!\n",
 			       engine->name, r->name, readl(reg), fw_domains);
 			err = -ETIMEDOUT;
-- 
2.56.1

