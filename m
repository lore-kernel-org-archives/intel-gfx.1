Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA50A606A31D
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dQOhGu1y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 506071122BF;
	Wed,  9 Dec 2026 13:56:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 867B11121C0
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 13:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796824588; x=1828360588;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=YRliVeK3kJCcsNS/m9Sq7cceBU7v/SRpa3QShIWdFqo=;
 b=dQOhGu1yKxsd4NzQX56cmmklXmhAqN41xr2Xg1jRUkoWDfSqicp+XfRs
 eq+8Kb0bdOxbmQd2ClHh8oYvSLxRpDkC2P7qonJNM7MIChoO1LiL/+DDy
 ddpEo9nf9PUaUpSx1G9HdijTM97JU5YSzksHyv23Y11HXwYqsWm7eXm1f
 fl4kC2On2XABlS+Rgc6t5BwSHZFGaNZpAZ5bJ5LUNbdplXDJiy5YKHFFI
 c2QO8psu0OU7C5PYg4U6t2v0UTSICJSL+5cAUwFy1Aa0/v/nj97jBzXKk
 pbWbMmE4NUktdG3u+/cWA+farlYYd6LmgGSXk3owpFhmm97w+B0CMUqbd Q==;
X-CSE-ConnectionGUID: sAOFlsLxTjmHz8ZoiCDh+Q==
X-CSE-MsgGUID: U85P1qbGR9iOmgMXJ81BEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5807331"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5807331"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:56:28 -0800
X-CSE-ConnectionGUID: S2vX8063RuWo5XPc5mSI4A==
X-CSE-MsgGUID: KYENbRKfS8ugzwIw6nxaWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15175371"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:56:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:56:27 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 05:56:27 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.38)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:56:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=umPw9SzsZ1334GHtyWWgbn2t+MoP0WprGxPx4aAfSBiTf+S6Yk3Pg+rU1b4GdHfWPFAav4ppEmxHmozCTHtDa06wTlomWg3J6zjpscm7GGXwt0qcZXbwzxQu1DJ8oyThVgEXqFSGOgr/5i/PY38q05vvTN36BxKaeb5sPISBc2rJZFrYN4fV33fgHKhKvweiRr4vnTLeel5moEkWkqsAJEQ5cqRm+1GqP0mJ3fT8RMYvGqTvaladatC7rcydd8FILG9faV27usxO88atzrzQyC1CXiZjlEMjREY6Si+xjivqAdjpYz4QtuQUFJYR0U1y+Z1c3Xx4Y5gNYcZpxnnjVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YRliVeK3kJCcsNS/m9Sq7cceBU7v/SRpa3QShIWdFqo=;
 b=tUvqUnHzhx/0DpSD++X49OfJE7loUHdjwdPDrOw8pLCsjusGaFqRkqG5VL5Go9bYk3g7KdwCb/WrH4GVWdf4Q5VCL5I5FhmgYNSJyLwzKJA9fhgitkNA84VR9m6yGcr9mWWf1/JiqyU/n3CZDcmzz/9quxi3WDh389qh8/I5L7VsFI32JHn+5P/hFLUw9tuq/yYUDMaIBy9R1zge0GpSM9mVcwamgpITi+Vo1Bg1mWRkVnvXOOmKXWYKPyIqYmjoAde2gH631RfhCsiH3fm1K5DIyuccMZmrBmTTMzB64sEu5GnvDl/kVPQDD0//2mEfOn5grlX3B+ltA7rniR2fWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB6000.namprd11.prod.outlook.com (2603:10b6:408:17c::12)
 by LV0PR11MB9813.namprd11.prod.outlook.com (2603:10b6:408:384::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:56:25 +0000
Received: from LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390]) by LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:56:25 +0000
Date: Wed, 9 Dec 2026 08:56:21 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Jani Nikula <jani.nikula@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, Imre Deak <imre.deak@intel.com>
Subject: Re: [PATCH] drm/i915: drop kunit dependency on DEBUG_FS
Message-ID: <axleBaej6zfKb9i4@intel.com>
References: <20261209091017.1371167-1-jani.nikula@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209091017.1371167-1-jani.nikula@intel.com>
X-ClientProxiedBy: SJ2P221CA0004.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::14) To LV2PR11MB6000.namprd11.prod.outlook.com
 (2603:10b6:408:17c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB6000:EE_|LV0PR11MB9813:EE_
X-MS-Office365-Filtering-Correlation-Id: eb5e03cb-e655-46e0-16e9-08df55fc36ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|261022075727099003|261021123027099003|10067099003|261021121427099003|56012099006|261102123227099003|261022115727099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: QGdiNtoujpqZ3mmDenWtCE7oosucPk8AZ+UN05Yk2ag63tT56K56muE8E5M/9p10+bgcP2Mf2sbVJOd/P9z6JjoS/av0afqu12Vl65J3eZtewx61n6DRZzEQfE6TU1vR6p+18Ivs74KgV2qCatwSIjxV1eDfdNuws41oFaffBHJzPKy7Uy1Xpir3Jc7ggQx/r3gRmaL59S7mxpvEyv7xHvt3i6HJhCwleQmusq+s4CI3C0OYA5AyYRNFiSs2RfAiwfYJmyDszyfFeNO5tcg4FS4Ptzb3rk4ah04MaECvt6jJA51YgLkk/8HPqy64sFeCPBK5J9HUAPKpI3oWkXnqlZe+5RdINjj4P4/+HMTCcZQNmwyuErGXM5tQRoAv/YfT8F3Ygmpsk0pmOt1WY8DFhsQHp4LJhssXj/WVcqAbxuo7snK8EroG9c8FRCeP6C6KCU43sndVmdON+EsS+W1Bq7Legxee371zxpcTDw+H79LsnE574/j7DgwcM+M5ZyaUjdGNTDDVWyV+vgoj1TgFFFh7FSPJWWjUF4RbHA6y3z00A7Bvz4YYl7RoK4KDJBcGsSZ2pPRtOkYb+Y+UVW98ADRwhZX7g2ZJU/VemsTIbboCn+7qDjwZZF9U2wXmI7/lnOJ2SKU61UQjs1IQb6Kvib3nHhvXneGq58nJVd78pHc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6000.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(261022075727099003)(261021123027099003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261022115727099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9DdZfpaFv8DBEQadDbdDzSDwNKjEuDw5BFGbnvF4ghGiLx7PSpC61OXK8l44?=
 =?us-ascii?Q?hikpEthlpAjb74XLg7igsfSlT1sjT5ntldjlqI0d5W/Zz4AD4C145xQZTnLN?=
 =?us-ascii?Q?ZWnTVb24cJjCcx4gxCjeuk+466PC11V/fSRcrVP/QKICy/1KfQZ8LULlA3Ie?=
 =?us-ascii?Q?uFeVVSAH/sYpQcZYag1+e8RVqZctuouGKg+V2ctb1bfwRJcRDKOYuE6A9rGS?=
 =?us-ascii?Q?oIy7Eskc+hqtHvlMneZDaVvrMg6MonI0hFyN6WU++BRPKxyfF/A47C5Cw6xt?=
 =?us-ascii?Q?uvwpVyt2kP7xqNrpPQZy30Sp2OGCt7t1liyLI82/OvIzqSOoyXCbMiR44Jpa?=
 =?us-ascii?Q?9ahO0uSzBe2OwyszVZH80wS4iC3EnKvRtZUax9GDYRm/4bUfcP7iwyn9B4s5?=
 =?us-ascii?Q?aspIDTXjUh8dsKTvk1WmFj89W8qf+j3AOSTphVM/o2fHL7I+uQYVxlOig4xr?=
 =?us-ascii?Q?ILa7XXp2nEX+tQzy47BE4yy03+sNlNAk+O2HuVSRAvWE8LE0fK+wDvMeJ4Lq?=
 =?us-ascii?Q?pF9sIZi3IGVKzyI1p9WkEzlV/4YYvFku2vMXULamYqczsLLyVwLgMpKU+SRg?=
 =?us-ascii?Q?0h+BMY5wZ49NejkLkCWqiMyDYPDsK6Lj5rXqVIQofihGOYviCUpjUieiZKim?=
 =?us-ascii?Q?F7QYvcp/yYkarewYuc6rDu6vZ1l6dOHb0Txi9mY4Gz7mU1jPLAfLt3DNMoft?=
 =?us-ascii?Q?/UidtjA+NaNkfLqUrY96P4Qb51or5VlyOmACXvBwR9uKLkhQLMqFku5vR5hW?=
 =?us-ascii?Q?WUJv/pzZ7rcpIY0zCNFY6eWdWeyt961AOUtYOqqF+++v1Vhhzs0/rQoP9V5t?=
 =?us-ascii?Q?pNH8tlhsWahP5GtJX2fDYNUgTOAD/b/0mU/bDHMZjm0YMCtFzePkGX2Hdt1P?=
 =?us-ascii?Q?0G/iuFzSQJ2rw0/+KTSK9iq15ylKwKWffrYXOlng7aGXbvS9Vzy+O51Cwr04?=
 =?us-ascii?Q?SazL5V4QT6i8z+0OI+x2Dm0/sXe2wc+3YZ9R/g1+R8Klxtyc79aViISuQEFc?=
 =?us-ascii?Q?unllZGvB193jUSlarQGrExbi4NEBU4TZ1GM1GLxnfaniqtG7Q26t4c6oTD4c?=
 =?us-ascii?Q?m/o2LwUWhXZaOtxzjUsX9mYFciedoE3/BGklxRHoof1V376WJ58xjYQGmyvQ?=
 =?us-ascii?Q?ZvoVBXZrWp+RcUggekVI/TUWl9WqfybHVQKJzSxri0uGsO8kJhz09tp4jVZQ?=
 =?us-ascii?Q?YGg8R9+k7AEsWOv9G/+l9VpKnvvEBZ4uoPv7tDRfMImOArjUJ6KAzqnIwoYj?=
 =?us-ascii?Q?HRWqpwAO8ZplW2vTjLi4LI9NltjqCD7Qgv0PZfuROY8W/3wWPuVxOz96KEgz?=
 =?us-ascii?Q?ICzB7GKoVYO4mHAwl3e1OKHEZKQrei0cjhphDxxTLa7YwHET9oSrMCvPAsRL?=
 =?us-ascii?Q?qsP/S+OeJPb3b0uuU23dozy7LGzXQEUQULTofRjFBwAdAHoqpjT4hPUv3CiR?=
 =?us-ascii?Q?zQfvU1xMrG36Y43gQwS/PMcMbS9mVuZH3gTbQkA3QCX7OvA+OAydDioyZR0+?=
 =?us-ascii?Q?qe6wOQ/OASyrzGPxP5J+GUElfs+bJkxNkWHLiz+GficJjtDP/GUlBqbMrtPO?=
 =?us-ascii?Q?ocghJeW3JKUKCP837E+DBYCnsZnmDUgSBxz3p4ZAnk4FjWUpi2V7ort5K2t7?=
 =?us-ascii?Q?r4mpc9Y3R1PxM5vPiOhrwYyMvkoyuJwRQIbd7Nj9UDekNDIz7EXHwgAVqAVY?=
 =?us-ascii?Q?WIGlOou7EClgopt4raDzGNhDxR8Tj8qKieWwUHTypY5iW16F9F/K6CUxvaAn?=
 =?us-ascii?Q?nD3mbU/qkA=3D=3D?=
X-Exchange-RoutingPolicyChecked: S8mXj7tzwE9PmGPy+ML0PuNyZhOttucnRb5vG5x46VuHU4/zUJksAhrou26QXfSu0iivCJIqX5JBMvrs6hkcAxa/ZC2lFcWgEatjEAQ91nEXlBPV4nYRDVu8GJtKZh8D6qDAkQFAN/1+UQjNXa+Dym3W7p4Tnmp/3RaS1CxVQnjkjh0hu9ISG/L6gHf8jqK8qpxQc7XUtxALQ7H7bZBtIbFcDQ3/Y16Mq2QkdbJ045RxnBfv3FNN6o0q6ypbY3xDJpaVlJbFUVr356qhyAIimvihbYWzmcR999Cuyw7BhG/9R4qP4VrAUng405buxpjmvvPWsDU65wS7a/OxLC/5oA==
X-MS-Exchange-CrossTenant-Network-Message-Id: eb5e03cb-e655-46e0-16e9-08df55fc36ea
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6000.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:56:25.5881 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6aibHvm2LcF0WvUhslfnLRBHWgF8HsSWrQMPyQ7vtYPHbz7ao9b3a7MXFt7g0dm3V9SB5J44kv9GvoLf1CuzJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB9813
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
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

agreed here as well and pushed to drm-intel-next. thansk

> 
> Cc: Imre Deak <imre.deak@intel.com>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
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
