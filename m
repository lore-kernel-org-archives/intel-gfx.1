Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BF5606A31A
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 03:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ei+ZWhjR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4D3010E00D;
	Thu, 10 Dec 2026 03:40:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5595F10E00D
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 03:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796874020; x=1828410020;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=YFIWu7GybrjydPSr6S4zDx9zeuxAQuATRE9QU1ETEXA=;
 b=Ei+ZWhjRF5tYXnOs6s6JIOy1gWFet5bmFHtwY8gLLb7EEPcjmYDEr/N2
 InK8a50WPgV4BmcQC7J2nj9fVwbXGGSFi6k4IbGRw+5OPPrn4Ii5NdR+W
 fQPNDctEAtdeRpFrp+9zZ4tshyRO6FGV7+3Lu7NUioGcxjzyrXimMe4CY
 nkWskH5ZvENe82v1EXRcBYttTq5odvpAdxzyK5tvJfMjNsqFyKt8Glvh9
 CbMXOHmdzCWrEATfZPz7hQC4yPu+X8I4B0DvyPUys09JcEMVx+HRj+a7d
 nfJH6TxFT9pIFxZpYMrTdYvJULV2pMsVfX9CGrpaCZcQlzvHkdM+VWpmz g==;
X-CSE-ConnectionGUID: nJq2v81hTIy1YyirlLr6rQ==
X-CSE-MsgGUID: QMCXb9ZjToyxqFPdj60OKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5757598"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5757598"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 19:40:20 -0800
X-CSE-ConnectionGUID: ddXs7W0oTKqFaYUJSeTatQ==
X-CSE-MsgGUID: q0m4Q+0lRPmat14RRVCvNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15432439"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 19:40:20 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 19:40:19 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 19:40:19 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.12) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 19:40:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sD20x5ymjxjNbySnY3Ik/34bPy8qlxTRb+gsA8GAztTxyAculdgSfzvHkEjFUBKBE2DDAkueDAX2HJRa+RKPBh1MLaItPVx4sB8LymLQtXQf237AcV5J+I/ntPmWxWUCCvXO+8J4NH9nohwCXKm0Y4TevInD4jqtsd3WssuYZpVVbvmo9kbgLKNVoMg16L/UdS+DM6/gAbpL9TBeLgFLzftQM51GcrUhH1UzHfRV+myYEn4k+ne/RVV65myNdhSfo30GN4P9l7pE5KEY4zQOvZHFAjzsnvifgOYWFfyVk/VV9hM2FQTdj5LG8MKqBQK6IO3BRKo4FIJ/rP7jWAAryQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YFIWu7GybrjydPSr6S4zDx9zeuxAQuATRE9QU1ETEXA=;
 b=QjKRimT4PM/0nIRzO08o2ZTp7IznYlPf/12wOxP/OmFYE41rp3QIzXa8kkhTp5pm31pg1sxrKnLTwecIgDTYepp3Uw+dFuEqqeKcsB4B6nXaiuL4nef1v4lUs+TeIOChNtoiWFfZ6yacAKyp2QgG0wVpSlgxcbTuLOJ/o4ieEeIWPu6477x+8Gj1ZBvyVWkrOQHPfnQPVW2WzGiNC9GLMCzvQQub6+2GTDXxD3Qpws0VFXREJ9/sikcNsAnnd/a3jTpnUc+XvnUWZ7P7FtvN8jDWQ2WaVhtVw9nA1mVnqijePc61eeLWcA295BvE6UARbfhuxc/UF07NWFdPqfpsoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPFD24E991EC.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::52) by DM4PR11MB5261.namprd11.prod.outlook.com
 (2603:10b6:5:388::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 03:40:17 +0000
Received: from DS4PPFD24E991EC.namprd11.prod.outlook.com
 ([fe80::4886:c670:27e3:b0]) by DS4PPFD24E991EC.namprd11.prod.outlook.com
 ([fe80::4886:c670:27e3:b0%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 03:40:16 +0000
Message-ID: <7eed74f1-3e2f-4581-81a2-9283a6b1af6b@intel.com>
Date: Thu, 10 Dec 2026 09:10:10 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/i915/perf: Remove sysfs group on OA config
 idr_alloc() failure
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <intel-gfx@lists.freedesktop.org>
References: <20261209222623.4080906-4-umesh.nerlige.ramappa@intel.com>
 <20261209222623.4080906-6-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: Shekhar Chauhan <shekhar.chauhan@intel.com>
In-Reply-To: <20261209222623.4080906-6-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0062.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ac::20) To DS4PPFD24E991EC.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::52)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPFD24E991EC:EE_|DM4PR11MB5261:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bd20d26-3546-4e8f-085e-08df566f4e5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|261022113327099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ozc7dkRKANE+S1K/GTlNmk4c+R3NbNlxE1TIvLAxpZeY+7yqCmWUFq+xax0eS8eTuclks6Wmna3lQ6RLg4dCig53jRJTm4j/TJy4DYcqdFQFvtQ6xjIhC/y1PZJv6Z+NaV99cGh4clVbM3hr3SdMj5MS2Z0WyPFFk6Zd9ReFlFvVFDWrm16dpRI1Wcaju7tpnfrbOffApihhe5kTrhBzSF2Qe+fNq3Kt3vIiOTCeixc2/P0a452ycebGNOR95QKG9alJw+YmIitrj9EKb34o9hkZ+wjh/mdzshZRAr30rNaowT5cG1sGBS8hSBc/crAllWLcIBW0CbQ2QuEZhvBOs4OXjJ6QX/Sk5QCl9iFc9P4YBgvt5im3rz0sfJoOoNp4K1UtZSgWNJ0n93xNlwB+/JZYbw1iwmSaRzSad4eXL6DVOVwV4jCKqnV0OHJEdrRWltou8cMlF6yXBWF9fnuxXCRpQ99s7bri7/rG7F7+XL6OWbkDpTbc4eqoO/MBv7VZVuhsOaSoURV26+/+gdjXzJox+3bVLR2ZNTtrQte5SqhUG2DoSQSiEYwyTFXBD8KwX1aZVZN0osYhNqHOkQDS+A5Uiy7TfF0AM1FEofcS0JE9nbqRwwrUFM4kXj6Q3osTUxdxA+a9KXXsmTjuvVl4ktgYdpDbY1ZZ62HGj1V7A34=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFD24E991EC.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261022113327099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c3M1Mk9yNG5JUkdoUlZiZHA4NlFDbUdYTm1yUTlxV0tLayt5REs1bHVIM1VL?=
 =?utf-8?B?cFNLS0hpMFljTXI4UDl2YjJVM2lyaE9VQytPYVRQRk1PS0RGdGtNU1BWZldl?=
 =?utf-8?B?RHZFRmM2c3FEVUdJeEpYdFR4QkpEYXNqTkZpekxqVUFaOS9paXU5bll0bVJP?=
 =?utf-8?B?UDBmVTgxWThTOUpCK2EvUmdOVE1aVHlsTDJYYkNodHZ2NEozaHg2aGVML3J5?=
 =?utf-8?B?UUlRaExzd2dPZ3VCRnlZMm9qdjV3c0FkOWl1OHh4RUNYVTlkRGp2V0dMMm9y?=
 =?utf-8?B?SlQrclBDT0pqeGtwNjZZOUthbjhIdjVrdVVwUkNTYjFOa0V3eE1SN3c2VnN2?=
 =?utf-8?B?cmRVbmt6U3ZGZUZLQVk2WFdNV1VrRWJHc21CREwveFlQTFQ2dnlJZEFjZ3Nn?=
 =?utf-8?B?cVVRMWk2ekpDcytyNnBZNnFzQVpZQmhuS1F6ZnBicFJRYlpTdi90ZEpVeG10?=
 =?utf-8?B?SG9mRU5qVXdTUGcvNi9BVGExZlNtQmNjYUVOQUlhVGZ2QjFNUndjM1RkalhY?=
 =?utf-8?B?Y2hsMk5aaVZGQmwwUGtlMUJNUkNPY2NYS3lwUkFQUEJkTjhINUtrUGhFWVlP?=
 =?utf-8?B?QVdlRjN1bnRWQkcvL0ZYUHg3ejdqcGZ4N0lRTmVMSk5UUXZab2ZLdHZ6SE1M?=
 =?utf-8?B?UkdGWlN1QzB3aVF5TTZGODFvZXVPSmRJSCtTUDlINGMxWnVwV3k3UlNIYmI3?=
 =?utf-8?B?SUVRMzFGNW5rQ1dxWUtCVWhZbWp2OTN0clRSU1pad3JRUUFwWWtUUkV5V0RI?=
 =?utf-8?B?bG15Mm9SN1RJeXpnVlRUYkg4Sll1K1RncnVVN2lxV09ib0VYNDlUbDUvMm5S?=
 =?utf-8?B?emgxODhQbElZbFAzeVhPeWs2MkQwQXVRODVTY3FRaHFNUHdKR0tWV0hndWs4?=
 =?utf-8?B?MlN6RGdSeXFhSHNtRk16alJNQUVCMWw5TVdJYjAwZU4zM1hPc3VxUm1uMUdo?=
 =?utf-8?B?a20well5ODJCYzdJdkQ2a2pBREJvTzloY0wyN2ZYNU5UZGt3VmpnTjZwSkxi?=
 =?utf-8?B?OGF1cjhlNExoRk9mbjJFRFlIQk16QXpqSTFDMjg3ekZiUkpOa0JrS09WUXdk?=
 =?utf-8?B?MWdpRXIrcWMvc01YZksyWUpIVnRkTDdQMU5QQVFFdWt3RFBraUhSUERacjla?=
 =?utf-8?B?SFRQRENNQ3dkMk9UeWZ2WDhBclV4LzRrTmdMNFpoNGtyUWJUd0tVVjFmYzQ1?=
 =?utf-8?B?YnBFZVpvSTVodXJBTGVxeWd1aFZFS2w0ZjM3NFlJM3U2TmgrZnB2UmJCYlFN?=
 =?utf-8?B?QnVBMDdTcnh6V2xxUTVKc0JpN2xhZVhVSHNkMldSWWdlc1RYWVc0Rm81UURm?=
 =?utf-8?B?SnNIWEo0RE9jSER6dThPYzYxNm1sNnhEQ1Yrdyt6bnZja2dyUFRtemxYRVg5?=
 =?utf-8?B?ZVVCMVNuL2JTbC9pOXhIMmFSUGo4WEIvdEV1aWNvM3JlbWg4N2xlYlN6NFls?=
 =?utf-8?B?VkJZTS9UVDc0L3NtY1hESHovUy9mZTI3cW0xaDRTVVluTWZGM0EzbnRNM1FP?=
 =?utf-8?B?Y1MwSnprcy9UbXZJMHZleThza0FEMGphaUx3UWZybjBBVXVabjJLZUpTOFBh?=
 =?utf-8?B?RTFvNFdiRXdxbnhIS1pTSG9lckkzelgwNTFacWhiaUd3K0kyZzBVQWxNNHpC?=
 =?utf-8?B?Rm5HMnhlQVNWTzlWWUN4WTBZTlFPMjZuN0dsekhKaU96dUt0dTljbytKbmJk?=
 =?utf-8?B?MDdCZlNvNGRreFdjYll3T3B6ZE5XaW5pUkcyY0E2UllEU3daNTBYaVRGaWZY?=
 =?utf-8?B?YVRsNVl5T2pjN1RVQjdJa1UweG1EOGNwRFVPbytTUVNTM05UZk5KaUtwMnBI?=
 =?utf-8?B?c08rZlQwdHIvbnVkZGRpdG5HeU1zQjErRVJlc1l0UWlJTGNRMmI5L29hWlF2?=
 =?utf-8?B?elhVSW1ON0tJYmtZUVJlVDZlZGJGc3pwZjMwSVFuMS9CNS9qTVVUWTBYcHdy?=
 =?utf-8?B?MmgrT1BMcnFIWXp0aDFVQ0RZRWExQ29VeTFYemMvZm4rbzR3UG5HcFBRTFRp?=
 =?utf-8?B?aTl4WUtPVkJaNUI3YS9iaGdXdXZ4Q0syaHBpWndRc1dIZWVVNEo0NnlTVGFa?=
 =?utf-8?B?MWRDU2t5czd2Si9MOXdXR1ZXZ1NnT0tRRFpqTHN2aVozaWk0L2VjK0NNRlpT?=
 =?utf-8?B?R25RTGtUUUNTdG5pRUJ0Wm9ZSFpHa1UzV3EzdVlEd1pWeitBemZMVEN5YytS?=
 =?utf-8?B?RWJ1S3VlTnBaNFF1dmpNOUNjVmZUL1VDSzF6a0JoTUVkM3dFamR4SDZmcTF2?=
 =?utf-8?B?M3hDOTZrL0VyaFJkbVdMR2RVUVN5VGFzK004Q0xtblQ3NUVKWUI3R2c5eXky?=
 =?utf-8?B?RHltZk1ZamhicGh6OWV2MzhMbnhZSTBPbjk5T1h3SUdEQkcwZEZiN1d4cDJw?=
 =?utf-8?Q?YOrFsIoOZBrs7edU=3D?=
X-Exchange-RoutingPolicyChecked: Y9QpJEHUKmKVYuVXvlQwSG1RAF9Hsam+ekX4JDKzHHhAjw/6mYHMidCQypvl+5eVZqaOc7GHYSN4whnIMxe5V1Kn6f38UnfXUAmFFJfdXyM6kdwjgwOiX2/q4JN67JbzJ8iRDSy0UYElfwCivVFbbR5JffmcUWqfzUKitfto8OnAoRLCexAnH474V4qjC2LxmeBYXCq0ddHUE4/p+RvwvJsdfJX5bRSeoMv9vjnaAF5RpRVWBmgnqaW7s97egSNBfBe5+L41JOEcrTVX2KTTjRZrE4o8akvJF7Y4TkpWJ14fi/gsfOECPcTXx614BEqou/xZnptc/xKbQuf0GfdMMw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bd20d26-3546-4e8f-085e-08df566f4e5e
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFD24E991EC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:40:16.9321 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WvjFdxdanhGe3WnE/Qc7/bUCMiu33qey2KW1HZTnVYHDyAfOaR/HO7FQfer1WO9//0ExuQlWSdjoQLBtjCDdhXB/Y1ax3a5LT7hhiz4MJdg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5261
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
> If idr_alloc() fails, the error path jumps to sysfs_err, which only drops
> metrics_lock and falls through to reg_err, where i915_oa_config_put()
> releases the last reference and frees the config. The sysfs group is
> never removed. Fix the error path so that sysfs group is also cleaned up.
>
> Fixes: f89823c21224 ("drm/i915/perf: Implement I915_PERF_ADD/REMOVE_CONFIG interface")
> Reported-by: Martin Hodo <martin.hodo@intel.com>
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
> Assisted-by: Claude:claude-opus-5
> ---
>   drivers/gpu/drm/i915/i915_perf.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/i915_perf.c b/drivers/gpu/drm/i915/i915_perf.c
> index 96823dcd3fae..abda7b1c4956 100644
> --- a/drivers/gpu/drm/i915/i915_perf.c
> +++ b/drivers/gpu/drm/i915/i915_perf.c
> @@ -4728,7 +4728,7 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
>   		drm_dbg(&perf->i915->drm,
>   			"Failed to create sysfs entry for OA config\n");

If the idr_alloc() has failed, is it still valid to have the drm_dbg 
print "failed to create sysfs entry..."?  Other than that, the patch 
itself looks fine, so,

Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>

>   		err = oa_config->id;
> -		goto sysfs_err;
> +		goto remove_sysfs;
>   	}
>   	id = oa_config->id;
>   
> @@ -4738,6 +4738,8 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
>   
>   	return id;
>   
> +remove_sysfs:
> +	sysfs_remove_group(perf->metrics_kobj, &oa_config->sysfs_metric);
>   sysfs_err:
>   	mutex_unlock(&perf->metrics_lock);
>   reg_err:

-- 
Shekhar Chauhan
Linux Graphics Software Engineer
Linux Platform Enabling
Intel Corporation

