Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCC1606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NS/8PA6v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CFD010FA12;
	Tue,  8 Dec 2026 11:59:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4078710F9FE
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731143; x=1828267143;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=emeE1v9VXB2MSFh5kWho9eUMspXEqZoRdt9jb0w+xME=;
 b=NS/8PA6vLNMc1tB9yOB1ruleiLyKHMjIBjvBPNrlKx5q+LJYIsFX6UP1
 yP8o+qE5JQL8/1HjwbVKrkFIb+Z+3k5Z35AyvjuqbyiNT10DO9xM1fh9W
 m2Dha5muy/Rx2rm7IY5rd+3mI1a+1+zVFV79U8vugUC9om8fdJQYNeY5c
 +isInxkr+Q173PyXrFEH3ZF7o/iglfgJiUa8XEP+ehxZT5XT5YcY1GCgD
 6uINZ6NOerFZ1JZ3X1W6y3pY9AwVy0Bub1yPJTlm109DWDsZJKJ6QFJpD
 sGI2Kno6Wdqq17/mRDtfeDR2NLmAwjZWnjizGXDiAyLEofhtPcjfG/iIF A==;
X-CSE-ConnectionGUID: cPJCzIshSsCihoLwNGGvxA==
X-CSE-MsgGUID: xociQw5TSgCS18SfufvkFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582213"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582213"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:02 -0800
X-CSE-ConnectionGUID: UevqdmTiSyqvYLnl9y8zTQ==
X-CSE-MsgGUID: 83IGBoElQeWJn0z/dG8ezw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557447"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:01 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:01 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.0) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zJkMRoKanMRxXmRxm85m5b1fHYc3FFnUMxlxKe7LuSeG5tlKY1/mapHUhyQNv5JLsZ85w1S6UIJVLgb9Ba9hFONYIVdZVGz6wEHBkHL7SCbP4ONKCgpw7S/WsCO82DQtaytv4IXKilNEYUJJMwBSbJU4qGdhJjy59Ao1D2mu3oIimGKiCMHiybU25z61pV8TuQfNSrRhtTp3kb59uTYmfMVuSRhG1OgUkkqRepiczcavjwAp3s0a2BqFn2/ea9m/y0jIegQm8IR4derToF9fNvvgTmksBNMmmfb/8mHnDHb22wMF5fLA8PQJbZ0KmZbopXz57rYuQo9fJgZhQddGUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=emeE1v9VXB2MSFh5kWho9eUMspXEqZoRdt9jb0w+xME=;
 b=YX/FMsTzM9xtsgcWaPu9i5LSucI7J8+D6FGjtxT9N9T2oe2mAUBx1e7kUI7ze50by5B6RhwhlrQz3MscwrW7ciq1313o8PbN60sjlI3c0O9O9g+Z67ZNv3OD+T5HAbD1qJn3KeqgfNzpNBSyHjI+IjrCJwYMc4wnG2wn8FeKUwr5P7E9Cgd+Usz3MbreLj8PjSjGkHeH8bBeWR/OYu8V/VkNCdt7LBk4aCNvphubs4Hss03ZHlk/4uUr256kGnzM3yOTSECcGpnWm0vFkwMC89pbcsGCtXQjnZo2L2L3ZoqdTUAXeuRJdNr46iPBfMd8N/T7z7TMtDVPMkPxHYKA2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:58 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:58 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 11/25] drm/i915/rps: Convert
 wait_for()/wait_for_atomic() to poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:27 +0100
Message-ID: <d7a2eec27dabfc793ab7cdda56733b66fe477d21.1796722009.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796722009.git.sebastian.brzezinka@intel.com>
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2P291CA0035.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::11) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|MW5PR11MB5812:EE_
X-MS-Office365-Filtering-Correlation-Id: 58d995ba-c16c-44a9-2021-08df5522a48a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: adhXSUxifIRERGwFHnuyTJ2ih0q1eDP+Nx5DOGI6ObwjrZE/EJOA3tmIb63hm3uFZRpsAq3bnznVzjytknxNja1nJqZ83OlvJBgTZwK6xo/BFMdlhcpggNoPNAN5aST6y22Axv+iwXtnnaFJfBNJf2Zw0SrXuswRLkuwugdU2yQLQIawbczXw7X3bwJknyi/XfOzTRotEPZ/k/eiX4EPBpY+Mtwxex/GeQHcAPIe7vxWUl8z+Sjkkc4rcQnn719zxOo1/2uU6T+H7jASFTsFg7M0DEf20O4FDEImkxrI11IKwTDG96JLhdyFgp7LhiTtmxUG0bP74+SlmrjP08aJgASF8L7LugJyh3U8NqEXV6ri+X0Lm5Zzv/p+WZG9cUjNDz35XVmUD2WtyErZuyVXGp3vUFQIuAU4yOJmqiQKTP0hd44aFnpf33O/hWf9QIO/iNR7d4gKM5eNjXma/p2MFshLTJlYA15uNycyoccZDjX99OmeQyD2JYK1iv4I5ml0U1FprMfpREIHM8rGGjbsEUp4Br9bbuTQ9Pqfq3739OnmU+mVKyoGT+z3U3zqw3Ka0OiscmXoi2qItkAvF8Z0ZVdZoFDGS5Srwx1HLr3DgHJmtpGtjyIsr3IH5CWOTkT0W/7sQNstc3dCA1qQAeDXaODx7cdpHl7+ZDTzQEaeKks=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U21adEhybnJ1UjBUVVJtZDQ5NFdkaVF3QjhEWURFaG9LQzNHMHYvUlBLOGdV?=
 =?utf-8?B?VDFSMzdDWi9YUDMyYkNzWFo0dnpSZWczb0hwaFYzaGlwK2lOc1czM0hKY3Ra?=
 =?utf-8?B?SUVYenMzWlh5a0o2SHA5L1c0bzUwN0duMStHdnErUmg1RlJXeFptd1grVjU5?=
 =?utf-8?B?NHFvVTVBYjA2alRBV0pTQisvb2h4NDBQbElaYnpSVDh0Mzc3Z2taVzVaQklF?=
 =?utf-8?B?cFZHNGhVVTJVbkxUR3BoTEtEZXJlWDRvR2VuSWVGN1lVdndiSE0wWXUrekkr?=
 =?utf-8?B?K2Y5UUJ2OWE0MldJN2FvZnVXb2s1S2hRaE4weW9DOEdJdS9iWlJjZHVmeVNC?=
 =?utf-8?B?ZDQ4NWc5S2ErNnYxMWtXa0JuUmE1MkFCVzRUeEJjZzVTOElkZDU2a0JSMGhK?=
 =?utf-8?B?Q0Y0dGtJSjNTSUJ1dEhsemU4SklySFc1U3FyWDJNcloybVorNE9MaE05N2lq?=
 =?utf-8?B?Tkp2RlRwamZRdFRyWjZlL3kweUV1UUYxMVJ1UHpteXhSTG9VZFduRDJTVnpV?=
 =?utf-8?B?SnhtelRiVWlvWnpGV3R4QWJ2eWpkc0twTHR1Y3RTeFVLaUxKUHEzTWgwY1Na?=
 =?utf-8?B?VXNxM0c4Q2lOcy83WWQrTDMzRG5CM0JIYXRJSkY5QU5PNVQzcUdqOG9DaWFn?=
 =?utf-8?B?dVB2SXpOWkQzaHZsQUhrTHMrVktRaUVBYmpON3BzN3hlQVdzWXc1MFZ4MTdo?=
 =?utf-8?B?cTBKSks1V011RWkzazhreDREUDlhTWJucGY5ME4vV2hqM3BwSnhsZW5WUzJj?=
 =?utf-8?B?VnREcWEzL09yT2laWE9TSDNZNi9jVi9HWjdIZTdxUC9seGNIWHBoSjJkc3VG?=
 =?utf-8?B?Um15aGNmRGRZekoyZkg2U1d4SGNRbUs1dXdmOTM5VCtnTkY0enhqV1BqVWNN?=
 =?utf-8?B?N0NkaG1aMFJneXVmSGYrZk82ZDNJSUg5VUM5TWVNSFpNR1UxSllPNjFPaG5m?=
 =?utf-8?B?ZjY4cmVvNXdKVnpsd3RWY0o5UUJYNDRXVmFTM25mTURzUDdEMkE2SzhlQnRi?=
 =?utf-8?B?L3dpdnU3R3Bpc0NSaFZEL3NXRXl1K2RkdmlsaGV2ejJtVnB4Sm9xS0ZXTWRR?=
 =?utf-8?B?Q293TVdnelArNjduRjRiOU5vQWsvNVdHdzFST09JTzZsUVNlbzVIemxFVzgw?=
 =?utf-8?B?RXdQTFZyN2lDR0ZqRjZZWkJTK3N5TkhtNDhTYTBPSDgwSi9PTkxsdlZUUjBH?=
 =?utf-8?B?VFBQV0ZiWjc3QTlvUFFEcCtocHBMY0E5Tk9RS3A2cXhyK2swRlJselg4OTVh?=
 =?utf-8?B?Ymp6bDZnL1pkRDZvUi9KSWlGYTFMT1I4WXh1OVpwWmxkOC83VWt6eFJ0ZzdG?=
 =?utf-8?B?azd5RVdacTVVKzcva0RiUUo5RTB3U3NML3QwR1BURkkyQmxNc3E4Nzk4WnNs?=
 =?utf-8?B?QmdjUHIrUU1VK0ZUSUxaaGwzTUpOblh4U0hEVFdVUkRTbXNUR0RMb1pDR3Nr?=
 =?utf-8?B?OHpETUdOWDdYdVJtV2pORjRXdC9BTHdYeWRZN2t5bW9YWHFjNk9pdWVXMUhI?=
 =?utf-8?B?Qm54eXJJQjRUUTB1b252QWNXMTZTYjl4Wml4UG1xOWdTUzNOWHI0L2N5K0hn?=
 =?utf-8?B?czRTU1FTODhNK0hiemdKMUl3M2p1R0VRc1lDcFVETHUrSVlhSXQraDNJdWts?=
 =?utf-8?B?WlRMQzJyc1BRTWp3b2J3c3k1QXNTL0hWdEF4Q3lzVmVlNXMzTHgzblVrbHY5?=
 =?utf-8?B?TDJudnY3dGhQS0dNZndtK3VzanRiM2NMTVRWeTQxdUdORWRvQ3RWSXhNL21L?=
 =?utf-8?B?Rk5OUWtTTDhER3RtTldaVmhGbWQ5Mm9TUDhxRGFaNlFIL1VINEIxS04zRndT?=
 =?utf-8?B?MnU2S1FFczFnQVBzUHBnblVucUl1cVpjSTNVaFozYkJCMVlnUGtiSkF5VS9m?=
 =?utf-8?B?bnB6d2pyUXhBR2VrRjFmcTYxN0tIYzlna2lBQkxhajhlTWRzWlM3cEVmRUtp?=
 =?utf-8?B?RldKSUNwenUwUWFNNnZLSWhoZDV3STFDVnYyM0k5U2R0WVFyVjhxVWRLWEJm?=
 =?utf-8?B?WTh0b1pDY2JVbjhaYUNhQXplQkpDUEY0RTkwRXhJM2tGYjl4SkQ5bU85NFRm?=
 =?utf-8?B?MmVvWUpzKzBpUXBIN2ZxbHZDTys5T2wyTGliMXY1TGI2RTZLTitweVBwRHFr?=
 =?utf-8?B?UDd0RWIrSmZkSXJiMFhUdUF1b29xZzlHYy9ZcllaZHNJVVpnRVFLVGh0Y0V0?=
 =?utf-8?B?NGhxc0tmN0ZMN1FqWFVRd3B6QWROY2JFazJha3RCL3ZjSnV2a21HU05CbWZS?=
 =?utf-8?B?QlNvN21BRzNZUEVsSXQzNVZ4ZjRGQjYxY28vMGtQV3F4MDl3a1VxOFgyT3l4?=
 =?utf-8?B?Zjc0YklTbUpjbWNrREJDU3M2NWNwaEVhZmJudjVEMGN4SmFwMlBzdHJOQXNH?=
 =?utf-8?Q?YqTQ+foe3OIvaVOw=3D?=
X-Exchange-RoutingPolicyChecked: YPcGVVXN51Btg2SCQjNXgkbqW9LYbsYSW17GoTrZxJ24wxpmIiEAyIuUTAhRId3u3RtgiU6Vo8spd5vzLmrR/uHnoUsuANOQGo7uSczVmDzpu2s4wo4NFuc0KrjZSh3jykvD2bG6Q5ZdKHnXpkP/bnxOXFYYOBgm0ywrm5ATI7cnQPICBdU97ntq5wf8eJ4vD38XgVNsl3hfYHqtMwZRzP8brlZR/+O18Lm4tpHal7L2582oisQ4NrIZjtrpB4jaT50N8Qq7E4Q0GD0u2/M+Zd/MtkPubL+uv1u0FEAZ43EgCWjt5gwulKKV7G4biICQ1yzglPlbtIeGoGfXqZpS1Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 58d995ba-c16c-44a9-2021-08df5522a48a
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:58.9059 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MgKEgNWu1rHKFtT8RNX5dkhLUkXsx9YUvqZl8jp57xB0UvCaE/KWLBWL/G0rix4VIbW1mioKETb5WxZ+cQVc9VlwtkbQP6uuZpWeqyuiX0Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5812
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the wait_for_atomic() in gen5_rps_enable() and the wait_for()
calls in the RPS selftests to poll_timeout_us_atomic()/poll_timeout_us().

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout, so use a 1us delay. The MMIO read time is not
counted, so a wait that times out can last longer than 10 ms.

poll_timeout_us() only takes a fixed interval, so the selftests poll
every 1% of their timeout (100us for 10 ms, 500us for 50 ms) instead of
backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_rps.c    |  9 +++++----
 drivers/gpu/drm/i915/gt/selftest_rps.c | 21 ++++++++++++++-------
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_rps.c b/drivers/gpu/drm/i915/gt/intel_rps.c
index 0f9b4f1dd3cb..cdc9a7143b98 100644
--- a/drivers/gpu/drm/i915/gt/intel_rps.c
+++ b/drivers/gpu/drm/i915/gt/intel_rps.c
@@ -3,6 +3,7 @@
  * Copyright © 2019 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/string_helpers.h>
 
 #include <drm/intel/display_parent_interface.h>
@@ -17,7 +18,6 @@
 #include "i915_freq.h"
 #include "i915_irq.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_gt.h"
 #include "intel_gt_clock_utils.h"
@@ -562,7 +562,7 @@ static bool gen5_rps_enable(struct intel_rps *rps)
 	struct intel_display *display = i915->display;
 	struct intel_uncore *uncore = rps_to_uncore(rps);
 	u8 fstart, vstart;
-	u32 rgvmodectl;
+	u32 rgvmodectl, memswctl;
 
 	spin_lock_irq(&mchdev_lock);
 
@@ -601,8 +601,9 @@ static bool gen5_rps_enable(struct intel_rps *rps)
 	rgvmodectl |= MEMMODE_SWMODE_EN;
 	intel_uncore_write(uncore, MEMMODECTL, rgvmodectl);
 
-	if (wait_for_atomic((intel_uncore_read(uncore, MEMSWCTL) &
-			     MEMCTL_CMD_STS) == 0, 10))
+	if (poll_timeout_us_atomic(memswctl = intel_uncore_read(uncore, MEMSWCTL),
+				   (memswctl & MEMCTL_CMD_STS) == 0,
+				   1, 10 * 1000, false))
 		drm_err(&uncore->i915->drm,
 			"stuck trying to change perf mode\n");
 	mdelay(1);
diff --git a/drivers/gpu/drm/i915/gt/selftest_rps.c b/drivers/gpu/drm/i915/gt/selftest_rps.c
index be77fba2ec49..1ccb751f899a 100644
--- a/drivers/gpu/drm/i915/gt/selftest_rps.c
+++ b/drivers/gpu/drm/i915/gt/selftest_rps.c
@@ -3,6 +3,7 @@
  * Copyright © 2020 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/pm_qos.h>
 #include <linux/sort.h>
 
@@ -187,9 +188,12 @@ static u8 wait_for_freq(struct intel_rps *rps, u8 freq, int timeout_ms)
 
 static u8 rps_set_check(struct intel_rps *rps, u8 freq)
 {
+	int err;
+
 	mutex_lock(&rps->lock);
 	GEM_BUG_ON(!intel_rps_is_active(rps));
-	if (wait_for(!intel_rps_set(rps, freq), 50)) {
+	if (poll_timeout_us(err = intel_rps_set(rps, freq), !err,
+			    500, 50 * 1000, false)) {
 		mutex_unlock(&rps->lock);
 		return 0;
 	}
@@ -225,6 +229,7 @@ int live_rps_clock_interval(void *arg)
 	enum intel_engine_id id;
 	struct igt_spinner spin;
 	intel_wakeref_t wakeref;
+	u32 up_ei;
 	int err = 0;
 
 	if (!intel_rps_is_enabled(rps) || GRAPHICS_VER(gt->i915) < 6)
@@ -286,9 +291,8 @@ int live_rps_clock_interval(void *arg)
 		intel_uncore_write_fw(gt->uncore, GEN6_RP_CONTROL,
 				      GEN6_RP_ENABLE | GEN6_RP_UP_BUSY_AVG);
 
-		if (wait_for(intel_uncore_read_fw(gt->uncore,
-						  GEN6_RP_CUR_UP_EI),
-			     10)) {
+		if (poll_timeout_us(up_ei = intel_uncore_read_fw(gt->uncore, GEN6_RP_CUR_UP_EI),
+				    up_ei, 100, 10 * 1000, false)) {
 			/* Just skip the test; assume lack of HW support */
 			pr_notice("%s: rps evaluation interval not ticking\n",
 				  engine->name);
@@ -611,6 +615,7 @@ int live_rps_frequency_cs(void *arg)
 	struct intel_engine_cs *engine;
 	struct pm_qos_request qos;
 	enum intel_engine_id id;
+	u32 gpr;
 	int err = 0;
 
 	/*
@@ -667,8 +672,8 @@ int live_rps_frequency_cs(void *arg)
 		if (err)
 			goto err_vma;
 
-		if (wait_for(intel_uncore_read(engine->uncore, CS_GPR(0)),
-			     10)) {
+		if (poll_timeout_us(gpr = intel_uncore_read(engine->uncore, CS_GPR(0)),
+				    gpr, 100, 10 * 1000, false)) {
 			pr_err("%s: timed loop did not start\n",
 			       engine->name);
 			goto err_vma;
@@ -750,6 +755,7 @@ int live_rps_frequency_srm(void *arg)
 	struct intel_engine_cs *engine;
 	struct pm_qos_request qos;
 	enum intel_engine_id id;
+	u32 count;
 	int err = 0;
 
 	/*
@@ -806,7 +812,8 @@ int live_rps_frequency_srm(void *arg)
 		if (err)
 			goto err_vma;
 
-		if (wait_for(READ_ONCE(*cntr), 10)) {
+		if (poll_timeout_us(count = READ_ONCE(*cntr), count,
+				    100, 10 * 1000, false)) {
 			pr_err("%s: timed loop did not start\n",
 			       engine->name);
 			goto err_vma;
-- 
2.56.1

