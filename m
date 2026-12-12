Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB66E606A31D
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 00:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dHzFIpE1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 262A310EAF0;
	Sat, 12 Dec 2026 00:26:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84FA810EA78
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 00:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797035067; x=1828571067;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=RJhlRWQGKmqzEetUcOtmk4gnyT956GhE0cqoxqzGuT8=;
 b=dHzFIpE1eyfv0QzIgWDRGdd/a6jOrUIYBFAs08kWa+oWBz/qDmg6XVYp
 3/O76RaI3ku8HFYPJ0tUJ9M0wDA6EwKi2PXRKlcSD1csLWuQ6l89BBbkL
 79DyJhJOAvkwuXZQ/SEAcBAEelwjssv5hLUsRf1lW7AsxgJvFEn0xnJR7
 NLlMwhokeJE93TEfj1lbXpqUGKpF65Kn/1so1eDv5X0adbqg2vGeooA4o
 DqCoefNmi16Uzd/xhlAlMwdVFoUsCCk1WME69hiHes2L5dVG71bA14gKc
 aChMisqWN4teoV4JWEqEYLOen+NUwgsvpjl646E74oR4MnAWcAUSgO8Iy g==;
X-CSE-ConnectionGUID: kkGA4M7TSeWsNngRxlY7OA==
X-CSE-MsgGUID: kM9LAIGbQWKH321MXQb2Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6083285"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6083285"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:24:27 -0800
X-CSE-ConnectionGUID: gxpPHAxDS4OlRHMjXGtoXQ==
X-CSE-MsgGUID: RhEW4SKaQ6qi7IjD29Imtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17714618"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:24:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:24:26 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 16:24:26 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:24:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FYwj6VgDBH7IsXH8yAv2PWd/TMitfbLP5dMAmEBuvXMQhpwb0P7WRBOlt6c/zO4TRl+BJgmIyuOqCM4J1Dh7P0xCcflkanIjA4N0qnnZ7u6jConpvqlha4ZVYuAu6LDnnVlpczWH4HkuTbIEWZmnSUyFLNEh0RYFlJ0AtyB7FPE+iK0uZrgQNDGXOkKo86kggQ2oSN2yQ2ULVs+MpfT6u1b3NHW/J04Z0RclOzbumksTHzVW6WnUU94ED2IZ/6cGRz5S3YpLmzjJjoqEXaYQ8IJjP0EFD9FgmQUWxyZ9eqgTd63GK6fYTdi+7uBsRkpMmA9n0ZsHxy2fIa+/BlDmPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RJhlRWQGKmqzEetUcOtmk4gnyT956GhE0cqoxqzGuT8=;
 b=cpeSQ77ZJL7fjzaYp5D98jDH3rNONCncmmcpgFYxi6LQBtk+5d95aYJx00K3+xQobWN/kEj8QuipavfqBtdfFTOlsGnT2lDDOCFEC4aknAOq9LpLBrPCQ8oHxoIEkJnqeC1jmLxQKidnKRN4hbL8RKgJCulWF1I2mReQsvoYYuxP5u2N6cAYHKREWmZqDgI9TaZfD6BrrQ6nevyWfPTR0lQIoBy/MTvyS5UmePp6+ECvW79UmI3sM3BKkechZE3CCqbZQfvWgPADf5D3RHbrvGuVoiU3IrBI8U8U3FO4lxF321fgH7NudCEm7na/wwiq5B7wg9aEw0sV0vMM+CR2mQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by DM4PR11MB7303.namprd11.prod.outlook.com (2603:10b6:8:108::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 00:24:22 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 00:24:22 +0000
Message-ID: <836dac71-b032-46f6-a957-b8737bcab5e5@intel.com>
Date: Fri, 11 Dec 2026 16:24:21 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] drm/i915/guc: Don't unblock a non-schedulable
 context
To: Javier MV <javiermv@gmail.com>
CC: <intel-gfx@lists.freedesktop.org>, Javier MV <javiermv@duck.com>,
 <jani.nikula@linux.intel.com>, <joonas.lahtinen@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <tursulin@ursulin.net>, <matthew.brost@intel.com>,
 <umesh.nerlige.ramappa@intel.com>
References: <20261119145709.6735-1-javiermv@gmail.com>
 <20261119145709.6735-3-javiermv@gmail.com>
 <36550aef-eb29-49ef-9b6a-37ff6e67e99b@intel.com>
 <CAG6q6aW4kkR=xzhUxwRN=K9s7tUCKR0OFo70VVxJ+ATt4UsfjQ@mail.gmail.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <CAG6q6aW4kkR=xzhUxwRN=K9s7tUCKR0OFo70VVxJ+ATt4UsfjQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR07CA0026.namprd07.prod.outlook.com
 (2603:10b6:a03:414::26) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|DM4PR11MB7303:EE_
X-MS-Office365-Filtering-Correlation-Id: f1eec68a-920a-4087-cbfb-08df57e64525
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|5023799004|11063799006|4143699003|261009220027099003|261009223327099003|261009221227099003|261021121427099003|261009221727099003|261009223027099003|22082099003|18002099003|261102123227099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: USJddx6xMRA0bPc2xO9dHywgdBGOJc1JK9Cvesz/l7hzXQ8ZtcvFXlw3GtcQFJDFxDoeq6P2et6j5U7e1NCbTvl6rf89wL/8ChpouAqdFixk516fVfwBdzwmOCmAXF5k/qFxZWvJdrf6+GGObOMlI2x/b7BnrZ0JPMjY/QKEN7i1xrl5wT0j2nWRwstDpeEmppjjbqK+mxZjLKmy/vvWQzpbhMpvf0hktu18Fkju0Zj4oTTT1bLEvXoGBFYzJAA9WjQPlnrVXJXzlDAjdBQ4JtJtpQYiv5t/5Gb17eQTqgTKXR2X9SLc4W0pZyqriDvUmZRaWGBeA+j9xHV68748FA+gjS0jM72qWsmFBGjpVnCDXVSUg/OlIHFlmca297oE0GkF8AsetizRoxg/CObdcxVQGs9/wjHTYQ8Da8powy8iHLBZtkHMP/GwDnClu89KH9Ca7lXK3ys0p1fGR4Zos9xO73gH1rZFzJn14gsCogeQR7T9ZsBOMyvX4qR9keQzgLRnULPlfW0d1N9TR5xwa5FNnSpZCxI95RBpeDQSusCGbdQrfalhEfCPHzk5o5j1BMrC0NZ+/3d1zD1B7KMRfJdpCOQj4gIHuYcUAFG2+35OZ34WJ72LrUVwvtMLArSXsvBA5BDxK47UGMDiSFOc3G8AvTJ6hQswH5TPPqgvU5w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(4143699003)(261009220027099003)(261009223327099003)(261009221227099003)(261021121427099003)(261009221727099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(56012099006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c3EzdGpyUlN1RjlQYzBZalNqYzNFcUVsTjkyMmMrZjR4UnU4bmI5eklFYlJG?=
 =?utf-8?B?aFVzaEU5YTkwczRQa1NpV3d3UGxHcStQYVFwN3NMT2lDMlZXSmZod0FIVldv?=
 =?utf-8?B?eW1JWUs2TkVxOUxPd3FYank5U1dYbnJTVXhqU0E0aCtpUC9sT2V3K1IzZEY0?=
 =?utf-8?B?VEZOQVkyMEJHT1N5MlVnWVptLzc0dlpEU2o0eVloemZxaTRpTlJ1OUk5Ukxq?=
 =?utf-8?B?ak9LS1pNVjVudDFhMHRZd29pV01xYWw3NHVNODM2elptSGFmcDN3dElGTEVM?=
 =?utf-8?B?MXU0d3A1QkN2T0ErdlIvWVgyUWZzVW9mQ05HRlk2RjM4citwMXFxM1F4YlJy?=
 =?utf-8?B?dDRIWVc5SVB0MEpJaEV4UVBoQ25tenZyZ1JOYkF0eDljU2lpVVNTQXoyTDV1?=
 =?utf-8?B?R1ZEMzQ5MTN0bk9lblFzeVJNNDBQVituY3dHdGhPclpjQ1kvWmQ0bWlvRUJD?=
 =?utf-8?B?OU96dHNaYnVjL0tUZGlrcityTVBCRHRPZmFuZXY0UHV1b1RTN2VrTjN6elFq?=
 =?utf-8?B?OTdnOFR5dmpZcnBlL2YyOWNjWnEyS3FJRm5ibENkMTh0M0VXUTBjcGovYjhT?=
 =?utf-8?B?djVFRW9NUWVqNlA5RVdkeFR6Q3ZKckRXQlArNGszQ2NGa1lUb3lNNnFickVX?=
 =?utf-8?B?UWhJRUQwUnpqOEY3Y0diK3JvTGR3UnZNcElLZWhvRlNBNWRXbXRQV3JXQVhx?=
 =?utf-8?B?RFRpbTJub1dlRWVpa3I4NGZMZDFLUVp0UTFublZCVEhlWURjaWs1UHR0UVlX?=
 =?utf-8?B?QWpLQjJaZ1NBUk1tWFA3NjBPQlErbytuSTNpK2p5YjRNNzIzSXJmUTQ2Z1U4?=
 =?utf-8?B?cHJQY25seUhVWkRmT1JwYjVzSC96YXhyVjRQNzBPQXVoalNRaVpQbjJWNnVv?=
 =?utf-8?B?UExHVGNIT0tvMzF2dWRGNXFxelltS0p4eTc3S3ByOVMyM09JcW5WT0xVOVQ4?=
 =?utf-8?B?ZGI3cG52TXJKSjNKN0U2OElMMk5BaWNIUzNtQk5Wb1Z0aVpXQXlrendmLzVF?=
 =?utf-8?B?aFc3TGRRK2RLZzBSOWd6WTFNY2ZqcURZZWVjbHRhMG5oTERKelhJc0VVeHk0?=
 =?utf-8?B?UXVvWS85T0YvcU9WQ1doUklqdndhdXlCNHo4V0I0MjlCUU5pYnpYeUVnK3ky?=
 =?utf-8?B?dkNBbi9WcjJEWERPaVpPeFRNRFZQWHIvTStLaEdXMkdtK1FUYWRtRW5aMEc3?=
 =?utf-8?B?em5wMUJtMENBb1IyQ3NXc2ErOU55RUtKM1VOaEVWMGtRZ2hncmI5bFFWWnRs?=
 =?utf-8?B?QnFHUS9ZaDVtMGY2M21ZRzlrUlV1R0tZOGJYWkdXajdhWElOa3RKaEVKRHor?=
 =?utf-8?B?RkxVTEk5TnFjSFJXdDIyK1h4NEtUU3JEVUt3STZvbWcyVms0WWYvWElhVjY3?=
 =?utf-8?B?cHpEQWdHVDNaSkJOck9FMTNjSVlEK3hhYklTZWFDcjU3VU5uNEhmWUtHUE5m?=
 =?utf-8?B?R2JrdjRPZ0tZSGhOR3FQMFpvUnpycXY0NW5CWkc0S1ovOU90K3hnZ3RBV3Vk?=
 =?utf-8?B?UWxsOFBaZTBMemNYbGp2c2F3TGE4ZHNicjE1M3RyODdqblo1S3d2ZnROdnhU?=
 =?utf-8?B?SHpBTld0Q25sRHdFVU9XTnVTdkdvYTlJWVdNWGpHdDZCSlc4Y1ZyQ05HU09i?=
 =?utf-8?B?VmF4dUhWaEh2aytlbTBjZmlmT09HbE5UWXN5Mk9vNUMwZ2lpN2tPOVAyNTUv?=
 =?utf-8?B?ZXowVW0xc1pIcWRHNTlIZlJ3TGtjMDUxTW9Za0FYaDRVK1JZUXZmdFFjRG5H?=
 =?utf-8?B?NHdmdVJzN0krQjZxUkt1UmtmYmJzc3h2YUhValZMam9Ob3JCcE55NTYwYnB3?=
 =?utf-8?B?UjV1eWxFbEJISXFBNVlPdmpzVkR5WDd2L3FlTkVSU3d6ejlLQzRWRmhvcDVY?=
 =?utf-8?B?eVZuVGdmbUMxU01PNWlhenlYYjVxai9qYWZvVmtubEZpV2xReXlnS3daSnZN?=
 =?utf-8?B?WSsxU2R0T2xIVkdTNTlDczNZQTN5QXYrRlhEdkYvV1JOb1V4REo5N2l5QUpv?=
 =?utf-8?B?bUNTM2JZNDBmWE9XbDlSZ3M5NE1GdzBnNCs4NWp1Vm8zRWthRjZ3U1pMTkNj?=
 =?utf-8?B?R3QyWlN5V1ZBbU9SUTVUVmJTUUhpaEdHUUFsTEZlSXBYNDRCaHBOM3FKM3Ex?=
 =?utf-8?B?aFUvY280bG1URVFOV0xzRTFVejVUNnE3bjdsNHZsWnplWTVPWklFWHh2UHRC?=
 =?utf-8?B?cGExYk5oYW5VZUwrc2RuYzhPUjVMNUFYcWlwUnU2OWtpUHhoMEQ3ZzBCVlho?=
 =?utf-8?B?RTFoZHJuaVpwYWY2NmZZYXorTVZqZkpmbzlIbjFoQTFKU0wvby9scFU5dHJn?=
 =?utf-8?B?ZDhhaDYwVWdiU3FxR0x2bS9mdGhtWXhyTkJhR2d4SUxrOG9ocUJGV1F0WWhZ?=
 =?utf-8?Q?4Z2wjdNQQ9eunITg=3D?=
X-Exchange-RoutingPolicyChecked: Zw/ff7CaXUYCJ79zWyTinWvaGR0SfDSzat4m4QGs6XTV9ypV5URCQugNediLTiD9ErqDb4ISYTYDw+HUV5mSXfYeBsBg4f323kklRubSsOVUKM8KjgFjAp+THBZQhOr9ICV7zmFR+EkA+iaWOG8utF2d3B66+NWvZwYi173PMJaUWZHcH4aGdIAF3nF4MUG3NEj3UjEeYTtq2mW0gnvlGn7SqLzyhp/iVUHa1TUHan4O1VpyWISE3nqWLzFVDzsBSRhs6KYT5baz35HE5Dp+iJRuglJNIP9WYDmye4NBwMtZrv4ILbX/G2OTwO/fR4dtiMeqXftdkhHRYB1alGMEdw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f1eec68a-920a-4087-cbfb-08df57e64525
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 00:24:22.5540 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: raBR5cMeFyYHjesQEpvSfw6ECgC66jcIykY8/DtoNbvS0/JTPv60PSodjDMTAoqUWL12cTwQWhkDMIuvp/uX+39hnm4FOEC2P20mxdJ2Xdw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7303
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 4:14 PM, Javier MV wrote:
> On 12/11/2026 11:26 AM, Ceraolo Spurio, Daniele wrote:
>> Who is ignoring the second reset? once we set the preemption timeout to
>> 1ms the GuC should reset any requests after that amount of time if there
>> is competition for the HW (which the heartbeat should periodically
>> guarantee), so the second reset should be handled like the first one.
> i915 is. GuC does reset the context again, but guc_handle_context_reset()
> only captures and replays when intel_context_is_schedulable(ce). For the
> banned context it only logs a debug message, "Ignoring context reset
> notification", and nothing completes the requests already submitted to
> it. It's step 5 in my reply to the cover letter.
>
> The message should say so, e.g. "the second reset notification is
> ignored by guc_handle_context_reset(), as the context is not
> schedulable". If you'd like this or the helper for patch 1, I can send
> a v5 with both.

Thanks for the clarification and yes, I agree we should add it to the 
commit message. With that:

Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Daniele

>
> Thanks,
> Javier MV

