Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417BA606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 02:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WSJDW+/K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3FE0894EA;
	Tue,  8 Dec 2026 02:16:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86D9610F797
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 02:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796696201; x=1828232201;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=+pBQb5flqkZzLk5b9jR7ISQFj1nM44vyQGGbdV9EUSw=;
 b=WSJDW+/KSi9L84mpJ9h3mjUSpLxFprdjkgblK71nuKpB0ayrKTiJumyX
 vMg4+37hAQScTaUikAXsxbpySKCPqS4o7CsiBXv19scvG7MUmMcaXdZh3
 2hQkqj+fu0z/E3bfN3OHpAOIxJcxx/kVgUMHszMeGfCaQZX0v1JDiHD7p
 GLYzsa6w5KNVtlHIoC9hYHdNg+s5bU3VyYHFvyojFEWkRiZW0jsa5GH8K
 nNHWnvxupIz1QOcXrIjVrNiDkvrxtQ8RQ1YHU2yPkRPY+BEsVNp4/rywL
 DMmjIhSpIYx5XB6I68p2s4V/KBjiabuXUuUo65FbT8sHC1Xcuk1cPcinq Q==;
X-CSE-ConnectionGUID: xj5z9hNNSMyYGXxG+eFsnQ==
X-CSE-MsgGUID: 2vCpBBZCSLyO6fcZgkTPNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5604383"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5604383"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 18:16:41 -0800
X-CSE-ConnectionGUID: u2sTvLJaQ5Kn1uGiTxVRuA==
X-CSE-MsgGUID: twANk/+1R4ylBAPn7PVz7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14886376"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 18:16:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 18:16:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 18:16:40 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.44) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 18:16:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NoKzOgIHWjcxmHvfLSy72R6p76fVUVHMz+2xtxijmPqIcqEDoFEm5fdHmqU+6ymgR5lFESn1VzPb2BryoYwwwFqfeAdfXBqnyIoZCvHVIC8fHhaKeLsVQ0ckwGLj9eV5ZOK/RCzV+8YySR10KN1njqu/Hn+IBN2R+ogJZdsDBBSTLs2dz0DjIDliUJ2BIYtXbokhjBHG0T4RvxWgU8zJtHNFD7vxtByAGEt8788AyadDRJvI6dXmGQW7wtMP2kQgXIcEDV6X2qpTPwaPYE8kBTWxgr4SLV8TzwFINfumXGXwB2cjbGDz6ks3Bb0TgpDzENjM4k2AGP9O+J0af9C/xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+pBQb5flqkZzLk5b9jR7ISQFj1nM44vyQGGbdV9EUSw=;
 b=B8dSz+bTxQf86/Bujcp09YdELxlITFIzEHdPNsDrgq4Dg9cXaud9q1zxDNxlaj/on5qt1oUl36+PeNGYAFpd6GEX1+6YM/njneVX09yqFRZBSQ/UVnXaLaJW9lFdvQGQN99CmLFUMoiCPhdbfM0/hQ5Cg8r0khr6gxpb6/7kUwdiIGUwyiM9D463fh2pcEu1wY+CZBfJKm/z5Vuo0iaol724c+964hwU9WKQkMD3kqPUd10SZTN8zzJvWTYJZJ8dDlZ1mO19m3LBB1ArECsLuDj1lkVS1YP/RIcYISSSyOHjXITQhR1HhGsJCU+sthTEqlQoxLs/joGifSeCOArbBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by PH0PR11MB5126.namprd11.prod.outlook.com
 (2603:10b6:510:3a::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 02:16:32 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:16:32 +0000
Message-ID: <a7d11f32-94ba-4e76-a5c4-95fa30280062@intel.com>
Date: Mon, 7 Dec 2026 18:16:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] drm/i915/guc: Use a delayed wakeref put in
 guc_engine_busyness()
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <intel-gfx@lists.freedesktop.org>
References: <20261203194610.2030696-4-umesh.nerlige.ramappa@intel.com>
 <20261203194610.2030696-5-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <20261203194610.2030696-5-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0151.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::6) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|PH0PR11MB5126:EE_
X-MS-Office365-Filtering-Correlation-Id: 326514da-090c-42a5-778c-08df54d146d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: L18KINzLh6x44oJS8Kulu8UHc0s4kdKFxKvGlSEm8MSMRm2vbntLp5tnUL+miIxfyXbR36xI9ZyCYk+lru7icLQE2cW/EFbV9oFnez1zk/XOGuSdSCpGeGZDpBtvkJ8cc8b95wH5cWGileEeu37pcgQ0tc/ONyJ/L+US+6/+035DwUmjPu2sJ4CemOSZlKyEDRsMkSwotWfUljHbVhGTbEp/EiuQa4OjrLVLYMF+GH8oeGqaSzn8PS6goOiZOExSWHfgsPYdJGLG6AXrPJziSP7bylyqfcOSPI7NQGRsiEQLeA3Pc3LQLn/hA79Usy1EUEOKUgck2X45dO8OP1e5qnPVIWq7AIVQKTxGn5M1HQoVSAbVWP+WTiSSjFkDl9SV8Zj9qlw6n3Op57L7HDjX4+ThphxEWvUwXMy5nQF93IlrTQ08hNxrj08ukukLC8vSUPmEBGowMRiFq0tZs7aivEfe4yj21nAURLKT/x5Rl7v6atSqw1U2G3VvetGzCbmwPi6WXrIs7cBP7cjaLpo8fo3o/f0NtRU+nY2w2aBLQW9O1A9qDjfwASs+jnpUytNdU7VpPKjGOvCeBsGUDoxLp83ycqkjw2WxG4NBPVEd7KKAtHJX/4UqpT6IBp7a6z2y
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NmN5alBkOGo2eGhIUTVmbmRXaW92TURSUzBlNTZvMjRseWtWa29KdGtrZmc1?=
 =?utf-8?B?Z0dwK1lrb2tqelNJUk1HYzQzbmVaZlArZ3dHMmRLMnpRbEdDcmZxOFpxVnhH?=
 =?utf-8?B?NzNnWmJqUlN3ZUo5OXF4WUpob0hybTVnU3BheXd3cUYrZDdOd3pmWVhUSGRk?=
 =?utf-8?B?V2U0SDB3QndCbHlWZGphTG84ZVZEa2ZVdmQraGNyZkF1WHRSa1VUVEJMeFZx?=
 =?utf-8?B?RWtnN0s5dFlNT2lOWVVRTFlCUWwvcVJKVVE0V3dhb0I5ekFoL3J0UVk1VE9B?=
 =?utf-8?B?dmk3UFRZSktTeHJUYllUd0g0cE9Dbll1TGtnUzQ3d2JpRGxQK0RoY1JBNFh0?=
 =?utf-8?B?N3NJMGo2bVhHK3BCd3BVd0NYRWJjZkE4TzlqeUllNTlSTC9tK0N4VWtRSzBJ?=
 =?utf-8?B?WVhOVmVQY3dnNzJYTW94Z0dPOGE2N3BUSU9nUThUQklZRDh4MkJiWW9peUpE?=
 =?utf-8?B?NDVkR0ZrUVhTS1FoWE9WMGtmcGovbUlFaHQ5YWtNK1haUkJpNEpoU2lFemcr?=
 =?utf-8?B?SnpUdzZldEd4cGg2ZjNBeVpUNHROYnRKTmhXeVpFbGJ4Ry9lRkszbmU1dDQy?=
 =?utf-8?B?SnZ4eG9ScjBTY0JBNlEyNXN5WEZld1Q3S2txTGxhbkZpbm0xSS9VMW5aSG5G?=
 =?utf-8?B?eUxBL2tuNTVzd05USnpYSWp3MmJZdUR4QUgxNFo0RXB6R2M5UTlod2pOSUFw?=
 =?utf-8?B?UnlrTGZYMnBXYmh5Y1czQkk4bnVZcXpDMGtINjJybS9NUWlVTFM5R1pTdHNs?=
 =?utf-8?B?UCtoc3doV1pRaURKdDNvU3VRVnV1dWhjVWg2aGNScmRsY01TRmdEb0JkRXhR?=
 =?utf-8?B?ZFVlcDNNMW52K2h6LzQ0RXlPQ2w5OFN1M3FUSFJ0MDRZZENSNlMvcDdXaEt2?=
 =?utf-8?B?ODVKSzBLM2I3RjFicXhyYWlUQkkrbEhZeUdoNFJvalhoaFNScSs1N3g2alBR?=
 =?utf-8?B?VmRlRUN1WThZTWpkZFFpcTVKZ1h4NFo4MjFqTWNWcUJ4TGMvaUxJbnhBaVZO?=
 =?utf-8?B?bW0yWUI1NlV3V3NSM2RJNmIzd0F5bnFBYnFtQVRVQXM5SmpYaU93TXBSa2Q0?=
 =?utf-8?B?LzRDcEREalBMYUMxcWl1NzFmWG5GelRYcnplcDRUdG0xTXppWWIvWCtJOUpX?=
 =?utf-8?B?SVFnanFIQUl3ZHBoeFp1N3pGOFNVQ1NTOUNyZjFxZjB3OTNLRm51aGk2aHd1?=
 =?utf-8?B?bHBoL1ZDNmsxekFIQlZ0Q21kNU9kdzZkeE5TTzE1QTZwbkppUGYrTTBRUDNV?=
 =?utf-8?B?czdPSWVYenplWjlpUC9YQ0pZRFNOU3pIcStwYzBDVFlSRVkvS05DOE9idTlB?=
 =?utf-8?B?WTlpV1Z1VjdDZHEzaEJzcWcxeStMSzBxalhCZ1VkZFBHd2dUY3pwcmdDWWJG?=
 =?utf-8?B?WGdISGVURG5mVHpLY3FxR2k1WWpWREdnZDZJdnNCOXY1NHVFbVBrTXVIN3Zy?=
 =?utf-8?B?L3cwLzRndXgyc0xmSm1tdG9iZEFBV3YxRnFXem5nQW1VWCsraHJ0VXFvc2FC?=
 =?utf-8?B?eS9Jc1FMaVdBWlllOHdsWVFFbnlMN1l6eWpoS0RSQVBORWo4M1ROcFZmMFZw?=
 =?utf-8?B?U0VMa0ZZakFKQWFGSDY5c0VqRDYvK2FSZ1hiT3BtNXlFZ1B5V1R1NnBmMzVM?=
 =?utf-8?B?QkpSWmpIbkRpZVN5NHYyMkpneHMrRHBMekx1Q2NFWjU0NnpYTGpyNTFscjN0?=
 =?utf-8?B?aWJIL1JlOUp4S0lFSHM0Tmthc3U3VGpza0JTSGJUODdWTlNWYUZEanpXMnE1?=
 =?utf-8?B?Q0pCOTJsTlFZWVMrdFQ4cWVmT2RVbDkxMWtselloZ3NSZS80eGR4VU4zdGhq?=
 =?utf-8?B?MU9EazJ4NWo3STUyVzQvYjVjaVpYRkQwVmE0a3RlZlgzTUNFbGlIQzZzMlRT?=
 =?utf-8?B?SUxpWE1jK1BoTXhua0ZKVVJNaXBaTVJVN1RXbjFEUC9UeXZKTEgxYkd5UkpY?=
 =?utf-8?B?eDRlcnNDVmhxTzVTZ3BKQkx6Vzdka2dTYXY3Y05DL3dOd2ptajFPNkRYRXJC?=
 =?utf-8?B?aEZTUTRuOTd6dHlPaTlIU05SZi81ZXlkc0JmckY2YkFaU3BaUDNoOVF0b2VI?=
 =?utf-8?B?N2VDUmFhaURBSXVOT0t1QmxiSSs2YUJvVmUyVEx2WldkTGJxdW50N3V5Z0wr?=
 =?utf-8?B?bjU2eGhIemk5MjdFZEJqUFQrazRTSDlHTC9WRHhyNXBrMndNbXNjZDRDdkVS?=
 =?utf-8?B?Tm10SHpxWm1yQlZ6T2puZEp4YVUreVZIWFE2SlNoUmRpdGZWckwxbU81WXNE?=
 =?utf-8?B?Yzd4Y3BlT2UzWXpGbysvbEF2am9rMldHSWhlbFVpS25NcFgybGdkQzNsYlZX?=
 =?utf-8?B?N25lRzM3M2lBOUxhWU1POHBMdWFCbEd5V0pGK3ZqbW9wbHRyKzVVZGlTRHlv?=
 =?utf-8?Q?MYrj/1FQhgV9NHiI=3D?=
X-Exchange-RoutingPolicyChecked: jttGICf6EcCtYaXGLOFJoS7P6JvQadvw5V/8HfHfV5IMIzVuG5lzhJcRG/Ppbn0SHf6okain9Q9CCiWYjdijbyZGSr6gZS0MSwxadgrjCdar7wKkG4tT3htU0BnlL2ImxU6ihEARVGk1oFAmh4EhO3wbWsASrVlXT5iFH0bXXrgF0DHk0mAw0l1HZb4tWv9VoxIFyL87Xmg4pOlLTcu7i8bvjhcPrhiH63Qs1PhaIQN2FmSM66EwlFuOvfnVtIsD81EmL4vTFMOvXMQzikj4Z+2qZ2yCNFnl7BA811aNB6vBFcu8WQxwdUt00ggTwu70AesEi26dRc+AA7zEZmtgIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 326514da-090c-42a5-778c-08df54d146d4
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:16:32.4608 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m0w6siKj9iaf1B1ju3LfGLChanCjxHYDY54mvj1YTjsAPkPT2Gr0onV3ILzVb5Qkbm+qyX6VBvVtjirYnx/2GbPvqNJZ9x7djNon33zGppA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5126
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/2026 11:46 AM, Umesh Nerlige Ramappa wrote:
> perf can invoke the PMU callbacks from the scheduler with the runqueue
> lock held, e.g. pmu->del() via perf_cgroup_switch() from
> finish_task_switch(). guc_engine_busyness() drops its GT wakeref there
> with intel_gt_pm_put_async(), which lands in mod_delayed_work() with a
> zero delay. That queues the work immediately and wakes a worker via
> try_to_wake_up(), which then deadlocks on the runqueue lock we are
> already holding. The put also happens under guc->timestamp.lock, so the
> stall blocks any concurrent __guc_context_update_stats() too, and the
> machine hard locks up.
>
> Only reachable when a concurrent put drops the refcount to 1 inside the
> get_if_awake()/put_async() window, which makes it rare and load
> dependent.
>
> Add intel_gt_pm_put_delay() and use it with a 1 jiffy delay. A non-zero
> delay takes the add_timer_on() path in __queue_delayed_work() instead,
> so no task is ever woken from here.

Is there any scenario where 1 jiffy delay is not enough? Other than that,

LGTM,

Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

>
> Fixes: 77cdd054dd2c ("drm/i915/pmu: Connect engine busyness stats from GuC to pmu")
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16984
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
> ---
>   drivers/gpu/drm/i915/gt/intel_gt_pm.h         | 24 +++++++++++++++++++
>   .../gpu/drm/i915/gt/uc/intel_guc_submission.c |  7 +++++-
>   2 files changed, 30 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/gt/intel_gt_pm.h b/drivers/gpu/drm/i915/gt/intel_gt_pm.h
> index 6f25c747bc29..24c8b014864d 100644
> --- a/drivers/gpu/drm/i915/gt/intel_gt_pm.h
> +++ b/drivers/gpu/drm/i915/gt/intel_gt_pm.h
> @@ -72,6 +72,30 @@ static inline void intel_gt_pm_put_async(struct intel_gt *gt, intel_wakeref_t ha
>   	intel_gt_pm_put_async_untracked(gt);
>   }
>   
> +/**
> + * intel_gt_pm_put_delay - release the GT wakeref, deferred by a timer
> + *
> + * @gt: pointer to the gt
> + * @handle: the handle returned by the matching intel_gt_pm_get*()
> + * @delay: delay, in jiffies, before the release is processed
> + *
> + * As intel_gt_pm_put_async(), except that dropping the last reference arms a
> + * timer instead of queueing the release immediately.
> + *
> + * intel_gt_pm_put_async() ends up in mod_delayed_work() with a zero delay,
> + * which queues the work straight away and so wakes a workqueue worker through
> + * try_to_wake_up(). That deadlocks if the caller already holds a runqueue
> + * lock, since try_to_wake_up() then tries to take it again. Callers which can
> + * run from inside the scheduler must use this variant with a non-zero @delay,
> + * which takes the add_timer_on() path and never wakes a task.
> + */
> +static inline void intel_gt_pm_put_delay(struct intel_gt *gt, intel_wakeref_t handle,
> +					 unsigned long delay)
> +{
> +	intel_wakeref_untrack(&gt->wakeref, handle);
> +	intel_wakeref_put_delay(&gt->wakeref, delay);
> +}
> +
>   #define with_intel_gt_pm(gt, wf) \
>   	for ((wf) = intel_gt_pm_get(gt); (wf); intel_gt_pm_put((gt), (wf)), (wf) = NULL)
>   
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 788e59cdfac9..32d722c378e8 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -1361,7 +1361,12 @@ static ktime_t guc_engine_busyness(struct intel_engine_cs *engine, ktime_t *now)
>   		 */
>   		guc_update_engine_gt_clks(engine);
>   		guc_update_pm_timestamp(guc, now);
> -		intel_gt_pm_put_async(gt, wakeref);
> +		/*
> +		 * We are reached from the perf callbacks, which perf may invoke
> +		 * from the scheduler with the runqueue lock held. Defer the put
> +		 * on a timer so that it can never wake a task from here.
> +		 */
> +		intel_gt_pm_put_delay(gt, wakeref, 1);
>   		if (i915_reset_count(gpu_error) != reset_count) {
>   			*stats = stats_saved;
>   			guc->timestamp.gt_stamp = gt_stamp_saved;
