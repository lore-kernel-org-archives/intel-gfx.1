Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3791D606A31A
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 03:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AVlCsrWk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD01710E249;
	Thu, 10 Dec 2026 03:35:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A4DA10E249
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 03:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796873696; x=1828409696;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Eg92dSvYN+s8ks9U3cOwNGFgjOzMUbW0Zw44a11qn1Y=;
 b=AVlCsrWku7OliEEJgbPNKbJT5WW88pQv6sL7NBmYTDqpL5hDuGD6GWnm
 0mT5F22kQNYuMWD1bSgL5VCYXhHzNf6n7vXjl1xR1YSSt4o7uh4a7xm+e
 KHR2mcq6Gzx55tEFeN6Jm4JMXhnj/o9iKW23RtufQx8toLl87XPyK29F8
 NCzDC2g6ukxXwKbSqHZJz/BIUjNBnXt6/xxQKAh2+ivuxkYkgbs1FBmza
 WF4uXin7H9bdu3f1EFH9RjZ6TyKNpgC1INzOeDALHsKoSSSpUVEA4re4s
 3nh7ofZ75ED88nx8Xm3PIGZcSUWdRDVs08sGSEntNehvh/AZuoeY9bKOF w==;
X-CSE-ConnectionGUID: YazPUCogQ/GM2GIj1oGQyw==
X-CSE-MsgGUID: /BzGYoI+Q4m8sJArR+2aVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5972426"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5972426"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 19:34:55 -0800
X-CSE-ConnectionGUID: r4u6sgBlQlCO81oJEtFxnQ==
X-CSE-MsgGUID: OcylKVnjQ4OKNO7sI2fdag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15512277"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 19:34:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 19:34:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 19:34:55 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.16) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 19:34:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z7Y1sHBZt5uiX17PTPs2W0x7S5IaolfRMmdn+BeuKc/e6jXZNKHeZXyu0WGK0P3Po6Aq8BPxOl3jq2U7vbB9JD8EycS7c95X2yDpB6wWqityVIl3EjBre4+rdGWTpxRwgsthX++zGHvTF2zjRFpHvL0Ab3rDgR4aMc9xV+6c/TRXSzH4FKlwusqP7LG79SL6IUpep7RPCD9zVRnGow89NvXKd/REKeKmRhEdLwYcK7VyXdVv3GfkeDPTSFxcWrASsv+wby6u5KzS/1t2iT+oVBJXflCPcl370OcgRlu6U3WjtgRB/Evdc7dacoPquMGLCJIFKyb53rvEclmTSwQ2Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Eg92dSvYN+s8ks9U3cOwNGFgjOzMUbW0Zw44a11qn1Y=;
 b=Xf2Ol7OO43hRSla8070FchdngN/xHnQvFwl6HhGis3m6j1HIfK4PPJ3fey/VjEyiUsJeHAxVBrsDHeoU4k8G8e8eTEsTDt9+EMm5TlTNpGk+E2F+v2+ydwm6qxmoi4owkGjgnkUkSAEfeccJ4BAf0nonF9CNhFqlFw9FfJIhKX6Xd5sti/lBhkqVTWENl/zp4jq9kZYd8pFhzGH/n8JrCxcnQodyQeWXIo8F4nHG9XnGgJnj5CyTT0Xn5+f0VIAVXvUXc2bHToYr/omFf5CCHoyE2e4pRi3x/4xEuQLVu/GLZzHvmI7DiZXwUyrt4k4qoM7VgKK4+IjjZ8GatIAi9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPFD24E991EC.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::52) by SA2PR11MB5100.namprd11.prod.outlook.com
 (2603:10b6:806:119::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 03:34:52 +0000
Received: from DS4PPFD24E991EC.namprd11.prod.outlook.com
 ([fe80::4886:c670:27e3:b0]) by DS4PPFD24E991EC.namprd11.prod.outlook.com
 ([fe80::4886:c670:27e3:b0%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 03:34:52 +0000
Message-ID: <1643b1cc-b677-4aef-b9be-6336ee5f34ca@intel.com>
Date: Thu, 10 Dec 2026 09:04:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/i915/perf: Enable the stream before installing
 its fd
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <intel-gfx@lists.freedesktop.org>
References: <20261209222623.4080906-4-umesh.nerlige.ramappa@intel.com>
 <20261209222623.4080906-5-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: Shekhar Chauhan <shekhar.chauhan@intel.com>
In-Reply-To: <20261209222623.4080906-5-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0051.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ac::9) To DS4PPFD24E991EC.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::52)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPFD24E991EC:EE_|SA2PR11MB5100:EE_
X-MS-Office365-Filtering-Correlation-Id: c72c4711-4712-4e6f-929b-08df566e8cf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|5023799004|4143699003|18002099003|22082099003|10067099003|261022113327099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: tssi+8wXh2iRUoIt2xZqgvX9r23lCX0a27lzBgsjh6GAlEWu9hxGVo110YKTyO3Rim9I9Yq2LQZFRCGRfaBJUR22dhPycSVtNslN5kNbENKnwPdlcnT4ZKdMM71CdCqy66Q060TjKGcEfFmav8X2RMncWuCRvqjIby+F2SQ71Wwr1jXTLgSptggTskpEu70VLPZKi0cmPXKKn5nkkX9Lonpysq/+NWf+rtRnelbvdJOBEpkAvmWqWreaTmJnkreEIRWF66rxyFoHvoXy+xNW5H8lNk2rHjfYXS5MA3RxI8Vf8JABgSmEE6xDJh6MUiaWv6lElU4Req/6eZYCqrsgs7V00CMTb5RwfOUNbi7woBF8iHWH1QxEOkAprBmKf8iGg4md713tfaMRJ9Gulh5AoLn+8IviQYGpXakAtq7y2tD54/lymKCuZep0w+XWOLlKPsiUvCaMZ/s9zZZ4Vqw5FZAI2UvXrz/MyTE1ZrJEF3GDzgr7x35IzuYpbwbdm/IsiK5dLpQ8844k8zTpogUufwMYT0V+LygrFvxYrwltR/Ofnp78Cj+mkN+7r1vKyBfI8RGPJnONU6DImANL/p3DTcWizX34DuKIOHl+7KA1cU/EC3Ot03V55K9JHMbek/qr0vRn+81pKyrtoJTeI0LwwK8rN+ey7uwPDuAUigzBDUk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFD24E991EC.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(5023799004)(4143699003)(18002099003)(22082099003)(10067099003)(261022113327099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aWF0SEUyR29xM3BUVzdlWG9xQWRwZ2NmaHZmOWlVTER4RmFXa1RoN01qYnRq?=
 =?utf-8?B?S2dqd2E2YjBQOEVsSmQ2aGpKRU1LZDFwdHZWeDNDdmoyM2N6U0VURytwRVFy?=
 =?utf-8?B?d2F4cmtJNU9MRWZPOEdVREppVXZNcDFNSXVVRHRzUzM1djEwRkpXcFM0dnJj?=
 =?utf-8?B?TVhqWUZzUWhVcTJDUHV6dFZMZjZzdGhRUVFaejBQbEc0dzQvbHZFNDhPTGp1?=
 =?utf-8?B?UFMwbzU0TWlZV1hTMlhXNGlOS3FSRHVGZWFVUDE5TWZ0NmFwYVhuemRzaVBq?=
 =?utf-8?B?Q2ZDckgvVzQyMG9UL2hFTUlBRW1nWUkxYnVWUnkwdFIvZDdHaXM3a3doRk81?=
 =?utf-8?B?b1VaTkxmM1RPM2ZFNVNycTNqb2lGNkk2aHI1c3k1THBFVmg3WGtJYzlrZ3Fr?=
 =?utf-8?B?OENNaWpVYkdMT2NxUlI2SjhqbXl3RTJWT1hQTmQ5U2dxRXJveWlnWFhLcnc3?=
 =?utf-8?B?bExWOHFOUk1pRDhxUUNPYTFPbjVaUGdFblViQWd1Z1pXTDVwbmtzVWdMdWt5?=
 =?utf-8?B?VVNjcmxrbnRBWEl5bTQ3QjhQb1ZoQnlPOExGVXJJTmMyNHNOMit6M2N6cWc4?=
 =?utf-8?B?c0tRWi8yZ2RlLzhtN3E2dGpVUlRlYURwU25vaFFHOFZYMExEZGhKR1E1bXZv?=
 =?utf-8?B?SWduQnYxaWFKTlZHZjg5VkVlSGprUTdXR2RnZ2FhNlhUdW42REFuZ1FDMjEr?=
 =?utf-8?B?QmVpRVV5Q3I4VmtBTERucnNFYmVGUU9pWlEyYUJweG92T1BMMHpsNlB5dFVF?=
 =?utf-8?B?bkVnNkdrVTUxblZWbEVHYjRXNm9LV1dCRFp2bU5WNm1na0FrYnhFNmRvcThJ?=
 =?utf-8?B?cFB3VUtHd2hLRVZVU3RkaHV3c0dpdEQwYTl6Q0YzZHh0SUxrUW5YdUFObklL?=
 =?utf-8?B?UlBCVU1HaURkNHVWUUVSWW9KWXpVdkYwQ2orbTh4eGZHU3hvcUhOM0lVa3FN?=
 =?utf-8?B?dVVidGtLZ1JZcGhzekplTE01dVdBaS9FZjI5bU42T2JtR2dpNmdvV1N5aWlw?=
 =?utf-8?B?Z3dhTjVNMzlWRnR1NTdmNzVzcnN5MjAwUDg5dFJYdnJvUmJHVEpGc3Z6cFZR?=
 =?utf-8?B?RzlSTUMwQTRBVDJOVGI3aDgxOGJsNG9nUDlqQjdyM3luSXp5Ky9sMitEUTdh?=
 =?utf-8?B?S2FJL3Y4cU1jcWJlc09wcTFhZHBjYTQxU0x5M3pZRlpQalAxcXVvSFJRVzlW?=
 =?utf-8?B?d09IVWM2WkhaSkpRZGpUeCs0TFdmc1ljV1JoTitWcGkrY214bytOK1R3aW1p?=
 =?utf-8?B?UjVobTQrMEtaSUQ2dVN4dzFSR2NGc0Q1dDBpOU5sNmY2dGxUNEFLVlFuNXdS?=
 =?utf-8?B?YWdMalpmdERwVTc5RDllQk5DSTRhMG9Kb3haMjJQZ0VzY1YyYkJyVzRhd2Y0?=
 =?utf-8?B?WTBYRlBhVGkrVXBGaHJjdnBHS0dyaXl6SGIwVHJhMmg5d3lGQkluY0lkNHZU?=
 =?utf-8?B?d3pTQXBXYmVxZVhCMlJidHRieW1KSmY4MTArWi9MM0czb0pZcHBQY2dubDRR?=
 =?utf-8?B?cWdiMlpUY3BsYVQ0YXJqVGVybUk0bzhrNjdSQlJXNml2blAyVndNdkdQczE1?=
 =?utf-8?B?R0xhZFZXQ0x2SWJ4UFoxR1VKckFFYTBzUytTNkNvSkhndFRyWE80Uytzd1M2?=
 =?utf-8?B?djlSaVNCcXpmdXZrZWt6TERtQjF5QUNxODJ6VnFpNm9wT1dWLy9oOGlLRktt?=
 =?utf-8?B?OGNSM2hqa1czWXRYRW9scjZMWXBRZWNvajc0dUdWZHNWNzRIU09QZC93cUwr?=
 =?utf-8?B?dGRSS3o2V3l6SExaTTVYUjZPekhtMnNYWEh2WHhFc3Fsb2NYYUY4akJSVlUr?=
 =?utf-8?B?dlFhZjErTnZZTGplLzRDN0xjSXZjcWJ2UGhXOVpIdFlHUXRnR09GYk93ejNi?=
 =?utf-8?B?TW9zL1MwWVJlZlVaOEFLeC9icUNlTG5jVG91T28xSlFHS1RCbGlseXVueThR?=
 =?utf-8?B?eWU5UkZrK1E0MFVKb3dBeHFJVGp6eXZoVTJkeDBQQ1Q2aWVRcTdCOHJKaGFE?=
 =?utf-8?B?TkJDVDBBbFhSdWZvSGZ6Q0FQSVdkbTlnNnp3TXZ2dU5YMGVsbXhwa0hMUE85?=
 =?utf-8?B?N2JrNjk3c0pNcnFSZmVMZUZQeVRxOHZKWm5wSGhhcUQzY3l4ODdZcVl0Ynk5?=
 =?utf-8?B?b0dvSnFDd3hxNENsNkphd3REVkhXZkI1WVpRTzZtSEszNXB3cHBaK1hianFj?=
 =?utf-8?B?aVF0eXllZjRjOFBMWkJTL0h4S3FWd0Joc0xrTUVuM2ZOeFp6QmR4UU0wTE1w?=
 =?utf-8?B?eXlWK3FaOXBoOTNIK3p2djl5aldmM0RKaHVhNWR1WUVPTCt3RHhtT1ZjZ2VN?=
 =?utf-8?B?UXdOcElCbXNJVXdhbzRSS0Nna2ltaHlhMENRc2dLLzMvTUE4ZkhteUdRMmdE?=
 =?utf-8?Q?swvj3P4oPfWfSdnM=3D?=
X-Exchange-RoutingPolicyChecked: N2jogt0IKo1tVxL18iQSIxyqfEwJj0+jMBQMJnE+mZRVQaBmj7wZBleLoODKtgqWjnKyivrwDiu8M23VIS8eY1yvfOgB5T+Ikvcm5i/uFGKBbRISdqHj982Oj9nbQnNrciUEndkQwl3H/hEWMZ8ugmBLaDOm4WwGKrF8XeVeivrm5YobVeZgnWtUkg5oucyDm7xHmcKcGCJHtgF61ygLT+gQ5aA4zLwhOiM6cnoidrbzcshFDje1EmibZGc3il61n2B3xvjDsQDo7mdvGbQmrLUGMwHAcmghpfOnCZayzj4hLT76lwGrkn9ESog1PGcDo93QiztFUC+cuXXRubGX7Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: c72c4711-4712-4e6f-929b-08df566e8cf8
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFD24E991EC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:34:52.4714 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s5FITxYqXEn49lKi62rVp8xLxM3o98meVC0pyeANmw/5idCCYcrMlBgFCp1ZEVTFcDNChmVz91xynThC+9YnfErWEKS8NtcbBRwNJ7wGY+M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5100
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/10/2026 3:56, Umesh Nerlige Ramappa wrote:
> Enable the stream before installing the fd. Once the fd is visible
> to userspace, file operations can run concurrently with this thread
> and they only take stream->lock, which is not held here. In
> particular, an I915_PERF_IOCTL_DISABLE racing with the middle of
> i915_perf_enable_locked() could clear stream->enabled and cancel a
> poll timer that has not been started yet, leaving the stream with
> enabled == false and the timer armed. Nothing would then cancel that
> timer before the stream is freed on release.
>
> Fixes: 2db609c01495 ("drm/i915/perf: Replace gt->perf.lock with stream->lock for file ops")
> Reported-by: Martin Hodo <martin.hodo@intel.com>
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

I didn't check, but I do remember that most of the Xe-OA code was 
brought up via a port from i915.  Can you please check if a similar 
thing needs to be addressed there as well?  Other than that,

LGTM, and with that,

Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>

> Assisted-by: Claude:claude-opus-5
> ---
>   drivers/gpu/drm/i915/i915_perf.c | 20 ++++++++++++++++----
>   1 file changed, 16 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/i915_perf.c b/drivers/gpu/drm/i915/i915_perf.c
> index 19b82427aa41..96823dcd3fae 100644
> --- a/drivers/gpu/drm/i915/i915_perf.c
> +++ b/drivers/gpu/drm/i915/i915_perf.c
> @@ -3900,15 +3900,25 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
>   	if (param->flags & I915_PERF_FLAG_FD_NONBLOCK)
>   		f_flags |= O_NONBLOCK;
>   
> +	/*
> +	 * Enable the stream before installing the fd. Once the fd is visible
> +	 * to userspace, file operations can run concurrently with this thread
> +	 * and they only take stream->lock, which is not held here. In
> +	 * particular, an I915_PERF_IOCTL_DISABLE racing with the middle of
> +	 * i915_perf_enable_locked() could clear stream->enabled and cancel a
> +	 * poll timer that has not been started yet, leaving the stream with
> +	 * enabled == false and the timer armed. Nothing would then cancel that
> +	 * timer before the stream is freed on release.
> +	 */
> +	if (!(param->flags & I915_PERF_FLAG_DISABLED))
> +		i915_perf_enable_locked(stream);
> +
>   	stream_fd = anon_inode_getfd("[i915_perf]", &fops, stream, f_flags);
>   	if (stream_fd < 0) {
>   		ret = stream_fd;
> -		goto err_flags;
> +		goto err_enable;
>   	}
>   
> -	if (!(param->flags & I915_PERF_FLAG_DISABLED))
> -		i915_perf_enable_locked(stream);
> -
>   	/* Take a reference on the driver that will be kept with stream_fd
>   	 * until its release.
>   	 */
> @@ -3916,6 +3926,8 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
>   
>   	return stream_fd;
>   
> +err_enable:
> +	i915_perf_disable_locked(stream);
>   err_flags:
>   	if (stream->ops->destroy)
>   		stream->ops->destroy(stream);

-- 
Shekhar Chauhan
Linux Graphics Software Engineer
Linux Platform Enabling
Intel Corporation

