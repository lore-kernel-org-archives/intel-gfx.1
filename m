Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14108606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cmbt83N9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7B1B112315;
	Wed,  2 Dec 2026 15:42:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C861112315
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226129; x=1827762129;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=a3e0GSx1+yUf3uqqzBWdCAVjEnWKLplhrdOKKvyW3Qo=;
 b=cmbt83N9+76NtpF434RslQMop1NLoORoV352amyMkzqbVQGrzKXbIUjn
 KL0iMZWK3K82IJzfRw4/5+XzDoF5/XWbuW6BRK4iE0iYU3uHRE2tT0AoR
 MQNYxsmF7iJlcCpmxWL4+DTP1UlLreNUOrR+W140FHMSh2FNscGQy7cHR
 NXQBVVWW1Sb5ium50nruRgpkLTtsQUgse+iUZSTeA13UFWAgNhdCT43bh
 IRK7KTV0iZOQ/b2lkmW528IhGH/BRB+mQKv0mTgv0GxIPPFOJv6+IxQxP
 zEo6dvlJ5U3NFxB1djX2K/LQNwiNvEzeAK4tPNVTU7Lb0LanIIBKVlTju Q==;
X-CSE-ConnectionGUID: +ULpFMaBRieLvg6Cojixxw==
X-CSE-MsgGUID: V2znZ7PeQWCD+szLkqOSGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198759"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5198759"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:09 -0800
X-CSE-ConnectionGUID: p7eQMyM7QOSRy89mgJoCwg==
X-CSE-MsgGUID: 9IKK2t0EQCOyONdhPtnwPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15308267"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:09 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:08 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.58) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkkDR46reLyI5B7gIyPfNYutErwJauPEzMBDf/WUbp3Z4S0b58zpciVuLP/eE/xToi7zru5Iia5H9RhV8U8Xwc2qTkkyhVqL8/GyiKNmDOGqRTBlvAbB8MAqNSjJHOizTVMqDkQch9Jn3Tb6xBixcAfwUW3QMuAwjzYqKkxZqiRGQuehoNjxoc3QekMcymniRn5w05x8FpuZsBlzdEl1YC4EUD1YWfA7RY+XRs22ytUJT7xMOyjAsrYPj3yoTHlGMkc8OmS8cUC4QcfTFr0KvXPgQNUkE3ZVQfIx1H/2balqiwgSNZ1gMcSawdE5lEN3dEbu3+E6noNDiEHpV+zu0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a3e0GSx1+yUf3uqqzBWdCAVjEnWKLplhrdOKKvyW3Qo=;
 b=f2rXGiCgX6cwEGk6mVGD4+Qow+oTEpMHqN5y8RDIAbE0hsNklGgmqWwcudSd6/cJTOae5FFhP6+HTDsHmPCJQlIS2Kqwp1gnB69IUMEOy3j5jh5LylwXwgoWD5Zel11YXgyvG6aY+y7kpiAyuVhdp+V1U1MZu/P2pP1Y1oNMIUP7WUBJsez7MSeUMJE2KzVASI4/C40xbgr0deYj+o2LfMwldf4UwmjlWYEeKWyoXpHSRewLFTJt8qlkcDORIrG1gE82q3ughbGfLIRqELLnGctNqFVZLKlPykvH8pEgph73TmQBfxUxUXx1dEeL8WRpvIlHwptb/PHyAGhN6ofAjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH0PR11MB7711.namprd11.prod.outlook.com (2603:10b6:510:291::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:42:06 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:06 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 08/25] drm/i915/guc: Convert slpc_reset() to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:50 +0100
Message-ID: <721d0b2252296d85f5c3373e97468d422809665b.1796225423.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796225423.git.sebastian.brzezinka@intel.com>
References: <cover.1796225423.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1P195CA0038.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:802:5a::27) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH0PR11MB7711:EE_
X-MS-Office365-Filtering-Correlation-Id: ee0e648e-7718-4a6e-f3c8-08df508ad183
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: mTEB5Oh3IV/KRcmbsH3WhvGUCVY9u+6BgUSUQOUb62IEMKwNCvloa3u4Pl83q8RJb19/U2hvGjIo/RdqdLpW80SuBa5AZAWh8iN4U0dgD2khhF7FM+xMpNTGdTfEZ0V1scuhQDH2CfxZVqKA/qRX2gkW/UTZwztudR51w4ShYBT7awBF0F8GiZaMB6+iTEUXAs2Y3tMUaYzMLUxVI7xaG6PKSpYmPUIQWDm10+1mjv0uQcsaqEyxErAdOSNxkQUxRlPXp9GiDsMOgumkjje4gyaZyXLlphGrnA/eWSitLMH58ar/RUBjZjGSR+gNGux64W0vHV2RbjPTBOsThWXBLuWJM4ru2CvJBSbbV11xrLNJOTMJIjYt6awW6njMfeAhoIMPmJNmUVxEU8PVbYkjdwHsaWTmZfjoRquNyE3uLtNXzawblg3ZCLQI9NU1nsgjdUKptrNfFytu3Csfc/7hlYYZubAGyQtbA7CZ4p+eFigYmDeJG+/4G9xE2e8VKN0Lg++xzZmtuoxut1f1bqZiAhvmNsPB5GPsPWvsoF9eEed2EBmMgUuUGbs78UGFmjwlv2LBEstCztXXtTRSSQd0XUXiAM+LvaeFRRh1BMTo4DtfqEWin8w3Sc0rNcgNBQ9DGNj8q37p0VjItQkSuL+l7WRhb0neOq54lTk8YY8zTYI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wkp3QXJ5YTM4NS9LQk5RTFpsb0JXYXAzQjM5aEduMkRPa1BrMEpTNjNYQ1Vo?=
 =?utf-8?B?U01VR2VtK2JxRjExYkdBTytDVjRDWjBlS0tJem1zZkhmQTRvNktxTVF0Q24y?=
 =?utf-8?B?TU1VUzZweDhRWit0U1dJQ1I2bzY3aHViWVpqUkNNODRwR0tSZSt2ajBDdUt0?=
 =?utf-8?B?RS9aZzJMcHpweER0eldUUVRTYkFRWkY5MytMOVA5VmN2MnpWaFlkb1BhNllS?=
 =?utf-8?B?WGRuSlhzZzNhT2tzb2x0OVpJNmloREVJOG1xdVdodFgxTzg4RGhBWmo1RWgr?=
 =?utf-8?B?RE9yaWNjZWZqVFhqaW82SFNjTEZSano5M0QzYkRhcGNVRFdpSnNkNDM2Zkt4?=
 =?utf-8?B?dnFGK1V4eXNha2FLR1phYkJjVWZaMmdxQVZ1VDZpUEk5WVdJc2d0YU5KYVg3?=
 =?utf-8?B?STlHS0tTNFYxWnJrQTg5TkZCQ2crUWxNSUQzc2hNelJqZ0Y1VjBQTllvazh5?=
 =?utf-8?B?VU5FTVMyNU5rQlVPQUYzU3NDMnJzMi8zOGU0a1ArLzJoLzhiWTJDK0xnejVq?=
 =?utf-8?B?dVRXZjNNbHBNUEFHZlFvMUtIMi9jUXNpY0tBYWxwOEZHOStZSU5abkZ4cTJI?=
 =?utf-8?B?RWxrc2JvZGJySnArZjNEMTc1d3JmbzdtVk0yTkNpdVBBQVJKNWdZU2VxMllE?=
 =?utf-8?B?U3JDWlI2MlRSS1J3TnFsVmttOStvcHh1ZGt0ejBQR015YjFpcS9GaVE2VmhQ?=
 =?utf-8?B?WTFDbXRtMllPcUNQcFpPRFp2Q0Y4NU9OY2wwMWlrOWNvM1JDYlpDeDQ0TFdj?=
 =?utf-8?B?em91T3RDRFFuQU5SSUF1QSttZVdIT2V4aVE3ckdJaDg0bENoNEo2TEZXb0do?=
 =?utf-8?B?STRwYVJZL2k4VmlhQWVCQVFxQlNDYVlnV29wS3NNenlLK1RkTTFrQ09WbURD?=
 =?utf-8?B?Wkg0ZDFtSnVFeDZwTERXbTlhMis5Qzl2UkJRSTVWcTVyQmJwUnlBU3N1Mngz?=
 =?utf-8?B?Mnl2aGEvRnRMajdoR3dMQlRldU9CNFFPVWUwdlFXOXNEL1IwU0F1enp3c1Z2?=
 =?utf-8?B?SGdnaGRLSGVaL1lEbFFFVnpDZ25rWktnZk51K1R3Tm1DTFRCb2o1ZjY5NXN6?=
 =?utf-8?B?bHcwS29ubVhCQUFsVGZqb3E0WjcxdG1HRDlPSzhtM3BHS1VsMGlMOFJhVDhw?=
 =?utf-8?B?RWdGZHNRZ01TeGxUUEI2a2JlRmk1bEkzQU5WOEtYVytPaXdvSGJoSFM4dW13?=
 =?utf-8?B?RldyOVkyYXhFajVoTHdJckdnN1RkVGYwaWFqWUNJQmpwTEw4SUFOZWZ3M1dy?=
 =?utf-8?B?dnBuMXQwY09DcXp0aEZmM3EwSDJuNkRndWRpa0xGanJYYkdCSCs3V1Zzcy83?=
 =?utf-8?B?djJ0Y1YxaHlGRU83UFRXbVJsTVZrZy9Udkc4OW9EU0tCNVFaUy9JckN0Ujkw?=
 =?utf-8?B?cU1RNGJpSDZueUI4VWJDcXZhZlQ5RHJvYVVuTDBoY2s3TXdIckNYS2lOOXhp?=
 =?utf-8?B?TktuTXhjaWo3bnVKbmw0ZmFYdlR3R2xvZms4U3kvUkdPZjRHOTVwTGg4WnVq?=
 =?utf-8?B?ektRRVdmNUVvb203MEF5aW56Z0lWSS9WWU1zWHpRREEyTW13Wk5LKzBGUGcr?=
 =?utf-8?B?NVFwRmxyNnZHVjRqeWNvSjRwaEFsUjFhQlJhR2Q1SS9WVURoT2s2YXc3clpr?=
 =?utf-8?B?NUxxL2JRZ0ExbmtSaDZZTEVWZ3EzQW5YUGlseFMzK3lMWmI2RWI5YjExQ0pn?=
 =?utf-8?B?Rk9TVGg2RzVOdlZMMHpIaWN5WjBxREJpcWI1MlpGYWI2Q25OcUZLY0hyb2J0?=
 =?utf-8?B?eHBLaFBCRXAweGZxNEN4c1lidk5vMjdJcUYzdUlxNlc2anNwWjVjZk81RG0z?=
 =?utf-8?B?SERnVWtWZmJpbzNvcElkRmJkOUFwcWtHbTBEWTBUOFhseldNU1BnWXlnK0ZG?=
 =?utf-8?B?aVJZZGxXQ0N1N3JkeXpTSEUydnVvaWQwenJjMTNrRk1rUElaR2RzeDk2ZWVF?=
 =?utf-8?B?RXVuTXEvY2EwbHlCUnR0MGt6dy83b2tiV0lrOUk0MXJDVisrVmFOSWUvdHI1?=
 =?utf-8?B?WFU5S1NucS94VTd3QTcvQ00zNSs5aGtxQ2lNbDVoYzY5b3U0NnZOaURlY1pq?=
 =?utf-8?B?bnI1d1VYQVRiNkZxcHJlcmJJOU1vWk9SMjR0aUtIb1BJZnJYMndoalU4cTlG?=
 =?utf-8?B?b29SS0MxY2FibE01LzhYVzd5NHRid2Rtbyt5TGFjb0NTQXBCRkk4dGxxOHE4?=
 =?utf-8?B?WlF2aXlycXRVZG5mUlBGaHQ3SVhEUlBPc1pkZE5UcFhsNE4xNUdUWFdheFNP?=
 =?utf-8?B?MFBjekFvejF6UHY4eTF4YkdPMWFaT0hPdU54YTBCcWRRWThBUkU4MGFNbUpq?=
 =?utf-8?B?V1pZNGFSQ1IzVDhxL2FlRWw4L29DOStoQmRYM1A5UXhFM2xMVzYvMXkxb1BF?=
 =?utf-8?Q?RKWPlrsUZh33W3ho=3D?=
X-Exchange-RoutingPolicyChecked: SBndPFcv0AOyimLlMWE7/izeg9w4/ddu5Xosa2VofEhiCo6EjaxzAfM32+W1CPhQHkz/Lx9u/Xvaaa81ZxUbvo3o4gukdgdnoNkdKl2/+vH8Usc40p3Pmtz4QZZh8xkphrYs0uRyOmUFtRLim7RNzjn5Fp8e8G+5Mu3FQP66TXzOtvggqdH5yK/3UH6hZp/RHrPMZpWIAH2AKB6Rr2bVZLp33bdPtcBFoGgM4iYDTZ2WEYb/Hj9OZ2PR2DGR0d62rh8ZkpOGLMFKVQLHC9VolP4mrjD2lLnckXGwMeHAf46HE//8M/d7Okn8duy+3I4GbiDLw4xMS4ElBSJeJT0JeA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ee0e648e-7718-4a6e-f3c8-08df508ad183
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:06.3144 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bjslz83z7psQOokGQH+cIVWf4cCM5gLS4xh9hxmMtNj8WuUy1+n7Tpg14IZmRKFA5mTa5ZYJYAQI1gJ4KqVOlEi/2LG/KFkWoSLRacwhcBs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7711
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the wait_for() in slpc_reset() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 50us
(1% of the 5 ms timeout) instead of backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c
index a75f05ff1110..91189a6a2229 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c
@@ -3,6 +3,7 @@
  * Copyright © 2021 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/string_helpers.h>
 
 #include <drm/drm_cache.h>
@@ -13,7 +14,6 @@
 
 #include "i915_drv.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_guc_print.h"
 #include "intel_guc_slpc.h"
 
@@ -357,7 +357,8 @@ static int slpc_reset(struct intel_guc_slpc *slpc)
 	}
 
 	if (!ret) {
-		if (wait_for(slpc_is_running(slpc), SLPC_RESET_TIMEOUT_MS)) {
+		if (poll_timeout_us(, slpc_is_running(slpc), 50,
+				    SLPC_RESET_TIMEOUT_MS * 1000, false)) {
 			guc_probe_error(guc, "SLPC not enabled! State = %s\n",
 					slpc_get_state_string(slpc));
 			return -EIO;
-- 
2.56.1

