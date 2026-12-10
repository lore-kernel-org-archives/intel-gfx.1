Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEB6606A6A8
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HFbcXKte
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FE5C10E286;
	Thu, 10 Dec 2026 20:02:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0231A10E286
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796932975; x=1828468975;
 h=date:from:to:subject:message-id:references:in-reply-to:
 mime-version; bh=R+hsCVWwiYouLbR+ujOiTXA93+xbCpSnv8QPeQIAXVY=;
 b=HFbcXKteHCIJUsz2l0r8LY6NNMM+zNK3UWH32K3JVln5YxVfTl3slrwR
 t85U5APKKDMKRbFUoqnFDQ9QNs27ql8TDHJ15+VWsNxTK4r3bR1iQUyp4
 x0P2VICvSbmNJBa0r9ZVHn5jlwTZnGQi1WXbCx/Uc09eR7PFR9laF3Kri
 QPOK5QhoxP8wYL6TyU+6/KZT5lRhnnlYkZNZC+7DbN9zJViioyVcCskvE
 0uoebM/ptURX+gve+JbQLTykB/W2is7qdDbAO4RyRvB+BG32oYNHIYN6O
 tZvmDr96eMdcoH5glE1WmT3DWlKbOrqpFOgbpaeZkek5BlfMkA/00Y7il g==;
X-CSE-ConnectionGUID: WIAiALArSdmpo3Umu+ePdg==
X-CSE-MsgGUID: ZKVBe3UqQeGhvGYx1kkH6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5928273"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5928273"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:02:46 -0800
X-CSE-ConnectionGUID: f/Z6vp90Rhm6oBTzFFFR6g==
X-CSE-MsgGUID: US+sB3znRla1kh2ZHtatnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17635368"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:02:46 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:02:45 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 12:02:45 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.18)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:02:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DKewmGx7nWq/siY3s39GckFecfLGovFMsHIlSaXxUZjBveBwQTCm7KXARvHJBfWBvIR2juaYJ/JTgR2Iap27ePL6u4vQyt0eCj30JxHEx1cOW9Z/fONjV4IVuwvNv75Vjw5sjqn1mjBtmwVsKGyzqLCqopTtBCbcvtOEljXXPrGakfGo9jvyTRddUuQSA2BkMYiFz/RQpKEXnHq9x1c0sTzNY6BzjkmpIiFmcgOcdqzgTNJXh7oMUdsdkA3hHZI40mCJo4W2Nw+Gfl48y5Zleqo6vzqyE0/UYoXcgmjjAvvfyzDpGLbZhLb3SpoCYEoYY7AkQ+q82S582RDo/sBfQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R+hsCVWwiYouLbR+ujOiTXA93+xbCpSnv8QPeQIAXVY=;
 b=X4ICOek1Yt46r+EjZpCD2FKTiA6ZC8PNMdcPKumd7eG4VXIm/L/WRQ1iK1p4sDYRukbfc7ejAH6KRymNf8/5TC/ZFaEqPJTDuCA+dCZrk8uVxkYRwMVxMkxjXYzqpv+8FazBYWI67vuzPMzuMM1aVQ+vWN3XP9kBviP9avOmBCxrnvhkll+wPMzJAnqsGyN6R3zT4uTzF/+A9udT4JJeTGXYyYYxEoJCdOqBkpIr943ytwxsl85Mpxw0BsAYK5GDWUhk0OZT6AYXptdwmZtULR9EXjOKsDg1fpBTuBUtRlvjLsRE/W6jB3EPJ1G8ntFnUo9YQrI3wiK2DbdVAnMGxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by CH2PR11MB8779.namprd11.prod.outlook.com (2603:10b6:610:285::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Thu, 10 Dec
 2026 20:02:36 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 20:02:36 +0000
Date: Thu, 10 Dec 2026 12:02:34 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: <intel-gfx@lists.freedesktop.org>
Subject: Re: =?utf-8?B?4pyXIGk5MTUuQ0kuQkFU?= =?utf-8?Q?=3A?= failure for
 Minor fixes to OA in i915 (rev2)
Message-ID: <axsFWkdsRY3iRxLA@soc-5CG1426VCC.clients.intel.com>
References: <20261209222623.4080906-4-umesh.nerlige.ramappa@intel.com>
 <179686409072.4679.14150163994432988633@a7b790ad6564>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <179686409072.4679.14150163994432988633@a7b790ad6564>
X-ClientProxiedBy: MW4PR03CA0077.namprd03.prod.outlook.com
 (2603:10b6:303:b6::22) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|CH2PR11MB8779:EE_
X-MS-Office365-Filtering-Correlation-Id: 75555fe4-5096-4858-6f37-08df56f888f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|261026130827099003|261026121527099003|261026135527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261021135927099003|261021123027099003|261021133027099003|261021121427099003|261021130227099003|10067099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|56012099006|4143699003|11063799006|5023799004|13003099007|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: dQ9jovc81NfXqQfYo1gYaEfaaiG5Ha6bREcQ5VP7FEqO4FAAynfZ2JDlDu2DAWzuEE9mnTmVY1Iv9xFZQfA0/40a6Ju8H6D7z5ZzcsaqPy6l+FrFNZXBnTV1OK05VZlntMKGTEfgBTNmp9VsHt50N9SQf0iarrFRt6Wzpg6VftDta2x+J6q1GIDFO/NKBTfNAsvWKtgxKT01WxWm/KLQOJce+j6oK8/ezMwUKdpu4mOGtij+U/3S7DKjA5FpMY63McYkYNLcCYlIFep7PNBQjuxE7rxe52MoPbTWSqPwRSLzjlU1qukpENqAnxLKJ8Nf2FFtnHKOpMrxng1aORvzfj57ONOx6i7M/qCVt8VSfC3IY9At5ADw+5LQGUVJHuhbl4ywMTDWmUZM+dpzFbwqNI5petzj1C8g1i1A1sksJaWQd+h1VPoQSYiVqgP+Xtgz6tVvaewjSLVqvvODRlV4/GhcJLSE39CSrKqnc2h2W4RhsOV3aXr7sJ2jqXjz0hV9wuVJjJT5gsuFFaa503cBlgVdXX15kLtI3XbJA0MXrr7Rwmc0DMR/lc/Nay0BQkrvUFPpF01la3zowpwb08jLJkSh63JozoXwCqfqTdTY3hY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(261026130827099003)(261026121527099003)(261026135527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021135927099003)(261021123027099003)(261021133027099003)(261021121427099003)(261021130227099003)(10067099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(56012099006)(4143699003)(11063799006)(5023799004)(13003099007)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFQ5Vi9pL2hJVFhjNUdlblVkNTBSNjVwWWNoOVdMTm9SWjI3MU0wZVJyb3VH?=
 =?utf-8?B?UXdySVJsREJaRFJRUlJ3cmtuUERHeTQweUh5SW5YTHIzOTBWRDNmNGE3NlRl?=
 =?utf-8?B?U0w0c3FPRGt0QURiLzVoSDVpeERud0pNY3RidzZCQ3oxTTlNcUpwYmxYekww?=
 =?utf-8?B?Q2lMU1FqTVFtZGhZcGVqNk5od2ZFdnA5dTJtdXpqSE43RVdxSk1zOG56ZFY1?=
 =?utf-8?B?ZG8wanlIMjhyREVnc2lPK29Qd01rSnE4T3pzWUdwMW4rZjZNcUFmV3VhZndL?=
 =?utf-8?B?WE5QOE4waTMyZ2NzVXRCQjJLWnp5RzdtbSt4NFp2TnBQaTZJdDZ3c1dxaU9z?=
 =?utf-8?B?Q2NPQmw3a256UUJkbHlkYXBMREhCWjBHOHdFb1lRUk5KMWFBMi91YXlKZFhm?=
 =?utf-8?B?Nmp1TXNCZkJTZzN1SzBUUmhsd0E3YlNBR0VsNzVpekhqSVJyQ28yYndjMlls?=
 =?utf-8?B?cU5sT2taY3dVZDJuZDJkU1RGNDV6L0dDKzYzRC9sTmFOYlcxV2F0VUJ6b1VL?=
 =?utf-8?B?UW0xK1JHbDMrdVFORlNmK1RlakwzUW1zMlY3UENZNlhSdlh0eDIvL1VjZzhw?=
 =?utf-8?B?bG9wcXRzSk93M2JNUUE5c1BuY2kraE43TXpqWUM4YXEvd3ZwVzgvdzVXTkRm?=
 =?utf-8?B?bzdUWm90cGg5d2orOTFwQXhHcFM5dGJWQ3VMSUkvdnNESHRrcmZOTVRwd0ly?=
 =?utf-8?B?N0VDQU5KNXdqSjZHVHhpeks5RVdtcjUrNUNTS0FtSGFXaERLc2hmRm5lR09R?=
 =?utf-8?B?VStlSG5PaDdBc1BQdmFtYWRzUE02eU1JZFdwZjNSclZ6SjVwTGs5SVdqRGJL?=
 =?utf-8?B?TnYrTXkrWDZLTnZGV056VUQwNnlwdXo2ZWRiMTFUUm1mSFJkdm9kN2RqVjZ4?=
 =?utf-8?B?WndCWitaKzAxNk1YdW1haFJ5a0I5SkZEZmFHd1FPZzIwOVEzclhDWU1pbzR0?=
 =?utf-8?B?cmJXZUdNaS91QVNBaU1NcTFzeGdNbHF1SDJ0ZW9CQUJXNHlkYWNseHd2LytP?=
 =?utf-8?B?YUlPWldUNjVZQUtRMEhoWERVcmJhZHdQelVDZ3pxOTFkK2Y1YzZpRGNxOXc4?=
 =?utf-8?B?QWJpRCtxRE1zR3lSN3QrN1prcXJ0SlZ1WGhaUnZUeHhxVGlwNGRLRC9iZGxV?=
 =?utf-8?B?QkpsRkJoL3JZbXVjeVBKZ25HbzBBdzF5dGtleE1hZlNrZmdqcEFQeGhDUWt2?=
 =?utf-8?B?VTlBdXVRTW5PZFFPYmE3b3Z0bDlmbDF1a2xtZGJpZHdudFVFalVNcGY0WWsz?=
 =?utf-8?B?U0Y5RGx6VTRpVWRCREEveFNXdlQ3dFNHRmFUNVc4MlltdFllT1U2TkVscHlp?=
 =?utf-8?B?U0pBMkpnaXFXZUlTdkJuQXYwbndyWjJUcUMxSXBkZmdXM1Jnc2RNbHN3NjIv?=
 =?utf-8?B?NG1TVUdra2dhOEt4UTFJUU5GL3IrNGRqT3pxZWI3WWkxSlFQbW1uZzMyNXho?=
 =?utf-8?B?NWpEbmVIcGwyM3NYd2tPNThGc2hwM2RVSXB1N0FiN2JSdXN2UWIybDArUDg3?=
 =?utf-8?B?WG1PSEswWVlUbDBVdDFjK2N0WWh1NFI1N1JMWUdIR1VjeGx2UlVwcGova1Bz?=
 =?utf-8?B?UlFPSU1oRDU5QnZBRHA2K3dWMDBzdmlITGhjUUJ3aXdiRVZWWWZiZWFRMjA4?=
 =?utf-8?B?bzBYdVBRbWJSZWhsc0xtbWtzSVVubVlpODVkNm9iZkF3aWZHUFhDTXF2Tk1H?=
 =?utf-8?B?S0MySC9JQzJaVXVvc1c0bHZZdWhIOWsxS2loZG9ONW96dUNMaUdoRlNqYXBo?=
 =?utf-8?B?TVhaSE8rOW81WkFVOWJIL3RGZ3VQTGdBajZLbUxvdkZqRHRSbTBDTjI5QThr?=
 =?utf-8?B?WU9BaXQyZTRuUmVTTm9OVkZpL2xHOEp0SE96a3ZXaHRzZUlxbmlieEpwTXZJ?=
 =?utf-8?B?bm91bWhjVHlkcWF2bzlRTzVMSTk0eWhVOXI4ZXRuc3R6ekhpVllzZnZrZ2sw?=
 =?utf-8?B?WVM2RnZMcHFUUk5YVEV4c1dQWnd5cmNuWUNQeDFpNmIrMVc4YnZ0N2VqTjh1?=
 =?utf-8?B?SkNaQXF6WWQ0d1BLM1JXOVVKazNUMldCN3JEc0MzVkNhUmp1YTVlSjV0QTdk?=
 =?utf-8?B?MkwxMHF0Ujdyck15Uk5vOGdKNWdTc3BkNDViaWdXQ0xvbGJEMXplU2xUdy83?=
 =?utf-8?B?TjJWWG5pdUZwNktLWi90YWlnelpVcVZJWkY1aHY0NDdHdFNyYmtzWGd4Zzgr?=
 =?utf-8?B?MU9HQURHQjNER2JZN25ZakhZQWxHc0o0TEtqcHJ2NzZTUHZTVzZEOWQ2SE1r?=
 =?utf-8?B?dk82VlpEa0ZIRHgzRGpTck14QVprcXlIRU1LZ2MzSG5LL0R0WXNKNmVtRXFW?=
 =?utf-8?B?TUV6Ymdlck40eU5QZUl1TUdmUTdnU1RnLzA1SldWOUVlU3BEUmV4UndWM1NU?=
 =?utf-8?Q?9oQxE4GB2RBj3WI4eWXlxVO1ZWFJN9Ve03VYh?=
X-Exchange-RoutingPolicyChecked: kcJJ1rnbhKnSeeNWKKp7dhw0vyVFg8aTIPit/mIcwBsdtqS9Fb2Ybqrc9d9qBHm78FRRWOyMvvuEBGsvFHCR6anEmL+Vh8+oSDqwT2ga7wtBtZYiG44GZvx5Bzao9YYXB3p0cCX96/R8iRHl7UwOCo5FMP2I+5PDR6ZNQlej/PdWbehC/8BbQqNHnT/fL6kXUrTeEKOY2upOuue9oTedzELt10ztwp0yxqKKTPaIsxozdjRg65ey3jyakS693W04Gf/Nk8muEzbH/JPMtRl8HL/c6KaofsHqOO26Lgb66ZhTp/xaxP7ih9RTzImfChSwHnaDVl9iSvTLQy/zqCt+jQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 75555fe4-5096-4858-6f37-08df56f888f5
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:02:36.1254 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yQwovHYGBFo1cJ5YbEUEY+4YQaixIQw6U8Fx47QmcbVEv4Sqmf9qi+hF9AM41Ml3yNChE3AEnubX1PI24QVKFrALeb/iCRXOtds4uNIY43c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR11MB8779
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:54:50AM +0000, Patchwork wrote:
>   Patch Details
>
> Series:  Minor fixes to OA in i915 (rev2)                                       
> URL:     https://patchwork.freedesktop.org/series/173636/                       
> State:   failure                                                                
> Details: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_173636v2/index.html 
>
>          CI Bug Log - changes from CI_DRM_19707 -> Patchwork_173636v2
>
>Summary
>
>   FAILURE
>
>   Serious unknown changes coming with Patchwork_173636v2 absolutely need to
>   be
>   verified manually.
>
>   If you think the reported changes have nothing to do with the changes
>   introduced in Patchwork_173636v2, please notify your bug team
>   (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in
>   CI.
>
>   External URL:
>   https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_173636v2/index.html
>
>Participating hosts (40 -> 39)
>
>   Missing (1): bat-dg2-13
>
>Possible new issues
>
>   Here are the unknown changes that may have been introduced in
>   Patchwork_173636v2:
>
>  IGT changes
>
>    Possible regressions
>
>     * igt@i915_selftest@live@objects:
>          * bat-arlh-2: PASS -> INCOMPLETE

This does not exercise any of the OA paths, so is unrelated.

Umesh
>
>Known issues
>
