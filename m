Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24534606A334
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jyVjDMmE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC6E810F2F9;
	Mon,  7 Dec 2026 12:33:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB98010F303
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646805; x=1828182805;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Zf3Ar7Ohl0dUqNoNwbE8BKvQn6gBowZyY6bWoLPUp2Q=;
 b=jyVjDMmEB8IVg7WgRCEdSBBWL0wXHO8VembQAbHTheoOnyBJqAYZdSg0
 rlnhBar+e3pt6GAX1G8r0vB+nSATXZNXflRwSuDow7B1xlhQLR5XE8W+5
 CxS9k975YjcK/TaBJqqHok+Ge8V2/REzleqsiUwuE/J2MlF9mV+C8nFS4
 kV18RUlY/FoYBEVQ1EqBzYSjgVe5nAz1hIUMU1Gcvnep//zcQaTR6reUY
 wxltg+ma/5UMj2kVp3GCn8VErVjDP+Dls7j12YGjBZz8Gz862NSFBnZmM
 /IQmVcEWtdrpnem0tvcAspPWQs0cmVA5IRcxHes5vGGqsp76uLJghn4hx A==;
X-CSE-ConnectionGUID: jHSSPBPBR+6mPPvVuTaoIw==
X-CSE-MsgGUID: UWMc39vhTrumZWVFP6w/vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5657439"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5657439"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:24 -0800
X-CSE-ConnectionGUID: z6T5qxqsSmG9A4hhxcOUwA==
X-CSE-MsgGUID: mkdrqxXiSJuIhtkoWCtoBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14493456"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:25 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:24 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:24 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.12) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gH6wwNuXl1wTAo+faDIdaj21Dicpn4+WsjQkUWmmGN5xbo5V0MR/IG+ipZ00Ba3QjTjL//p8SxR83XA9Si5ROfdLmIK7kK4o2uqIDyLj+65kAjs5ojZNnLPc5+m8D+k9Knc4PPs7nhz4r/dQzm19bHdnBX1sWVbG8ckD8unCeXhcaIemlW0UBKk6iJciu/Y4lO7QiiLAceox4a1QEF3tF3BDwX6eqirVq3Eug5aYR1fW4qMGp3oQAJ+40c9k5F7pmJNTVyXZPoeeuj012QHQL+WocQZuP3O0l6iK1gRP2TGXAKcVD+AijHncW8100vJkwzlBTEse5E88Gc832lHG6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zf3Ar7Ohl0dUqNoNwbE8BKvQn6gBowZyY6bWoLPUp2Q=;
 b=BXnt3dfLsZqa5ifQUMQqKzek/igj0sdlj8QunuEMvQ3cF+PAqKNbQsbq8ZiRiFiY904GOzm9pCR/zbjAUdQUEk8Jd8E4fPntHOdg60gTv4ncGlWdzInGZRO7vu8KVrACwFC+pNmu0F1LFJSGujDY+rXW3qqZGCOm00vSB0IM8JZnnVZeeC8cQLUobA2UpnpkVpztZ2hn9i6nZLuBQ9K6u1WR5vf48OgHQHfMb18tcsm21XjrtTQOP/3CU1nNX2PHQYe0ASzTcQGyzjKsejxOHtWfqAM6xi/xM3bU1ERgcmKNzMFs0E6F3g13YUQAObrVfoWUhKQbiIVHZ8fx5FhebQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:14 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:14 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 08/25] drm/i915/guc: Convert slpc_reset() to
 poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:36 +0100
Message-ID: <ec5b1cb9f9d0f09c0121078f5c98927dc6870b47.1796632862.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796632862.git.sebastian.brzezinka@intel.com>
References: <cover.1796632862.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1P189CA0002.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:802:2a::15) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|LV8PR11MB8608:EE_
X-MS-Office365-Filtering-Correlation-Id: bd5daf9a-5d50-4b2c-32e3-08df545e434e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022113327099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: sXHPhBNAQhamH+VkVwNeDQIEdTTi3A1kiNDQkqIQzakSZdwWYDQ4i2y1JcokKgcIvkZAszIIXwqANPU/Ioy7zddN4k4GxsSLBNzHzvCXDs09kq1yurMwz/L7yCb3iplIScESjGC8hfUO/l22nKUhBgZ9+10XWXXcZWoUCXBDFJ37x0F6YqXDiJnfVoBoi/6dQ1fZ6HlQN6Kw5ptEeRZkZtH9hRwUqmqD92DR7eDzmd8kLqdTNnpVE2zXKOHDD+BEGrorqfQ8KLnq2DSyc0GIayVanQk/mnvII4HY12sgNAyQBnV4eelA8KwBMplWjJFwcXbSrW2XgWLNVbcYNaTogSPHigO7y/+jz4ep482GApQxCN+x17xf4oTjN4eFKzObWKZngSgofipyoSj7Bp9ZYavY8uvQWfHibjZaVQTknalwrQAWTizCRxeeopQubYoS1U9h9EvdNQ8D9UwdPzWZzlrDi/ywi8vubnZDWCQOPcMQ5Ec7krkx517IA72o5Q2GS/7DgKIkw33jTH34xaFhoLrB3hNmwC+tAGFcV0HzKxPV7TAdBTpjUG47JFWDzCk9OvEszWjzcO+C+q4fkXj3feUh23NOhiku3aL7KGB0cq66vxGakVvzkPMlhFH9TwrxArbjU0ZKCDDnWJ3LjJBUqlw/ZtI8V3gxTJkCcgMAwd8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGF2dW1YR1pwb1BHTE0yYnNsYWhkcDZwVm1MMzc2d3lQRDdaNDhlWGFxOHBO?=
 =?utf-8?B?UndXaVVKaVBLZUlHakFxaFhxNjV2YmlSS1F4Zjl1alJhTjVVMGFoc2Nndzl6?=
 =?utf-8?B?UVN5UmNoTmpXQkxld1J2R1RSM2V4OUtVVmV0SXZTMU9WREF6K2RQZ1hGaFVm?=
 =?utf-8?B?SWlBT0RwL29nckMwaXNScTVrN3lLZ1J4QnhvdE5PMzZVNG5RNlRjd1lvQWw5?=
 =?utf-8?B?Qjlwbi9DMUpoSHVFODJJWDlLREo3NFdmWU1hRURLRklKekRLdHZiTmUxZXZk?=
 =?utf-8?B?L3NyV1NDY1kxR0JoSUxlU283R1BiVzBJWFgrL1ZYYmk0RDVvc1FXQ21aTnVz?=
 =?utf-8?B?alR0V04yMEZCSFFHalViL1BPYytOeHBIVE9ZY0JaalZnUlRPa2U3azZQVjJF?=
 =?utf-8?B?dTZFY1JQQkVmRGpWZlhBVG5hOVVIY0IwVkRkUDZuWmRuQWMyc1k3REZXaGxK?=
 =?utf-8?B?L1ByS21KUkdoaFIzSDBNOXhsSFQ0bzBlaEQ2NXBlbisrU3N5eWpDY1o0STZp?=
 =?utf-8?B?NzBjVmEzdjVLVWZmci9CWTRHeGpCRXUwekdrS1grNGw5YlpJMTNCZ2l6a1NB?=
 =?utf-8?B?V2k4WWR0eEtJaENBRElISEVJUEU2dzI1RDhFTDZON2MyRGxDdUNVc2pBSXFw?=
 =?utf-8?B?NS9LZDNEeEtCZHUvMWl5MzNNYUxhWFJLVGdMTHdPY2ZTQXhCVlRZNUFySEkv?=
 =?utf-8?B?dWwzcFdEZjB5QW1MRlVzZ3VTYWdBSCt1ZDA5enlsR1gvNXpLRE51MGsrZGov?=
 =?utf-8?B?a0lRcjFrSHg2dldRR3BrSEdSY2pMZ0c1cGpmQTdPb2lOTXVhSU84MXZYUjEr?=
 =?utf-8?B?SHlBUlpJclhvY3llVzYxMUk4WTl5bEVLVWhjSEFlUlpDektveDFRR3pPSkN0?=
 =?utf-8?B?eVN0OHlHazlmRkZRakxsTWQ3cEF4UVlkSjk3M3RYc2ZlQUh4anNpRkJqNWo2?=
 =?utf-8?B?KyszY3QySmUydGh6MUcwdWc5L2xBNWdDZ2ZsVnk2ZlhndW84eUpQQ0RDZFFm?=
 =?utf-8?B?ZjNLc3JlL09QTEhtTnBVY3ZNQndEc1lCWnhvbjJMenBPN0p1TDA3bTRLekJk?=
 =?utf-8?B?NWNqSndxVFQwZWw5ZUF0RGQ0Y3ppTWZMV1d2dC9XNUhUTTRTeEcwcnh6WDkw?=
 =?utf-8?B?REdrVHByb3dYV1hPdGlSOURoRVovbVUybmpRMGN1YnpybzAwbHRZc0x5dFNx?=
 =?utf-8?B?UWxRZ0htUXhYUkEra1ZvamFBbzNpNmVuMjFMMFlvS1B2YURaUnQyWXBJT3Ux?=
 =?utf-8?B?UnVza2lmMXhUZ3VES2lpaFB3YnBFWitDU2VzbnFNUzA0KzdIbU1jdnpoejlE?=
 =?utf-8?B?OEJYVWV6ZVJRUmNlSFRTYnR0ai83YU5qOUM5bTE4emR2S2x4SGxNcTFFU0tI?=
 =?utf-8?B?d3lWa1dWMDJWb2Q4OHN4ajlEODhzbXRGNEp3NFNhSFF5djQxcHpCcGNRNk9O?=
 =?utf-8?B?MVZPNXZmWm82Vkp4SEhqKy9qNU1XUXdLNjdZRnU0Q3V5RnFmN2ZHSGVIeHpI?=
 =?utf-8?B?WDhPTVg1ZVlkTEExWVVIcFg5ZGN5OFR6MEtnRzR1Slh5eUJtbTJXbWw1VzdY?=
 =?utf-8?B?NXhoejhMT3R5OXNYYVhMUHVlZ2w0SFBPZDJFb0R3aDArQ3ErdVlNcnk0Z1hm?=
 =?utf-8?B?WGo3aTVqQk0xbHBseHNvTWlvT2FMazJSemp1RnI5dXkySzIyK042Y1RnZWEx?=
 =?utf-8?B?dThoc2ZUV0hMVEFBZnE3NUhyRmE1S1p3THNXTkNxUDIzQm1IWDRUZXZuZ0d3?=
 =?utf-8?B?L3VqcitDVmhXZGxodFYrbUZVcHJaaUdrL0pRTjFPSVlSOGVHNFZFa3FqWFhu?=
 =?utf-8?B?M2Zod2xUV3lHc1IrT0lKdkE4MCtwalp0UDB6QkZ6eTg4YmYxY3I3Rnk4YWFJ?=
 =?utf-8?B?Wm9nYUNpTUtKUytTbXB1Z0tKZ1NQdlc0cWxxNVl4ZEIrMnNGLzNGNEVkS1R4?=
 =?utf-8?B?c0tPTkhDTlUwNlJldDBqSTJKd0ZQWlJqTWNlMVppQTdva1dFTTZ4a2M4U1ZR?=
 =?utf-8?B?NHlXN2h6cGR2TlRSb2RzU3pSb1A3TUdhYXhBVjdiT21Cd25rMzJmbDduVjZw?=
 =?utf-8?B?bzJKR0NYZ0thNmxpR2VQbmVQMVluYzRQY2hpMHkwTlZCampablZmdFphWjhs?=
 =?utf-8?B?VHllNU51VUhTRndXNXZLOUtHZ2lyUVJRZjJaUDBFeE92dEM3Q2FwWDlNdFZB?=
 =?utf-8?B?K2I2L0QyRi8yMjBpNHBWZjJtbkw3WXRYWFFpWDlwZ3NpTVVHMzM3eG5DdGlw?=
 =?utf-8?B?MG9JcjJ0ZFhEUXFYd0FYL25wcExqQlZITnlyMEt2YmlSSm9uNVJYRlJqZUZy?=
 =?utf-8?B?UGd3QkRwU1krOUNhWXlQekIrOUtFalNtbXRZSFUveSt1UXVwSnMyMWdUa0wx?=
 =?utf-8?Q?vKH86q+jxkxmtdpg=3D?=
X-Exchange-RoutingPolicyChecked: DQmeoGHKn4UZq4t1fttcCZyMQbQYgPrGQ+kEHVn1UCo4cAe2ePYskTx248oMNFhz/6DaH+brC8gtfUDD8Mwn1Kim6C8hMdGryMHltxh+MRiLgD7IsbzPi7tvcunCDbEmnQ22jELX0jjkQAS9/G72aF00JcLOmDiPk2eCBSQRa6165tN+pIqy9rb22LEn0lJvE1Dm0vvmOoLGMjE5pHOAugwSehGDcY+LaXSN3dtPZnmmXPCjYKhqUbUU8p6tr3eHcAEBFtZJpG1kCyGezBSkbhF0+ODiKTgzg53FYXMnmI2BzhHzqezWEy1s1YvSZXNNQGYnqzHyltp0zdV+30PI5Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: bd5daf9a-5d50-4b2c-32e3-08df545e434e
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:14.4003 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D/uVEGF2bZzWCRtbe7EXr2GAbKm++MIvBZj63lt2FGGvDO/mhhIMEt8zJCP6bkGG/TbH5SLb56PjYJ7/Eys/t1aVLsnhFYCdJlXKpL1bGaQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8608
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c
index a75f05ff1110..f94b16446c02 100644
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
 
@@ -347,6 +347,7 @@ static int slpc_reset(struct intel_guc_slpc *slpc)
 {
 	struct intel_guc *guc = slpc_to_guc(slpc);
 	u32 offset = intel_guc_ggtt_offset(guc, slpc->vma);
+	bool running;
 	int ret;
 
 	ret = guc_action_slpc_reset(guc, offset);
@@ -357,7 +358,8 @@ static int slpc_reset(struct intel_guc_slpc *slpc)
 	}
 
 	if (!ret) {
-		if (wait_for(slpc_is_running(slpc), SLPC_RESET_TIMEOUT_MS)) {
+		if (poll_timeout_us(running = slpc_is_running(slpc), running, 50,
+				    SLPC_RESET_TIMEOUT_MS * 1000, false)) {
 			guc_probe_error(guc, "SLPC not enabled! State = %s\n",
 					slpc_get_state_string(slpc));
 			return -EIO;
-- 
2.56.1

