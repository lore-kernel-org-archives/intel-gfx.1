Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20924606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b5uc0NcI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B190110E9DF;
	Mon,  7 Dec 2026 12:33:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65E0110E54E
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646783; x=1828182783;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=VIWgdH4mE9agL1L9hh9Mce59L+JWlkuzP+1ee3Y2Eio=;
 b=b5uc0NcICTQnuXvMmNNqW02r1PYD7bQmUrIjkxy/LwaDqiVH8Kfu8c9R
 Njtf2cG1pFW0meoeh4Kb4QhJQ4VMA4Pu4Mk5tTBsgh8qbL7YQ+h6YJg2j
 VL2Rz6tF/K2rJ4V9ktCE96wLhRLmcKk1VW3GaKGdqI889fBFKaOWN0zdn
 OJfjZIrNEltLTCICz10MmkJ7DH6aYqUvH8n1uCE1IGBJIarT6Sh2rkxFJ
 WZNTE0H6otBn8V1at3x13om8+2glsGcJAcsKX7hiBv0P0NSir6TxKGeFv
 GTuyX00CwkCZf1Jmu8eF7KGrgGsNcoIqs+8XdMOZ705mKM5j+t6zy8/SJ g==;
X-CSE-ConnectionGUID: tHOCmyUqQV+jMReIEq8Lgw==
X-CSE-MsgGUID: C6xO9AqDRLm4XLkEneA1Vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630249"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630249"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:03 -0800
X-CSE-ConnectionGUID: hXUx7g8DTeSHwH9HKRnkgg==
X-CSE-MsgGUID: 3AfdFIuFSs+fFnfqBvsIUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14936955"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:03 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:02 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:02 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.70) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mlHue22eTI06TIhJrTM4MW9M9fF7Xgxsjx5f7tWma+F2lu9DRNuB8WvayZPJ/ndxchwdZxOCvkwaCG5gzLT+7sdh7OXqk9nr/ohjwFATaVmr+BVoyyVwn6pyT+IGKEzK3kBNVf6XTagFwugzdzZB/n0IhaQueSqZq06rw9Qj/Z2MZZGe4f0rOcDxaFha/0Y08HzqND7bRFVuXB6RVrdC61ndTOzs5HOv6uCr4zORM/yTeVAbd/qBEEx5kHdeL7p90x6fQbc0ePo/Wpw7KPK33Hh009p8UKP7bBfIiP1Xh/jCyJBbzHKHUcKA9NI17smfXW7NLV1YwO8PHnhIgeXqPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VIWgdH4mE9agL1L9hh9Mce59L+JWlkuzP+1ee3Y2Eio=;
 b=hwlKPxjdq2tp7zdGQCRTKsVy4vpnpwMWeTGZzCNdvika1wHSN55i49A8qdNHC9ahSZJPHc0AxS5/Db+Dy96bg0V07+4C0NotimM9z/EtL8uuqpIPGZr51kM9yj+BT69zcIg/3PKMzvyAeooOQCegRcvaqifGUZiOGmo9dGNGV4mZKtMSEvAVob3tUrxkSNadR5MHwrG+KsjXSPhSbNV5H/gNoxSNnDyvKWDBu57BaCN/K72+XYkQa7DeuIOL8h8Pi5I9P4ETS5aOpv32/j2i2QDFbVqcnITcRtACKxXTGPashvV3IWAzt/RrRptmdZGiD4ONExET1mWZYZx8L7TyEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:00 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:00 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 01/25] drm/i915: Convert wait_for() wrappers to
 poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:29 +0100
Message-ID: <1fd2f3d293021eba13d40789151cc42338a2ef99.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: ffd87122-c8d6-4cd1-be8d-08df545e3ae6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: bnnL8YHSlVopMj4u7CjxRWwD7gy/xT7ZBrY6tX6+eb/D4twbpFlTQ6XcX+t+M9LygIksxQHVZmeKneWtuhVRcLwpHHVaQSL8Gkd6ZfP5FJ2Zvq6CMJ4gRguu4dUI7SHXBdV3R7EPGYu3wNret8q6ttzSwJzqDAytfe4B4skfHq7ncaddaLezi+5vhG8qbRyq5DdycTnx96RQX1omRUZ15Jnb7oOmlO1ruLvYH/azID+YwjL+aIg9pmE0Ktx28zvKYq2QoBpGWnD9k64lHlmgzfI6l7lb/scW6feInBEQRQrgANtioSLlbn+Ll3BAmAPm71zQpm/golb+AlJbo8LEni5UimMRxQ5uGUEobUoDFuv51yWuGxxHhlo0j3btLjOCr1vM1L+CxR7dPp60rXJblJiv8pYo8CMgE2WlQxKvmIXx7ccZ5dDR+PHQ8wNX1UtwUF9t8MNPexqFvQyIwVxSqFkFS/LY/T5vZ7zK2J182hGn21oBb67Fy6mJIbEmTm2y3rV0JwEnk6zMRqgpRnoKbUHjwHushn1iKsMNzJeqE8FD8eBh9HB66xov/Zku4OUYZGTod9480sVBNYuKRJXFruSNK8FP1k/BK7wJiMG+4zEefTKOw0YGsqO0m0A00fikT1+x8AKX5d7zClDyTJY2Ak1GxrnWOJ5/C/cMxri0mI0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JNBB6a8EgrBOObdw6xF+6b2tvrlsZrLvrCp34WR7M8ulAuD0jqtXmV/1F7VB?=
 =?us-ascii?Q?omMxMGjtmso/EuDeFwcxqcUPAaeEjjSEeVaJP9Rjk7eBcJX94BgGVC7UoR6e?=
 =?us-ascii?Q?EyT/VvcOkeV1xewSvyFcpKX26yTs97RNDBhGluDDeWKzLwjMIgFpVHA5xlbv?=
 =?us-ascii?Q?8vGmxAbvZG1N0P18nvqIK3czDuIBQUmFHsNOJYArDmKbA1BSRzQ1EW5eMQMu?=
 =?us-ascii?Q?L9xSdciPZKg5g4BCcRD+RBQML8x/8P4lqp30vtJEQAzrhGoi2yELpZa8RNNH?=
 =?us-ascii?Q?G2JRjAQE1RRJGS+p+I1620wRng0Hfw9pJMTWQBuCaMbXGbY/JzDFGCwdA6dE?=
 =?us-ascii?Q?tATcml2cRGic5LZ8l3WkCs39KhqcMnq3qPc6+UR8o1uhGpUQw1kKPQ2Tizt5?=
 =?us-ascii?Q?LZSYgtdur23inMDRxIawozrhgCkgNIxP8ruBRI6q5xcM02bUXt7oietZKE1k?=
 =?us-ascii?Q?zQEPVdYrh9a0nyByXNu/nwxMsIsdg2awm3Dq17pts2SiSDSBNXfN8PyHAyam?=
 =?us-ascii?Q?vV9MKjJ1SvCd5F3zbpbT56foZLlSME1Yvv+veuEfeIzThaSCfxAD9I/ogtTE?=
 =?us-ascii?Q?CvsmnrH6IqYBBo7XIlAYJ94+zbRRPMa3h8Y2Z0983ck0dWkROwjI0mcKf9Wd?=
 =?us-ascii?Q?AhJ34CwtCovAarT92vr1w5J0D2YWWEEbZoqtjpbqj6koWn6cbZlZlLfLJE4q?=
 =?us-ascii?Q?I452KgsWoUOe+T5OMHwQHD6y+O9uwSnCn4xb+Lj+vIp57Nojf96cnDNNSCoF?=
 =?us-ascii?Q?fR0siuAkOKbgTTHqSSAgP9pDqFETKR4UcahA6DBvWeWjJTJECWvhinsih1my?=
 =?us-ascii?Q?HBR3WWJEnPxhSBqpwc4ok37fpk6zMfiNX+/Qrnfkmc69IeZdpgiC3YOP4S3T?=
 =?us-ascii?Q?4+pEnfY6rRc9TCmm79nplFY2jUVVKUT4weQ/DUX49K4Dg9HsybaazddiyUBS?=
 =?us-ascii?Q?UE5MnyjHxtkS1U7R7DNp9mrnR0vAMqAPI7NBM3EiblaVyZYlhMIiFtbqtUko?=
 =?us-ascii?Q?ZfJRwRvxEJGJtpND0+YC+IbxKKlkcLqzWqzBhSWsKx9K5x94DMhoL8I1MFJD?=
 =?us-ascii?Q?Wo4c6vviOpebGRaGz8ej6BstnoIfrC8iN2bckfchnF2ubkwq8wPzoF3YAPmd?=
 =?us-ascii?Q?34ClSH/j8hRZMGwYbxEWkrzH0c9BnlGL6ml1V6hdqiiJoZ6CKvAVDziRRKxS?=
 =?us-ascii?Q?c/h5c05z684obsTS29lOFM6JfcPj7gMMr+CQfk7DelkJeKn04K561luFhw9Y?=
 =?us-ascii?Q?2CkhoR0vV99JO4FLFjIaNQkFKZ6o4UtyynUaf4L6lL2gPR2yZru8e8YVqZI1?=
 =?us-ascii?Q?qIR+M4juAOI0h4KfdIHgWELFjrMoADx898EFz5M5F0Ket492ZTOtfms3V+w3?=
 =?us-ascii?Q?+Qa9tmKQhulo8EVwsTv75UALQHQUB8EEhbxGLThA7bASwRDRKZ6Ji8q5VwY4?=
 =?us-ascii?Q?TWJTInf3MirjnvrjNxKJCHPXXzd7E1eDkNVlkKFYAsXLIXgOPsQjYmN9ukU3?=
 =?us-ascii?Q?rSe/IFdbTSfmQVw37pHpA1lkioPZuYtJjS+CDp+JTClaHaL0BCkMGUqYaCbM?=
 =?us-ascii?Q?3KrLI14WC5MQyuVuSU2qkSQydTZIV7jo1OoVXJNbba1QYlcVLeuAu1edy5mk?=
 =?us-ascii?Q?PcP8fFIf4O3i5CnM9sCZTgHYfP1SamlR/lHrF73X+dqj9JFsbIbHRmPVBHKs?=
 =?us-ascii?Q?1isjFOe+grnDoRYr9GAKGqW7j5J3e02f6oL97Ag2RMYqY1Yt0kf36TO420hs?=
 =?us-ascii?Q?eCu+sZj5LRQc9fwR6uDfn/SIQouKWfs=3D?=
X-Exchange-RoutingPolicyChecked: VHuVtN89EUH8iIguJrXJvriaN3ybxP86a00/86Z40lLO7VK+HkFCBkrZ3k+QgkMET385ZsK1JhSiAM5y58t3UWckIgZfgNe7rnITfinUfJjTzdwFeSvfXuxs4NGEwIPt1vKSLY8vD6F12tokmOnX/TZvHs8JfGBoGx07petF6it51GF6A2Gn+euQCwXcDw9kjCDEtvICER4sqDjRJjxepnCrYP7KMy7reQTtalk4foqmXbySN/pWJV4l6TEgFy5kfShfJnFxbMZ/sF1S4QesaQ4o0FLZ5BYFoQiFHiBiZpHsteKLpaFSNw/Yoi7Aqb/IALOxiprvSZqr18qhmfMKaw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ffd87122-c8d6-4cd1-be8d-08df545e3ae6
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:00.3678 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 89+lbkcQMp2J1GT4E/TqTkIOGHUO/R6+20zDx5bxUkxrHx4eC8y7snip48LPpHFt44eXs3AWUziM3plrFNLkVhXDHOc7x21icrrNXT2emAA=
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

Convert __intel_wait_for_register_fw() and __intel_wait_for_register()
to poll_timeout_us() and poll_timeout_us_atomic().

The atomic fast path used to busy-loop and measure time with
local_clock(). poll_timeout_us_atomic() has no clock and only charges
its udelay() against the timeout, so use a 1us delay. The register
read time is not counted, so a wait that times out can last longer than
fast_timeout_us, and a wait that succeeds can be noticed up to 1us later.

The sleeping paths backed off from 10us to 1000us, but poll_timeout_us()
only takes a fixed interval. Poll every 1% of the timeout, capped at
1000us. A register that settles shortly after the fast phase is now
noticed up to that interval later, instead of after about 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/intel_uncore.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/intel_uncore.c
index 170e83a8c9fc..77dd1bc435ba 100644
--- a/drivers/gpu/drm/i915/intel_uncore.c
+++ b/drivers/gpu/drm/i915/intel_uncore.c
@@ -21,6 +21,7 @@
  * IN THE SOFTWARE.
  */
 
+#include <linux/iopoll.h>
 #include <linux/pm_runtime.h>
 
 #include <drm/drm_managed.h>
@@ -2761,7 +2762,8 @@ int __intel_wait_for_register_fw(struct intel_uncore *uncore,
 				 u32 *out_value)
 {
 	u32 reg_value = 0;
-#define done (((reg_value = intel_uncore_read_fw(uncore, reg)) & mask) == value)
+#define read_reg (reg_value = intel_uncore_read_fw(uncore, reg))
+#define done ((reg_value & mask) == value)
 	int ret;
 
 	/* Catch any overuse of this function */
@@ -2771,15 +2773,18 @@ int __intel_wait_for_register_fw(struct intel_uncore *uncore,
 
 	ret = -ETIMEDOUT;
 	if (fast_timeout_us && fast_timeout_us <= 20000)
-		ret = _wait_for_atomic(done, fast_timeout_us, 0);
+		ret = poll_timeout_us_atomic(read_reg, done, 1, fast_timeout_us, false);
 	if (ret && slow_timeout_ms)
-		ret = wait_for(done, slow_timeout_ms);
+		ret = poll_timeout_us(read_reg, done,
+				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
+				      slow_timeout_ms * 1000, false);
 
 	if (out_value)
 		*out_value = reg_value;
 
 	return ret;
 #undef done
+#undef read_reg
 }
 
 /**
@@ -2827,10 +2832,10 @@ int __intel_wait_for_register(struct intel_uncore *uncore,
 	spin_unlock_irq(&uncore->lock);
 
 	if (ret && slow_timeout_ms)
-		ret = __wait_for(reg_value = intel_uncore_read_notrace(uncore,
-								       reg),
-				 (reg_value & mask) == value,
-				 slow_timeout_ms * 1000, 10, 1000);
+		ret = poll_timeout_us(reg_value = intel_uncore_read_notrace(uncore, reg),
+				      (reg_value & mask) == value,
+				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
+				      slow_timeout_ms * 1000, false);
 
 	/* just trace the final value */
 	trace_i915_reg_rw(false, reg, reg_value, sizeof(reg_value), true);
-- 
2.56.1

