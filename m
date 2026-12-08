Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83FA606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FKmtO9z/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 475A210E6A5;
	Tue,  8 Dec 2026 11:58:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5B5210E6A5
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731123; x=1828267123;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=n34z6ein2ZOvonOXsDKxjQvOukOj7fcBj9+PpOzvKR8=;
 b=FKmtO9z/4Ct73BYpzIEzxq0SoRSe0deNo8Mt7feOB2ZH2hZ4uy1UePbn
 iCSjsL1Hz/PzkFIj/JVmqrIKMwpStY7BRUm6QEgSGn4i7nrorYG02aj2C
 uEgvpNmfcI0CJKlsl0yxsdyuEYS6amV41q411LKdDOpHlKgN4w/C1p2J9
 yIPzbOdqjtnVsQ2Yej5UkAJUKSZT9DT0OvwDKM8lTyD7aeq13+rdlV6XI
 T8wlbSoaxV1SIg4jFcHbJuHxf9FMyxFVMrwWAJ5jsAXwP5+33VXX3cIlE
 5TlvXDr7/PUVIWFtdcT/9jL2yfsAEm/B9j0Jj0XuyddIviajj+J5dJxat Q==;
X-CSE-ConnectionGUID: pBaAJxOWQ6+PxqLpE/535w==
X-CSE-MsgGUID: ZXdGGaSUQAKUCJAjaiM32g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5717221"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5717221"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:42 -0800
X-CSE-ConnectionGUID: 6sz6jdBLRDqm8wBRz4dCcw==
X-CSE-MsgGUID: LgkdgCKvSZKj+tVHxBNSHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15503157"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:41 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:41 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.18) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tcBLnavq/TzBeR6zv3kJ9hUyotPIR7pFmH8Ss3c6sD3G6vthbKMybnO0n4Ir26GlFUJGZjVOs7mH4XziRpWg5Mz9ncILsjpIhP8c0CvgA4NKu0O4xsYVHOArTTwx2q9wZ9AazuVWcMJ/DYpQ5/Px+CDdR6uby+KMTMdCGyDbRH7M/rC05kSTp6fpyKFS/K/0aklgYKVnTOFMIMZ07NSXaZpkGjo6NjHmJ27XUvhyTMk1x2YmL3JfREA31Jr+x4XbIk11mMe58xwnL9q2cWKx+DYGWGhIjjmZZuE9OOczltrrQ4Y5ZFTwgus9u/kGGW2j+wlvswRLaQWEE7/GqQNUGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n34z6ein2ZOvonOXsDKxjQvOukOj7fcBj9+PpOzvKR8=;
 b=XmZohOUq+9glSxy06etLgzljXZcvBgmEAVQM4mrj7IjoH/DsbPFPhzhUM4ircCtMl55byhkArXNPhpUB3VG01GUgjrN3AW+ucQ+MScQktChpKc0TdEFCXv3+WPS9FOBB41uMYSV6voJi+2rNjeNyM7S2pBTHMsOxcJZmHiZXaDNlwqlzkA6P4KDrgAV2M7S6UmYdATvegDbD8KXEYr6iKqs93sewb2brk+xP3urxuNBdQZyMWbNODc3pz7H0dmX2CG3an+o268yQdW/jwf/KCAiJI1SSWSHlWEug/E0HHpMF7gSgyFPeSGMk+jGMCmb7PyI1mkQk3S4ui2Cg3SvfKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:38 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:38 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 02/25] drm/i915: Convert remaining intel_uncore.c
 wait_for() users to poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:18 +0100
Message-ID: <1e444279e8cbcc6637d81f58230aef83e497306c.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 247ee144-4d9f-4799-9b0b-08df5522989a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: mZLdPdoKc9CdicowHWL/81OrQCx4gr0BR4aXfvBki6z/ZQclCncOCKFgDsS1h/eLbixpCxCWC4TfvllSbaZhbWlAaOrtgAEajoi1HcF+C3gc9yYQESUBmOG956NnlXUmULTbIKwDdNZufnJxrD0/RdXwUTdzrig3QDfaPq8NXC5PDh6a7hXZO+z7Jt6zZFNjqB+oQmN/IAtdI510CrpPOjMO3znBArVSlbNNFDrE4xTELdOOBBVrYU1P03SAwhnvOOFHsvVWFrCiNRu51JkgG0K5SxUtytOr/peDdW85eNRhQgcfP7Daz0V+pPDcVP3PKlS9RTevE9mkbE0l7JLhQcqv+5Axr01s1J0xhIrZvt2jdhHPJBu5DAZfCTPqrb8zaxyDl9lH74CXQGrcugI1Cu4E+HtM+Akd+13J49qcAnTBix+jucEgIIacW6jTZ5TT6aQqqfqcKVRG5pGxRO242zr/3WbR0sD4BsXaqfp2lwk/mhJ7j+XpujoyJCTE+GbP5DzQZyz3lh9TXKYCqzt25ZeaaibfnMgNGvm5Q+ZBCm7atNwe9e2w74+bLFEtPEnHyrEVQdPEDNgcRdxmkXEOgRWNBIT5qbqCu2nyZISjVfvP1LltxxH46ewDtecia3PrBBs/8nxtTqlfkhWuL82GY6rYUpUY+Z8ExdA65wg1QUs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/P4GwoKK8IN5QlHpdhpyeCEMQb3RlAJ1tv48bNhZeKsWKQYvxm2+Tc8ppuAb?=
 =?us-ascii?Q?8UFKbLM29fG5tpcOkxplipyR29N9i4IgwAAL/3XpWeKTLaPAM47Ec59AiVr1?=
 =?us-ascii?Q?xAPjlxoW8lTeEP1ocE2uLvd4QI+PLzHNBhWHVnIbi+Bhy4CG8MegVbTytkPr?=
 =?us-ascii?Q?NuNpsb6TS6PUtkhER5MQqyVwB5JKrU/LA3Eau5fl36TSgtneuV0wV2h2dzzj?=
 =?us-ascii?Q?56fgAV3IWAudVHT7QphQi+kgWKqNhBnYL2wpiwroxcWwHaBlutRfg0lBFLq6?=
 =?us-ascii?Q?YFXi66yEEO5kHdEi0fXN06DM/Vhn9vF/PTuH/s4fMfeVrHPme4EygUsnIxiz?=
 =?us-ascii?Q?/jFL299nT+dSXjxLQSpstWS2x39We/k1gy/2MqhfH/Uu8SxnrgNfP5kwaAeA?=
 =?us-ascii?Q?CF2MKRRNo+XjfCdYjTW1ST7WyTf7T8KNet8Z25XR6+/0bIb7p6iFyThEYfPt?=
 =?us-ascii?Q?hmbD0pUlggSUR4jFkYpZJFp8LKTecJFW/2OlP8/St661kjxymkUKG9TLaeou?=
 =?us-ascii?Q?WDGP6gqe54iT5fBC9Ojv2QD2OahlPPqOnTgMjILsODhzSMsRcWSVbB49dNpe?=
 =?us-ascii?Q?50lFbYP9QyUzTNLc2ji0DeUO2syALLAZqLi0HRZaF0l7m385TuhDTrwV0Xco?=
 =?us-ascii?Q?0MEFoVQ/VICTijyFoVH20zm68mC0bs/+XWQDG4xnU4FofrEtDcnzolqb1CUh?=
 =?us-ascii?Q?CfzjQ3p0ZZMZPliDHQlBMhiML3CI+oSnugXg6dHcEHxT0JKevAuH/XvAtmJK?=
 =?us-ascii?Q?TD23hbHpTfnzxoSRh9n12jlzrZBjAd6Q07BdkdU5nnqELjKB6qhUnSmM85/f?=
 =?us-ascii?Q?cuIAxuXmFVK3yectaloqM7V40JW2YkLsdx2yNVHjIcbarqPKlUCyD/Zw866n?=
 =?us-ascii?Q?cK8ZrkwmDS4kZAppUqszglDvesFAZBWVK3pBLekthQ3m4bMckXJZtJy4GbsO?=
 =?us-ascii?Q?IZ/S9fcvSPF8xzWPZupkcIi/VftHv/a0PLXDTKjQEjkpnjvYCujZX80k6iE7?=
 =?us-ascii?Q?AogAnC89UldwVVskY55hu+Hh3o73um06nk2LJoCRFxvflX67xPd739QNq3e1?=
 =?us-ascii?Q?OGCXhqcBhPwqT8ndopQQ+jUIUS7OUCPsAq0wfeMic1tl9EX6gBF9VbH0oUnx?=
 =?us-ascii?Q?qLd+VtboUGTBC29+8zu4meHEG0EOlggBPnkoPYEpLZOoQrx+Y57FjxPtRzJy?=
 =?us-ascii?Q?ADveogf+Bo7yZFtanNlF5Dft1e7JawEO+cVxemXwX+wEfO6qOrRK2Ifh+Wku?=
 =?us-ascii?Q?QuiEK/ZAYGi1tU197apsjfnHQqLfculhXu1y7vMm7kv/Eawk+5DVh/QXxgV0?=
 =?us-ascii?Q?fMmbrV/EDPkGmdONE0Fy4r8dDTpLWLUdbEQvniqXmKcaH5knGJUtxBDMTDbj?=
 =?us-ascii?Q?W/ENbviZErnxFGz8CpwcuNtdFK5b717tQx5r1KgyfAEZer+yDHeTWI7TNxGX?=
 =?us-ascii?Q?n31Iu/YCp/TodFOKtAREimasJpE6jM7kIJ9nSY73tGTysF+FxZNXHfwyw9Ol?=
 =?us-ascii?Q?QWxlxGP7JAWndrhpWTFAl73ddbm/Ou0qbYGtsDTlIQhuIuX3i/6Rw3O2jhpV?=
 =?us-ascii?Q?xxLeK61opCe1+ZXFuHVxBMXgfEmYwicEWN5AFExQaHW2wuTPynPjITP+MBG1?=
 =?us-ascii?Q?GC0YJ3DiYJCXdpbmvvWGzS3g7G1hjRd2xGfe39f4+YbqFG916g4WBeAzSvW0?=
 =?us-ascii?Q?fB8EHyZJKtTEdc7jTexwaPmcLnasvaCFU3JU83mifoRbVmETrewN4wdKTGJx?=
 =?us-ascii?Q?VQWOOtcUecBoNzY+VWpZHtw3HZ9Siac=3D?=
X-Exchange-RoutingPolicyChecked: LCWaCa//clvVWIHyAOAc8GN4lvZPXLKTd/2HkidqeVTea+0c68Bj4ckdtiF3LFaAmekAUQoiu6a1euvaDIz3/HfVG+cdERetNmfCRbyypkXAMfNtHPmQr/dQWGc0sidgfo8aQ39+LrDkYacOAe8j0SIbLcvOCfTs9v7CO/qjZY2LlxfOIiR45QypnAc3rz9kvN7WFi9kyp/LPglatpqUe8a/To5dwnHpFWHTPPrxx/54NpuXnGR9Dvu2eCq7gcdUNkA5Y0iTxcAz5oBda6Fh7XFPLvkPdoYaWP6og8jvYKnCh52M8sjJMDl+uwsJmuZMIv4qBtrVR15h/98yAj7Q9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 247ee144-4d9f-4799-9b0b-08df5522989a
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:38.8139 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O+LFDOCS18JKmu6+05Mv5/bajfJ6hdvylhqSKw+lfOzY0pBolk6OUMi0aHzyg7XKyndseuakImk+D0iIQRjSdHuGKQFOhiH4rXqSphlyroE=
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
 drivers/gpu/drm/i915/intel_uncore.c           | 27 ++++++++++++-------
 drivers/gpu/drm/i915/selftests/intel_uncore.c |  4 ++-
 2 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/intel_uncore.c
index 29cde8897302..73d7307e3c9a 100644
--- a/drivers/gpu/drm/i915/intel_uncore.c
+++ b/drivers/gpu/drm/i915/intel_uncore.c
@@ -36,7 +36,6 @@
 #include "i915_iosf_mbi.h"
 #include "i915_reg.h"
 #include "i915_vgpu.h"
-#include "i915_wait_util.h"
 #include "i915_mmio_range.h"
 #include "intel_uncore_trace.h"
 
@@ -132,8 +131,11 @@ __wait_for_ack(const struct intel_uncore_forcewake_domain *d,
 	       const u32 ack,
 	       const u32 value)
 {
-	return wait_for_atomic((fw_ack(d) & ack) == value,
-			       FORCEWAKE_ACK_TIMEOUT_MS);
+	u32 reg_value;
+
+	return poll_timeout_us_atomic(reg_value = fw_ack(d),
+				      (reg_value & ack) == value,
+				      1, FORCEWAKE_ACK_TIMEOUT_MS * 1000, false);
 }
 
 static inline int
@@ -346,12 +348,16 @@ static inline u32 gt_thread_status(struct intel_uncore *uncore)
 
 static void __gen6_gt_wait_for_thread_c0(struct intel_uncore *uncore)
 {
+	u32 thread_status;
+
 	/*
 	 * w/a for a sporadic read returning 0 by waiting for the GT
 	 * thread to wake up.
 	 */
 	drm_WARN_ONCE(&uncore->i915->drm,
-		      wait_for_atomic_us(gt_thread_status(uncore) == 0, 5000),
+		      poll_timeout_us_atomic(thread_status = gt_thread_status(uncore),
+					     thread_status == 0,
+					     1, 5000, false),
 		      "GT thread status wait timed out\n");
 }
 
@@ -403,6 +409,7 @@ static inline u32 fifo_free_entries(struct intel_uncore *uncore)
 static void __gen6_gt_wait_for_fifo(struct intel_uncore *uncore)
 {
 	u32 n;
+	int ret;
 
 	/* On VLV, FIFO will be shared by both SW and HW.
 	 * So, we need to read the FREE_ENTRIES everytime */
@@ -412,9 +419,10 @@ static void __gen6_gt_wait_for_fifo(struct intel_uncore *uncore)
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
@@ -2335,6 +2343,7 @@ static int uncore_forcewake_init(struct intel_uncore *uncore)
 static int sanity_check_mmio_access(struct intel_uncore *uncore)
 {
 	struct drm_i915_private *i915 = uncore->i915;
+	u32 val;
 
 	if (GRAPHICS_VER(i915) < 8)
 		return 0;
@@ -2353,8 +2362,8 @@ static int sanity_check_mmio_access(struct intel_uncore *uncore)
 	 * If MMIO isn't working, we'll wait up to 2 seconds to see if it
 	 * recovers, then give up.
 	 */
-#define COND (__raw_uncore_read32(uncore, FORCEWAKE_MT) != ~0)
-	if (wait_for(COND, 2000) == -ETIMEDOUT) {
+	if (poll_timeout_us(val = __raw_uncore_read32(uncore, FORCEWAKE_MT),
+			    val != ~0, 1000, 2000 * 1000, false) == -ETIMEDOUT) {
 		drm_err(&i915->drm, "Device is non-operational; MMIO access returns 0xFFFFFFFF!\n");
 		return -EIO;
 	}
diff --git a/drivers/gpu/drm/i915/selftests/intel_uncore.c b/drivers/gpu/drm/i915/selftests/intel_uncore.c
index 514d2200751b..f50734283fa9 100644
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
+		if (readl_poll_timeout(reg, val, val == 0, 1000, 100 * 1000)) {
 			pr_err("%s:%s=%0x, fw_domains 0x%x still up after 100ms!\n",
 			       engine->name, r->name, readl(reg), fw_domains);
 			err = -ETIMEDOUT;
-- 
2.56.1

