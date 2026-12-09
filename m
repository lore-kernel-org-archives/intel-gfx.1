Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D4C606A31D
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G8t9zpso
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E49810EBC0;
	Wed,  9 Dec 2026 13:46:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A035310EBC0
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 13:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796823985; x=1828359985;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=zF9SoQDiH060pYhVmSvTvTf83WCljC8yoIpohWfOcS8=;
 b=G8t9zpsoR5yCRa/M79Pufrv66hqPjaK5RN9Ywa+I7As4GOru+3F02Ysf
 r07+Wot1cCRzDNOQckxkiHHbnRWa7D72CXBzU5C7uxlKCBWUS6jEfuuDD
 n+SooX/wNO7FvUCseE8VyqaEzEw88t5oXiEsV+SHvgHgMia9yDs94q0+S
 5f7fo6T1RtyIDnPbAfSTWodL4vnSfIZGy9tYBZk/3kTKtY+wBLKP1EBmp
 rNgsIeW+HuIsWhoGRoW5I09M1O68Kjm4v7imoYjriXh/jaBbWTdLGmo3k
 P8gfVIWMALGxHxsPxeNlt6yfYFhBNjHOKTL2QEfwdnfC9jGPoGvEcrxNS Q==;
X-CSE-ConnectionGUID: kWjHLaxnRlOO1vnBXwoiTw==
X-CSE-MsgGUID: aNLZE9E8Qq268kEdTMc1pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5661538"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5661538"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:46:23 -0800
X-CSE-ConnectionGUID: kVzshH2+TbSQuOSyvodHyw==
X-CSE-MsgGUID: DraSCNnPSr+47A4K3tBCgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6768189"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:46:22 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:46:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 05:46:21 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:46:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tOC9D9VAP19QUzrDnvePEI7sQbAjhY/6+LIAkKBKoRZk4ztXE2DGOlI2bR0eb9XtYfDz4pzuc+dy1t3ko+Kw/yz7RS2ImP8m6h4A/xCOxnOrHjs0mL7XYmCAEGfFXPSTadHyT1iyRveiZVfutpE+2iG2/WMTlIu5gSpgtErhizUL+hTBHhyiq1cSz6+3kEF7zfBkrbF12iAS5NaTmpr1v33ncz7xi9DfkPQx9Zg4YyjDRhZ7H1mFwPiOzHfsmAVVKGzGXVcPWgY3hBDohNV06LUcU1xn9xPtPYoi6OvFQsZUzNlG8elzFViatPaKyh3r4uHt+kO10KmLozIUWrjbsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zF9SoQDiH060pYhVmSvTvTf83WCljC8yoIpohWfOcS8=;
 b=xLRxZgORJNkEJxoq0RBigfzFHdoxWtBYV4URgRzu9R95mTbX4bzHkVpIqLAZABB9wL9ruphTcKKxLYKdJavHIZUaJSgrDHx7zYBhwY5R6vGJFtPdCgov67UIuea1kq3CC5ljtOVXIObiUudhnFHilm7swhuQbZnqkK2cJAUMP2c+dyiesPR/8U1m/2Yv1ypNcEzvqqYlxNxiq8PcyfaYlaQ3cH8k9mXcNtcqKGcnS6LRWtPVmibkYV3paTu5FHwBH8tm7yjdH8ha+Dyf5GuzlNmcziI9jvR4Qzu3tRrIAx2cPq7/09ycufi+E3vLoinatNatVo81Jso8zWdPwg4LWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by IA6PR11MB469167.namprd11.prod.outlook.com (2603:10b6:208:5e8::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:46:19 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:46:19 +0000
Date: Wed, 9 Dec 2026 15:46:13 +0200
From: Imre Deak <imre.deak@intel.com>
To: Jani Nikula <jani.nikula@intel.com>
CC: <intel-gfx@lists.freedesktop.org>
Subject: Re: [PATCH] drm/i915: drop kunit dependency on DEBUG_FS
Message-ID: <axlbpbQ84k3wcTFa@ideak-desk.lan>
References: <20261209091017.1371167-1-jani.nikula@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209091017.1371167-1-jani.nikula@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV3PEPF0001DC03.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::316) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|IA6PR11MB469167:EE_
X-MS-Office365-Filtering-Correlation-Id: 03e0feb6-52ea-48a8-e393-08df55facde0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022115727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: o4PUGrKiJrp7fxsGp8R1miW2XkHLPmG1OgOIxJN5L7ntS0+s/uHS7g5QEweGxjAkTocGCaMGu4tOV8JcbU7Rz+f1b6/6OLD6SAP8B0F18S/lI4QNY4HwTpcCSayrteUj7G1Hc60yasFOo7cWdEq/5wUy09OSlBcBumSoYak52OepBmyOA/Qd3a8CAmLYSkxKFyMehmFlF+SA3jqcMS8Ux3OD4jFl8k1DOKL9KroXzXJ1an3prKqonEe9J/tumx6Y/uiMBT6NLjPdVSIfC4Se8glbhUpAG5ktpbiUiMrvpe4qWfiN53fYYIgsP2s8OiMmQb4v8xY42LaZHMwSD9ZWNGhkcxQmLbFFcQVDBMWR4CFAsFQAeGi8+5yRddVxcm8XT5E1tfRjJdQQxPBo6OgdHSJTI9nM4YzkOHTBjf6bDmzHG196+end00s0e+/fqK1zAYO2bll8BFs4/hd+GHHkZ/rmkFSbMHxL3+S9ycKNMkLdcIuzHVmdBbvtM8osycJFhTPMMCwMAtJFi5MccK32Al0LqAyvUQpn9m3tuxX71RT/L2gHzz8rgdE0GcXeT01I36cnifzWKLnjWgaoP0LOnJEXCDbaQGBJ3kHEzr+oU3eViuiT732lJUVraJ1sEJiwPvNDED7jEZZCjmgCPioo1DyLOR3r5XpW37WY6Y5l4T4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?E7AlVjbcTcwSEzujdbhfKmi0dgICY1v5GzzlbH75/G9GsLTGukyI10x56Bqp?=
 =?us-ascii?Q?Y7LGT1ALWEAZIUymDyHDeGvw/waXXFspS2gZBYhMERYYrUgvTn6t9Vgka6xc?=
 =?us-ascii?Q?FHkl80exxEY/j++FjU7XlfDlW32smxeNxheKv5qFmCpafMFwDUofZJNusotd?=
 =?us-ascii?Q?Bu4TUeRtzrjswAIb6SAZtH5jYttJgujDUj9EEM5osYRBBw8ta1LBn1Fvl7+Y?=
 =?us-ascii?Q?T+UjPJEueJU7xkmpyr+mV9mbF1+vAhAm+gYeNPbVJniUq28QN+lsnt8lXE+d?=
 =?us-ascii?Q?3bQtiAHExzg/29UfeHxHrD/inkAa+T5u7jHunodbE3MMp0bgv0LMmYNK6bVc?=
 =?us-ascii?Q?CRvF9H5qo7BrQiyrZF0JYuOUkCDPlB1wq2kPmyL6CZydks3kJv6ctpEH/fIM?=
 =?us-ascii?Q?Wwa4TAE91M3o0qMoh/ND5vrdJsc6ohvtpETdqLv/GdUdz/GMOHEZQXDfbcOU?=
 =?us-ascii?Q?5Wyvdme4rPZtQGGS7jGHGyHDbKFWIVlml0JJDQ1eStW7WhvUXQz9HM3xEYK/?=
 =?us-ascii?Q?grWEmWl3FEcIkrRwZHken3dFoZywuAdNA2n98ieyvdKUkwcuudZbcK8v8zQE?=
 =?us-ascii?Q?kjjS4pHXhDkP6/U8B4s1SmLEg/3Epaw+VnsIA9PsgqWWl3Ufh6HPADOhHb1K?=
 =?us-ascii?Q?xL9t7EEAylqA9FsAGTKK3ADXidRs2CsuE+8vDV7Ip5wp+gXP5A5OA/uyhyjE?=
 =?us-ascii?Q?Js4bTYBa9qIrNi7tFhtC4m5gXBGjc2ThG61Xcx16s9NoVs7/cumZ9Sa221AN?=
 =?us-ascii?Q?kDjE9FO2RpT9XdM9elyJkFLpDnjsMn9CYBjzLe0jb8Vp9jDAq58U+1lNrNlk?=
 =?us-ascii?Q?rKdBiR7GVLJW0ZwRdxca6pYuv7GQVl99rSBwtsjsSrOX3YyqZbLPpFetaUpa?=
 =?us-ascii?Q?J4p58SLn5Khu2DcEmGVgwbZlAC/0HGUsAHsHhaAfqdY3hR5Hzncw99PgCr+3?=
 =?us-ascii?Q?kT1+OEfsg+8iPLbFkubrn6Xvm8l8s0QXxBEueQa1Tgfos7vw3yPYr8ylopeg?=
 =?us-ascii?Q?OfVzxcNgcUSFhRkFFXvIndDUfEZW0PbKbaE9jNtjpcsQQuNeZhsEQ757pIyq?=
 =?us-ascii?Q?V8UrNZ31/OpkdcY5o66xh9lFTtRE/0smU1VbJdYub6di5CeL2btWE7BM7Q1E?=
 =?us-ascii?Q?8h4a1GPfExOB7tqTBaBor/lxMT5VYd/8hVztsyfXNQYt1XlXl7du86TZY6fr?=
 =?us-ascii?Q?sW4XmFwXTMh5ZafLiAkAosoxOyjsjkkbPIAVHjSrW6KIUagNHktPOeHI2Yl7?=
 =?us-ascii?Q?KVy+7H/2Y97rdbdmRqIleQnj1BIFEsAAS9+bvlnddzgm4kmBDRsN3v+d4zUR?=
 =?us-ascii?Q?FqZPXmp3totwA+SI8Tx9YQOkbs+xGqbRYgs+luUKZTf8SlF2bxwp+2DG3ENw?=
 =?us-ascii?Q?4mGhDQnz6DKzRArwAhxAGxXqw/ZWmhwuvgio2XJL1a6cfr5S1yxe/t7zKlUP?=
 =?us-ascii?Q?gd+4ReVk+kOuFoIR7ljciHMp5AGNwRkv/+7mR/br5hwyCer7R1hct3bQiaIB?=
 =?us-ascii?Q?WNN9vcLWroD27FvpVt/EDsHZw3nyDyI4vt+Jl1MDbex4Fptent/0fuajR0CK?=
 =?us-ascii?Q?7C2CjSNlPtQlHPk8ZPVAQDGQ5utGep0rq7u6dHnTNBjI4UYpHnw3y5YAbUj/?=
 =?us-ascii?Q?hIaLE4fPNN2tRGzqCMwOA6hg39MiU9sAFqiYiRrrgCsliyAnRaqi6+43NpJ5?=
 =?us-ascii?Q?+t5HXxSGWAlzD1PwFUCC+DfhHSPgUAHVbHHEFaujhsorQ76Nz/MOic7Hcdmb?=
 =?us-ascii?Q?WViObO/mgA=3D=3D?=
X-Exchange-RoutingPolicyChecked: H130RsgkLFbM7peTzexFEAwlQNsK9M6iNkMb4ByX1Bk0xwLW0SfP5qn/W8UrOcW+EhMkaC3hQfw927bYUNiak2wlMOdM9Ng+LdPPc+10fjKGLaSUrdoM9/9qF3Au4TLqWnxH4Ub1imRU0WnurDF9fkiQlDfkmPyj4koel4eIcVCo8OfflOAvcQ/3PXMXg9HrYoAsL0LoPakMP4WAs7SnFFRo6ozUfUSwWORklwVTrO5FRA33qRw4UTAFNDk0Yfpi20UgkE12OQN/qPyfYW4C37Uw/yOVQ6fYnv0poG9MC3FTshNdFBLeKgQCE3lAwXUW87TyzKbBE+O5JmSa9RvWtg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 03e0feb6-52ea-48a8-e393-08df55facde0
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:46:19.6506 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zeEBR6ANEUEfUyV9z8XfNvow9YbwevtEZTCvNZ7z8jSI3AWlsoImOhfBsIrOjyoer5VjahSLIZZpZgQZUm6/eQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR11MB469167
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
Reply-To: imre.deak@intel.com
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:10:17AM +0200, Jani Nikula wrote:
> The kunit dependency on DEBUG_FS has apparently been cargo-culted from
> commit 1598955dfce2 ("drm/xe/Kconfig.debug: select DEBUG_FS for KUnit
> runs"). The right fix is to not build intel_display_debugfs.c for
> DEBUG_FS=n, as intel_display_debugfs.h has static inline stubs for
> it. Which has always been the case in i915.
> 
> Note that there's really no benefit in backporting this to stable.
> 
> Cc: Imre Deak <imre.deak@intel.com>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

Tested-by: Imre Deak <imre.deak@intel.com>
Reviewed-by: Imre Deak <imre.deak@intel.com>

> ---
>  drivers/gpu/drm/i915/.kunitconfig  | 1 -
>  drivers/gpu/drm/i915/Kconfig.debug | 2 +-
>  2 files changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/.kunitconfig b/drivers/gpu/drm/i915/.kunitconfig
> index 1b47fe62b285..65bbc16df7f1 100644
> --- a/drivers/gpu/drm/i915/.kunitconfig
> +++ b/drivers/gpu/drm/i915/.kunitconfig
> @@ -2,7 +2,6 @@ CONFIG_EXPERT=y
>  CONFIG_MODULES=y
>  CONFIG_KUNIT=y
>  CONFIG_PCI=y
> -CONFIG_DEBUG_FS=y
>  CONFIG_MAGIC_SYSRQ=y
>  CONFIG_DRM=y
>  CONFIG_DRM_I915=y
> diff --git a/drivers/gpu/drm/i915/Kconfig.debug b/drivers/gpu/drm/i915/Kconfig.debug
> index dc43dcfbadb6..4d366d007aa6 100644
> --- a/drivers/gpu/drm/i915/Kconfig.debug
> +++ b/drivers/gpu/drm/i915/Kconfig.debug
> @@ -222,7 +222,7 @@ config DRM_I915_SELFTEST_BROKEN
>  
>  config DRM_I915_KUNIT_TEST
>  	tristate "KUnit tests for the drm i915 driver" if !KUNIT_ALL_TESTS
> -	depends on DRM_I915 && KUNIT && DEBUG_FS
> +	depends on DRM_I915 && KUNIT
>  	default KUNIT_ALL_TESTS
>  	help
>  	  Choose this option to allow the driver to perform selftests under
> -- 
> 2.47.3
> 
