Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2949F606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 02:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TMq7uE4q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B64AF10E2BE;
	Tue,  8 Dec 2026 02:18:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B13B710E2BE
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 02:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796696306; x=1828232306;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=ytQI9cFUQ5lSDbY1pSzxQarI1eIXa3aP0/vMkt614DI=;
 b=TMq7uE4qxFvJFAJJGipJ9kIeyq8lKDDfrprRg2CyK87Oyup7/lmOSV4h
 sTgfhG2XyJ9ZVUP7YAf/dYzAGt9PcH26DE272OEnPSbqDzVZzcXHooiNQ
 riGCdYNzJ3KnLwKu0DumnR8XqEouoBawvN1beqmEhslItkMxZdcnFIkiC
 mAbk6DxjsRKSdj3ZA/z3Q+7X10n6oB/MaB8t4aM5GPUQwkJ9T1IV22YUT
 gS2707tFZ6CoBQc+RAISbzxN31mlnykFmSbIIRJcrTEr+cW4HTaKpv1hb
 ZsEYm29oT//cVYxA2FPBgLSf+kJQpNC107zXucL+iMmr1Aj+lpw5V3PBm Q==;
X-CSE-ConnectionGUID: Yjxb/l8fRlWi7AV+KC9nWA==
X-CSE-MsgGUID: s/LGQqPxQbK9G33d2kgIDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5485094"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5485094"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 18:18:26 -0800
X-CSE-ConnectionGUID: fkpoBEbXTsaURWkPOpJ5+Q==
X-CSE-MsgGUID: LnNgbKrsQ4yBVmo88cQfWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15447929"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 18:18:26 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 18:18:24 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 18:18:24 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.21)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 18:18:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uqO+3e9UuGOL6va8R2UpLrFfMC/917AxAdwJ3HI7wyQyKn7tWWLWLD4mPpuGIPHjh6bFRIz2DIo0tW2d0O0/43Zw/AeK44NY7Aye2GLRBqYaf5rx48KR16oyXPEz7eQTUGxSBURq9BvVjhfKBmxQlYqIn1Pxqy96X/uTmyjAkw9dG6ScTsa5fqfCFTwLrCyJi3V52Qlwkzaj8O0onQdeSqMmqWFzXVkdvpE/UZZdJmaI5BdYgJwVeQ8bOfSOMgsWlpkIAdDQyElqYKaB18Q0zFpn+NDP79Fen0i3m9p9pm2EThphtBZnIe4APOmRq3RpPPf8b9JSffT+UoayggMILw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ytQI9cFUQ5lSDbY1pSzxQarI1eIXa3aP0/vMkt614DI=;
 b=siE9Q6jyW5LEtdrgqBfTHjP0zXYcfRcm96NFQWt9au0Ng/d8tjENi1bLHzmfEDxCaIiK3oK4akOQ6b/+syw5ob6x60Ab71dk5ianm2vnL9t5RY94hyPLLfwbLIL4rO14F5AstW9U7iIvGZP3kuQVblMt9YdEeEUeiCvVeAuV+wYkVzyoslxVy7TpOpUzRZbnH012xaO2PyTUZc69KsPN4eaVhzxIFR1MQWvq3B85r8nW0pR0KMz3dqBDKZU/aWeIW2nFAXNHEno6nlCUrXqbOeCKjxwBVfRJJvhhnwneiXfcn23yhh4Q9BV1gGRWVfOH89PfenB1qawMvT4i1UWkpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by PH0PR11MB5126.namprd11.prod.outlook.com
 (2603:10b6:510:3a::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 02:18:16 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:18:16 +0000
Message-ID: <27ad9de8-af98-4b10-bf10-efc9ea5b2781@intel.com>
Date: Mon, 7 Dec 2026 18:18:15 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] drm/i915/pmu: Use a delayed wakeref put in
 get_rc6()
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <intel-gfx@lists.freedesktop.org>
References: <20261203194610.2030696-4-umesh.nerlige.ramappa@intel.com>
 <20261203194610.2030696-6-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <20261203194610.2030696-6-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0167.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::22) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|PH0PR11MB5126:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d16ed23-2079-4253-95a1-08df54d184f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: c22b2hb2LRLsMN7qf8j/NAQ2bYBislUdc1EzDhnotu5p5mfvJYENxMk8+Clbg4HFcIs2y6R+9kmIYbkhOshMGRgtxo+Ov8HmjjP6shay483jsHoz4cOKyWeRFaG7IHFU19Z9BFe+PXTK/XiUV5QLFof0L8toVbiJ0gPEhET3Fkmvv2W3UkjQx6xOrZW9rbHPCJiQtLt3rpISRvhI+jCL86DLbuq57VjDr8pGOcrLX8+dS9RiXeVoPqX9ummZRyOfmdT6oKoIu+mUcdmDR6mPCCPZGR2vOm7FGB2gdLBL8aTHzpDe5vciUNnEcA6odkA95+hYeQt2mj2OSPv6P+CLVYBJ2dOZl/vOZt3jSiYfQn1RzXDHltm+9wha+RXobOdbZvdd6ztppB8ESCwB+wM48hCw/GgcLl28kA9qnC3nL2afsMrJvAmeWuZErp8/wqJX704HsOatKitKxm6ooW0A+DvLjBQo1jGCiRu5eVXL0YL8TEWiwOhPGf0/4Iz6ClDB3g8X9rlvSLHGcgnyMRNcu+f0htI7HzTnMhr0Sn4cDG20pJO5YttYIZj4NIFlVbe0iq87ZCa5HrXPzgHzF5JnoN3E+wXOKU0+FoXpRbmj7XOSwIxuQgor7DLiksBqESzSAdrfxYktlQcOJu2CKoDHM4XW/GGLqGbBngT77EeBYa4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YTNweXZ0TmtsZFlRR3JTMFJzZWNleFZuTUNOdXJBcUNyQnR2cW9KVjczbEQ1?=
 =?utf-8?B?Q0hqcTgyVHRUSXg1aWFXYlBSbDM4M21seldCZXVVdjJIcUd2MkN3M1NQOXRY?=
 =?utf-8?B?emNaWlBtcjI0MndvMkE4Sm9rTjBPQXI1Und6R05hWTJEMmVCK2h3RnJpbEdj?=
 =?utf-8?B?ZkpmaXFoeTN1ZzR3Z2MwWTRuaWZUQWI1VGU1Z09CUDBPRjV0M2k0bGZEUE1M?=
 =?utf-8?B?NHZTL0Y2OUQ0aFpsRVN2OTZXQmlkdnU2YmVlWFVjMUdEWmJjSlZNdnN4R25z?=
 =?utf-8?B?Q3FwczJydWMrNzl3dXB3QTd0U3ZmQzE0MmloT1c0SlByOUVERlVvazY2ZEZo?=
 =?utf-8?B?a01yWmVoQmJDbFZIeTQ3ZnBLdW1UZ2dlaXRRc1Jkb09qQVZLVG9wMmdHdFJ3?=
 =?utf-8?B?OXBvclJzRnVIRUc5dGFqTWtwVzAxNS9TazFIT3pzenNnZE9BSGtiWmlpenVZ?=
 =?utf-8?B?K2loWHZ1bE9udkJWNEVYb2prNExHOVBua2RTdVlqeWRaRnVsVXBGRjR3RStQ?=
 =?utf-8?B?YTRHelFpd3daemtvUThPT3Z0a3ZsUXdHNzBoT0FqNW5GalgybXh5SkNqUk01?=
 =?utf-8?B?OHpTMkJrakVPaWxQVG9qb2ovUzl2Qk9iQnh6eitNc0oxN2l5T2dJNk5FRk5v?=
 =?utf-8?B?SHNURnMveTVkLzZXUWtGQ0dLOGJVeUpaZjlveCs3bHFlRityYmh1ckNZR2Nv?=
 =?utf-8?B?TStrdjQwem5DNzhNN3hjVXZqM0Y3QjNVN3U2SUhDMWZpS3hoUTJHVXBoaWNq?=
 =?utf-8?B?WVN1eWhqbmIwSmRCNy91MEhCWnhVcTZKMTQxV1pvT0ZaRXdnaEEwYUh0K2Mr?=
 =?utf-8?B?eTI2ejFrMnVWWXcxc251TXBGaElhTFdDeGd0UUJoTWdNd3ZZUUF4bHNIRWdW?=
 =?utf-8?B?NXVaVERhN3RrbDREZkxadWY0SW82YXRjL0lpK3NsTzduQS96ZEVIT2ZPNG1C?=
 =?utf-8?B?bEh5amorNCtvUm1rWEN5YXk5ZXJYbHVHRmNFNlMrMkowb1A5ZnpOUHZaeHNK?=
 =?utf-8?B?dXQ1NVBsSEdOS2c0TVJMVUlPWURlcUVva3dnUm03aE0wUHNGbllGZDdiVVhi?=
 =?utf-8?B?R0NJTVhJaTRWYjUwRC9vQXZxNlo1bUUxTnVDOEphbUljVHk3N3EwM0lSbFc2?=
 =?utf-8?B?TmtnempYTXZTMldTdXc0Umg3emdvNENxb2laQUtxclVuby82YkI5QTVVN2tw?=
 =?utf-8?B?WEFBak5FVzRGK25sczl3MUR2a1hQVXl3T0RqY0YwU1JhOW4za3VudnJsRXR3?=
 =?utf-8?B?ZUh0ak1tZ29tQmR1eW9UazQ5MFFRbUtwTFRJQjk5c1NXNHJHT3NRVXljbFVt?=
 =?utf-8?B?cUpuUHY1a0NBNUlyWFBCQW1wNEpqUDF5TUdqaktUTHpJc215aGowWDlFUVdz?=
 =?utf-8?B?THdrd3c3NHRsR3BpQWU3R2tqa09DQVpaNUM3d0pIWWR2VXp6SUYxSHE2R0JK?=
 =?utf-8?B?VnlXdE1tS3pvWS9XVEhTeVVtVTRGa3JBT29EcW1NcUNMVWhrWkkySEtvTk5L?=
 =?utf-8?B?ZlE4ZVo2K3JSZUkxOUdxVEZkUFdTeTlrakFTSENZdndXZWxRV3EybkN1M2p4?=
 =?utf-8?B?SUk5L0FJeEU2NGJPSVBGc2Y0a3YrZXoyY29PaHQ3Uit3cGRBdCtteHZlN2dS?=
 =?utf-8?B?VG5DcjgxNS9JVWNVWDcxeTFITVUzRGdlUWZySDk1T2JVWWRvUU00L0NST1F6?=
 =?utf-8?B?cVpVeU5yRmV5amF1eXhTY0Jqa0hiM3hLZ0MxNFRKVW5XQ0lEdmZUaG9qMXdq?=
 =?utf-8?B?MlZHTHBMbVB2QllqT0RPNWVYOE5oR0NwNS9ZemxTYVc4NDlOOFR3d0xod1dN?=
 =?utf-8?B?b0lZQjQya3l6Z3Q0djBTR0I1bkNadGJBV2lNZ1ZOcWk4YkU3R2NzZlY1cXpl?=
 =?utf-8?B?TWRDZXFnS3U3WmQ4cTNWbzlRREtqK25hZmxKMlBlM1FINHlsdExMMlZsMllJ?=
 =?utf-8?B?TzZLSUw4bWlLUGhCSXMxeU9Rd2lNN3V0dnBYK2p0MzhSZXZ0TXkydmR4Y2ZH?=
 =?utf-8?B?ZkVPMFE5TGx0TVZGMnp4cGx4MldlSkczSkNqcSs1d2tUc3k1bWVsREVBN2xw?=
 =?utf-8?B?MXBLSHhaK3VnZzU0SU92VzN4cXR3cHA0Q0JyVHhpZjFPS1ZVQ1NEeCtraVJ0?=
 =?utf-8?B?bTVCRDdQc3dIYTgvaVIvNFRyNnNvaTNVRWxmNUhqcjhZVjdCYmhncnRRUTYy?=
 =?utf-8?B?T2J1WHZuVFRzVVA4U3VnV2ZQUklCT0ZkMHp5M1VwemRBNlEyVmw2QlFITmFm?=
 =?utf-8?B?b2pXeDhsSSt1ZU1yUHZaeG9WeGppT3h4Q052ZXJ2SE9tb01JczNCb2Q0UGZn?=
 =?utf-8?B?N1hUdnlPdGtrRk1LQm9LSDkzeUxoOEJOWEZsUHdEU3RXK3BtTzlWRSsxeHN4?=
 =?utf-8?Q?sao30LT+VcKinr4o=3D?=
X-Exchange-RoutingPolicyChecked: kDgmb8QQY1jbX+Fq6SmKQC875CYGtwnQFIpF8eWqlgadPM5DIv1NI/B/sZHMmT110xyrtnCNbRe2D49F2zDZrvrSoISGBMNm3mrVwyrbEWMBzIadLL0+46FLFCbtKLnsAodeDs/4ySzfhtjtjWVtogdxgwYucj6O/El2h+X372thFhUSAOn4cQ4G/JMFQPuReTr1wrYg3Pmfhvz7B+CkoxrPOhIzUf36E7ruk+1haGEV4PdoB4bS8LudISKNoNFpUVqo/BQ8Xlgsvb41Uu4irYREW9gA8xg7N93I4XkZqiiSaDm5g0IFXuPLS/0P+/wms0pYo1r0zJycbMJiJCJORQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d16ed23-2079-4253-95a1-08df54d184f0
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:18:16.6379 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5HDejawQRxMsVLZpW65m1k7DSRYeCMSLtTlJojzTFFiAxlFPNdDcjmudJfCTj6OE13W6Q2mkmKGNHlW3ix9PTup0NbHtUJzhTvDA5QT0fWE=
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
> get_rc6() has the same runqueue lock deadlock as guc_engine_busyness():
> it is called from the PMU callbacks, which perf can invoke from the
> scheduler with the runqueue lock held, and intel_gt_pm_put_async() there
> can wake a workqueue worker via try_to_wake_up().
>
> Use intel_gt_pm_put_delay() so the deferred put arms a timer instead.
>
> The remaining async puts in atomic contexts (hrtimer, tasklet, irq_work,
> G2H handlers) cannot run with the runqueue lock held and are left alone.
>
> Fixes: 07779a76ee1f ("drm/i915: Mark up the calling context for intel_wakeref_put()")
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
> ---
> v2: Reword comment in code (Vinay)

LGTM,

Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

> ---
>   drivers/gpu/drm/i915/i915_pmu.c | 11 ++++++++++-
>   1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/i915_pmu.c b/drivers/gpu/drm/i915/i915_pmu.c
> index 1c3bafda9c70..1cafe59168ae 100644
> --- a/drivers/gpu/drm/i915/i915_pmu.c
> +++ b/drivers/gpu/drm/i915/i915_pmu.c
> @@ -229,7 +229,16 @@ static u64 get_rc6(struct intel_gt *gt)
>   	wakeref = intel_gt_pm_get_if_awake(gt);
>   	if (wakeref) {
>   		val = __get_rc6(gt);
> -		intel_gt_pm_put_async(gt, wakeref);
> +		/*
> +		 * Perf framework may invoke this from the scheduler with the
> +		 * runqueue lock held. If we are the last to drop the reference
> +		 * here, then we cannot use intel_gt_pm_put_async since that can
> +		 * result in waking up a task from this context which would try
> +		 * to re-acquire the runqueue lock. To avoid such a deadlock,
> +		 * defer the put on a timer so that waking the task can happen
> +		 * from a timer context.
> +		 */
> +		intel_gt_pm_put_delay(gt, wakeref, 1);
>   	}
>   
>   	spin_lock_irqsave(&pmu->lock, flags);
