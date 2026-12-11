Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58688606A330
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 19:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VAkrO7Om
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0038A10EE93;
	Fri, 11 Dec 2026 19:26:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0398D10EE93
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 19:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797017183; x=1828553183;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=nNh2BJDt/ijQGox0tjtcHdjP8XPhrhmLxZf3K3yWvLE=;
 b=VAkrO7Om26A1IxufIZ5n2WwqNMvTnWgQkOmRHza/uL9WgVhtIbr34Gnv
 hmzTTBSDGCJQgVsUtQP2ej8h5K+KyN2Y1KI3o+AKamRSrqCAAfPu7r17w
 pHhaf52rVoTkDWviJraTPDi18GcS5xBLLeQY7TgaSgnUcTw5yVAcminmX
 3zo0uFX3dizZ7khzsI4ABCjFLqWcGcLolxUf4egditJLo0qW/kD5CN5tv
 SfEZGZkfcoCt7HPjnutnE+Up+ac6Z37ZvkZ/W8YaJJ31y6booeyxG+nSZ
 bdjG393V092XI16beEvXy6+m/rzvbBss6FPsGup4E8fl42NTa7oXwDJjW A==;
X-CSE-ConnectionGUID: wP7dHBIUTrKYUf/Xv3a6gA==
X-CSE-MsgGUID: mXzoeobKQEC1c2dg13fJzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="804156"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="804156"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:26:21 -0800
X-CSE-ConnectionGUID: iOo4YPxlRoC1J5lB6zTf1g==
X-CSE-MsgGUID: vkHy9TQIQRGDMwHNdezmEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16523716"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:26:19 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:26:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:26:19 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.58) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:26:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gHAQUhNE5IaQILuAOpnetHBnSSoyZt7qvoyPgITUpc9dLYoVrGP+eHJ5JiRbBsAZ8Veh3QdXx/yPkwafgcRNw52lJBh+RO7gHgZsaN5E2pxPzQ68TY0Rv04nr1FQqCPWRW1YT+4JGNXEUtaV5tLW7G1QV3gKfOjZ8kediDXitQkJ1GjOEXqZ5hHiAOw7pu2QpS9XCB7pOJxNd4BZI8vWmUS1AfbdUk+YUvbLbEFVIdzA82qVMOze5CK220D4i4+MWGA+lXF3iAC6Fw1Zn8vPRDiUpDNjT6H4y6m/jcnDUXExrdBPOAQuZzJmZ6CaiQQI2FTynssHDqpSRXeJiVj1/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ByMz1i+XHkJuNeZY94EMp1z3VfXwnzlGex0iCnFTYWQ=;
 b=N7eh1MJgwCk+29Fd9ndgK4mpMn6/yaCyENDv5ASwDj13JbRStyuF2qLw1XCeDcRDI63eEj/rNhAFiz2SmhnH8NEEVwBuN1yqFcabmOWcXmmpcN+CYW0g3H4+NEM9RGD3cZTUq0YtuFN75/2XbLSJcpk0njBVHeM7fjlkppy6YldvtRhEmsNwluZLrfqRxX+MKIaffPGFDQeN+uTWSTzVkds8fnNzj915loXCCVjSE8arm8Ge5aka//ypT0GzJLT5oq5ZRa9HfPbJMOCBQ4V9SHRwxNzlBHOtiQ/uuD9V/9vUSglVbnfT2/YHKlHcdCLZsVjoJvSXt3RwzQyC/GIb0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by IA3PR11MB8938.namprd11.prod.outlook.com (2603:10b6:208:581::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 19:26:16 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:26:16 +0000
Message-ID: <36550aef-eb29-49ef-9b6a-37ff6e67e99b@intel.com>
Date: Fri, 11 Dec 2026 11:26:14 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] drm/i915/guc: Don't unblock a non-schedulable
 context
To: Javier MV <javiermv@gmail.com>, <intel-gfx@lists.freedesktop.org>
CC: Javier MV <javiermv@duck.com>, <jani.nikula@linux.intel.com>,
 <joonas.lahtinen@linux.intel.com>, <rodrigo.vivi@intel.com>,
 <tursulin@ursulin.net>, <matthew.brost@intel.com>,
 <umesh.nerlige.ramappa@intel.com>
References: <20261119145709.6735-1-javiermv@gmail.com>
 <20261119145709.6735-3-javiermv@gmail.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261119145709.6735-3-javiermv@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR07CA0006.namprd07.prod.outlook.com
 (2603:10b6:a03:414::21) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|IA3PR11MB8938:EE_
X-MS-Office365-Filtering-Correlation-Id: 69fe7646-9cc2-478a-2cdc-08df57bca006
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|10067099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|11063799006|18002099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: KPwhsKsIWUegRj+Tbzx+Hj+y0wMrsXEcWzpqF34gzIubEz4KKD+II5NaZw27tLPyoJp6+AONMrPfjVGWfTEmsQm/DbHUgQ2aJQ+7yQtkNjhnH/5WWidtA8skjSt7CqDkklKdXwMkcJKP6kqIPW9CnsWSxp7arXwp3b4T0zhbcmux4TQpty3gfamG4SS4IrlQek8bUnsiP9v7uL+Wlou47AJpyN1iIrGvlFQzflTgPaE0C0oBcdmcR5cQmjJs1s/3k6IA2vUK5Ef1e7XjSWnOgAv6YOVOrgXQpU/LWjIOCFCaoCG0msum7igWN0vPFbkbnjNz5L61tDnujWYgjh5zHjVIq7gvHbyY5oiHCgj2sgj9wThzaCJX90uJbvkjTwazR5YVWg0wdfTM1juRGgFIfG3joZyRlTTcFY1xE/nSKB7SaRw1JVdcNo4CiCC8xzRcNOvMDTwdNTPpR7PoqKbZBGEJhx87s06diIywpz3WnIBzFlVC+eP9Z1eP8cMy6t/zyqqi5fxx3YOZov+Y0qECQkIDDXUutvIiFd+rzNVUgygat6HMe8QJg3EFVo4jehDqsR199k0s5qtG0qqNubHGmhPRdwquCJdu1W1wQMPgK2jOJRfecZDpk6tFNuG7zbqX
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(11063799006)(18002099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aktpaTZUdWk0KzlVbW9mV1p0MitRMDFRQ3R0OXhMN2FYR0JUbVg0OWQ4U21k?=
 =?utf-8?B?elo4d3dUUWp4cjBFWGNtUFVkOUh0VUpGMUF5b3l0b2tDOG1LT1R3eG1JeEVI?=
 =?utf-8?B?SzV3OGo0L2ZBbzlsK0V2bkVDK1QvU0h4VzVlenJDTXEzd1lONWxrb2VxUElQ?=
 =?utf-8?B?WlZZdXFZSi80ODk2U1psWEw5Undyajc4RFdxeXIvVFNzenRqYkVYOGVnT3h2?=
 =?utf-8?B?clZVaVF5c3hnTDNUUWppZ2lNczNjOURPTUlsL2NLZWlsTEpkVjlzb3A1RnJj?=
 =?utf-8?B?U3JINXVOdlVZenlicy9VQTBzR0paTGhiZ0F3ZDB3TjkrWlFlV1o4L1NwOXhK?=
 =?utf-8?B?cVphb0RFclJQay9HS1RLOEtIU3k4bFRxOTJaSlZCdTlQemxDV2RtUE5SU3R4?=
 =?utf-8?B?aHhNMGJLZW04cjRpQzM0Q1JoWHMzcEdkVkM1NlFKZDk2WXI2cHBRMkhXUUZh?=
 =?utf-8?B?cEJyakR6ZUk2L3lPMlZweXNzU2V5VFR2aEsyQlY1ZGNjN0pyY3VOWWtkSnFX?=
 =?utf-8?B?eXhjaFNwMi9OTkxiNnVWdXNsYWhaUnllM2VSZ0JjdjRHTTR6cytqdEZ4OC95?=
 =?utf-8?B?V01NbTFQQjR1YWVLM04wUEtsSjMvUkJTemdOcUUxZm5Ic1B0ZHlrdEJVYXdn?=
 =?utf-8?B?MFNqSnFCQkNiaEQ1azVsQVVVUUR6eGlWUEZKeTdzckcvUmVycEZ2RTV2M1Yy?=
 =?utf-8?B?M0xWWkZCRmIvb2g5dXJScnk4ZkN0eFRMWFZRNEpnaUV4NlRMeldGRGdHS0ZF?=
 =?utf-8?B?TzlDSGJxekVrM2dBeFc3c1lwam1IWjVad0pVKzlyc2o4cXdOVDQ4RjZuKzJI?=
 =?utf-8?B?TUdERmZrUVdReVozMFRxaUFiQUltcTgycFBQODhEcXhxUXh0MTJBMUNoZGtZ?=
 =?utf-8?B?SjA2anowUlIxT0JjVlFLdGlmai8vOUNLNnVWVGVTZjVqS1pTRUZJZ2FJdnl4?=
 =?utf-8?B?cVg2aFRyQWFIV05TR2xha3RlUEp4S3ludDN4dSszV1N6YXlrc0NkVkxtY3Zn?=
 =?utf-8?B?K25VaUJzdHkrZE0rdFlITDlXMmFsVUhZMFhlNzlOUEhpOWlMVDVsUHkyc2Fr?=
 =?utf-8?B?Y0tUaTZlOE9FL0NCaWEvc21Cclg4ZUNzSkxXMUF5aEVlWG1PdGR2VjZmTVJK?=
 =?utf-8?B?a0RHUHlvdTBqLzM0VnlFbGxnaXZLd1ZENVowa0VzV09yWHNqWnkwUjNwQjk3?=
 =?utf-8?B?WjF6TXl1ZE96V1RIcis3WCtsZWhPYjAwakN2cktaQnB5MXZSQnpOTXFVaDJC?=
 =?utf-8?B?OUhwdmU1Nzg0K2lIajVWZmFlcFVvYnhVVkNJVFdqZGdVNVA5RHpmY2lScEp2?=
 =?utf-8?B?VTFhMjJEMGxUUXhaQUpBbWZPRU5VMVF4MTZ0bU1yekVDYVBHb2E1R3VmcDJv?=
 =?utf-8?B?NkU0ZmlkTkdtbXYwUU5kTHhvazhFVWcvdUR1YU5WYXZ4NnQ0dWZmUVZHQzhU?=
 =?utf-8?B?RVlnaWMraitTUUpOak82eUVPYW44R3NRVEFlZlNkU1dBQTRUZ3d6dkl1a0hw?=
 =?utf-8?B?Y3oxUi8xdGdtb09ybWtxb3lRaE5LWDlzQkRLUUdKMDBMSnZXWGgwRTlid1R1?=
 =?utf-8?B?dktZZ241M254Z3phTmFtSStxL201N1g0N2JIb1VtSUd5dlpnV2Y0eFJKS2FY?=
 =?utf-8?B?RmtpcjFjMWVycThZSnhtNGgxZ21HZGRQTldKbGp2SXdFbzVNeG5LSWxxTU9G?=
 =?utf-8?B?eVFyeDk5Wm5nejl0eTkxbW1NZlplMzJCdGNrak5OcXBNVnUzMUhZYTFTbmpS?=
 =?utf-8?B?V3pXOXZSQWI5MTF6UVByU2FjY3krZjVkK2tKV29EV0UxWit6aTR4bzlmbjZR?=
 =?utf-8?B?ZFFPajNrSFhHdGRlMHZqWnhDMHN6aVJnaFNIeHBDZDlIWjRNUG1mbXBldVlu?=
 =?utf-8?B?RVlVV3RVdDFZa25FekFIMlh6WVRNTjhIZGZFSlQ5OUZCWUVMQWhxSnBraHRl?=
 =?utf-8?B?Z2ZFUVB2QU8xZVJFZGFFdjFVS05lNlpJaDhYdENlc09TeUVJV0xWa08rbUFi?=
 =?utf-8?B?K0svV01MVHY3ek5pN2s5dnN1dUlFV3ViQk9tSHRhd1p0L3hoRzUvU29qWEVp?=
 =?utf-8?B?S3diZGkrRm5aV2k5SDZhQ1FMeVZLZFdRMC90QWg0OUV3N045OEFydGVYbFZz?=
 =?utf-8?B?b2VhZWFGdk50V0ZFeDYyVlJLY2FMR1AxUlFCVnF6M2l5RWVkMjVSeDJsUlcx?=
 =?utf-8?B?Sm9wRVlrbGFGRGdYTUYveXVra21iRkxObWxKZG5CSU1EckkzUUNLRVk5VHQw?=
 =?utf-8?B?ZjFCWUtHczZBWWFSVWdxUTJvRURwVUtkME5UYzNXeHJhejdPS2tyazJtRm0r?=
 =?utf-8?B?aXhERXgwYjhqRG54QURNYlByWGlmanJzemlHWjN2WHJpcE5WczJXT3p4QWw4?=
 =?utf-8?Q?iMmheblDOKlNloyE=3D?=
X-Exchange-RoutingPolicyChecked: ZR+tsJGfMRFLeTozI8XB7sQlbDh/E2KXEzshsLyesz6TWF3B/bio39TV1QyjEPm0ZmPWSmhgapbA4iLP/hebbJwzpvkh9CHVw/UjwX6xbb/3zL9mPUWYZ3UCulhgaqf1DMQ1f4uFD6rQ+H/74d+C9/bG9KEaLfdXhvWi/5PZEEJaxwb6rDnmTEJzW3OMBmK6tKelAJcfbPTekd20KyRNH7FPxfjDn3ue39ByUnZOifuySWE9YKjGIGgyDJX12/fVdsrar428rDzWH0lmU+ARtR3rw5o2kMd84krt1wTUODQBE/wjV9v7+7DtwSYCFcOH+brKxXuWBsMWAhMx1FXSIA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 69fe7646-9cc2-478a-2cdc-08df57bca006
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:26:16.1342 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WnHsgmQ6xNGBRQrdWWQjt6qj6n0zGZlwQoUgrh9Dn/QB4sqTH5zp5L/wVTk/IyJ53PT/zojivthgV2EsECCEb4BB+p8JAP+IkSQ+NQXsEmM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8938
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



On 11/19/2026 6:56 AM, Javier MV wrote:
> From: Javier MV <javiermv@duck.com>
>
> If a context is banned or revoked while guc_context_cancel_request() has
> it blocked, guc_context_revoke() finds the block's schedule disable
> pending and leaves the cancellation to its done handler, which clears
> SCHED_STATE_BANNED. guc_context_unblock() then enables scheduling again.
> GuC resets the context at the first preemption (1 ms timeout), the
> second reset is ignored, and on ADL-P this ended in a full GT reset.

Who is ignoring the second reset? once we set the preemption timeout to 
1ms the GuC should reset any requests after that amount of time if there 
is competition for the HW (which the heartbeat should periodically 
guarantee), so the second reset should be handled like the first one.
The change looks ok to me and avoiding a re-submission for a 
non-schedulable context makes sense, but I want to understand why the 
reset isn't working as expected.

Daniele

>
> Also check intel_context_is_schedulable(), which stays false.
>
> Found with the help of Claude Code.
>
> Fixes: 9888beaaf118 ("drm/i915/guc: Don't enable scheduling on a banned context, guc_id invalid, not registered")
> Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
> Signed-off-by: Javier MV <javiermv@duck.com>
> ---
> v4:
> - No changes.
>
> v3:
> - Shorter commit message and comment (Rodrigo).
>
> v2:
> - Check !intel_context_is_schedulable() instead of
>    intel_context_is_banned(): revoke takes the same path for exiting
>    contexts (Sashiko).
>
>   drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 111cd4c89ad3..046a2f47db0c 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -3180,7 +3180,9 @@ static bool context_cant_unblock(struct intel_context *ce)
>   {
>   	lockdep_assert_held(&ce->guc_state.lock);
>   
> +	/* The sched disable done handler clears SCHED_STATE_BANNED */
>   	return (ce->guc_state.sched_state & SCHED_STATE_NO_UNBLOCK) ||
> +		!intel_context_is_schedulable(ce) ||
>   		context_guc_id_invalid(ce) ||
>   		!ctx_id_mapped(ce_to_guc(ce), ce->guc_id.id) ||
>   		!intel_context_is_pinned(ce);

