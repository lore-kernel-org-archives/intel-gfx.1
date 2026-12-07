Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC80A606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XY/UcuLP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51B4910F306;
	Mon,  7 Dec 2026 12:33:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9853010F2F9
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646801; x=1828182801;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=24n5h3/FpVgRLXMmuqUDJrdGgXzojuqNG3Jv7L0iHbs=;
 b=XY/UcuLP9xinBopQNZ0/9Y5RePSr7vWIeYhvT8DOBkHTPkciLBLFKaNP
 Wn1EE4iVnPvarGviojHnbZaBiTub2wn/3NbS96jS2Tqrv3QlbEnM5BY0x
 qDlYaZh5NM0LrEFIIuY8ZD/k6H3YumTPV5NyF+BU7K6GrKkgxmrGZurUW
 L61zY+EL5aylcwQlUqKxlykMg/zAfxdpUPVsLUrQloag9njvMaInl8O/W
 sQLMfX5hj0FbUXwc82XieWx/X/fSemK29yhPMtTiUiMtF2PWmUFpReTKC
 +CjXUSB0BK1kZ+QMf0I5QIvXxaTBlwwVx6SSgOWoa+nBp9MraP9ylXjYr Q==;
X-CSE-ConnectionGUID: NKfMra3iQ6CRJ/5SDLkM4w==
X-CSE-MsgGUID: S/csyoaBRPiAo4QdyeYk0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5657437"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5657437"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:21 -0800
X-CSE-ConnectionGUID: B4pJ+Bm8SWy8h5BEFp5/3g==
X-CSE-MsgGUID: PSCHjmEAQ/2CxuemlnsuCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14493448"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:21 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:20 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:20 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.4) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CPgR0b+wnHswmPI+/2hBtB0hdECi+xZ9Oyuu2CblQiYQt8AtGLLi/jRiZttkpwA8U3SQB8sRS00q8BZ1Vr2oguMrApmsE/KHAVuYNVtfVFQzK1SE4zNXTPHqbackoPfsTW7uqyWv+FTEFRTveJ7AgEQuIdniusR0R30u4nckcVYbnQGD5gBYKhfu6Ewt5cLWXNaVJeYz8hY5gddt1PYpvZan2Gck4S+91q1ZykCS1cWG0EL7eKuHtOCKBnFe07R4H2AIWvfIRAB4/+msopSegYuIngu6/sCkahK9PdgAXb7B0cINMFhu3acQdaeKA6waKhEh9cYSX7W0iDntnC7Jcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=24n5h3/FpVgRLXMmuqUDJrdGgXzojuqNG3Jv7L0iHbs=;
 b=k+ELv9yDLeRIff38x72emurcz/rRBwmXvCrI9li7QQB9PHtMs1k/0QhzLmG82WQIMpGNGS82fj1QNMRFCPr9Aja0/FJVugSYT305POk1oInaX2++frih1CG0IP4QA4iu8/xMytjr6jwZIAMHNF5eopSCuPyGCysvAtJGbqwl23BxxNJxJZwy1L2laW6iXMvOxqDkhsOl1GGlNrFKK9q4MlCClItX7rlWmWeAbD7fAM2gh1frZDW5+4g4q3sbWQjfgsYh2Y6dPNgmllqqvEzbcKIJ/9hkR0b9Gi+xNZupcgZp/BRtaSLDtJtv5UpkqdadbYTi6Ny4+bNbZZu/uKQz1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4560.namprd11.prod.outlook.com (2603:10b6:806:93::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:18 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:18 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 10/25] drm/i915/huc: Update stale wait_for() comment
 reference
Date: Mon,  7 Dec 2026 13:32:38 +0100
Message-ID: <7a1b8189bb96b09393e7ce4dd0325891b601acd7.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4560:EE_
X-MS-Office365-Filtering-Correlation-Id: 37eaed10-7f9e-42e4-f6e3-08df545e45be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: aMFZC7x66/XsmzqZtBxaA/Fhgf3j07oGMvqxeAEfkTk9zEpCwuEVLuwtLu7rIZxFfSgx1nLV0ZVxuEYl64WdNjXYr/MS5/m2SpgBb0uRD1UH2FxObpUybL+7Hb57XXpuihhlZ8orx6SsuyueZRKHo/RbQLSoFvfrss571d9+woDNRNTGAozcW0/m8GIBqZ1Fs7QHZWvkjusJAijw4qx3y7IbwDudSDJmP+jIuCVcjwNxE7S80VS3tasIGQ24gheovWItJtzE6SCp/3q6j8Tjuqucpg53VxaXWular1ZmnKl8n0TueyQUtIUO/SsjZqXhXj3nlri6HzNb4XfgTh/bF/HkTu/2pFjH2eM+4b/2y1yeul7Af5cUZycTbWBe66+ANq5JWzeiAVyje8J3IVg9jeBNIqDKHc2sVCMsDuPRKrU5RDqH4VLQQ3VJ3NjYU7HtYE28EAfL+/8qJBH1HvNH6gIjbZHIE72Lvg9AI0ibXqyv+SOzMpX+QpkjkuIWw4MzmIE/f4lqECNzCGB1NpHXdZ/CUVixfP3SiA/IvHqhqUHFGEJ+8xbCv/xcyMER8mjM7x41DWPXy+IXAjyghqY2+KAx6BH9M7SlTO2YxpAsszM7HRTjcolzsazcrnGq24Of12hpmjF7XFTL0Zm/eQntP8QQrhOPPHqHm2L4xQ35C0A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7eOm79/42eF0Z9bK65kX148FRDZ/ZBAxc0WzEyVpCZm5Pc2SNCKNmH2Nkpv/?=
 =?us-ascii?Q?TXtUybRREsvkbxuDIIo20489ftqv/YSIjjm/xFRZMZTc52kQcq/EvTrQn7Gj?=
 =?us-ascii?Q?nMBjnrhjQBIYZChzA9mRwizNfLXisJsUZX3qJgIQMcQkCsn/9XzkU7d23dSu?=
 =?us-ascii?Q?aQPWatLfcTFDmdJQNxyOhyTMebBi+QtvM7z2ZANrzlPH/bSLRt2TpKRMs41X?=
 =?us-ascii?Q?fD6U8I2w2aBAK9MdeJ577qRciGkzq2+VGvMEvD1aFkMdp6BywWz0RhfG3MVv?=
 =?us-ascii?Q?Ba4F9mLVhaVC5IjU2yyXI6Si4IJ+WyW/9jkbnYNCkdZ6KeXgLOZFYOxtBbPA?=
 =?us-ascii?Q?BYtzM5boxI1kGxTTLf8f1JsI2xDnk4sASyuSpuc3zpTnFP0fDhDM+uOen6e+?=
 =?us-ascii?Q?Wo3L96QiIWxUx9lZB5lNQCCNGJ/jn5kFnOz2U9BPi5U3mkMiOS5ZRyWPom/z?=
 =?us-ascii?Q?DpSd3tyxR+pYMXlL76EHQ1v4WDFOLej9Sk/gTQYSaexLDgk3sZPGrUleTpXc?=
 =?us-ascii?Q?4GieTeVf/qVViRSVLHaqVtnVVnFOhMpkc5jx/Ugbs8ErH1Bqz7HB0XqSXRTQ?=
 =?us-ascii?Q?+JNAAyVISeoeC0hJNbSZUtEfG/ZFp3LKd/BmNLSXXzZXRVQ258j23U8uFMUQ?=
 =?us-ascii?Q?AwIF2qwK7jQNmcONv/wV7ZQUyNqdC9Uo4roXcGJuzUUh4127Smegj0OT453s?=
 =?us-ascii?Q?GYM6baXQNFsiQOJmPlH+ya3KfgrDFEsJfiydLH/94wxghxS2dkv57J9H+pDP?=
 =?us-ascii?Q?BALPyI/r4Aw0WgCVGJLN+BWOhXCKI6kuYYyuagCMQOKRPxM9EfnWZ6Ix2sN+?=
 =?us-ascii?Q?n0fkMMvYofmt0v5UBxLom+adrrz49SBybIaEgfhV5owOJ5w0k3/ggjEEQwLN?=
 =?us-ascii?Q?iPZHfecF11EVtzfcSe89Q0akAHfW7w2UyVKhQdZOAmy7yWDDQs5oMPojMXAa?=
 =?us-ascii?Q?SOTAHSgnNjYYslfDRt/weRfW+9fuDuTbcLxviLHqVvIuA9qs8AjsnEA7uSCg?=
 =?us-ascii?Q?IeN1r3+MreRKFuzopGAHPzt0KYaH61dNzUoEMB3VHCxEOUhXXf6W7DHN0U5Q?=
 =?us-ascii?Q?YTgC1zFQXZdnK3ldLzTVh9K4ofktOCmxx76V2U9Jj2FTkRgesBibxl4ay4/W?=
 =?us-ascii?Q?+a3+b5wsb9/I5OI1RDJ/mFWHnfumTiD1RrsTcNNyhypyL+DVaWQjiGNzPM5V?=
 =?us-ascii?Q?qnsJ/SB9Fj4kASq0M6mI5iOK32lHz74evAG5BUVMmrQj12iITRU83XX4zD08?=
 =?us-ascii?Q?tKeQLKcPX9om08hSy2niZXQXU7TQjOeTpv4SydI8XUjCQDDRZWy+I/XCj4c4?=
 =?us-ascii?Q?QSLMAMmHlFqbi/nsTq6ANnsQrARHqAxaxbrPNsKR2aM+1CqXmFgwzhfSNfcT?=
 =?us-ascii?Q?Q6nU7XnbBAn1Y+W9eMlPgYFrzU9lKp83PRqzkUGXeJMkD507gWXlqwUuzufz?=
 =?us-ascii?Q?uplVz+daFGUzkq+A735O0VUyYtl/A9tvisxc6yD6Kelmk7x4dMPG6jeVOnMi?=
 =?us-ascii?Q?IYtoW4X9Hk5QvfthYxuWJUasc0NzkaUDo9tnZNiC29zDxC6vOJLNKkWNc2W5?=
 =?us-ascii?Q?sYK/qmLUasRfCaBi5iqemcax9aAJf3f06T5GrJs0kSvEvNOUcBPj2+GQoeap?=
 =?us-ascii?Q?rNgGEBjU3pMx9Dc5bBAFTtCd5Z92qqCLVPsixR/skgU2tQowYuixxCJ9GQrG?=
 =?us-ascii?Q?JAg6h0Aj9Zx/cLfm6pCzdt6KE8aEfn4WtKGIskjxjNlOsAsFe37d3oWxWQ+t?=
 =?us-ascii?Q?ljaTFExEDLHItQwSvKn4llAz9C5TUao=3D?=
X-Exchange-RoutingPolicyChecked: Vw1IpCzd3Zvw5MJUQDDFFDDLGw1fcNe+oSRvU2o05EfrP5vL/FvoqBcqLq3WK8hZnp311/zkC+zSrVeFp++cNtaaU2UEZen2OO19Z435eZ/yemy5g4NwzF/cFsd3aN5gZ0xtJ618kv9D50x2iYbt6a2rRJUMdEXQ7LKO/FwMbdPbLSS2aft3e4SqyW7X9DE0lPtDZlS+AESa0tjx/D15XumlxzZNTIfFKp8bYta2LyQ1LYInC7HIGckTf/C6P8my/DlSbmAABzwTbHM8H7GDYM/uj6ddOEPA6KYpP27bkl9l005/k2tcy+4NYb9aV7l4dhUlmeD1PR/e0fiisC4l7A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 37eaed10-7f9e-42e4-f6e3-08df545e45be
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:18.6209 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UzOH5QqEAC4ZPBxZQ8idjF7CCMu/+H3vsuMc4zST6bd4XcOHTcstLoGzqXYV87CfPKuHSkyIpm/23wGoYrYmHb6whcwCN/N+yzWcOXKWhA4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4560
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

intel_huc_wait_for_auth_complete() calls __intel_wait_for_register(), not
wait_for(), update the comment to name the function actually called. No
functional change.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_huc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_huc.c b/drivers/gpu/drm/i915/gt/uc/intel_huc.c
index f3249b98c992..5f87ea398c4c 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_huc.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_huc.c
@@ -463,8 +463,8 @@ int intel_huc_wait_for_auth_complete(struct intel_huc *huc,
 	 * really should never get that hot in real life!). IFWI  issues have been
 	 * seen to cause sporadic failures to grant the higher frequency. And at
 	 * minimum frequency, the authentication time can be in the seconds range.
-	 * Note that there is a limit on how long an individual wait_for() can wait.
-	 * So wrap it in a loop.
+	 * Note that there is a limit on how long an individual
+	 * __intel_wait_for_register() can wait. So wrap it in a loop.
 	 */
 	before_freq = intel_rps_read_actual_frequency(&gt->rps);
 	before = ktime_get();
-- 
2.56.1

