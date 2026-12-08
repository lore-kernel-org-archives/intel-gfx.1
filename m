Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6110606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RrD/7swS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F4D410FA03;
	Tue,  8 Dec 2026 11:59:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8B1610F9F2
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731140; x=1828267140;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=24n5h3/FpVgRLXMmuqUDJrdGgXzojuqNG3Jv7L0iHbs=;
 b=RrD/7swSdFwttpLRh3SG/HYmczpO/ny0S9l28ZczWd/3a5PzlsY4j3dP
 V+iJC6DWQL+xg3hR3YKyFVMr1fXb37jy/a/LB/yUNz3biNsd0lGqWaXzW
 CJrrevoARYB3Bz05X5CRpGx/LRe4lU815Qi1TgGJRFycHX/Zfs2E9JBY2
 7DyiO/z6yXfdVUnLlYMXAtgqp+9N96i+RJXmwmSF4i4HqTjmdZtDZ6DCW
 igZRnduAvQ1qas9gK2sxpQhMol/iZwM3uSMtuCMvC+2wQ1KYZyD9o7kad
 44hh06YycP5gdNwjIvuycyxvaQOsQrWAvJY4oze2NFKUO4GZTDWcHPsJc Q==;
X-CSE-ConnectionGUID: LDhWTb0wSBe8CQgwyFk0Tg==
X-CSE-MsgGUID: Q4ZmDlXZSkWqTwFoGpgm3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582203"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582203"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:00 -0800
X-CSE-ConnectionGUID: g1cinuxUTYmSk5Az2pvwTQ==
X-CSE-MsgGUID: 5hyuGFvxR8OK/BZvicb3Sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557439"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:00 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:59 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:59 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.16) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Obe7CMCtOQ6QSdOuTfStBH36JplZJLlD8J0GqM4fOMWjOU953H+FvXXLS13/N6qBhF8uRwJk+2q4KM8FQOh+kvf1qnzsEs9k+f7zYEN5qrfoqHoQZEKBFDiqq7tl8OXi99oRdqaQYVri628QqR7MBmbL/C1GOBGlT71pEkbymoMVL+xhqHbAA5A9kKw1t3lca6skEql+wXZb/tmo0wWxSkeG8SWbjtk2otacugPjOeEeYQbR7B7Lzeb29MqYG80PhkQWqYy5JwSOnRmYeRHz9jSk5lLK1rKS29DPravYFKCDy6yj+XvQ0olb1DyR+X86h6Zy+X7d+jdqtx8cplrK1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=24n5h3/FpVgRLXMmuqUDJrdGgXzojuqNG3Jv7L0iHbs=;
 b=HK3WBptlpontp+HlcO9M1FvxQVQbc1T+zIeYn1XbRhJKHZWJpYI4DWjvXnhsRI7Rf7O/B2h4zEvjS2E22tPdEr4Hi6Ua2y+GCbJSibQbWA96OGHhWUh8xkg5Hu8CEvOWFVjqJQFGYLGwLUQ9WV6XOKjYWfRFZInvvCdfT7+E9X0YQMTkDX2RZa7pk7SbWAFbTAOAR96p5XyvWSU2NHH3xbHC5tSKvPo0x48uMl2HlzIx89+4IU4YuiytxFCfsq7wJN8zVyZLjDpC06m6Yjaahv8zzB5l30kUo5x8XfvsyPVqBhASJ9FEhALd/H8jzHoCURhPXrg04Hzk5sVLd6uQ9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:56 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:56 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 10/25] drm/i915/huc: Update stale wait_for() comment
 reference
Date: Tue,  8 Dec 2026 12:58:26 +0100
Message-ID: <4fb1f0f0a5ec548b494c012e9e087b28dde71e70.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 7255679e-e1a2-4076-9825-08df5522a33d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: pQUZvvlQiErd90EkQLP00sXgh8S9aZbtCMKtcF0EYzSlY7Cx5kaDlxaLYECxaPIMBiDH//6MgT0qPSdH+Y7wV2ivwlzskpQfxM3DWvG2WCFK3+jhyYLmGq18uL1XKmR2u5pQeIMabeBJ/obAkj8syf4DLQH1c1Br7+16IITzeQ5beJ1TTAIz6t6lgTA9LN7xnPq75eVkvdThaJAB4v04SkaqNXYL4nSll208oMYtX43O+OocHt4gUoAEQ99wJ2K8LBz26AyCcZ9rkIDxLL4k8uizV+kRbtgH1VqS1/fegAhIHRxPKksjHgfqmoCz8j+jEjXKGIeoIZD329VOFcAZqi3cMgeeB0avKPerVlvZkLi01ojB/q7MVt2qfAhBRyy+9/yEmPcqSIymIlOThpyOk2o8MqE2WucQB5who+8qDLrztLlLTAMj55Gq0nNlzvpSImrzUYH7kCUBC5ZR3qXqeJv30HXqePRpZgYSbgOUTKq/If9JBD1F0eYyGfEx+50RQ0oIL/MMpxDoKLCxthYpMyulrl14Wy+lQ+239LxqQb3A96cOka/aGCNJpfH/uHpK9M4vnspittIRZzitpm5fF+AfAR0047eNM43C0Z7iteNhO9zJFX+Z/h1ksjkVYZRXxqaqEgBdI1f+zWFv1OBg6uen/c3tntMERS0zWpGKqng=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6OG85sF4dxaRBOfr9AWv9m2Lb017X1f5rur2UvdL2y8tJtZeXJv5DVDKD1Uf?=
 =?us-ascii?Q?uoLYLJiRVwNxjfru+ndDc1+I3gryLLACcvptec1Nn5kemtdryZeRcAIw1zQh?=
 =?us-ascii?Q?wCKIYnW5ydzVyqyWmRbtb+ZUgDu96FhAOggD4+CPzd9rVYXQnL4MPDsVt53A?=
 =?us-ascii?Q?McQMI/aInsGePvScS+tVzJelcbAJXV/+b2CEwMF9ZlqYo2h3tokHWPsjULwP?=
 =?us-ascii?Q?b38p74RoYJVKVQX7WINABYCBpfQutD5wFMXBHJccGtu0PaYfWPdQsetrZh4z?=
 =?us-ascii?Q?+etXBkAB48xGSyCnZm42ZkOoECemaD0ZbluQazwKY3FF6nedYxJwOYl4PUx4?=
 =?us-ascii?Q?hCqyZ+r8SzPT6Vte18BY7HQkkXEINnuDeXEikiPgAHH7ufyKiVErRBjaB0gH?=
 =?us-ascii?Q?ixEAvpgBMkPhYXICoepEnpbTwZK20s1MyrtZp/RWTT3+LEYi149p2UCIjXTn?=
 =?us-ascii?Q?lZc7JguvcYLwWU0wk0zGO80vbavpQWDYZIwSVWXtz28AZLEapXdo8WXr454R?=
 =?us-ascii?Q?R08H3TzEPAqgn62VBAm5xKAmGRaJDR8yMd00AWav965tLXvDFQqcAELghMpm?=
 =?us-ascii?Q?G+oxvtxvJVbiDPS6I6Gkk95DsD5nLeAMTXueTRB0wLgaikmTyO1S5n1OOcAg?=
 =?us-ascii?Q?IKkVO+odGzPWK+iOAj+fI74xRxBa6XtDWJczhgZSgQVF40UYAjZ2LMioivQG?=
 =?us-ascii?Q?HLnij8FgLuBPXgwfAaWCVI3laGgAc7qPPLaylZUssXrKuHImR0zze6Ny3daS?=
 =?us-ascii?Q?sMAaEA+3+CQzEc02r2TDW1d2Q0BEf1JT4v402OOsfpJrNh8SmClEjwXTKhBO?=
 =?us-ascii?Q?RgHXoY9fN0S7Y1umF49DhPal1OaiLj5Ojtp9VVrfjyaHajUdRL30MsJdFxql?=
 =?us-ascii?Q?akD2HP7BhbiK1fvhdbYxKB5giadeCBrfBM6Qo47oHL29BYKBmbpM/Py56/D+?=
 =?us-ascii?Q?5ZdMTPfbmQrOi9xJaXfEdcZgiHMCT/rgyNnghWurE+riGitbLfyATstX3nKV?=
 =?us-ascii?Q?8vu/1jTyqbzM9wZzfeUwtYHu4o7wYc4Erp0QIjnqriA2c8Iiwo4yp8KoEQDy?=
 =?us-ascii?Q?G1Sw0BvARioNiklorSd7uiFJpeVJ+5Rmct2Ud23dmYc/UQ2j8zqSsK6aenAg?=
 =?us-ascii?Q?fhC+i9APqmUSRbKCBELifDlSBaAmDAW2uGPnQ2yDbHjBYMC7e/q6HkFSCcDg?=
 =?us-ascii?Q?xCTeUuIcUOay7mtmXFaJX1DidggvNqppFLO8376Ob5hJTUCIbhlsQ9Us8H30?=
 =?us-ascii?Q?eAbvGNBViemCNNZuMKAZjopFmfbYJ5BuWi0WA2AGVueAthU0SC0FnWphCsFl?=
 =?us-ascii?Q?CMzMiLGt2CQSmZwIX/V/Zu8QIwJDXA0Qt01zJgrp7HT44MFWO5h4WNYWywtZ?=
 =?us-ascii?Q?DMuKCaUN0f0boHcsUx71preTGWCniSrCvYA6ESfI9Ia7BSfwYT0Y0ES7Tk9v?=
 =?us-ascii?Q?d5nRyZtU5fx9DWpop1d0MnnrME6lvKt+on8UOKcw9UmdhyjpZkE0kCoun22q?=
 =?us-ascii?Q?g3gS0C9OrwNgKcj6vebElo1L0V1apqFn2U67RjGlTh5Ktgi2Ai2pSUjIypd1?=
 =?us-ascii?Q?7V5kxeTe40mhZpnC1uIUuunfDWXZQmroc0mBl3pIGCGr3mgh/pLQxkMD2veR?=
 =?us-ascii?Q?/DoBRIR4U3MW67U+xkgcp3VDowtFrAOPyXM3bo/YxXrasbzrzaV2pX3YjA6n?=
 =?us-ascii?Q?EwZyrLIrjUO+YOZjXsYqX5BaZicFZ5GVEhw/+FmUM73+RtSYdMPKEPt8Zwlw?=
 =?us-ascii?Q?cK5tAiA2eo+uC2sxsCHCmAIWRuQicr8=3D?=
X-Exchange-RoutingPolicyChecked: huaFv8URznIL4yQunKlsnLVhR+YFyc7Twz0rIg6qDM01GJDB6H9ZGbpCQLF2cwNwraBKby3lQ6onYD6XDBiN4AUNE3t1AVI2CMZ3yBD43E/r5sFnbnV/7eAVBsnnleSDviYFpYMKPX5YhuJeZnaAo+XdYmGsGBEvfJ2tlZLX1qExm3didQft/RVDB+TRNxAnZ30LIRzWSfXbxjGC8OfVIH7tZhPGR4y6uHdHPvNf8nLzQBp9d4UroTbaW0Z5blVvNWVQ/+2L54G+61kHjjco1l73iZ5H9MhJGpkREhh8IP74I8wQBQWk/Ysa3x0CaXLjVAoT7i6koEipHFECwiEWdA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7255679e-e1a2-4076-9825-08df5522a33d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:56.8516 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AThbu+/wWUYS5ykLo7g18haUeyMoOUSwCjtG1de8KimNPFgV5bTf1QGPyI5hfLyLPX6/2Ooaj0jyN2IfV8KrX81YuV/h1vCfxOF7bzc0+hA=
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

