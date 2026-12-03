Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62C0606A322
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 22:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WGz7HUF5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5569F112B9E;
	Thu,  3 Dec 2026 22:38:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A75B10EB8D;
 Thu,  3 Dec 2026 22:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796337482; x=1827873482;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=nUMSlUk6ywaD9gd8c/SvXrnKEOvHGEZjXMFF+uCKPgk=;
 b=WGz7HUF54G05h9bgubGsetoKHuIZP1NFXcnK3whkuVHR5l4Xiskz2b7I
 Xbbow9RQonjGeUxWnCiEZNYeW8ng1agasAl0VYm3xZCZfZnOjoYqSRHmv
 9rEdxsTz8ZbbqCRULE0eQ+WJydi9sqPel6YkHAX6akaJyh1LT0v2V5916
 OzI8wwGJBUsX9wZPteYdUrwlRgw5qvpQPiJC6BpIC8K5cmDqw4PvtdFFq
 w4pLVCm3aJlIk6PwAr5tm+k3CKqZxYKes1FTZJCh+p9V9FUHO4QqUAMM5
 DHKfhFsEb2L8OW0HF1D+so0htCrV9dPjOLcP3cgXkwmnb2byG5CdDPAPb w==;
X-CSE-ConnectionGUID: eIdAFI5ATLCIOTETKutTAA==
X-CSE-MsgGUID: wUShKEpKRJiSGS+1/O454g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5330597"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5330597"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 14:38:00 -0800
X-CSE-ConnectionGUID: k8br8mGOTxiEyWAUVYS4dw==
X-CSE-MsgGUID: +ce5bBTCS4OjfTIYS7w4PA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14169053"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 14:38:00 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 14:37:59 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 14:37:59 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.8) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 14:37:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kaf2CIxjlcpoo+R3mCr9mUs4IXixQZqh25XzIF/rtl03TXu7gZhiXSbKHzgAKnf6kN+e6yJXhpxaTPXJvVlBgQLzRrNAXRxEY6wRo0Ccxk4Bq9RLX7TatyibcWZ/WHz7DPSVVxvI3tDXbuzzaznGnLVcRo3cfYeCiAM47zrcm7Yq1vHNDpIKC40Dg3ww9DBGHLZV03Mid/YKx6Xc7y2d5ZPB1LE5Gn51iaHCN+km6jSmLLYkQiC1w4frwIP/V1/lQfgPaTgjs6hvtQ3+aUDRyZAqJSZm1/Ro9vWTUzyqmkJxhl51xtCSL98054XRr2kH6YB6MfbuOMnpJ3UvSq+9hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUMSlUk6ywaD9gd8c/SvXrnKEOvHGEZjXMFF+uCKPgk=;
 b=ej7RD529GRwkISqCI62LX3Ea9d6YSpVi6j0RbtWbRsmpVKwtHtcC6FEiwIVp0JG0BtUyKhWxmyG0YKFQlc6wUb5WsShH/KbeqVusBAuBCnPlBfjXj1yDrIYd1S3HJ0ekDSWjZ3vWfvRgj9NtwPSryrIvHw5NQqi5k/936FGLzXoiB5d9HbSNIynMkQ49NHn8DRE+dn+UxgalrMAHiw3XP9hFYJ1Z4M+xJIWJqsLtiWT3TJN0EXqhKTPJXknueVHKXOjUqHCobf95fHSQPu8kefyBEV0b8CioH4iDTKVS3fLYIpo7WuKr9nVbsrsA35uXIfd8BY+QmeozOexAVoJbDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by IA3PR11MB9111.namprd11.prod.outlook.com
 (2603:10b6:208:57d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 22:37:51 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 22:37:49 +0000
Message-ID: <b32c0988-ad3a-4529-ae5a-f33fa088a72e@intel.com>
Date: Thu, 3 Dec 2026 14:37:48 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 i-g-t 1/2] lib/xe_gt: Add function to toggle efficient
 freq
To: "Anirban, Sk" <sk.anirban@intel.com>, <intel-gfx@lists.freedesktop.org>,
 <igt-dev@lists.freedesktop.org>
References: <20261113021149.3941522-3-vinay.belgaumkar@intel.com>
 <eaadf3ef-9dc3-4536-86e8-2641366e955d@intel.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <eaadf3ef-9dc3-4536-86e8-2641366e955d@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BYAPR01CA0050.prod.exchangelabs.com (2603:10b6:a03:94::37)
 To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|IA3PR11MB9111:EE_
X-MS-Office365-Filtering-Correlation-Id: 231a593b-ebdf-4e4a-f95f-08df518e0f6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: PnAleOnI6qlJODKeHEjaCBC+KhgidFNvHdZBtwMUx8Ah7LN8T0RCIKTQczFdxcgG4Z5unaGXfQiRVE4/SVUqbRK9fSYgx5IyOBiKjwRmPDG4sFX2QbJXR3mTqCnNpNhkPg0BLLzQEcq/Vhqs8ob2+zbeXZh92E49h7Xi0bwzpselCadnLaKkpdkGubE1cM5k8rk+H6Fw+DPCKCkd412ImrpBBk3eZghMdkzVfiL3x+leJGI43Edh3OPjTH7eJ6JL+XFzilKj6UKpY6ZswLVVfcdYhzO1gmmVhy6YyrDp7XMDOdjo/5DIQMVQ7W+/thT6l/Y6qPQ6sPg0u4Twnm/m+RNlBFshzmSMQ0Auxj3A7RF/jslH2g6svp1tY+MaCEL3h/z1DwBmUTHqOBZZ34TM9pDNAqQ0iJKEzObjzIGFb71BXmpFjJQ66c6jEbNgJ3C3svSJojm/hLUj91yNJMg+P6Yx0vC6fx33lsLaxTib5Xw1FndlIMkO5Yub+fzyMQ2Q5iNTdFeQzUax+jZZkTwmZqu3E6d/3/kyBCVR4xlnUJIuzRH94x/Jy4lGTVrpDvp5hmsWOsAIaQa8SFhYJsBMQSA2tIvxqBJNbT1a6MGTBYaPsYijB8LEKEFiPnzQ7wYw
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXRYdlJaSjdxWUllNkxMYlp6V0ViNXRxcWgwb3lubDRuR2NyQVlFMHZNamZE?=
 =?utf-8?B?eXVMQURyTlZHeVpnWmVUTENFanBNblJVaDNEeVFkcEJVZWZqbC9MZ0pnU2xZ?=
 =?utf-8?B?N05XVVVHNS9GWGdXcXkxSXZpYithNmVJMXJOTlY4Y0x4VVc4SENMb2cvOWNE?=
 =?utf-8?B?WnRUU1VPd1RZcDhoM0E3OTdrUzAycmhTS0JjSWhkc1RlY3NuVFVRUXlYMDBG?=
 =?utf-8?B?QXZMcnk2VnVpbXkrQWh4WUVtb1pjbUhzTndnK0JldWZMY29CYW1zd0pXdlJ2?=
 =?utf-8?B?MzRTUGI5eW1VMW0vMDc1RklteDlwOXZxWDQvNXZNVWc5a0pyVlRQeGJFU1Zo?=
 =?utf-8?B?OW54Z1dWTFlxSmpiR0tBQTg4VVZZYUwrYTVVbkh0TytZTnZBMXJEQUZmdkpZ?=
 =?utf-8?B?MXdJRjBtcXpjOC9zYU1qL1pBaHJiS1IvUUVTdFNBQ3VWU0ttcERSVVpLU29l?=
 =?utf-8?B?c01FcU83M2FuRkF6bDlpYXpjN3psNFZzRkcybCtrZ0M0dnFjNksybnc4UHYz?=
 =?utf-8?B?eXh6WW91a1dleG9ndXBlNW5CVFlCdFgvM3FoSXRUZTkwNnFwa2E3NVZ1cmRJ?=
 =?utf-8?B?akNaQVdTVVE3MXhKV3Q2YkFPVHRNTTBZRlJvRitGWituVEJON3NSYjQ1dXNj?=
 =?utf-8?B?Uk1vZTlJRlJ3Q0t0T0JPZXpob25jeHFKZDlGMXo4aHBrK2F2ZkVOc0FuTjI3?=
 =?utf-8?B?bkdWeVJKWGxNZWNaK3RMSnhJN1FZbEJIcTRucmd1WWl6bERDWTFBUzJLL3lE?=
 =?utf-8?B?SXl3RnBtalBBUitIWG9ZQmxhcTR5OFM0NXYzbE92djd2VllhRXA2bWJmLzRI?=
 =?utf-8?B?TU5aZFBmNVpDTmllcGs5OVI1RytNcjdxUEhSVWxxa0ZvOStyQ0R4M2kzY2hD?=
 =?utf-8?B?KzFZdmVhV3hxR1ZyYlhtTnZMb05jcUxtV096cityV0VtbXR3NmJGbldLTFVE?=
 =?utf-8?B?cUhiekU3YXQrMzd2azFtTG95OGx6VVUydFpld0ptc0dxTWNJM3dzSWxIUTlx?=
 =?utf-8?B?S1BkN0xiYlpEekV2a0cxZVhxaExVSCtrRzNwOWp5N2FlVWV5bDRCeCtkM3B2?=
 =?utf-8?B?dnl3d0NIQzNaTDdrUHpxeEhaZTRIQk9xMG9wZDhVUU5ZN2tING4wSDlMY2RY?=
 =?utf-8?B?c3hSTjhEZmFzdDJnQnZlQnF1N3RKQmd2Z0drTkUzQ3BzeTcyZ3FmNmNCMkJu?=
 =?utf-8?B?eWdGdi9TMHdaWFNXOHM3ZGhLR2NFc2pYZXd5dVE2VUd3VzlaWTloSTlwdm1H?=
 =?utf-8?B?d040K3laM1RLTXZsVlFuNkozSno5NEVJVDFVdkp1MUR5a3ZCVXhIRWNlSnJ5?=
 =?utf-8?B?Tk1aMXhJWFp1K0EyV0loK3VaOTFFR2lQR25Ld2dFZStGZHFqTkE5cXpDMEU2?=
 =?utf-8?B?cWprNWo2M0QxRy9yMVp5aERqWUh6cUJOMU1xRlB4ZmlPOG5KeGlhK2JXQ3Fa?=
 =?utf-8?B?M2RSQlhrMElYVUhMb2dTQkZnaE1JcW95UGlwc0VjL1FqMUQwc0ZNcngyeHZT?=
 =?utf-8?B?cE02WWNyRWd0VVJMc1Zjc0orZ2RmekJvQkdLUUVXVlEwbEtBN2hSa2lRWEZG?=
 =?utf-8?B?bXYyUS93a0krRFV6OVlvb1pQR2pGUnZXNWc1eklpM0V1aVdmTDkvNFlPZ2hp?=
 =?utf-8?B?ZWxrMmsxRGxJd3hDdHBZTjgxcEtXSGxGbUpEek43SHdZaGVVaEJsWm53R1o1?=
 =?utf-8?B?ZXE4bnYwZWpYWjZyM296TEVyTU1Oc05UcVVTamdjVEhvUHhsck13anBIWWFp?=
 =?utf-8?B?bTJ6dTRlOTJaTW5PaHEwWWpxWUZ0R0ZRbXFrKzljcjJBVkEwKzBwZlFUOHdZ?=
 =?utf-8?B?ZTBQRXFzWENxVytQQmVEdDkxODBRRVlPb280eXBrNXBGT2tNNWdTSXlrYUtQ?=
 =?utf-8?B?eitHdm5oakJ5TWUvb3JvWThhYm4zM2daZWRHa2hBZWxuZDljZUpkajJIUlRB?=
 =?utf-8?B?UFRDa3ZIYnlReGxCZVRkRThtNTJESzU1V3FDLzNoaXZQaEk5eVVNNFVqTGRr?=
 =?utf-8?B?d3NCamZJeFBKNWpMaG9qRkxzaWRueW9UU0ZzMTE3NzB1cFk4K0pwbmUxWGo2?=
 =?utf-8?B?dW5hdkExdTFDVkFnUDVkeS9nS0VJTHRFWWt2UytMNnk0OG8yRnk1ekFSSms3?=
 =?utf-8?B?elBSRStwaDkwL2ZrV3MyTHlRQ3pOb2tLakN4SzRWNUJTdHZOSS9nditmRUF2?=
 =?utf-8?B?TFBYVmFSWnQxcGNkNjdMM2lFK3c0bWlUNGYzanBUNjJSVHBPMHZiVWc1R3pY?=
 =?utf-8?B?VnF6S0lCUzFLSHVicG9raC9jUHRhSXFuRTRQcHFMVWRqZTUzREdEQ1ZMWGNm?=
 =?utf-8?B?WGxrM0dlZXpJZmxLU1M3U3VlampJblJCY2FVeVR4aDd4TXphNHhDLzgzc09z?=
 =?utf-8?Q?sRaH+oUAB/67aU8o=3D?=
X-Exchange-RoutingPolicyChecked: AwTOFE77RqJ+8sLnHNwRH5MmKFm4HeVGoYWVG47UAg8X6go1g60HJ1YWZAWl8b/f6kVVD9skSdCaZNQvrRtQ1WCFC/jNJPctKK4LViLU61GzRG7Yv6vQudmpBwsf2UQ43gFqEGita2CMePs11budyn2iVjNHagXCWlm9s5xanWl8OxADoGZuiowCiDI66dsQgxjMgtYSu5xFL1ZaUhV7Luw2tDuDWpggOKabqQOjkMewnNqh4sYm1VixIukVhJqShwhqKYiCtzc9V0Syqh4bCj5aKNh4xUmGh9yDGNIHTEftB6vizc95HB1kKkVtHYQRPUodhakph/m7GSeTEFxWAw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 231a593b-ebdf-4e4a-f95f-08df518e0f6c
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:37:49.7204 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hhosFuBsFAq2aePRp/aPNkGP79OXmYe5QfqZUuP1r/r7hAyUIc58IL5vlE4mnzh3y9X8i2miuMP8PgXvKbP26lz1lj0OA6eJ6pFOdbCIa+E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9111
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


On 12/3/2026 9:38 AM, Anirban, Sk wrote:
> Hi Vinay,
>
> On 13-11-2026 07:41, Vinay Belgaumkar wrote:
>> This writes to the use_rpe sysfs interface to toggle the use
>> of GT efficient frequency. The KMD patch that introduces this
>> sysfs is at: https://patchwork.freedesktop.org/series/178352/
>>
>> v2: Address review comments (Anirban)
>>
>> Cc: Sk Anirban <sk.anirban@intel.com>
>> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
>> ---
>>   lib/xe/xe_gt.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++++++
>>   lib/xe/xe_gt.h |  2 ++
>>   2 files changed, 61 insertions(+)
>>
>> diff --git a/lib/xe/xe_gt.c b/lib/xe/xe_gt.c
>> index 1f0b77986..6f33df890 100644
>> --- a/lib/xe/xe_gt.c
>> +++ b/lib/xe/xe_gt.c
>> @@ -345,6 +345,65 @@ int xe_gt_set_freq(int fd, int gt_id, const char 
>> *freq_name, uint32_t freq)
>>       return ret;
>>   }
>>   +/**
>> + * xe_gt_set_use_rpe:
>> + * @fd: pointer to xe drm fd
> The Xe DRM file descriptor.
ok.
>> + * @gt_id: GT id
>> + * @val: Value to set use_rpe
>> + *
>> + * Set use_rpe. Function will assert if the sysfs node is
>> + * not found.
> There is no assert for the sysfs node operation in the set function.
See  igt_assert_lte(0, gt_fd); below.
>> + *
>> + * Return: success or failure
>> + */
>> +int xe_gt_set_use_rpe(int fd, int gt_id, uint32_t val)
>> +{
>> +    int ret = -EAGAIN;
>> +    int gt_fd;
>> +
>> +    gt_fd = xe_sysfs_gt_open(fd, gt_id);
>> +    igt_assert_lte(0, gt_fd);
>> +
>> +    while (ret == -EAGAIN)
>> +        ret = igt_sysfs_printf(gt_fd, "freq0/use_rpe", "%u", val);
> Better if we limit the retry limit here.
ok. There are other places in xe lib where we need to fix this as well.
>> +
>> +    close(gt_fd);
>> +
>> +    return ret;
>> +}
>> +
>> +/**
>> + * xe_gt_get_use_rpe:
>> + * @fd: pointer to xe drm fd
> same
>> + * @gt_id: GT id
>> + *
>> + * Get use_rpe. Function will assert if the sysfs node is
>> + * not found.
>> + *
>> + * Return: use_rpe value
>> + */
>> +uint32_t xe_gt_get_use_rpe(int fd, int gt_id)
>> +{
>> +    int err = -EAGAIN;
>> +    int gt_fd;
>> +    uint32_t use_rpe;
>> +
>> +    igt_debug("Opening attr: %s\n", "freq0/rpe");
> It should be freq0/use_rpe also I feel sassing a fixed string through 
> %s is not required.
>> +    gt_fd = xe_sysfs_gt_open(fd, gt_id);
>> +    igt_assert_lte(0, gt_fd);
>> +
>> +    while (err == -EAGAIN)
>> +        err = igt_sysfs_scanf(gt_fd, "freq0/use_rpe", "%u", &use_rpe);
>
> igt_sysfs_scanf never returns -EAGAIN so the loop will be executed 
> only once in all the cases.

igt_sysfs_scanf() and igt_sysfs_printf() both use openat(), which in 
some rare scenarios, can return -EAGAIN. But this gets absorbed by our 
internal functions, so I will just remove this check for both get/set.

Thanks,

Vinay.

>
> Thanks,
> Anirban
>
>> +
>> +    igt_assert_eq(err, 1);
>> +
>> +    igt_debug("gt%d: use_rpe %u\n", gt_id, use_rpe);
>> +
>> +    close(gt_fd);
>> +
>> +    return use_rpe;
>> +}
>> +
>>   /**
>>    * xe_gt_get_freq:
>>    * @fd: pointer to xe drm fd
>> diff --git a/lib/xe/xe_gt.h b/lib/xe/xe_gt.h
>> index 9ef15d7dd..7f824ca63 100644
>> --- a/lib/xe/xe_gt.h
>> +++ b/lib/xe/xe_gt.h
>> @@ -29,4 +29,6 @@ int xe_gt_count_engines_by_class(int fd, int gt, 
>> int class);
>>     int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, 
>> uint32_t freq);
>>   uint32_t xe_gt_get_freq(int fd, int gt_id, const char *freq_name);
>> +uint32_t xe_gt_get_use_rpe(int fd, int gt_id);
>> +int xe_gt_set_use_rpe(int fd, int gt_id, uint32_t val);
>>   #endif
