Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639C7606A322
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 17:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DHXw+iiK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0D9710E2F0;
	Thu,  3 Dec 2026 17:38:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF46210E064;
 Thu,  3 Dec 2026 17:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796319520; x=1827855520;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Fh4I5bCh+wjOnO0mPfqer0VCtDAtP462H70XkGAPHl0=;
 b=DHXw+iiKwXDUvPzXnJAJfGcBUXPUkrfcj77EwL6lB1I3JZM1fsd1Yly/
 obMnIDTv1t+zLr+EvOP60eqvUy5zj6EHpYagk/cGp7z7o/R2Yb5Ctvphj
 XNxxEUuScATG3MseFe9smxvzoxJ+KgUAN3u0DBV3Iv6yQh/4yNdGfTFNv
 yOQn0vXRyhvhRE6QDosSXBN0PHwUaOpVBrWYvxOKmVcoAsX3cVUdGbiOS
 VZWSrE7CCUhsrgaM4Lc9gKRho8K0Rfantyv1IwOi7t3R0lfgoklqy+3a/
 Imd//RunzpLMEXAqmHZxv5vrfrjgOY2BfxhR5g6+cdt9ERoHifKIAzHKX g==;
X-CSE-ConnectionGUID: hyzlGraZSkOt9NEgRe0Fag==
X-CSE-MsgGUID: /OYDMLerRu6AGEmTQnv9fw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5307014"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5307014"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:38:39 -0800
X-CSE-ConnectionGUID: QrE3TeRaSsK50jHUAJwkcw==
X-CSE-MsgGUID: F1YnWhEoToeYFqjicAQWcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13939780"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:38:39 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:38:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 09:38:38 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.16) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:38:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gHItZYeKziY+jge3Oy183FnjB7WPJRfdjcI2fIQXGMqhYP8PRlR+Z+tQD+6GiQLZ+ned+qVooBTjr3tc5jBlueQwjJZO8pQbkA9Ha0xu/03wEIihW1IbsK1tI/82ViNJVWAJQ1hrcoM9BPE1iFnkClG7j8/KOYMQyLCVg1L3i9UgDhmA9KLBnUdlduIuAJzu0lID/BMojBri2UD0frQair7xYu2IzrbTu8ZvZ64g3fbhHm2HDJqI/0blz5HgYnPf6zqQp2ZKY4I7QxGhk5le+Az3RTcZb4E7ChgtvmQHP88PeaNU5pNvXiXlsI6W9SGwwr5ZPIcWWIeVV0LeNR/Tww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fh4I5bCh+wjOnO0mPfqer0VCtDAtP462H70XkGAPHl0=;
 b=pdF7bLg/SbxnLLn1a4+bGd5wKiPM2viZW5exwyKtNOA49hdwAA7O7l4wzoY2Qq+yhni35SikR0siHoCqbJq3RtO63zA/1pFyAR1lQN0/sE/MWChljyJFUu16bCenvLqj8BX4h1vMAaO8NTHusOXtiETprnlvUJYepgXQd0fnBSVNVtpinHjCs66JRq75T+FBw5jTr8avwE5/npQRZO9wteXtqJnRUgtAJ1Qbq6TsOMefV5Yw3uWDABb/AYJIUW8N5gGNDCtIyavjBVDhIeXEx2uhf6yDoNnftcHjkcwW74o6yCSHBSxBXEhzQ7LZC67PPl/3yV9H223n0ifkA2pCJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by LV2PR11MB5998.namprd11.prod.outlook.com (2603:10b6:408:17e::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:38:35 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:38:33 +0000
Message-ID: <eaadf3ef-9dc3-4536-86e8-2641366e955d@intel.com>
Date: Thu, 3 Dec 2026 23:08:27 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 i-g-t 1/2] lib/xe_gt: Add function to toggle efficient
 freq
To: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <igt-dev@lists.freedesktop.org>
References: <20261113021149.3941522-3-vinay.belgaumkar@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261113021149.3941522-3-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0020.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:177::9) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|LV2PR11MB5998:EE_
X-MS-Office365-Filtering-Correlation-Id: 356a6ec1-d0e6-4c32-d712-08df51644099
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: LRpZY7HtlzX7Wm7OQwL/RzM9y1MlGTaPCcCcYazkZexui9MB6Wi3Y7wUBkld5DWN8R6YSx1gnmqWOaZXHui0MJk7nC2CR+GERFhGweD7aqKNCKUrzkx9KsPoexRoN7ftIJfCgpDiSXBNET/SvCUs47VZRlW1A4b6wGPecn8fOUkcuL0pvUZd24iWxqkzWZTmsggTrLDMkYOJOb8vCiywTMbYD4/iYOvqgZewYxdoL4vHT/N8u5jKrdqa5jU6bN0AvfxVHsSOtbjCuihdONXXAP/rvhiH/tw9lO7n/0BZmUOu8GZmC4J5GnsqUoisqh4C1E3o/n69XDyUHUkTlsb2iivW1ZBqUgtc/V2NbuL2D1JhLyMnNVxcWQ5AMA7weE+6IUKOa/lqo+rfLTUzDhqhZ6TvoVeL7cEZYTW2+PmWCmGIBBCoGMT+vBp4rGPEfOeDYy3h30aKIBpf9RIG0FRX+dOOK+Q6pmIbX5X3JaopGIO77CqFlmRm47EMdW9jqdjETYSpSUSgCBRZmqNMUytIna5duJ/HyatBJBChpLPvZmTC5q9OxBoEYHZAHE/vs9Ox3SKauwScSFjUEJqh0YhoR+W/bMs40LTj1itLjRFJyig=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWFpMzkrWEJWVVJHRitTZ0Q5Zkp6Y3VIWjJwakhmMVFjMTdJejd6VEhmQi90?=
 =?utf-8?B?Q0dHZXlJa3NZYVJENHlkb3BKWFEzT2EyeStHcU03RThza0piQU1LWUJjRjdt?=
 =?utf-8?B?Yk9HM0drV3JUaTJnMnJWenZBb2taSmlwRnJHc2luTDRDS3JaZ0Q1aUd5R3VE?=
 =?utf-8?B?b2VzZHZjak5KMnpaV0Z4RjBua1g0eUFWMHA1cFlGeWVVWDQvNFExRXlDSUxy?=
 =?utf-8?B?SUF5VW9MQVhwaHFtb1Byb2ZHZjBlb0xTM2drWnlLc3ROQVhabFdFVjgxeEov?=
 =?utf-8?B?Vld4MmYvZ3E0QkxEeVBnNjhReFpITEVpanJYS0hEUHBNRWd3a2hWRWZDNW5E?=
 =?utf-8?B?andNNnlPNDFjZjhMUndoYUREVlVhQzBKTi95STZNMmt0RmFVY1NncXZtdnJo?=
 =?utf-8?B?cHlKVkJGRDIvMzZveGV4c1kzZ0xDak5oT0Q1a3pjMlUrSStYZ25HNUdBbDdt?=
 =?utf-8?B?cndVSFBjNEx6OFQzMEhmTUFhSVhoNFRsUDZ0VWJWTzFEcnNYMHA3RG02NVRa?=
 =?utf-8?B?QThHM1B2Um1YY3pEZ1lZa3NCQUJacnF6cFdhLzIrTUZuM1VzOUNjb2FWalcr?=
 =?utf-8?B?MDFYSUgwMFBSemxhdzk1TVNzTklrS09md3UySGFFdkloZVp1Z3dQdlFTOEFE?=
 =?utf-8?B?MzllR3loOGt6RUsxWFpSOXp1SFFnRzdqU1BCQXJTRGRxUlNuVVdWSGxRc1h0?=
 =?utf-8?B?SUcxNTlZUEVjRExOdEZYcTNLa01zVTlKQXd4MU1oL3J4M0YrbHh2TTNHeTkr?=
 =?utf-8?B?ODQ4bkovb2ZvMXBUMEQ0Tm5nQWRLUE54bE9XMG5zdjdFNnBHRHU5M1V1R2xm?=
 =?utf-8?B?MThIUEtrRmJKS3ZSYmt3Qk96aXlJc0c3Rmp2MmpjSXdEbTZTWVczUVI2c0dS?=
 =?utf-8?B?SHFYM0FwWWQ1ckxsWUpLSUY1VXl3a3JyVit2OGVXUG1kdU13RFZRcmtJWDgr?=
 =?utf-8?B?Smp2Ym9uOXZDa2plVkV0Qzh1U08vbnVQM3cyWnRHc25IVGNJVTJyZ2hrVGNY?=
 =?utf-8?B?Z0tYd21sTnUyN1VSWWtvOFFrOXp0YVVyUElLOE40MHE4MW80bGJxSDZIcEtw?=
 =?utf-8?B?YTIxdjFuV05TTGEvWTRkWUpNTDRFNkhHeFZXYXFSbEQwb084VEFvRjA5V2dr?=
 =?utf-8?B?RGsyN2orTXdmMENIb2k1V2JrRkw4Mi9oL0NvUGlNY3FMZFJoZHNKdzZwb2Fr?=
 =?utf-8?B?dzlyTXFQOTlOZEZQb25YRWZaeWRWT2xpTVF3c3gxdGFzS2NjRkFZMDVtUno1?=
 =?utf-8?B?S0tNYkV4cEk4RXBYbE5zZy9lNjdRWktKdW8ydEhzNnFpMitUc1NYTUJOQTRp?=
 =?utf-8?B?K2JBcStwQVk5cFVjbmFrVVd3MEx0UTR4akVZVjJGTWZyK1IzNU9NNTdJeTJP?=
 =?utf-8?B?Rk4rSC80Y1d0VmJ3bjF4Z1I2anhWYjVTaHhsRE5OUXRMbVQ1YzBTeVRsQ0Iz?=
 =?utf-8?B?T2tDZkdxejY5RTE4OEFneWJBVW92Ky9IQ0lnbGRvNktVRVprY2czZGYxa05i?=
 =?utf-8?B?NkhxenpWSUgwMDBWSElVaWJqcUFqK29XaXJocmZtVmF4aUlJNWthYlVvQzZ0?=
 =?utf-8?B?LzAwTGQ3d2x4eWdpcGdtVk9RM3VZY1JuWDg0S3J6d1c2VHdjRmxaYkU5djlB?=
 =?utf-8?B?eUtnUnVqYjF0clVyb0U1dnR4dlhRZHhGSXZRNnBVY2NRSkl6Rk9udFZOZlNP?=
 =?utf-8?B?UXkrZmxTOURTN216NUQvc0p6TjljK0RNOFBKRFdzekc5K0NSQTV5KzhieDhR?=
 =?utf-8?B?UVEzUG53aTRuRmxXTzdSMjZ2ejdZeGNzMzlIdncvQmxRL1NnVFZWZXF5RU1G?=
 =?utf-8?B?ckZtbzdaTjdwa1NiV01lTkp0Nm1WbUpGNGNBVWZRYXQ5dk9BWlRtcmRQdVdM?=
 =?utf-8?B?aU9wTzdYZDhrNG1pUGlCcFU5eE1KeG1qMm9UZzVHQUZheFlmdGdOOTc4VFFy?=
 =?utf-8?B?UitLanp5S2VKNXI4ejVqMGlGeHowNWllZjJnODRTUFBnYktxTEV3ZWZ5WVBk?=
 =?utf-8?B?NjBUYlVPQmtmTlZMM3k2S2hFendIYTFkMEptUERvL010WkMyc1cwTjNLclVr?=
 =?utf-8?B?NXpPeDNwRlRqU21lSk54dlBjMGl3WUFhZEU3SWU2elgvWUc1ZHlMQVA2K3k1?=
 =?utf-8?B?QTh4bHBpWE5BWXZlckdrTjdsRFM4c3g3K2lONzFFcnduamhsOU9HRlZraGoz?=
 =?utf-8?B?eC8wY0h4Yk5CeHpjd1pKSW1Nd01OU3g1MkhzYmtXbTlpa3JVZWZjZEI4V2hS?=
 =?utf-8?B?cDdTS29xNGF4OTJuSDdMNzcwV1FaVUQycFF6UXAreFVLaVJkekdudWZkWGhL?=
 =?utf-8?B?STArRXo0ZStIWHhZSW8vL3dnamt0MG05d05WVllMdVpYNDMvbHhsQT09?=
X-Exchange-RoutingPolicyChecked: jSC1oTUEWUeSheYALFLRyuOnIiqi2zunf62JJbT7kK3EprJX0HDVLa0jk8+q8oOphcEJgQDWK23QUVPXtUXIhNyzkaSYCGWA7RxlyxXBLgF5YEQlvUmp+b07o+6XezgYGX4xLWla1X6ikwkJoHOdZ71saxaOYhIj+1654H5lhJumyFwlnfqeKTfZzhySriUIFP4K9CoSxk9MEsx0uybsYGLQMzYFJgKqo2GJ//t/hnxHFR8JSkKLv+hm9hR5zfrnhwjmczSv0Kb74jAXOinTmBgyoKt7hn5i4C8dzPSSqB2D6mNxHjYMaaAaQN1jFV4vjNHL0crbf+OQ8HfXh/jtkw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 356a6ec1-d0e6-4c32-d712-08df51644099
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:38:33.3874 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5oFoLrHdkJ8gg+06qqkLsD3Q8gQf/n0NE10YI+ldOShSQ/bj41W7/elXetJZabUxMDbHtAet+lypgAy+Dti4dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB5998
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vinay,

On 13-11-2026 07:41, Vinay Belgaumkar wrote:
> This writes to the use_rpe sysfs interface to toggle the use
> of GT efficient frequency. The KMD patch that introduces this
> sysfs is at: https://patchwork.freedesktop.org/series/178352/
>
> v2: Address review comments (Anirban)
>
> Cc: Sk Anirban <sk.anirban@intel.com>
> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
> ---
>   lib/xe/xe_gt.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++++++
>   lib/xe/xe_gt.h |  2 ++
>   2 files changed, 61 insertions(+)
>
> diff --git a/lib/xe/xe_gt.c b/lib/xe/xe_gt.c
> index 1f0b77986..6f33df890 100644
> --- a/lib/xe/xe_gt.c
> +++ b/lib/xe/xe_gt.c
> @@ -345,6 +345,65 @@ int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq)
>   	return ret;
>   }
>   
> +/**
> + * xe_gt_set_use_rpe:
> + * @fd: pointer to xe drm fd
The Xe DRM file descriptor.
> + * @gt_id: GT id
> + * @val: Value to set use_rpe
> + *
> + * Set use_rpe. Function will assert if the sysfs node is
> + * not found.
There is no assert for the sysfs node operation in the set function.
> + *
> + * Return: success or failure
> + */
> +int xe_gt_set_use_rpe(int fd, int gt_id, uint32_t val)
> +{
> +	int ret = -EAGAIN;
> +	int gt_fd;
> +
> +	gt_fd = xe_sysfs_gt_open(fd, gt_id);
> +	igt_assert_lte(0, gt_fd);
> +
> +	while (ret == -EAGAIN)
> +		ret = igt_sysfs_printf(gt_fd, "freq0/use_rpe", "%u", val);
Better if we limit the retry limit here.
> +
> +	close(gt_fd);
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_gt_get_use_rpe:
> + * @fd: pointer to xe drm fd
same
> + * @gt_id: GT id
> + *
> + * Get use_rpe. Function will assert if the sysfs node is
> + * not found.
> + *
> + * Return: use_rpe value
> + */
> +uint32_t xe_gt_get_use_rpe(int fd, int gt_id)
> +{
> +	int err = -EAGAIN;
> +	int gt_fd;
> +	uint32_t use_rpe;
> +
> +	igt_debug("Opening attr: %s\n", "freq0/rpe");
It should be freq0/use_rpe also I feel sassing a fixed string through %s 
is not required.
> +	gt_fd = xe_sysfs_gt_open(fd, gt_id);
> +	igt_assert_lte(0, gt_fd);
> +
> +	while (err == -EAGAIN)
> +		err = igt_sysfs_scanf(gt_fd, "freq0/use_rpe", "%u", &use_rpe);

igt_sysfs_scanf never returns -EAGAIN so the loop will be executed only 
once in all the cases.

Thanks,
Anirban

> +
> +	igt_assert_eq(err, 1);
> +
> +	igt_debug("gt%d: use_rpe %u\n", gt_id, use_rpe);
> +
> +	close(gt_fd);
> +
> +	return use_rpe;
> +}
> +
>   /**
>    * xe_gt_get_freq:
>    * @fd: pointer to xe drm fd
> diff --git a/lib/xe/xe_gt.h b/lib/xe/xe_gt.h
> index 9ef15d7dd..7f824ca63 100644
> --- a/lib/xe/xe_gt.h
> +++ b/lib/xe/xe_gt.h
> @@ -29,4 +29,6 @@ int xe_gt_count_engines_by_class(int fd, int gt, int class);
>   
>   int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq);
>   uint32_t xe_gt_get_freq(int fd, int gt_id, const char *freq_name);
> +uint32_t xe_gt_get_use_rpe(int fd, int gt_id);
> +int xe_gt_set_use_rpe(int fd, int gt_id, uint32_t val);
>   #endif
