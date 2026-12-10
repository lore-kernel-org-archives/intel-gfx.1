Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E510606A33E
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uc3413eQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3860112E45;
	Thu, 10 Dec 2026 20:00:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53224112E75
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796932817; x=1828468817;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=vajdAjATUOG/a0D1dBV309EDZTjqivXS5GancVbmw88=;
 b=Uc3413eQyAQUeiQnVu5FJsyGXMknTVFDSz5XB9MGesKmJEXXCi1kwenu
 COtpAx3iZDSaNA6nfrgR1ZQQwo9ky+JSO7J5O2EdpB4w5XO6UGMgUhmRK
 1kMLRuLZ4mRmqXpnZGjzy5TgcG2y9CJLokxwplL+L/FWAV+JDJpxfxRhj
 TNT5ZYpd+vWHO+FgckScNMWL+V6EBHuX3Qh4p7Y457J22vyN8Yx2p2crx
 5gk9915+149wRPAqkUTFsdXzc6h8m+LDmbTI5R1j/oObPY1RK2HHTCvya
 H59lQ8Y4/VpJ74fJDBySgp6MqFBzksOrn3uv3xvp5hUf/R/djpShJ5MOw g==;
X-CSE-ConnectionGUID: XI+/w7phRvGDIhTWPupS8g==
X-CSE-MsgGUID: qf+N6aXPSUiMNbWi3Qcv8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="399212"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="399212"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:00:17 -0800
X-CSE-ConnectionGUID: fFjddii2TLWAScqLMa8YHQ==
X-CSE-MsgGUID: mq/hfyQ4Q7a+4prxsnNL2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15479885"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:00:17 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:00:16 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 12:00:16 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.63) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:00:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o2ncpwVZKlYLGQkBf6hVmCN87+4Hg+U+MAKHI/CDE2P4BueAwIWomuv2QgesxyblPOKIRgg5UgbsQ9How/AJRcXPpBIuIsLt2OJBnNw8+zOzXxBjNPSXYseF8E4iTL846fU4GjEEkL8AhiBR3CVRJxxjz20GF5H/hfAppR3SATNsdCxHU9Qm1jIAMypGQIg1KKrYxAZwxnb1b2iyfI/b08QT1fyONHUnLCR+XTLDHF/bbqw1YGsCoO9iKdtapNgCww5lMRrRNmwu4ap5wenyULUKzHkIOsY620sBUBvhT03o9ILc+ak1uoQ4vf8Y/m/EhkvodMKhbaPSqofD8RNHUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sS/ZwSK9hn/JB5h+NWDJ3wcmlEv0at/ToEW0Vj5CdbE=;
 b=hP2+qo3pYtuuHcvu9WFEkKemBZph4bIO26vGUZmbPhln+VTgrp0q2sYi+oZU0JyQjgeVFaHNkKJ95jqnZ78t7F4HRpiK5lNggoNAu4Job1xmQJzvKxesKjyCOGFtcmYz+QQ/6265yagjbYCf7HZigMjIRzNsFA+3SlsRRTAmw8AuXZwYyGqs+KxZ3MSK682dkTlQj8oN7kxnn+IP5tsRutwehYk2XssDQtiaQd9orScb+g8/jwVfR3ctB360WUpMqnnuaKNPtXSusZtrGhkXuCDPE9gALpHdayRZXtz/RPA+JIbqgnsCHriX3PvereifuPTGGEr/6dlTxFL7XEp2eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by CH2PR11MB8779.namprd11.prod.outlook.com (2603:10b6:610:285::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Thu, 10 Dec
 2026 20:00:12 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 20:00:12 +0000
Date: Thu, 10 Dec 2026 12:00:09 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Shekhar Chauhan <shekhar.chauhan@intel.com>
CC: <intel-gfx@lists.freedesktop.org>
Subject: Re: [PATCH 2/2] drm/i915/perf: Remove sysfs group on OA config
 idr_alloc() failure
Message-ID: <axsEyVIKQ/0cABuF@soc-5CG1426VCC.clients.intel.com>
References: <20261209222623.4080906-4-umesh.nerlige.ramappa@intel.com>
 <20261209222623.4080906-6-umesh.nerlige.ramappa@intel.com>
 <7eed74f1-3e2f-4581-81a2-9283a6b1af6b@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7eed74f1-3e2f-4581-81a2-9283a6b1af6b@intel.com>
X-ClientProxiedBy: MW4PR03CA0155.namprd03.prod.outlook.com
 (2603:10b6:303:8d::10) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|CH2PR11MB8779:EE_
X-MS-Office365-Filtering-Correlation-Id: e1176255-a86b-4563-e3c1-08df56f832ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|10067099003|261022105027099003|261022113327099003|56012099006|4143699003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: yNeWLrfcK2VUB2b2AjXyGRFkbvaXRrxEs1FwAqiJzH87mDfaxHpq1zH1Op2KM9cvsmsEPCie0mFIUNl+dtBaHP2hbYjKqLm2YN0rwkMNlO6rqMvOSKGTKUcPV8fAOvOS1yiu2DL2uFwvwrOrxt+/aykoK7PEQC2aLEIEJxMKsZQjLBn6j4vEhyUhrYAdlBxyG2LkHALs2ItoqnXs4czt+i0j69PS+aH1ZHODg/RQornE6x+lz4N1ROQQ0ZKnhm/eQK1Ev6sabP4I4EuP6xLal3DqUx4yVXca6z6nbO1vxBc5tZ04zumZ5RPTqKtd7gnmTL948BFVLc5f/k4PS9HLnw0NbKnBfNBlok8VJQhtj2Bu9RQddzXkHWy1nNS5hE19aCqUPLyS+hyusEwnWJrnG4x0Q++aElDDfXzPBdiD0wKM152NeeyYELxhY06UL7Wk0IFXoCDtCtXF4VPVe+FfwUw24oHtmjULL1AdJjMWuer41hWYlUeqcG3xzo8urZhInkmgJt44lrOYukkyEJxQBS3bvRuy2U+3LGG2xqju3+N3StMWnQ7WdkPEeVJEG+U4C+u1vc86QR+IkoRJxQsGiLAVDLtf4nOfvklNXyDcTvKySbW19MT0JHfWO0XhxL3oDTj6VSevZj3T5+abJCAPDh2MemAdPgBoKTIz3lF1WWE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(10067099003)(261022105027099003)(261022113327099003)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Uy9STDVOZmkwbTdOd0RyTVh3d1crMU44TzV4T2JTajJ1cS96UWZybW0wYkdj?=
 =?utf-8?B?cnpJdSs1akU3amtQcjh0RExjNDNubCtIaW9QdkFsUU9hTy9lOFZ4MysxMCtW?=
 =?utf-8?B?dVgxRDg2MUl0UkovMCtLbllmb09CWkdJeWsraC9QMXh6TmJKQ2ZHZTR0YWdw?=
 =?utf-8?B?OFZOUlJxUnlpNzYzRXRidzVjdVE1WFdrVmNZMkNTR1NuT3pxNk12QW9NcFhu?=
 =?utf-8?B?WkZWU1dqY2J4bGVTNmdYQktNVWJzUUZVTDJWRU9Qenp2WlJwVXk3WEsvWGhy?=
 =?utf-8?B?MzR2WmR5WEFmM2pVTVBoZTJRTitLVmpaZlJWWkRBSzgrQUlwOTh3UXZsRnNz?=
 =?utf-8?B?VTRvZDZJNVVaYVRzcWRUZXMyMDladnRHMGk4aHRNME9UbHdTa3d5bmh5L3Jt?=
 =?utf-8?B?bkczZ3F2SUVuMHQ4WGFyN1BnUVBibDRoVWtoUnNiMWZ0a3RwR0M4N3hMSmZj?=
 =?utf-8?B?ZU9iZ296VFI3aXA5NGFYVCtuNEZaNUlNN3lRRFcwbFFsaVdJQzVoU0dvM3Np?=
 =?utf-8?B?VHJFemlvVG1wTDdlQmJlN2FWSFlxL0dZV09tcXJtRDdkVzd2Mm9YOUFaaDV1?=
 =?utf-8?B?Q2VqSXpub0c4TXNBTDVjWlVvTlRuWEx1U3FlcW5KYTVQdFBtTXQxVmJlbXpx?=
 =?utf-8?B?Q2lmUHpBSWdMWVdEZDlEdGVzVWlTL2FmTC9iVk9pamQwalVxalZjb3VVZHV5?=
 =?utf-8?B?eEUrQUFXcnN6RWxacWJ4TkFYOFhiRzJMaW5VUTJaTk0zMTdSR2pXQmhGWUlP?=
 =?utf-8?B?NlVLaDArSHJYUXJOc1NtcGFXZ1dWM2hUZlZkaDJ6MFBvNElSNG55TkVwUG45?=
 =?utf-8?B?RkU2dHlHQnU1NWxvdW12ZWpxbC9pa3lYWWQ3NTB2NDkrU0lUVUJZU0pjSlhJ?=
 =?utf-8?B?VlJCUkg0bmVBMkd3d05jeHRvT0owV1RyYUs0bk9IbDFycFVkTHlTNnNtK3JM?=
 =?utf-8?B?SEZrd2lZT1U5MU0zalV2YStQU3Q3dTNpOU5jTm1HcUtlNkVqQUk0Z0ExQ21J?=
 =?utf-8?B?cUdtWGk4TnNTaDVDQ3J3NjM2OTNIRVpmRS96dlYwa0ptdXNNOFlwcHhmQzYz?=
 =?utf-8?B?SktXUGNRckl3T202aEo2UXI5bDBWQXl2bHpDcWRJOW1TTnB6blQ1cVZuY2JH?=
 =?utf-8?B?Skl0Z2dmSC9vcDRaSUlsUWFDdXRocFZiTEdOUnJ0eUZmdmpnNlpXRXpibEt6?=
 =?utf-8?B?a0lkYWNwRkpCZFNDOEpheUFOaHBIaG5UeXhRZy9DUkR4TmxpZzhmU29lYm5P?=
 =?utf-8?B?eVlaaXJVZG9lNStldmpyNi83Ym5zVkdjWXhDU2h3bmErN2kwNm16KzdEZU43?=
 =?utf-8?B?cXVpZGlmNVc0REdmZ2ZhTGx0UU5mcDh1QndXUHFrcGdSeFpCdEtQa3hObSt4?=
 =?utf-8?B?c1F6T3U3UkdyU3JFamFGbGZFRG01V3FsbHVUR29oa2U0cTN2dFNYSWVUU0J1?=
 =?utf-8?B?aTdNeGVmZTltcHBTbjM3Q0lxVGRHVGkzeVFKQU9CbkNkZkt1TEdueDRhZHcv?=
 =?utf-8?B?c01nQlYwUkY1YjVSMkNZNWxNNmdMMHpvVGRpeFRQS0UzaGNuclVZNndSWXRE?=
 =?utf-8?B?LzRZVnU4YWVlNVp3V1A3MUpmYm93VVZaWHhDTlF2Rzd5U3lPUXNJOUpGdHZG?=
 =?utf-8?B?UmdEWXd0Zm9JNzVub05NMjJ4MHllOElZUDhMRjNKdndEd2tBWWF6Y2E5NzB2?=
 =?utf-8?B?UWJ2SXJ4MDA0a0k0LzBWOVlZRlB6ZEdybU5jWkt1V0FJRVdMN1c1M3o4VzMy?=
 =?utf-8?B?dmpyZVZFR3FmdHYvV2VWVVdXVHZkOXQvdUw0bk01QVE1bk1OelRQWURmdkdv?=
 =?utf-8?B?ejZWNlpPdjdjQVJmVnFyLzluWEJvOWJZUklFajhpR1RJUjF4cHlEY2tWdnlz?=
 =?utf-8?B?Z0Zma0RsZ2ZDUmpXRzBiN2FMWjhiNFR6Z1gwL1lGY25BajhzSnNaYW9lK2Zn?=
 =?utf-8?B?VXpBYzNPeHNCNTBxNkJRZU1LOHhGNllJWVJUangvR3RYTUxmb1JsTUxwSDJw?=
 =?utf-8?B?QWY5ZklWdjVaYVdwWHlVcVJqVHNlL3pyOEJHYjcraDJYa3ptVC9EUTVyY3Bn?=
 =?utf-8?B?c2ZlM2hMWEdudk9kK0hvczA0dE5MVzVHMEpxRGJjTnYwbm5OR1lRUVpidmFk?=
 =?utf-8?B?UWREcEVPKzhoL0NELzQ0bXdib1pIUVdEd2x5VG4vR0N6UXc1KzdTVFJLUjEr?=
 =?utf-8?B?Q29oOGdDMG9zNHowQ3d0VTI5UE4rSytrL0tlcElvVFBRbkU2Q0JUY0F6amNT?=
 =?utf-8?B?ZDZWVCtwclJvZDlSYVpGNXlXTU5aUGZOeTJhclp5VkErNmdLQ09paFc2SEhz?=
 =?utf-8?B?VDhybE5ndGsxOWt1WDhXN3oyYm5FQVhiWDMxZmtMSWJnR09Jdy9KOFFMbXJH?=
 =?utf-8?Q?GHMuMcZ6BFdTbTgmbal1OTJWakL4G7vC9b+DV?=
X-Exchange-RoutingPolicyChecked: OzBHg77SXzCP0GZrEkd/EzTwaPPWzvdZusZMQB+vhEzYEFNcigUN6AIEXGV34i/ZO1AATeBqW/szvimu/R9+Bs+Vypskjw5rMSMpJRiCBXT5dvVQH54Vxx8Y+/3KZ/Hil9GeToJjim9yGfK1G79aVOQSzFKIfQ3Or9VheseQWdYSVuGmF4+4pJp9yMTVwwW2wXvGGIalIybWGeKOGfDKgDfu62KhbmeFjMRqHVZzqODobjHy1q4B9T6kq9JdowNZ1GT4BFE7eUl/tyotIuCMuSUUwFZLvhnQRfX3hbl6b5+/f5/R+AfCPdRB+jVXvcIkeXhcKTRtAvbSmXviD8ZXsg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e1176255-a86b-4563-e3c1-08df56f832ee
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:00:12.0321 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QnxY+BZSnK48wyl/0PGW8M6lcEfMl35cKReiJnd+IlWI0MHjk6YPH1Wk4Pg1Jgi6pHgCEF3Y3/9aT56jApYQ8Rwuhv84G/7FJJCmz3kqlx8=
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:10:10AM +0530, Shekhar Chauhan wrote:
>
>On 12/10/2026 3:56, Umesh Nerlige Ramappa wrote:
>>If idr_alloc() fails, the error path jumps to sysfs_err, which only drops
>>metrics_lock and falls through to reg_err, where i915_oa_config_put()
>>releases the last reference and frees the config. The sysfs group is
>>never removed. Fix the error path so that sysfs group is also cleaned up.
>>
>>Fixes: f89823c21224 ("drm/i915/perf: Implement I915_PERF_ADD/REMOVE_CONFIG interface")
>>Reported-by: Martin Hodo <martin.hodo@intel.com>
>>Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
>>Assisted-by: Claude:claude-opus-5
>>---
>>  drivers/gpu/drm/i915/i915_perf.c | 4 +++-
>>  1 file changed, 3 insertions(+), 1 deletion(-)
>>
>>diff --git a/drivers/gpu/drm/i915/i915_perf.c b/drivers/gpu/drm/i915/i915_perf.c
>>index 96823dcd3fae..abda7b1c4956 100644
>>--- a/drivers/gpu/drm/i915/i915_perf.c
>>+++ b/drivers/gpu/drm/i915/i915_perf.c
>>@@ -4728,7 +4728,7 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
>>  		drm_dbg(&perf->i915->drm,
>>  			"Failed to create sysfs entry for OA config\n");
>
>If the idr_alloc() has failed, is it still valid to have the drm_dbg 
>print "failed to create sysfs entry..."?  Other than that, the patch 
>itself looks fine, so,

Yes, leaving the error message as before.

>
>Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>

Thanks,
Umesh
>
>>  		err = oa_config->id;
>>-		goto sysfs_err;
>>+		goto remove_sysfs;
>>  	}
>>  	id = oa_config->id;
>>@@ -4738,6 +4738,8 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
>>  	return id;
>>+remove_sysfs:
>>+	sysfs_remove_group(perf->metrics_kobj, &oa_config->sysfs_metric);
>>  sysfs_err:
>>  	mutex_unlock(&perf->metrics_lock);
>>  reg_err:
>
>-- 
>Shekhar Chauhan
>Linux Graphics Software Engineer
>Linux Platform Enabling
>Intel Corporation
>
