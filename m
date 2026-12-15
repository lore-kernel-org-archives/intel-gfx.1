Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73456606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 23:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAMmn8wk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA37910E317;
	Tue, 15 Dec 2026 23:48:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A362B10E203
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 23:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797378478; x=1828914478;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=2et/aFgvFCiftiJBte9ZEOIB3218c897I0PqzlEmC04=;
 b=hAMmn8wke9fTbnqWp5fLHJ1PhjXgFMYJtCTmc/Xr2+aQ8JejTrFZHciY
 TPOSoRtBpnTH+RWVs3shBBRgoaMqFAmCBHj6Gc0pDKVDFrZ7EsU7Edf6Y
 9tfHoLY81SNPnGWRlD2M3DApTdQWM/jNuQvfpxAntOS48UI6xyge4tBMd
 iz4M+UrwlMbVrcngPknI0lrB8vaR/S67SWyd6l7b8g/yhHyl6hAt6EYKa
 RZ+IKXD+VgvgPpnd89zYNuCM+CgKLBQYOPtCbekutRXMoJQwydXN/D4G7
 76PPGJYGZEqPCgbN350TEhr4w7PARXmH9c2WHPbgj2RR26xs3sJx2Pn02 w==;
X-CSE-ConnectionGUID: qvq7jUt8TSGLruCpcUtngQ==
X-CSE-MsgGUID: fejyy1n4TGenxQcqJMWGOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="685345"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="685345"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:47:58 -0800
X-CSE-ConnectionGUID: /p99lvH2SkquqTsYnjGf6A==
X-CSE-MsgGUID: DnVxUJAjQaaasPCopg2S5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17650403"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:47:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:47:57 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:47:57 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.59) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:47:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xJnGK9BXkek91/Y553sSPqYmfR6gkp7Mm9wMmcQ4JXeukUApsMkX6x6zv+SUfpPattybwsv99pZJCEDpFNbS6S3Bm7szWFl+amJPDbVgFeR0Sw7AQ7fP9OV7TXzpKezyKwoMhxNal0o0NQuyYF/dQVZiTKxaRPjho1gYyvGXk6Bd0upbn3g0RKDaG4h/1EZ6tEaxjIqJiOjCQuvKKi32TsXf1vqC7qOlZfCDz6yR1LqAL4hYyYRNG4WBl8JEhGEi2CmJdUmwZw8fg+aQ4F+qAgc7XPKKNgAGamk6fZsU860BLNFNgr9ZPhMcRTTbnzeRFN5XpeepPvF+d6A2QwL7zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JeQRT6e4WVt8iyVZ9L6lJps93FdDYriBiP+CfMj0LyI=;
 b=CUUPjg7q1QhLwZaRCpCLgt/Ghp/5YmMLAEJ0Chq+QJkrivCtOFbAhr986Kt7E1V3xU6gZ+3xAGep26pehjucbDib8yulDuiZ7HV5Ij+8H5CA14gXzo0bpfWIsSgnMxBOs2ZhJXIHMMcR/gi9UmHYrZJgQF1GzblMhRa0Qv8EGN8BLzZn83RNcseO2eCkGOBnibqkh9TDN+kDzWKctga94ifo8ejYFh85zAAeVW0XjcG9ebXc/CK9kbeM7K+2rcNfmVbAeDGvZ+AHi6tUCyd134pzG1rt4o7U3eIyOtK5+PY1ZQ3CLIJGibtLlnDPHyouQWACN5H8VLmrIJbP3QqwXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7010.namprd11.prod.outlook.com (2603:10b6:930:56::19)
 by MW6PR11MB8409.namprd11.prod.outlook.com (2603:10b6:303:24c::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 23:47:55 +0000
Received: from CY8PR11MB7010.namprd11.prod.outlook.com
 ([fe80::e26:c52f:6245:a646]) by CY8PR11MB7010.namprd11.prod.outlook.com
 ([fe80::e26:c52f:6245:a646%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 23:47:55 +0000
Message-ID: <dc087379-cc70-4ccb-9aac-340de712d5ee@intel.com>
Date: Tue, 15 Dec 2026 15:47:51 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/i915/guc: Sanity check GuC-reported hwconfig table
 size
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <intel-gfx@lists.freedesktop.org>
References: <20261209221627.4079385-2-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: "Narvaez, Jesus" <jesus.narvaez@intel.com>
Organization: Intel
In-Reply-To: <20261209221627.4079385-2-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4P223CA0019.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::24) To CY8PR11MB7010.namprd11.prod.outlook.com
 (2603:10b6:930:56::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR11MB7010:EE_|MW6PR11MB8409:EE_
X-MS-Office365-Filtering-Correlation-Id: b12ccdb0-db1b-4b6c-f78f-08df5b05d6e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261021123027099003|10067099003|261022105027099003|261026121527099003|261021133027099003|261028144727099003|261026135527099003|261102123227099003|261022115727099003|261022075727099003|261021130227099003|261021135927099003|261022113327099003|261021121427099003|261026140227099003|261026130827099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: tT/hk5ksupWuEY06M6UGGvEK+IVJU+px30jH4pGH33/QCTYeC3jZU+Ne5EdU9wLdydzq8/V4eRwGny9PJipcwhGZGY8HW3em/GH0VcOHUkpSc8wT7GAgV0YYbBHQJf6U7DbzyikDpCiGNifHBnx+RfGYI11ZEAKM27Pe+71+tFIxUPr+rCfzcN1aqK0qsBP8o0o2I22hWL64mCW8N5OjFWmm/VkUqXZKjPMfMchHTZD2Q5gFvrRKOvYpFjSpEOPXciIRId1FAO/0sp7yewCfaBpL48mtKdSopjrtFpraucDKuNJcKJMQHUGDUDSa9vCrhDo3rJuXoTBTFYzpYy/0/0TIu46UkmYhQVDlhTByyk3PdWR6WnS6tq1ktQv5vinA4bXgV+eARfKMk1bvQ2L0bBL9WCPxaNHOnEf7TOW6moPSdAu4mkxALYNu59TeOIhBZBHp3LndkNm7ickipTRpC1qemnDCbx+XEhgdhfwGjK2PR4QRYYg9M0mQAIQdnSr8IW0+daI+dYIb7FHvf+oOivketr3JCqvutsJq2GiBE79W8pvNf26Fz8gbxJXbjj9hT1/DMnRb2G8p0pEocotTp3gV/GIFJn9hFhX0yG5UcRkyIrp3twa1T8h+OWNFEVXVAUfLmtOOqZ34EdMljzzP8dEcGu4jPkTf8TWsOyeqtBw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR11MB7010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261021123027099003)(10067099003)(261022105027099003)(261026121527099003)(261021133027099003)(261028144727099003)(261026135527099003)(261102123227099003)(261022115727099003)(261022075727099003)(261021130227099003)(261021135927099003)(261022113327099003)(261021121427099003)(261026140227099003)(261026130827099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R2NoeEdvQ3A1aHFUUUs5OWVFSUM4Q1VNcGZjNjZpcm96NW9oamNiQnl3NG4v?=
 =?utf-8?B?SnQxUGpnSGNNUEZrT0lDWkVMTFVla3lORk1hNERVaHpxY0RjaUtIa1FMMXdr?=
 =?utf-8?B?ZGFITWgvTDdUS1Jkc0s2QXhVY3MreE5PMEh5QlBNRi90anJCQTJobUxxdjE3?=
 =?utf-8?B?enlFR2hZdzdnU3VSRm44N2xGZUFCaE5pYUJhdFllNS9DZmNXOXd3SGhXKy9m?=
 =?utf-8?B?RmF2dlpZdVhxUmt3UkpEVGRFK2pCclVMZUM0SUpMUjhacmkwWWpaMG5Odita?=
 =?utf-8?B?bEtyZ1VKZWEyWFBhcGxuZ0tqQ2VYaFhCUzF4Ykd0ZW8wVk42YnMzcVlCT21B?=
 =?utf-8?B?VkNXako5b0RaWjI2UUtCRnUzazdsb1FYek0vc01NQzIyUnNmVmhHVjZJUU5P?=
 =?utf-8?B?RytzODhpeHc1cFhjUU1LcHBxSlMyMy9FYldzNm8wdng1eUNkWUNRQW9BY1pG?=
 =?utf-8?B?aXY0REhoV01JYXY3MzdEdkJQMk1lV2ZGeSt5WXpkTzBjTWRtMERjQnRySSs4?=
 =?utf-8?B?NWdQdHRiN1IvTFNiQkNrNTExWmFRU0c5dVBMUzl3dHRKVk1KdDVXSC9zVEdF?=
 =?utf-8?B?TFpyWURsS3BTaW9jMEhvSVZ0anJBTkx3emZDellWbGNJNnVFblJPaFRmMkNm?=
 =?utf-8?B?MFk5SU5acEpDbGxPNkxUbHBoRWJiQU8ycEVvTHNRQzQ1ZDliOXdDRFh0WUVs?=
 =?utf-8?B?bVIrZlhqVkRnekQrTVRuMXAxbHNwUHpCQzMrOHNDV2JxUDVPVUIxZjRTcjF5?=
 =?utf-8?B?VUplUGJLVThqeTFTei8vQzJmMGhiVGcwSEJwZUI0OFUxazREeWtsQUY0WDda?=
 =?utf-8?B?L3JzNFlta2RUMzN1SVd3OWJDMWo2NGYzbmFpNVV1QTFEMXcrbWQyMlV3Tnc5?=
 =?utf-8?B?Z3lDc3lub1dRUldzZm5TOGQyM2lYV0pROW5MM3kyN3k5U3FEa0tEc0pVRks1?=
 =?utf-8?B?U1gxMmhwZGZ3K2RWZU80ajRVZ2FnRUd1Q0JPaXJ2QkVSVTF5emJoYUJab0lk?=
 =?utf-8?B?eWJvc0lYbENvaEFtSlhBUk9GeGREN2RxUE41aHJkb2Jkd1hkTnhmNWwxTVR4?=
 =?utf-8?B?d0k1eGtLNURtNVVpWDdFQ0orbVVuRFBkV1c1NUFvaUcxMld6SDdNT3VhdnA2?=
 =?utf-8?B?MkgycDlOZDZDK0hGRFBNZy9vR0xhUzhhYlE4Y3l6VWlEMkhpR25UMjJTNFdo?=
 =?utf-8?B?dVZtcTkzbkNJU1p2dWZCcmpvajFNQUsvV3crOFp5N3VpalBkTS95RXViOS9L?=
 =?utf-8?B?NldoYWNQejUvYi9wYXBuNDRuRWZQdnk2dmw1UTVPMFVFQS9kOUJtRmdIaWJK?=
 =?utf-8?B?b0RoOEdrU2xrOWVPNDd5ZjMycVZjZk9mNDJocnF3QTIrR0RmYUF3RVVkY1NX?=
 =?utf-8?B?RDJoWVRyanYwaXRUYmRkYU9DVTdhdk1mNHFaazVmekkwR2tyekN6MUhoWGxp?=
 =?utf-8?B?MEV6ZVE3bGpDbFgxeENpMmZkbndBdEloZ3FNYldWZjh2TmhGRkloTjNIWmk4?=
 =?utf-8?B?UVhqWDBwbXNoNFVrSGk1VWVUelEwNzhDTUx5WWZmUkd0ZDdTK0pka3ZqSzVv?=
 =?utf-8?B?ekRVUjdjZGRhcDhiNFFkYWdkblBMT1cwWXQzOXpvdWpXdnk4YTIwdmdDWFE2?=
 =?utf-8?B?aHhENU9Mcm5LRTFMb0hEbUQ3MXJoRE1SVnd1MzRpZndpYUt4ZGJKQm1MUnhP?=
 =?utf-8?B?dnVRdnROMFRVM1BHRzh3bUhKcmp0NElHZFlEWC8yU09rTmhia3VDeWw5dGtY?=
 =?utf-8?B?MWUvQ2RpM0NMYTdNZU1FRDNZbkRYdXVaY2sxNkd3SEduVm9lZ3BQMDhIaW9E?=
 =?utf-8?B?Y2xFbm1CNndUU3NkZkdjV2cyUm9meHpDdzBscXBWRkpiQjZjaWVtOFRrYjFN?=
 =?utf-8?B?TEJCYWtON0pIM1lWR1BDQ0llaFVqeVp2YWx6ZVpkQzhsQmpabkgyZHlEc0c1?=
 =?utf-8?B?a04zRlpaTWtndmhjSlNRUElHbE93RkZkRkY4RGZpOFk2VlNvUXRCS3E5Y1Ny?=
 =?utf-8?B?RlhpWWMzK05PbEJucmJvUmZvUkMxNWFyeVZFN28zRmdyV3FRdWR3S3E0dkhK?=
 =?utf-8?B?VmIyZnc2Sm9KSVJVOGp2aXVnSUpIb0cyZnVxZXVsSDRlYjJTeXZqTGFmdnFB?=
 =?utf-8?B?cndIc0tNNThxa2J6cXVHaTlBQWpkdjBUb0c4STRRRkt3anhpUTFyanJpUGVm?=
 =?utf-8?B?RWx5T1pQNmtlSHZSQ1VHSDZiclE5dUVqUmxsTWdSMmpvU2d0U25sZnlzMVBw?=
 =?utf-8?B?dzJwTmhsN2c5eGdrdnBkSU5oSnA3eEVKU1BibjFBd013WWlxcVhrWWxMSDBR?=
 =?utf-8?B?Qkx0STJBM2xpeUw5MXh1RVF4QzA1R2N6SE1yMHNEamVjamhoOWM0QT09?=
X-Exchange-RoutingPolicyChecked: HX2rAgxVYrj2efEza6PKKjIdhDtpHrYpaEVU85NS456e+rdmY07KUVAQeCJEO7tYe5ypnIOyeDihEj07a7SZSnpzD1B2JpT31oTJnqUue51vlFRlx4NC+mWtLpS1db6ouejogJeMzlfruRQ9w/+JKfZiojQzx15DL4igIbcG+ei0uBzlQV+LtFdqbPAOCMraRNKi9buIzpPPFp2wEGZAaMgLgNc7iL+KbKwkcpz9HVlxbEWApcoAKWBpWYR5d2Acalt1iiRGP3ALibv6WQNC6ZfOI2hDYjEJYMJ1h53er4GD0AAWQ9CLcww4HuwvxiOFucRsSrvCq3vHFITFxcOUUQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b12ccdb0-db1b-4b6c-f78f-08df5b05d6e7
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:47:54.9931 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YzRG1PmszjtjrdToOMUnUvivMtbXfQDKcSnwIN82a+oKoGADFX2yCpoT/YalVsxylbE1JedZ8R5KpExPxK+U1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8409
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/2026 2:16 PM, Umesh Nerlige Ramappa wrote:
> The size of the hwconfig table is reported by the GuC in the DATA0 field
> of the GET_HWCONFIG MMIO response. That field is 28 bits wide, so
> theoretically the firmware can claim a table of up to ~256MB, but in
> reality the table is much smaller. guc_hwconfig_discover_size() only
> rejects a size of zero, and the value is then used as is for the
> kmalloc() of the local copy, for the GGTT-pinned VMA the GuC writes the
> table into, and for the memcpy() between the two.
>
> Use an upper bound of 4K, the same as the xe driver, to check the
> returned size and fail hwconfig init with -EPROTO if it is exceeded.
> The existing error path leaves hwconfig->ptr NULL and size 0, so no
> caller changes are needed.
>
> Discovered using AI-assisted static analysis confirmed by Intel Product
> Security.
>
> Reported-by: Martin Hodo <martin.hodo@intel.com>
> Fixes: 8781f0515247 ("drm/i915/guc: Add fetch of hwconfig blob")
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Looks good to me.

Reviewed-by: Jesus Narvaez<jesus.narvaez@intel.com>

Jesus Narvaez

> ---
>   .../gpu/drm/i915/gt/uc/intel_guc_hwconfig.c    | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c
> index 868195c33f5b..a50002326ec5 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c
> @@ -3,6 +3,8 @@
>    * Copyright © 2022 Intel Corporation
>    */
>   
> +#include <linux/sizes.h>
> +
>   #include "gt/intel_gt.h"
>   #include "gt/intel_hwconfig.h"
>   #include "i915_drv.h"
> @@ -32,6 +34,16 @@
>    * The attribute ids are defined in a hardware spec.
>    */
>   
> +/*
> + * The hwconfig table is a small KLV blob, but its length is reported by the
> + * GuC in the 28-bit DATA0 field of the MMIO response, i.e. it can claim up to
> + * 256MB. Since the reported size drives both a kmalloc() of the local copy
> + * that lives for the whole device lifetime and a GGTT-pinned VMA allocation,
> + * sanity check it against a generous upper bound instead of trusting the
> + * firmware value blindly.
> + */
> +#define INTEL_GUC_HWCONFIG_MAX_SIZE	SZ_4K
> +
>   static int __guc_action_get_hwconfig(struct intel_guc *guc,
>   				     u32 ggtt_offset, u32 ggtt_size)
>   {
> @@ -67,6 +79,12 @@ static int guc_hwconfig_discover_size(struct intel_guc *guc, struct intel_hwconf
>   	if (ret == 0)
>   		return -EINVAL;
>   
> +	if (ret > INTEL_GUC_HWCONFIG_MAX_SIZE) {
> +		guc_err(guc, "Invalid HW config table size %d (max %u)\n",
> +			ret, (u32)INTEL_GUC_HWCONFIG_MAX_SIZE);
> +		return -EPROTO;
> +	}
> +
>   	hwconfig->size = ret;
>   	return 0;
>   }
