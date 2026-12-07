Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459B1606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LWXYkmVe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D70B010F320;
	Mon,  7 Dec 2026 12:34:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DE6D10F317
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646834; x=1828182834;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=F7wsqKLkvblJk5P8SfSyq9t54v8V7XymadLYLmxWKrk=;
 b=LWXYkmVeOeexPdUbAC+rpuUwKs2Z0S/Oas5/R3Cdgjg2kZFAV/5gmlWC
 kh02znqKzWv388AH7tFzsfqOvnIo/aN01NvG38ItriOlewL/5unSIvKec
 cSMmwZ+Wh1e1EVFgCJFrF7fePu8bVNmZZx1/AGh+VqVfsEZo06MeejuGS
 Qwt5rPv82rD8JkChYvSvhwpZG+rhrVXPTQ6LIZgYDTaTRU47vln5m4xJ/
 aWo24D1izDd7V+iDVfjx1K+8v+Z/HlQFevhbq6+McviEe8QJZlRTmQGPI
 ogBGzpzbhGhB0Y1fL5wSVJf/CDZTdS1JuvcMMLlng9r5iRyF6Zy03zEpe w==;
X-CSE-ConnectionGUID: CcLsABBNRtq70sttGKZNVQ==
X-CSE-MsgGUID: dm/XFGChQ8a+7UUXQZXbBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630317"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630317"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:54 -0800
X-CSE-ConnectionGUID: dO71b+3ORQWhnSVvzlpsQQ==
X-CSE-MsgGUID: uMGNX8xXQXeNkbDqlNxB2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937231"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:54 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:53 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:53 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pfO5BIXXn/FlfztY7pQhLNIiOCYRO8nsb6fc6ZtqgzNZj2elKG0bLGPWGYBShLxxs4sNg3E6VdztBFtgjqYWkZ1K4K3EUt3vPMLrm4i5VNBaq86OOyvPhyipmlTUWUX6skFAD98lk6HtBynRV5X4UWSYom/qaxrQTFkugSokIVQp2qke3bYCz6xEhqsLUzSrFlJIGH/AIsMtuAlkvYf/y6s/V19+rCwd0+jo4vGvCEEDE4qdqPh6xJz8fnvpD4w05c1M2efj+jd2xPkeQ3IhJp/4HDvV909qxNwiWX6mUfuDDKCufwc/UmHrO0ym934aU8T3hVky3zllsZ6Ivj2olw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F7wsqKLkvblJk5P8SfSyq9t54v8V7XymadLYLmxWKrk=;
 b=LLpCQhQwQBbVBUttpXoNDdJX96KWkgNQBjZI39vduwSnI9FMZBI9Gx+ZIUiEtr93x1Yf4IgguNNiH7WKEbCae/Z36L3DR9NGb80+r/psvF+cgDmXzxNwpgbmw4NRHucdXSwpxWn5F1TmhXAq+hS3AqYP6FYS0q8Iktj+c6v6fVl432W8G/dybdAcPDtj4fPGW11fklB6TrtOXoyViqQgnblDiNeDcQIa6ledZBQDoTD+0CqwbOt2D/IMUjiC3hZmjVM7cofZYjT+DMgc99HRZkw5CfwGP+A5V6uCrDCP4XxvcxdVdW+l/vv7PNNMtpdxkjxFnyRzbo7vXNq99018xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:40 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:40 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 21/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in vlv_suspend.c
Date: Mon,  7 Dec 2026 13:32:49 +0100
Message-ID: <8bff315eee8095b6fcdcfccb2ba37a82e93d0eea.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH7PR11MB6427:EE_
X-MS-Office365-Filtering-Correlation-Id: 218209f2-994d-40a3-273b-08df545e5312
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: o1pPRQuQo0tPQkgbOsNLlhI4KWCwgf8+bZJSoeF0r6hWPabTrN4ZdcNdtKINPLgO8MWu5YqkdlvXfzFxH3t+ZJrmUVf2e4zPTOlP+tv7MQjei9W2CnLKBK+kpmYpZXG+ZlT1+iITQOP1BUjf2F7g8LOFHKxoCrXPHwCsqLQpNoys5feHD8Uixj12sq/VBzfG3+k/MBKXXJPgCrCXW4gS9tKE07FG/3XqVnhTYKrwv8xoADF3ttci7IAzAMv+MiUqmgpY3iyLuuWLaeHmKp6tjgdMoJbXOfGySZd9w6J1PLqEnCFg0tVrQ8LgS8hASfup9b+xBM1XS6kPm34rw6orLEzN2iMHoPEEMIu/sty2x+h3f7wkXHvl7kgrSdOWB2Cb4BM6kGuC9SU/UDZ5RzGwusf7M5lg+T/Yp2Pg2CWkbblC3u0j6bbQ0znWLnaxOueFSCG2PGmrBBVuiVhraNpaFAq/GuodXetVH2Vt6CmsHs4/98GG3MuAgL8Ah+11Sbt1K2+s3OMRNv7i+QmsDKUjC/OOFad7HbuQsAO/lZpVWmTBpofLKtyP8Ru2wa8HTa+b7wj1c/HRpPfFbUnQvSrDyd6JXeHLtHruqnB64vygUnpkiWbk+4AIcSSzeuu57t/yCw9FkwZPeykKyFOZEcEfCzXxWPIDXrHiuFYa8DgCyUk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OVRUZlBJdFMyeE5ZV3RROG9QR1l6MjZiamw4OHhESFE5MmhYS0RWSHQwa2to?=
 =?utf-8?B?VXVWVVQ5Zk1xS2hiaDhqZHUyeVc1ZjQ5Mm1FWFBabXhxeVBFc040Znd5dzEx?=
 =?utf-8?B?SnRUM09hWUk1VE9SSUtSV3hnUXgxc3ptblJUbjBBOWdSSTNUOTAyWHdjYnNN?=
 =?utf-8?B?VzNXK3pOS3NRTnZyYVA3KzNjdlM5RUR0UVExUUlub2tscEptbU1hMEhITDA1?=
 =?utf-8?B?NFRtM2lVeGdBcHprYTZPc0ZZaTBsNVB2ZmdtMnc4ZXk0MjA4MjhRd3N1UVFF?=
 =?utf-8?B?Smpkekp5Y2RNTk44OVpuWnBZaHlqd0RKcHFQZ2RnRVc2QTIzZ0k0RFhiLzho?=
 =?utf-8?B?dWErc2xIM1BoSzhtTzJrS25Ldi9EYk9ML1VrbVhmZ1FuanVlWGQwREs1elZT?=
 =?utf-8?B?MVNLNzNucVp4Vm9xQ25uTTNkVndFTVovb0NqWThUUmdpc1BRdEVEbnBFL2xI?=
 =?utf-8?B?c2lYcUh2K0Q5aEp2anRnNW9kRmI5QkFoUUlkYTZzYjB0aDJkTUsyaUJjZU5O?=
 =?utf-8?B?dm8rK2E3QzEvZHI0a1JEeGdWaUR4ZFpqNSt4UkExWExnK3VHcHJQaEQ2Qk5y?=
 =?utf-8?B?UXoxK1VicytQVWtwL3RmenZCdVJmWGdOOERyajdiMGhOQWpHRlpHeUZvaS96?=
 =?utf-8?B?OU56WXBOWEthVUFiUng1M3lYeFlmQlhEeUFNa2FiUXdReUxYVmNlem1jY1l1?=
 =?utf-8?B?blJwc0ZEbWRna0sxc0xRb25uYXlhNkdHWEU0YmNqVFNEWEVjK2l2a1ZjR2pi?=
 =?utf-8?B?eDZwclRoZEpTTmZtR1hQSGZIS0lqVld4a0V0M1E0MVA4MjNpMEtVbUwxRTVR?=
 =?utf-8?B?YS9URDdGWFBhUi9helM3bUVEZklrTGJzT05uaWRUOHZ2R0RiWkk0cHB5MW9o?=
 =?utf-8?B?RWUydEhVcUdQakcwUFdLMXBoNU5IUkRRSzVpbEJFMFZZaDlOd0F6WCs0dVNx?=
 =?utf-8?B?eU14aUg0SzFsVnN1bEZEWjNtenhqbXdHbjFyaCszcHNmN3R4K0Zrb0FtOXhF?=
 =?utf-8?B?UzNEbTZqaS8vQSt6aWhlekFNeThmMkxmRlNhc3FoeDYwVjdFVHp4Rmw0bjAx?=
 =?utf-8?B?Njc1T1ZJZi8zME41WXJlbVVGais3aDFsMExLcEo0cXliUjdjei9kUUt1N2xL?=
 =?utf-8?B?aFpLcGVMMkY4UDdSYzVUOEsrWDNnOGRqN2hRaWkzeEREbElyNyswVkdIc0lP?=
 =?utf-8?B?OFZUbW9KVFdRY3VFTjVMclBmM1lvaDhBam1tc2h4b0ZQMEhxVDJ2WWlYUnhE?=
 =?utf-8?B?UGJ0czBQUkpsT00vL01oVUVOT0Z3UisvUVZpY2QxbVB6U1lIbE9XRWVRY2tU?=
 =?utf-8?B?S25UTzhEaVM1Z2RuRGNvUUU2Vm1HTWlGa3hLNExtMDlRYmZycVN5R1FtYWtk?=
 =?utf-8?B?MWNoWmNlZFRzc3RXeDRGZ2RkaFQzM215YVRGU0JaVTh1UFhTeEJmczRtRGJP?=
 =?utf-8?B?YVJwZHcxWVFDMm5QYmJEMmlQellyc3kyNHB3cVg3Z0s3OGZaTEtUV3hZMW5B?=
 =?utf-8?B?NzZYa0pFcFRrWlVsbnJMRGYxdUo5NER3a2Z4Y0FmR21HRlV6R3dua0dBWlkv?=
 =?utf-8?B?OG5leVdkRjA5MjBsNFdZL3l0b3ZjaUw5TWI1VjRpOTdkaWNMWTJvRWlWYmhJ?=
 =?utf-8?B?eVRwUkVEajVBZWFIWG5USnlUd3c0SkdRd3JDOGNLUWlGVW1tRkdIcXRmOHdE?=
 =?utf-8?B?SUlLTDNPTWZUaWh6Yzh5RllyV2hkREh2YzZJS3FGd1hyTS96QzRMTXByeHpo?=
 =?utf-8?B?UXpUWlR6ZjI1MHNkMlFxUXRaeXdzSlYvaGpzQVJtT3VUL2xQMnQvSitQNnI5?=
 =?utf-8?B?NXEyeFBrMERQYzBZVnh1UjBhUWcwWEFXM2RzRTM0Z3hPc3Z1czhpcm5HTU40?=
 =?utf-8?B?NExiSmRHbXhnSUhuS1pxdzlPVmNKVmVaYU1ESGxWWTVJWWtZRzVlTlNXUW50?=
 =?utf-8?B?WTdOVmlEa2d4d0tpQ2c3WDJhWEdGZ0IzRVpESCtkSWJWMURIVXdPYnRkNXNq?=
 =?utf-8?B?STVOODJkNVpRbGNaYml0MUNJNW5HTFVvN2dRaUdFeUJvTU9meS9qdTFXTzU0?=
 =?utf-8?B?akpNSFJyTjA4Tjl3NE00dzU2UU5UU3dEQk1SclJXdG1SamlBN1RKd2lKUWNy?=
 =?utf-8?B?aXBLSHRrT0s2T2V1WGg3OGZRUFNnS2NzV2JYaWlvYUZLZzE5NWwwWWpRcUpE?=
 =?utf-8?B?a2JobzlHelZaZzEyRS9LbmRCVUY4dGlBZGN1QzZPVWMvL0tCNlptWXlab0tQ?=
 =?utf-8?B?eENQaWZ3MisxOHBJamxFcENaZXVtYitkemJsdi8yZ2R4OXl5aTQ5TVRQRnR1?=
 =?utf-8?B?eStaenQ4emhvK3FRMXRNM2haQzRCWmIrcWd2SHZzSUhwTU9Gclk5ZkJVcjFy?=
 =?utf-8?Q?zRdCSQ31xdh4NgDU=3D?=
X-Exchange-RoutingPolicyChecked: Sbztbw1GI6TBfNiAyufPZYWU3pIQRQKgZSTi0DMgSDX0cY60X2ejcj/aqWEOCekH7tyvoyOrw7jptY95yC0Y1XeZj9nrODeU00kksaFLR/2MK5RQVJfAt7lvJjWpEtwiW+av78QhKnUAFILizi9ySzL1i073qizQqYKKNuCIovd8kcSi3i99WAtmN/R4+diUwmnHqKFA5Qs0213X9rGf46BZtiJDOcZGUf4SeBUDEsJJFC0Pikby5yG0XGLGH0O/3Jmj4oeIVLBQrzyCzZoIKhoLovHqMZpKXpBSNckmBdYLYVmwihJNsGDV0GTOo51TD5IGvAVB4MxFApYLgCzhNQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 218209f2-994d-40a3-273b-08df545e5312
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:40.8536 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: norlZXYrg8tyN+JNBC/CVkey8rmI7fKL1q0ShNqrKPzQVRklG+WAerqViPs7K59Lnwu7FPRLn2nt5HqiRkkX3HrQvn2Zb7AJVG13R41aIjo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6427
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

Convert the wait_for() in vlv_wait_for_pw_status() to
poll_timeout_us(). poll_timeout_us() only takes a fixed interval, so
poll every 30us (1% of the 3 ms timeout)

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/vlv_suspend.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/vlv_suspend.c b/drivers/gpu/drm/i915/vlv_suspend.c
index 3612b03cabd1..0f7a805b5f71 100644
--- a/drivers/gpu/drm/i915/vlv_suspend.c
+++ b/drivers/gpu/drm/i915/vlv_suspend.c
@@ -3,8 +3,9 @@
  * Copyright © 2020 Intel Corporation
  */
 
-#include <linux/string_helpers.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
+#include <linux/string_helpers.h>
 
 #include <drm/drm_print.h>
 #include <drm/intel/intel_gmd_interrupt_regs.h>
@@ -15,7 +16,6 @@
 #include "i915_reg.h"
 #include "i915_trace.h"
 #include "i915_utils.h"
-#include "i915_wait_util.h"
 #include "intel_clock_gating.h"
 #include "intel_uncore_trace.h"
 #include "vlv_suspend.h"
@@ -293,9 +293,8 @@ static int vlv_wait_for_pw_status(struct drm_i915_private *i915,
 	 * Transitioning between RC6 states should be at most 2ms (see
 	 * valleyview_enable_rps) so use a 3ms timeout.
 	 */
-	ret = wait_for(((reg_value =
-			 intel_uncore_read_notrace(&i915->uncore, reg)) & mask)
-		       == val, 3);
+	ret = poll_timeout_us(reg_value = intel_uncore_read_notrace(&i915->uncore, reg),
+			      (reg_value & mask) == val, 30, 3 * 1000, false);
 
 	/* just trace the final value */
 	trace_i915_reg_rw(false, reg, reg_value, sizeof(reg_value), true);
-- 
2.56.1

