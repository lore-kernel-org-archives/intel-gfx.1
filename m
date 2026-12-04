Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAF7606A322
	for <intel-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 19:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZNHlbjx9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28B8410EC33;
	Fri,  4 Dec 2026 19:07:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FF5B10EC33;
 Fri,  4 Dec 2026 19:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796411270; x=1827947270;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=TrShW8dIaB7e261kyEBRJXdHx/4VOMfpvaX7IuO0VJE=;
 b=ZNHlbjx9hp9dCeDPtvjoqL2/8J5uOgIlfnvNcBLIDIavotiyNszBf0+L
 8v696IqLk7b0SejyXFxy1ocIl07pW0byYxIO69EwP6LUCgJy38IBokS4n
 pqfdKMWNKLlUAywaWPhEhUKzkNzE6UZfLYm71yHcNBFN6iUa+N9aqmoTV
 WsfKmHgQhSmxHXX2ecLVWySsT9o2BSkyB5V4QOGpYBDeMVxhxopT4ya2Z
 Y2AWe2fMtRXyPTQfOUhGfXStAeEEvLTuXoexczcDgWiaYhXCLUPD8qXdB
 HlkgsoL0/7h7oiC0vvcg/RdFBeWDPVCVYcuAwJodgILyERiurJ8mO+dnf g==;
X-CSE-ConnectionGUID: IbFN2A1wR1iQH0f0R5Qw9A==
X-CSE-MsgGUID: teUpog+eRHirNueHexEuUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5408742"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5408742"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:06:42 -0800
X-CSE-ConnectionGUID: Yti+lWl2S9+RFnYOTDLJGQ==
X-CSE-MsgGUID: jVJsiYXcQ+ODIA2Aapogiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14474656"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:06:41 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:06:41 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 11:06:41 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.43) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:06:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KpGQBRuVjUtVTa7YFT0ym5/KitYxhuMcDe3UJiTZYjDl+uqT2F145C+XQvTGxeZc9+CIUx+IVQr3IpI+0UimKC1PB0M+nfpci3aZFswi2xo0BAPKfBR8EjBcWPlLoFj/kXTTOY43AmuZC7nNIyLEfD8XHA/NSYXGI30KmUfdo3f9i2iSoSFuFW8vuujqIVqhdOZGMyf6vEWQW9cWyPOXavbQBaji63jGMR8mbUGiLO2CkrmlIYwhtstcuv8QKAypDG/Opu3DaGZ1JvOS2h9qmnRxP70/oSjCy8uy6qrQISfE5Gulx/HfjqG3sv+/9hksEaQ/RTDrQzRMXMDLq//pBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TrShW8dIaB7e261kyEBRJXdHx/4VOMfpvaX7IuO0VJE=;
 b=HZbUhRWugQBbz42N1vfGkYXJ8Dc71kpDrr8R37dqzM/oh82GDA5yXHbuxQR3U3w56EEGizujMPazaKNnYmZx+YxZ9Y36c2IVfudGVPqBnXtwg+2yjNs8CYiKredb6nDqW7PKnZ4Lq6QsjTyQWBTPD1wJNMUgGpUESkDayKq4zkQEMVTnaHxpWqKMh3TXF1+n0z1RNyOdb7DgygYwgE4LOlLghRGfgViw5MNoVKqg3jpSD06Dl4ZnY1ZehvEKkeqg4mUq7CjkM8axRZ0rldQPiM82jnp+RSvY0r1+NBuIpvV1OcoNaDCEurmxKd4DiArwX1/t1he8zDUC402Ci3yQ/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by PH0PR11MB5925.namprd11.prod.outlook.com (2603:10b6:510:143::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 19:06:37 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:06:37 +0000
Message-ID: <418ab5ed-ad27-4a77-ad03-19e9adbf2227@intel.com>
Date: Sat, 5 Dec 2026 00:36:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 i-g-t 1/2] lib/xe_gt: Add function to toggle efficient
 freq
To: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <igt-dev@lists.freedesktop.org>
References: <20261204010304.2453454-3-vinay.belgaumkar@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261204010304.2453454-3-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0122.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::16) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|PH0PR11MB5925:EE_
X-MS-Office365-Filtering-Correlation-Id: d90bfbc2-1406-4b2d-eefe-08df5239b853
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|56012099006|261022105027099003|261021121427099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: k9WttE/vwTD6ytXayjrRB/D62YTyM0hcbJciUpxbczG6EACIj+xa6HTYH12I/1oxESWRDUCFYCRbLe676UbwEKz0/newzbVj4DBhlEkR94EOvXIPKnDBvEWrlt2ENHit8RKSaochAWl+5YRaIxMHaC/VoErltmMNbP54juLeEHer6Uhu7I3xHF6NLd6XBWYCSWgih73t6KLDOWg0y6koO/NhD56QXOLABu9P4GloKgxpgu+JyL2w2Li1Ey7BUIzr8S/RRSAozDD8gj/MEMiS2/FNEd1KOkgjr7WFvR2LkCormAJLubEbZKnKWc53NQ2Az50t+vZ6TrtVzgWyiKLtxXodDA0ORV/icvvhK832rox6w5vMJuBCJTgibrMSRPB0o5d2dYt0ABucCir4hKGvNF/JpqyDmecgFw/GHwOYaUrt10RsnIsQ6mxiLRTjY1Th4ZcL5oFxE4orF+g5BI/Oaq34TBFisJ7IpeYCzLNGtp/7LWlFJZ1qD3xk9Y9HPDgQV7ga4CHr9ZIgynzazU5h3IX5w4vixk6ucSNi7OjI50LvBUV/9aC8eaYsZMeXHfOHEgv/oqDGtn7dqHw3iYXGqG4AOkgdwOOJ3mAGQ4Gsb7n9igLhVfKehCbjNmPtf63n
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(56012099006)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkpiU0xJdUt1bzl3WWhjZHR5WENacjRaM1ArMk5tY25YVjhVL3k2S2tOWDJC?=
 =?utf-8?B?WU1peDhSaFlEaFFKcWloRjY5Z3YxMjNmTi81WjQ2Mlc5UnJFVWVzeS9zK3Z3?=
 =?utf-8?B?NmdxdXVuWk9iclNkVFI0VTA5L3Z4ZGVqNW9IVmdwcU1lOTR2THdRTjNaSGZ2?=
 =?utf-8?B?OHd6Uk5FSDZMTitkcVdHRWd4REltcGRuYXNtQUlNM2htUEExLzBrVWtiSFVL?=
 =?utf-8?B?T2trMTVpNmhFbWQvcnJjQVJ2U1pFdnRVM2o5RXhDY1g2dnJaVnVMb3FJVDRn?=
 =?utf-8?B?RHpmaXdQbHFNZEFwZTB4TFB1dDMzaDNIZ2NuWFJ6ck9LS2d5dGVoYzJnTjZs?=
 =?utf-8?B?ODNHR2IrRkVEU0xqM3NPMnlMOXlLQnRmc1pEaXJ3M3hqd0c1RlZnVW5QbzBG?=
 =?utf-8?B?eVlNV1ZjRHBvWWgxQ3JkSS9md2NOY21MYjRUL1FwWTB2SUpjME9EZEp3ZGJx?=
 =?utf-8?B?QzBWcTZOTnIxS0kyNHFCV1A0U3ZJdWxPdmF4M0cwaVRLbis1cnY1WkxOSXJm?=
 =?utf-8?B?dEM2Wkplem5SL2pDYU5kbm9wbDdlU21rcEhnMERBa3BrODhhZlpNKytmN0ZT?=
 =?utf-8?B?OHR5Y3M5NkNUZU5NTFdqcjlUMVZ4dTVHeFkvZTNya2xzaE5QSi9qdnFNU3J5?=
 =?utf-8?B?RmNEeWpUNFYvNzBLV2o5aTBVa2xjNUh6OCtTeUJkWTRqQUtEM3MzK1RBMHJ0?=
 =?utf-8?B?SnBwVW01YUI4TktIbGVUTk8yMDlnZUJUY2F0eWtSMi9VU2VTd3dMQnR2V05v?=
 =?utf-8?B?aW5FZUMzS0ZVb08zSUNRdmZxcjZUNExDdDNYQVN0TlY3WmlGVFN0YUUxUm0v?=
 =?utf-8?B?ODNzcHZDQVFVNzEzZVc2TVhldzh0NHJZemJiV1FNeTQ0YUtXOUxiMVVCTWNE?=
 =?utf-8?B?U0JEd0Zxb1dEOUpLRjEvem9UVTlMR2pxSUJIRkY0Qk95YnJkNDJpemh6aXdP?=
 =?utf-8?B?Yjl0dlBDTTlpK1A4V3Q0NEVBMWcrTkd1V2FiYzBWWEsrdWRTcEZNRElrNWY5?=
 =?utf-8?B?RUZPQjY5cTdmcHVyTExHQTRqK01YQWZTME5VMTdJNWkvUHpxQ2lhRGo5TkZy?=
 =?utf-8?B?dllodnpJM29WVWNXd2h5OWJncmJyTWtMTEZjdjlxaEpva3l5cThKMGJRYS9I?=
 =?utf-8?B?bGpoZnJoSnZKR3NJdGFsM2crWmxlQ3ppeUpBaDF0aVl3R09BYXVibHFTWEFY?=
 =?utf-8?B?M2l0d2Fja3FvYzZQS001WFI1cjVpM0xhM1g1WXFwcU44OVY2Z1Y2cE1hcVJT?=
 =?utf-8?B?MjhqeWpyOVMwVWJ0ZTNDVGp4RHNNWU5Da21YMFRKN2JZY29RaHF0T3BNWEpG?=
 =?utf-8?B?eVFDTW1lZnRGbWhKcENPblpoT3NMRHFudEFmTFJodG5ocldKWkdFY3FCejdw?=
 =?utf-8?B?T3VQUmw5STI0cVAySlZxamNvMmZxOUMwMjN6UkF1ZmsxcVJPaGZNUThWSjZQ?=
 =?utf-8?B?YnVRYitJVW95bGhLNGJrbUJLd0FHbHFnNU9KUGZFcXNhTVBleTY5MVB1ZlBX?=
 =?utf-8?B?NXRCY0Nydmx0dTZkbFY0SEFqRlRBNnVkaURwWXF4TFdzNXlkMkI0WHdBTlJx?=
 =?utf-8?B?UTQ2OEVYVEdTSjZXWlVaNkd5eHl4S1dqZTYrTkdyVGwxdHVvZ1lWSDU4UGFj?=
 =?utf-8?B?RFZXb2FYLzRWTTlvRVdnbldUTlJmT25JdmN6ekJQMEdCV01uQkJ3MDNLMVZx?=
 =?utf-8?B?c3pGTzhYc0k0eFpueFdVd0RReEJWT3ROdW1NT0VjNHBEUzZTcDFDN09QcmF4?=
 =?utf-8?B?U3NxaFZLTnJzR3M0NlIzSXVuYlRZZGF1aEQ1MTd2dndwS0dGbllMSVVsYmk2?=
 =?utf-8?B?SllEODI3NEdnTG1aWDNqUE41MmJQdnVSUVQrT1NOL0ZmRWk2cFZURk5OalZk?=
 =?utf-8?B?WlRkMDNFNklXc2dxeWZ6aTlIMnQ4Z2hMWGtObHZoK1dXbEE5MVhoejRISG0r?=
 =?utf-8?B?Wld6T21OWlRYSXpSSXNqU05xSVpoNWI0UVR3UmZ2dGpFbkxHNWFCM21FcFZZ?=
 =?utf-8?B?UDB0R1BCSzBxZUJBMVp4bWx2bGl1eW5iT1Z0czlHWm5DRWppWDhHWGdIL05J?=
 =?utf-8?B?T1BYTnRUSVZGNitZQUhBM25wUWhoaDY2dmpML1NiVlFZTEtVSGp2cnltUm1k?=
 =?utf-8?B?Y1ZKSkFzb1VUd2JiREVHb0xGdys0T2lXUk5VNzljNkNzWTM3MjYxZENsNTBy?=
 =?utf-8?B?bkUxYXFjU0cxL0wxb2FjVmtQanJYSnpiTnZtOFVMdnMrZFVmRUx6ODBTY0NL?=
 =?utf-8?B?dzBGaTIwTm9reVdrTnQ3OFV1SytkeWowL21URjlCTUkrbWlXZ1RsTVZCVlkz?=
 =?utf-8?B?RmFjajF2Y0kzMVRieW5ndGJwbnF1YWJidWFGSHdyL0VOUFBQRkg1UT09?=
X-Exchange-RoutingPolicyChecked: N6RYsprKMVRz+p7n5t5ZxW79W9QK+2/HJTiKzKDegw8CaUG85nlsUak3kQJDmDdfHIN0VwSnrMA73Fq06w5+VQ9NjZkw9wCYmnf0a6580YA/ZbRSNw7GZNWXQ84MaO8vzbGBM7unfeThCfQgaK4KDMIw9YTWUuiUwvDxdxGHzVWdIwZsQTtq2SzgC71sFcE/5P1lVnC6p7h6PIjO95gAWAE4bW2yf4U3LycH6acObdtsgwziBf2VKpY74NiY/xnoDxTroo9FbJqNCH7OGfLVRoLtKcb/05voF2WYbjUrtGRFiorWe1qnFHESdWxYsKe4MQYvWcYRz2+fqdC6blq5Cw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d90bfbc2-1406-4b2d-eefe-08df5239b853
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:06:37.0488 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bo/ZDfrya8K8GpqsbwqoHWFbhl9xsiwUe4s/8iFGSuVmOwyY/7fwYQ1/T+NCxLJCJVi5UpLeBZiF7J2mXC9UJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5925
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vinay,

On 04-12-2026 06:33, Vinay Belgaumkar wrote:
> This writes to the ignore_eff_freq sysfs interface to toggle the use
> of GT efficient frequency. The KMD patch that introduces this
> sysfs is at: https://patchwork.freedesktop.org/series/178352/
>
> v2: Address review comments (Anirban)
> v3: Doc fixes and skip retries (Anirban), renamme from
> use_rpe to ignore_eff_freq.
typo -> "rename"
>
> Cc: Sk Anirban <sk.anirban@intel.com>
> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
> ---
>   lib/xe/xe_gt.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++++++
>   lib/xe/xe_gt.h |  2 ++
>   2 files changed, 57 insertions(+)
>
> diff --git a/lib/xe/xe_gt.c b/lib/xe/xe_gt.c
> index 1f0b77986..a884dfd4d 100644
> --- a/lib/xe/xe_gt.c
> +++ b/lib/xe/xe_gt.c
> @@ -345,6 +345,61 @@ int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq)
>   	return ret;
>   }
>   
> +/**
> + * xe_gt_set_ignore_eff_freq:
> + * @fd: Xe drm fd
> + * @gt_id: GT id
> + * @val: Value to set ignore_eff_freq
> + *
> + * Set ignore_eff_freq. Function will assert if the sysfs node is
> + * not found.
re-check once as we discussed.
> + *
> + * Return: success or failure
> + */
> +int xe_gt_set_ignore_eff_freq(int fd, int gt_id, uint32_t val)
> +{
> +	int ret = -EAGAIN;
initializer no longer needed.
> +	int gt_fd;
> +
> +	gt_fd = xe_sysfs_gt_open(fd, gt_id);
> +	igt_assert_lte(0, gt_fd);
> +
> +	ret = igt_sysfs_printf(gt_fd, "freq0/ignore_eff_freq", "%u", val);
> +	close(gt_fd);
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_gt_get_ignore_eff_freq:
> + * @fd: Xe drm fd
> + * @gt_id: GT id
> + *
> + * Get ignore_eff_freq. Function will assert if the sysfs node is
> + * not found.
> + *
> + * Return: ignore_eff_freq value
> + */
> +uint32_t xe_gt_get_ignore_eff_freq(int fd, int gt_id)
> +{
> +	int ret;
> +	int gt_fd;
> +	uint32_t ignore_eff_freq;
> +
> +	igt_debug("Opening attr: freq0/ignore_eff_freq\n");
> +	gt_fd = xe_sysfs_gt_open(fd, gt_id);
> +	igt_assert_lte(0, gt_fd);
> +
> +	ret = igt_sysfs_scanf(gt_fd, "freq0/ignore_eff_freq", "%u", &ignore_eff_freq);
> +	igt_assert_eq(ret, 1);
> +
> +	igt_debug("gt%d: ignore_eff_freq %u\n", gt_id, ignore_eff_freq);
> +
> +	close(gt_fd);
> +
> +	return ignore_eff_freq;
> +}
> +
>   /**
>    * xe_gt_get_freq:
>    * @fd: pointer to xe drm fd
> diff --git a/lib/xe/xe_gt.h b/lib/xe/xe_gt.h
> index 9ef15d7dd..4b7109e48 100644
> --- a/lib/xe/xe_gt.h
> +++ b/lib/xe/xe_gt.h
> @@ -29,4 +29,6 @@ int xe_gt_count_engines_by_class(int fd, int gt, int class);
>   
>   int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq);
>   uint32_t xe_gt_get_freq(int fd, int gt_id, const char *freq_name);
> +uint32_t xe_gt_get_ignore_eff_freq(int fd, int gt_id);
> +int xe_gt_set_ignore_eff_freq(int fd, int gt_id, uint32_t val);
>   #endif
with those above changes
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
