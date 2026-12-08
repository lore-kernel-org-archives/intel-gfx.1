Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B3B606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ncqbHay9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC1C510F9F2;
	Tue,  8 Dec 2026 11:59:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C63010FA01
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731145; x=1828267145;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ORQ5QRIehjBlkU089XN37jyGVGJKDZ6Frfx3lMfhzvk=;
 b=ncqbHay9HDZT6IXLPKI7s4uGmOLbyy7OtMSFh+KLly/+OPfkEcjdJNft
 r066dRfekFWPM46FzW48iQoYR4/a4df6YZeM1abX9p+9S0EG9JlzMeBzM
 Gk1aube+Kp36kmvlpWKWypJL9O/lmK3ToWL58JBmO3J+JSMXipK63KcER
 +CsMiM3xU/prF7Ivm5IL6azumw9s7zilOxMkP0Y7IPnUV6jWDvPvGISs3
 Q8tVikYEIkFp8Wl47KFpDoG1fNKdb+bWETpPHIl4/IJ0ut+k2DF5KxxSV
 YfvmeI5cA6usgu+CN2jc0y+xgxiSYyvv4uZ//ge0Ym6D99aAYaL8+QVwu w==;
X-CSE-ConnectionGUID: ajEGOp0qRhOyypj4gYLkLg==
X-CSE-MsgGUID: kiuWCyjXRsOI88+Zv+Sp/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582218"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582218"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:05 -0800
X-CSE-ConnectionGUID: HJxN0TvyTVK3Ew6VZGqX9w==
X-CSE-MsgGUID: MKLfFLQeQ/O25ylAdCSHQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557457"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:04 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:03 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.57) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gVSdnNoDWFDMW5HIQF5BVorMR4O/pwAhY41V4xGy1K2OM6Nz8RZiSghmPZjfANRsJTqouaoXXPN3DEitcsxeQfIethzxiDM+WURytT8oZtS0T1yp2pJhGahjm2f38CPR5FwSkAH+N4cif5jyETYvK08xV/c5dbveGMjIuc0HqJq8EscypAxkCm9MAMTqymSWR0gQ8wGDjd2sbcF/dORkYtLJZqdGPoF+cnV7MBZ7bH57uarAEqT8LEvVNpfPnRqgsPl931EIwKBWamhaz5lEm9fVVW1prU9Mw2UBWbrBm0DB0Ovn1LVGiG4adBZn98Cgn8u8cRXyMmH2kGiLQ+ktqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ORQ5QRIehjBlkU089XN37jyGVGJKDZ6Frfx3lMfhzvk=;
 b=GhJJFjYYj4OLqTaDtyVAx9vJhVZgeI9PX/OLaRfhKGf2iJinvj/N6CI4lCd8ET5cZhLk5sABvPBIFtI5aqgWyjuEtCE33AFmi5iPGBO4l5e9h+V7cmgdsSbQFIH5uqI3jZGEotlAjnKKd8P89vU0U02slxdU0N32HHySKARYV71Rqc5jioNteaVaBacVuzB4IVj+Zz21w5W97kixxRnL9syKQULtUWaTuHbgkQz1EsenF15eGbtGFi1Q69U/DrEWoi1g7cG7O+94pw97pf8wgeoM8ekvesZlqj30kXv/7HuFduZ3uxpPAknkw4jAdsVHx+/jdz2RoS0EHgPyinhBtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:59:00 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:00 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 12/25] drm/i915/gt: Convert
 wait_for()/wait_for_atomic() to poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:28 +0100
Message-ID: <36427f61171018c196b1cbcb72ba4e8a5c531dac.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 41a61e4a-66d0-4a3b-2625-08df5522a5ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: FgdHpMZx5u64iZBNhf2ZdCPFkZciFMjl/e5s135tCw1x8pSE+JKBB3rXPurCIa3fHTfojj6jwo1aheIj/uumteXuojalxjJt5G9Pt4tOUrxDVlGR+TbpxGawF2nra8ZP21aQpN+sSlwb1nJ+nA3YVOPdAx8cHk8LOestTziGQ9aUrPpeOtM3eQNgTSGmoU88A1pItJxcVpCD70sMS4lXBpfeeBXvkhYRwF85cRyMeBChvsxkLkvgwbyBuruuIVwyoYBby2l6cZbCfXCr1ojcJptMH3YoWke7v7PK68MPBtnP3oaDWc0OrJ08Mv1/YedE36Y270jPfM5yp2jJ0Ey3ExvbCP1aV4gJrUxxG7hH/15gBVUo2AsvlgyHnCOwSzWqJ5HTWQYheMn0sWj/LpgI6SjtQYoX2Vb7XaVNMZ8V4YYt6ovhryqnrA73UD7SC60vTXV8etEdLw/M2IaYKbhkiQh0NAnUrMcH+lqg/d2YU9PMyaM1qePV+aGK9G3m5/OlEIzJGsaf7USPPQcYXV5Mveo5ouHRjwwVlqza3be7zb3Zuz1/Mv7eoDY61J88MbYQouQiiMmLoireOCoIzgQvTJDx7GcikwEKleQIczmLO0nrAu7Ss2BfU2DiQQQcjXmuoP/5ZahOs6QQl+9rNOOEmDBX0UdFoeKM3CDVwUZyEzY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YUhwVmVudnRZSUVJZW9mYmIwb3VNM1E0cVVnSXdRVnMwVXZqb1hkRE1sdzFu?=
 =?utf-8?B?aGF0RTVpSTJjRG96bFF2cEkyaGNjUjRzNnVHYU5jTys3UjZqRUd4WEZBQ3d5?=
 =?utf-8?B?VEhWT3lpcXFYaHhkTEhEa01MQkFwVDZCR3J5QTdteHlPT3d3ME1aNHVhNmdn?=
 =?utf-8?B?YmNxZU9FeUdTRlgrS0xmYStKNERtQmFWY3FnOVlBTFk0eENaM3pFQi9xaVNr?=
 =?utf-8?B?dHVPM3kvUTVTZDhhbHpoNWx0ZlhCR0VVM1B0U3lESnlMTHlWQS9JR2pMSkNa?=
 =?utf-8?B?UnFRY2Z5dXRrYjBGaWNmcGpZRWpHajFBS3BQK3JSNEdId3RGcXc5NVBjTXRh?=
 =?utf-8?B?ZzFqYkdLZlNKSXdGNEE1VlFwcDZoVWtKWTJyenhmdE0xV1RrYm1iNGJOelM0?=
 =?utf-8?B?bE85NVFRVVBlTkhaSE41NXozMk5DT1h4cFNuRnZ4aEk3d3VVVlRrbTV1U29n?=
 =?utf-8?B?RmpCS3BXcGlsUWdkQ2tLaktWNXFyb3kxVmJJbDJLS2I2Ykd5UTA5RGJMaUdS?=
 =?utf-8?B?dngvdGJpRy9FaGl4aTVoL1ZJaVZTaXI4ZHZBWkcwZm4yYWJsNTNyN0t4dTJQ?=
 =?utf-8?B?dVZPUzlIVFNKR0Zub09BSGVmT0JjejVGeVRFYTdCVHBhMjhGVXIxUE9zQ2RJ?=
 =?utf-8?B?ZkhUY1JheEJkdHB1MEFXNFlrR2hwaVZoRUNDODZvL1A2c1VKQnlTREg1RUxU?=
 =?utf-8?B?YjNabmV6UUU0aTFOazdSdC96ZERPcmFvbngxRTBNU29WbUJ6WldxQ0ZaUTFI?=
 =?utf-8?B?QnBKWElrQ1Uwc04xaks2UE5udWhzV2tYdHNtTXJWQUVuQnIxMGd0TG9vcmJR?=
 =?utf-8?B?dFM4WnBMZTB0SnBzSG1TVWZTME9UK0p2blowbkJHSjFiWkxoUk01TDdrTW1G?=
 =?utf-8?B?c3p1NUNrL0V0U2xaM0Zpb2hkUXR2OHNPcWVPMHVUQ0NLY0srOGdkMzBWeXJl?=
 =?utf-8?B?QlZKZlMxWFJFSnRGUUw2QjFmSkRvR0lMeDliVEV6L2lBYyt3YmpmVjhVeTZy?=
 =?utf-8?B?aVNWRFVlUlFGMlJuUFVRaThhcytjMm9zczRET1dhYi84bENpUkVWK0lXOE1M?=
 =?utf-8?B?V0JxUHRpYit5WEhxOTk0ZFd1djdvMjRKY0JtTnoyRVpVcUtCU0lkazJQbWJY?=
 =?utf-8?B?U1FnT0l1THpBSytPOUU3aTNjVDdqNmZWbzJJbytidkRPSmMyV29PbkVxSVBi?=
 =?utf-8?B?ZG9hL3ZmU2t3a0ZlU3I0MzFqby96UkhTdGpiS3VuMVVjU3o4TlZPUE05OWxY?=
 =?utf-8?B?Uit1VXdCQitjSGdIMXRBWmVOWUFMTGFzaG9FOS9zelVEeGN3UGgveTJMeXI0?=
 =?utf-8?B?Y1lpMzJrcjVMTldENnJWS0pTZkNiZWtkV1pvcTJ3YTErUVNOdDJsRnpRbEJt?=
 =?utf-8?B?aG5pb0VNbUJtbE5wOWNLb0pmVGZldlhaU0gxdUVBaGI0WURGeHpXdnBCVUEy?=
 =?utf-8?B?bm9UdHFhbkc1V0ZZK0swaTlMMzQ3aWFwMnFpQUduNjJFUkd2QW5HTHoyOEZv?=
 =?utf-8?B?ZWx1dytsMk9HRDk1VzgzM1E1TkNsNkg2RjRxZTgwRm1OVlpPdWUwMENyc1Y5?=
 =?utf-8?B?QkNiVUNjaVdNUmdCQ0FGNXF6MmpjODVWVjlBWkI1V1dSSVhFeis0bHRVTXVH?=
 =?utf-8?B?YzBhcTFmdWwzTDh3S2NHSmhyRHd1bjJiZDNhYm5TQm4rejNUc2FiTGVMdzI3?=
 =?utf-8?B?aDAzL0FlejUwbXkwNUwwWGcwREpid29qUkFuSE03Z2xUQk8wbnltMU9KNWFn?=
 =?utf-8?B?cGpibWYzK0RQaEo2cmpOOUkxeTA4a1MrcDB2RlhpcCsrMmthd2NheDRZakhu?=
 =?utf-8?B?Z0c1aWpOYTVZRk1DZmxyVTIrdkVwV3FuTW9LMTg3RHo5Y0JhSXp1d09HVlNs?=
 =?utf-8?B?UitxaC9jVEVKVWM1Z0FJSFZqbjhDbVNpOTJKRG5WRm1EeEVZdEU3S1JuREhm?=
 =?utf-8?B?eGpoOFJQQ3U4azJ6d2MvaWY2dVRiaFUzaHlSVDBWbk94bXRIRmhUTVlDaFZj?=
 =?utf-8?B?bzh6clVSYUN1VnhYa2NUTG80US9QRjZKUnVUZllvZDNoUXZTZWJXWWFEZXBP?=
 =?utf-8?B?VnlzeWwyeE92cm5IWGc3cE9FZWdjcDFWTXVIclgxSGJHVkxJTXlMLzh1ZFJD?=
 =?utf-8?B?c2p6VWRHaW5zdlZvaHBqS0ZMVG9obUZWTHlmdWh1S2xBbyt3ZWtwVW1oeU5z?=
 =?utf-8?B?TVhwY2h3RmxBQVlCWi9jbXdaZW4rSXRlRXNYUkRENG4rYW40M2dYT0RJdHBU?=
 =?utf-8?B?Z0VqV1JTMEszUW9abTdxK0NYN0FPRmN5MXp1eDd4Ynp4ek50RlIxVncrc0JT?=
 =?utf-8?B?YWhrb2FLRjNvOFVtV3h1S256Ry93VGJHRkZyQURkemVmbG1aM3VWVzNkRmN1?=
 =?utf-8?Q?R8vBcXZegJGe9/88=3D?=
X-Exchange-RoutingPolicyChecked: lnDVX6kXQlLfoEbLUmNQNQbVEb96hxfGvvh2Abwr8etRB91Fzhzm6imA3TILBkTxtbcjw0J+cz4iiwfb1vvSKHipwOGiJhboFi7PN5rfTh9Cn6TLeKGb9kMNgxYZ2RlKzf1w2x97A8QPqhDi7KgfCjHEZY9488xDdOZ/VDCKR5Af+rK3oGKQ3h+/2VsPdj6z5MUMU9WYtZjdLCamMdi5dvX4ftb3B/5QumXV5Wbi958/oRQvyBI3jeTkAuaceie0yR2tn4CHJGAZaEHy0eN7RxVW6OJwh9Y9EahQPIKEwJRQ7tuTOC1JMVifg/X8ICazTqyXiiEHLge/2WsHlYgNIA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 41a61e4a-66d0-4a3b-2625-08df5522a5ad
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:00.7871 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EvXWQo165KKAOyJIoDTcORgo8+7TOZKDM9/VGMMaN7OK4ZRY32dTDF462gBC8tJFeqZOFP7uYHoLATWw0YopH6AgPFnm4e0qTgx30JCt8aU=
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

Convert the wait_for() in intel_gt_mcr_lock() and the
wait_for()/_wait_for_atomic() calls in intel_gt_mcr_wait_for_reg()
to poll_timeout_us*().

poll_timeout_us_atomic() has no clock and only charges its
udelay() against the timeout, so use a 1us delay. Each poll in
intel_gt_mcr_wait_for_reg() does steered MMIO that is not counted,
so a wait that times out can last much longer than fast_timeout_us.

poll_timeout_us() only takes a fixed interval. The MCR semaphore is only
held briefly, so poll it every 50us in intel_gt_mcr_lock(). The slow
leg of intel_gt_mcr_wait_for_reg() polls every 1% of the caller supplied
timeout, capped at 1000us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_gt_mcr.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_gt_mcr.c b/drivers/gpu/drm/i915/gt/intel_gt_mcr.c
index c3afa321fe30..0c9e1d316f45 100644
--- a/drivers/gpu/drm/i915/gt/intel_gt_mcr.c
+++ b/drivers/gpu/drm/i915/gt/intel_gt_mcr.c
@@ -3,8 +3,9 @@
  * Copyright © 2022 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_gt.h"
 #include "intel_gt_mcr.h"
 #include "intel_gt_print.h"
@@ -328,6 +329,7 @@ void intel_gt_mcr_lock(struct intel_gt *gt, unsigned long *flags)
 	__acquires(&gt->mcr_lock)
 {
 	unsigned long __flags;
+	u32 val;
 	int err = 0;
 
 	lockdep_assert_not_held(&gt->uncore->lock);
@@ -353,8 +355,9 @@ void intel_gt_mcr_lock(struct intel_gt *gt, unsigned long *flags)
 		 */
 		intel_uncore_forcewake_get(gt->uncore, FORCEWAKE_GT);
 
-		err = wait_for(intel_uncore_read_fw(gt->uncore,
-						    MTL_STEER_SEMAPHORE) == 0x1, 100);
+		err = poll_timeout_us(val = intel_uncore_read_fw(gt->uncore,
+								 MTL_STEER_SEMAPHORE),
+				      val == 0x1, 50, 100 * 1000, false);
 	}
 
 	/*
@@ -848,11 +851,13 @@ int intel_gt_mcr_wait_for_reg(struct intel_gt *gt,
 			      unsigned int fast_timeout_us,
 			      unsigned int slow_timeout_ms)
 {
+	u32 val;
 	int ret;
 
 	lockdep_assert_not_held(&gt->mcr_lock);
 
-#define done ((intel_gt_mcr_read_any(gt, reg) & mask) == value)
+#define read_reg (val = intel_gt_mcr_read_any(gt, reg))
+#define done ((val & mask) == value)
 
 	/* Catch any overuse of this function */
 	might_sleep_if(slow_timeout_ms);
@@ -861,10 +866,13 @@ int intel_gt_mcr_wait_for_reg(struct intel_gt *gt,
 
 	ret = -ETIMEDOUT;
 	if (fast_timeout_us && fast_timeout_us <= 20000)
-		ret = _wait_for_atomic(done, fast_timeout_us, 0);
+		ret = poll_timeout_us_atomic(read_reg, done, 1, fast_timeout_us, false);
 	if (ret && slow_timeout_ms)
-		ret = wait_for(done, slow_timeout_ms);
+		ret = poll_timeout_us(read_reg, done,
+				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
+				      slow_timeout_ms * 1000, false);
 
 	return ret;
 #undef done
+#undef read_reg
 }
-- 
2.56.1

