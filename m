Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43F4606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iFruR1hq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FAF010F9F6;
	Tue,  8 Dec 2026 11:59:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2890D10FA11
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731168; x=1828267168;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fYzqq8My0cNfody7fckwvUOacVU8RNes6XtXfLLstT0=;
 b=iFruR1hq0wkGpNrXut1YHxDBTvOjURItXVrRzlf2UJ7EjeLK0EYzVDSQ
 jHsBgMyUrJKk+lqGABZs5+7UzDTQoW58DjGhnij8r9IcGdwJ06Ps9wbbc
 ft4mu6QFzm21jzErSU5STdc3GbuKJdalYyFFTyGmGteBMc5DSdt/0w0Z3
 TkIHwpNtBdJm/8JwOS527ttmU8lD/zmYPpfAjnG1kubgpbTYEhUKkgqGq
 jNKf+S3bJsUe6MCIvvCVaHT2ql+Qj62mzc1PyODE4f5NKwVJkimPNZc6c
 Q2eR4MhBpJlSTXVbU8vNO6x6LhCOnjoAtBHOJjfF+wcrq+0p8oTgesQ1W Q==;
X-CSE-ConnectionGUID: rDzfuwf5Tl2yX0OvlPJU8g==
X-CSE-MsgGUID: LZt5cK1sS5Cdii0+QjD6lQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582310"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582310"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:27 -0800
X-CSE-ConnectionGUID: XtCz44bQRLKFcPr5XyoQgA==
X-CSE-MsgGUID: 6s0jokBtS6WZHSc5ZzKPtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557558"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:26 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.69) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xlj96wUkFAU4qVaVz8XA4qFAtFnCNjG8x0J6CRB7fsJDeipWjLafMH5uXsA7T02w086ey8+ECSxTCXOo/NEWRCXKZAlT1IXAZoWCMTwApD6vawPeovpCh8AZ2dLOP5gshYGTa8xkHadMnRMPcXkcXg1lki9FNys4lM0lJB8Di1ksoQECiL5/rPF9aTwDxkoPdvxiy4y6Z5oEznvR1toXuFfJ1wY7rBe0aBfn32h7l95trRrJHlQ3thOf8Dq0dDwRjQadBSGvxQUDAKIZiJs7kIlHpvlv0BY2ErF1pABNGMLUR0t5R1Af9jW4lqdVlHdNsVSX5AF5qksMFMV3dFPw8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fYzqq8My0cNfody7fckwvUOacVU8RNes6XtXfLLstT0=;
 b=uLxOoGSkrSNPZ81pI27QYj/AjvNZ/ihfWsPLc+kEcFfW7NklLCYvH2SKl8ms+qgZ89nrD0c4K4g2tG5+Pec3VAfk/9A9X+nRMZJctCJwy3irKsgwo0ExUpCrhI+sqPRUzph7Z0WVirYRr7REtunHVUGkNrD27us9ArXV/ifIrZoI4JCNgpA8GZN+MNGxzrZ6rG94bfA90ykFfE1YUyMEsVtDqgO+9gxH/7gM4kDiNVCVKCLEoi5SJHJhjMVq48t+HBMZv25sixL+qdxwzc/+mgfQn9i/TMBfKHnALqgiul+c3PzWzTqeW86tCKPP0GqW0qWea0fcaZg/1ImFh/pydA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:24 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:24 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 23/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in i915_selftest.c
Date: Tue,  8 Dec 2026 12:58:39 +0100
Message-ID: <bd3e919df67b5d3a45f7533d689f9d8e89fa44fe.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SJ5PPF8F93806F5:EE_
X-MS-Office365-Filtering-Correlation-Id: 6931aaec-0101-4dca-7403-08df5522b391
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: nFA4NseMQg3Hqr0jmoWiL4HMZ77X0opCYh51XpciNwFfAc3MZYrZgsGOH4za5FXqIMVwNz1n9Uvi1JHXhjhz21whwPbO8sYL+PM8ofjJ2ao64cvMbpErmnS9W4LalI3nU3J0HX93hk87Q+AnNwevaUwk5u3qknhu4OHFD41d3meegLSrYc6qegOOOmx8WXrzinnrZAvQL+izrSfZWa5w9RL0J3ZwSoaReHykPkCUXNOcFQ7rI+dKIB9WDt0LA032t9aAOPos+2rGNgSPgoanmX/74XT9QxWktfKEfidqS3T2GKggZ3W56zizSSiB18SudwUHd/WW8GmVTMYo0173tvLy24DuRttQOZndCsN4ck4Ox/eKK0r962J2BXDHuyToSZ6POMV8tog7rzbdT6fwPHQqelaCoPnR1Oqvds2OaRsRi3A7mqGo9FMlD2uo+LJTTj81A/R8gYIwtlkOeep6n8vN8mZPu0bEc6ugSJE5EUSQ/ZPtE8LemOtLoFZBd4bnHQmXU+UYzYn3FdhGIiptKaI+VecFJtfgveNwwBX9yCwgw826GSiGaS9Zm2KXlxZxxPmmW1IvVJ8Ho/PpSBGDoPhk/X+CU0flGwiFmz6o8IO8Wrd2TYSpNxwxM/JbY6lcNBUzmsLslSio3sZnGpiqQw6F9wojwSuMpSWfgZS/ZrE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EHXGBcR0EegW0oLdUybcgq06FyuN2lPAw4RXnJJJhiL5yu+zRVaUnEykgEob?=
 =?us-ascii?Q?0Zp2KWvCG94kpOOoZbporDDDZ9XtoF/HJgcmo51ioEMK7ha/F589E1fAFssC?=
 =?us-ascii?Q?Joz5nQvivmEa3YwjBsmNzV21U/pp99XUWJS/pYmL3jvu7W1VWWAQgbPp0bVJ?=
 =?us-ascii?Q?fBEhVm0Z6ZSEhWHrslApTbV1g0ZO1au6RNqu6g5z02DlTd46g8x3xmFAejYr?=
 =?us-ascii?Q?LrF44OTilKzlSF2ObHKtwALM0Y+D5nE0qXTsxFqalFVqDdqRbCn1f8k8Puca?=
 =?us-ascii?Q?toMpB/StYLYrVTF+1JuXsJxrLFLFI6hEmjLR448iZJ7xkwIIZ0o6ry8yoxf2?=
 =?us-ascii?Q?izEJI4UWv2fo/JKkSDwnHXcPaNAc5qEl8LPzv9Cu26iPBC5zbPHELID5GlQl?=
 =?us-ascii?Q?zn8dYduoddzjN1lcTo/UonWF+RfJhWk2Bpje/4+Mx4KtH5Jy+NU1NtZVUt2Y?=
 =?us-ascii?Q?EfCa5wfftdUZvBFuCyNSw9274ldRy1h/+0hKJ3C3IqEPcRnT+TtVBi2pVB5/?=
 =?us-ascii?Q?12E3I5lua9lbxN3sgykGURIBXxjViNC3DER8qT46FuvJGHD7+HmrNzD7puAk?=
 =?us-ascii?Q?B6UJvZ/imAvXmovMieI6tbC2QTjnszFwKj5qvT9+JhQ3IH9w26tfbRAsrBOQ?=
 =?us-ascii?Q?F1kswLq/Q8m5tL9nyP7jYH5mZZXjFjZ5N0N//FPUU4zWlHFauT11cVpckr+E?=
 =?us-ascii?Q?m/O3iCsR9jMkb20SwLFigvhlcPOGgmrtxAeoMqYVKEj2mKMRd+BdG52hYHQI?=
 =?us-ascii?Q?4f/iDSmtE8fqGNGdMYXUxaDGtKIFe43FLUEtycEA6He0YE3TmOcC+g4lsbaa?=
 =?us-ascii?Q?BSOE4/NCHmkdR/d49pvIwww3UpcSHjIO9eg10Zzp0TcqG42gsOnEMzolbfZQ?=
 =?us-ascii?Q?0GgS/XtMYYCBi3maSJypk+qjJnbsACFh0OnWmy5UFoKcDgfjfSKRlUx17IVv?=
 =?us-ascii?Q?dgRtZsbBIoGDpivgxZT8QUmLQskJTH0VtMVpjGvVqDmRU3+Hk8uVCXcRNjo9?=
 =?us-ascii?Q?JcEDMDNQZIkQlW0sowr0KYAPcuMd7upGL8Ce0v9K7qlzo8EYVhBPyNwq0Akb?=
 =?us-ascii?Q?Dy7IQ5/0oP88r/4FTc75eti7oRuDfwQlgEQa3aTvG3LXMYnC+nEORWlhi0f3?=
 =?us-ascii?Q?swhykLKYPV4U1kS6IZyRDd9ME159IEADgwYDRC0b/CJvcI4V/W2ix5s2BbpE?=
 =?us-ascii?Q?2qpLalPZIKM9NI4Zpsg/aj+S6DaW/gpm6KD1ZJxo5exLjlP4qmSgIktKzJwb?=
 =?us-ascii?Q?s2GLIQDQ+aS6jq+EmXuwBFavHElNe3aqW/5hG8qNLAfolquO8+bSZ+7ZYs7c?=
 =?us-ascii?Q?dtWTvD3ZzTy0pS51nmtPHemeDfeQkrbqV8WXOD7hQacXzyGxAxtPuXaaZrbe?=
 =?us-ascii?Q?qH9aB3EclYAXClvErkOO90H/sbrZF5mLvrNJCF9B5Xl51f/fBuq5nNOTGyMA?=
 =?us-ascii?Q?cBTUZEhabHVXsVI9cBFaqSOz4GXSM4Eg2FIklvnl9hGmmyjRzjTMGoLsJA9d?=
 =?us-ascii?Q?0Wq5Hnd2BoVWmFZy3FPuxHv5JUDEHzBoGb//gcke/2eFOsqmHYT02AG5jDc+?=
 =?us-ascii?Q?JtwSmWvc8pIuc6U8sh3upXSlmTPOZPdQ85Q6/MIoWqkoR90yL4SageQQLIWX?=
 =?us-ascii?Q?hU9vHy2bRVoA06zXQREEukXlo4a3F6tFhXMgoIGnxtt6GEErVKrZlopR00Cm?=
 =?us-ascii?Q?k2qK4MZ/p4cVv6WxPs5URyuubQ5HCxlyo31zcFiLzpO2aUy+blp+eITM8+1h?=
 =?us-ascii?Q?S4mqdc69QcpG9u5KQQPD03qaGNjojow=3D?=
X-Exchange-RoutingPolicyChecked: eQCq1doq9SgDCzBRCHupgTJXOF8CSBlO6wfHM1Do6CovCZJQMGgZRBLgqLjD8h47MKIJnHuU/ibQcdmr3Xrl/ONHDzblJdoQHzh0Hj/614/B3wKUMiBxVHYtHbDQirmtj1jUpRQ637H2xE0F23J92uvpNm7Ll9GIj3GPvCvCbUqHeeHIfYA4A+BT5ifbuwn4VEuPkwe6H0yxwe3jpfjGMd/l3AkQ0C8HOCm/Mdx4hfwREdEpLbNAfqUrIW5U71y2E8Cn3XvE4pGsfxtQQGhOcJTmhK5YjkWeEo5QCbvND+EAOolhmHdtRGUBRUB9ZNYwBUOPp9ZaAk7EFgRhsl4y+Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6931aaec-0101-4dca-7403-08df5522b391
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:24.1053 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AG8qXPZUa0OUCOiKzR86jvRFxItINrsDC3JIt6dBCmxKE3nBU5OLG9NPqHiuBWs5Y7cDCTs6hCm0bgnBaZDYdlHyi08mTb5sfXeJRtFLhck=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8F93806F5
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

Convert the wait_for() calls in __wait_gsc_proxy_completed() and
__wait_gsc_huc_load_completed() to poll_timeout_us().  poll_timeout_us()
only takes a fixed interval, so poll every 1000us. The waits are 8s
and 15s.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/selftests/i915_selftest.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/selftests/i915_selftest.c b/drivers/gpu/drm/i915/selftests/i915_selftest.c
index 3adcfdab75ae..0845fee83bd1 100644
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
@@ -151,9 +151,11 @@ __wait_gsc_proxy_completed(struct drm_i915_private *i915)
 	 * firmware flows take longer.
 	 */
 	unsigned long timeout_ms = 8000;
+	bool progressing;
 
-	if (need_to_wait && wait_for(!__gsc_proxy_init_progressing(&i915->media_gt->uc.gsc),
-				     timeout_ms))
+	if (need_to_wait &&
+	    poll_timeout_us(progressing = __gsc_proxy_init_progressing(&i915->media_gt->uc.gsc),
+			    !progressing, 1000, timeout_ms * 1000, false))
 		pr_warn(DRIVER_NAME "Timed out waiting for gsc_proxy_completion!\n");
 }
 
@@ -175,9 +177,11 @@ __wait_gsc_huc_load_completed(struct drm_i915_private *i915)
 	 * both components will use their full timeout.
 	 */
 	unsigned long timeout_ms = 15000;
+	bool done;
 
 	if (need_to_wait &&
-	    wait_for(i915_sw_fence_done(&huc->delayed_load.fence), timeout_ms))
+	    poll_timeout_us(done = i915_sw_fence_done(&huc->delayed_load.fence),
+			    done, 1000, timeout_ms * 1000, false))
 		pr_warn(DRIVER_NAME "Timed out waiting for huc load via GSC!\n");
 }
 
-- 
2.56.1

