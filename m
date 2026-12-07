Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7413E606A321
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ke0FN/nX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 164D210F30E;
	Mon,  7 Dec 2026 12:33:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C285710F307
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646815; x=1828182815;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=jkkH3Yf5ZLgXaR17IZPlx2dG+NY0ZBiOIbq+5DCLx1E=;
 b=Ke0FN/nXffPmm4sMKDBGQfKaZrBr2JQeaKdfYGIyoR9txpx5w6mIL42i
 zZK9njAMwRveNR03zPa7C9FPyCaEy9/2EZYf91zuIIOqp5ZXaY6furQgK
 Txvq0kBDf6pb7uREdRWJravWVBEoQ7ME1hK3dUCOaWvDsZwjpQngDz0Tn
 c+BUuTn6d1JAQ9Si10evQMiARkTj19zCvHLVdJ5RTE4JYypFM4ofAje9y
 QwLygRf0exA33xWoeDiRZDerNTYfIlEh4eNWk8F4L6m4RbBliOe20NL0G
 v/zc7cxyTnAKYb8uplbjj5LSGmJjE1j30nIgXFF5s5f3dr85z/jrMu94A g==;
X-CSE-ConnectionGUID: lqGmMU2tQ9qUI72V+HkK5Q==
X-CSE-MsgGUID: k+oh6oChSju0p9hWWO8Ozg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630281"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630281"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:35 -0800
X-CSE-ConnectionGUID: k9oT35cWQ0KtoO5oycOgNA==
X-CSE-MsgGUID: 1i4O7wT4QAGE+11Whn3Z+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937082"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:35 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:34 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:34 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zM1n2zsiWOj44IJzXVT/wBLOvTgbUlj+RLWCw+uAUnohDHuFP3IMonKHIz3fcesmBQj59tqgsxy2bzvUttbD3CZU5Icje07FY3L6ViWTFo5ofqcRvF7Y2vMbpbDQxhJzi+RuX18dYeQ5AR5w/LyAw7Q/YmdaFnXEKjtkQrRFmC6MWbzIfxOJMOymeqLdVWWedYpiT8gszjmKu8Ee8imlWmUfGpCb/dQ2aiGzChVjSK7ztjgKr0ZXTzCDkec4Avod+qWv+wmsaaDYbOapp1PMPeXDswBphHeBwpzop58w14BAGBOavfOXrr3QJXcnsNGoOBU+8Fqlf9MWHpN7Y8sDWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jkkH3Yf5ZLgXaR17IZPlx2dG+NY0ZBiOIbq+5DCLx1E=;
 b=bDAxdYYOfWs832vqJBdfntASpXcvaQ7ttAJqNBqAaGY4JR4eHa2p0zdbvBimN9Jdz5dxeh/6KGT7vb45y5cYjkwd17GyNoT71YWD2AvP8wHgMgreQ2Z7zL8pcjNXyX1RvGXJbZHAVT+xjNseL8r8Q5Lglxe8C/HMEtJrZNcIwSHyEkO4/oBuXKIfMCXFd2gA0F8FTpOnEf+qp4dQELOOfg+ksDnGGpRUrsEm4vhm0dItTjXEkQ9iL77O8sGcZ5mkAZoJIQkrXvwrdhpSkxQmnyw2cUMI2yXjqDWxiIrw2DgY1IvFPdsVz7+q8Ww/v688BDjSMSdxz9ArPNNTlMRpVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:24 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:24 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 13/25] drm/i915/gt: Convert wait_for_atomic() to
 poll_timeout_us_atomic()
Date: Mon,  7 Dec 2026 13:32:41 +0100
Message-ID: <9d1743a6bd8a55ecbbf0a57e7ded9fdcc6c359d7.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 5e29b607-ada1-4cd3-ca03-08df545e495a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: PlNhAh2pOwlMzEmxIC3EizR6jWRW18WOR1cVjiE32kmVI9ivxRNKqMG+v/0zOgp7r0QsHhrYPLbz8NsKBvSrgQCBAGOna4upOWtctWyMyalzAMEfRaX0t85vG2ivjbbbN7AQlRYjAbmECOmJPj9fAVtX+LfZEYgYGEtJ3Y1XcBFnRFga59CRklchfr5AseshV9PKfc2RCWDzOXnPd5goDEkMcYhPM+LVg/u4f+/g7JQLycZ+YMoOUQSkKwQlNONXWGkaTjCqb4CsSbmDq8hoaMKWc4SA+ciO4714KUGThDBX3LSqB8kfzDhJ85ph0m3NYCbAMYVOT3msURfshASEGSOu+/vm0c3VYVBLckV27xjRWmtn3XOMHSrwUpWBJGJGciXhCl4YZYaJUH+DgD3WDJHXmfDs4WCMjdlcHWDgSYOiI7Cyaw3E7zCxqhVPVKqERcnj4uGLWkwesycrjAfTHYBxABwzH3D8qS/26hIteHCdlDYhYCO1vAYxN5MFAclhTxoCs622dlKp8vdO8y/LfDCuRrGHFV4Zn8RmHXDnSsBP0V1ahjRexbB4Ax9/IZ5CBYIWswcrRsG3cIMd+fLuQ0CNOnNOr+tBiz1LjSOCJL8BFnQA9bST5sOXgDkJkpOitmKD1JLtHbTVu6il3wsPRe7s0UZSw+hfQZlBkZCRVcU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmFMNVVsUW05U25ZRVZqSzNIQTRNR1l1UFhzZ3I5V1o3VitBMGhrd1hHWjFF?=
 =?utf-8?B?c2ZkTlYxWlk2M1M1QWZSVUt3THFHYkJDU1lFSkVDQnJEc3l6b1JWQXJ4RVZY?=
 =?utf-8?B?WFRWa3Jxckl4QTJLa1BnYkpIOVB3dUpCMWpZQm12Rlk1c284dk9Rbk1lYUhN?=
 =?utf-8?B?NjhYUWpUVE1PMXZ2VWRJdE1DWm01ei80bXdyTUc3Ly9jbG5semNuRS9PK01L?=
 =?utf-8?B?a3dZRnYvakxWdC9mQjRMUG1KK1NZc1ZsdGp5R3o1UTNuOXJ4MzQzZmltR0Nl?=
 =?utf-8?B?dDQyTklKZ1B4QUxNd1BYTWt2cHJQMDltRFlWSWliRnByalZIR1V4TnF0SzdB?=
 =?utf-8?B?eHhsVHZvSmJhdndQcmhudlFiWnlNRndLY2xNaDUrOHUxdllPTGlRdFo1ajZB?=
 =?utf-8?B?cHNYVDFhVFhWaDcyM2l2b0c5MXZMYUhaSHZmTTlucFRzeDA5alJrMFR1ck5l?=
 =?utf-8?B?aS9WMjRCQ2JteFhuNHBvTjIvL25qNlViY0o2T0Z2NWlrQnRsVCs1Z2xUN3Rx?=
 =?utf-8?B?NUtrWnp1dlVaaGxKbnFCT0MyakxlMHFmYzMyczB6dXdJdnpwOEd4T0hwT3Jk?=
 =?utf-8?B?RWp1MDA4WFZjcGJ2dmdFZlM0WXRqVC9Ld1JKZ01heVFKdnBhbjQ3TE14dmxR?=
 =?utf-8?B?ckxEL3Z0NU9oZytyTTNkRUZxTnNHc2lpd3hmcEZRbzVnRkxaT3VnN0x5MUJ3?=
 =?utf-8?B?dFFQcmZvdG1wdG4vODJsWlkrd2Nua0RoZTVpc1NucDdjZitXQWlwRWg0NWI2?=
 =?utf-8?B?M1BNOS9ma1ZqL2hWelkzNS8zQXBCRXdGTFZnRWM2RFpoSm54NENuWnhHWWR2?=
 =?utf-8?B?Mll5OGFrdlR1d2p1a0NzTEwwd3k4ajUvaWgyY0tFV2VmT3NXcWlmbWpjZmZy?=
 =?utf-8?B?Rlo2NjVSRnFFUWZUODJiSzgrelBpblBmd0JrcHhIeTRUb2VMSVdBY1laMzJ1?=
 =?utf-8?B?UTdXZlpxM3Robm9JQkhNaXlobzZyLzRObzNvVERnbHJ3Qm1YdGpsREVjaDlX?=
 =?utf-8?B?UWZhZysvR1oxRWNSR3BhNEFDczZrV3NvQU40WmdIUFI2dmk1dCtRUzNTZWNY?=
 =?utf-8?B?VTdaOFlOY0V4dUlUY2JPTnl6eHdmOTNaN1RtT2EwNS9VM0x2OVRoZ3VpZnR2?=
 =?utf-8?B?Ylh1d3JhdVJYaERVenBSczI3bHZ2K0xOZFRYYnU2V0tJUzhpRTBFZmtTbHBH?=
 =?utf-8?B?cys1VGYrcGE0RkNuVWJaRElMVTg2RnZCQ2NvV2t5Nllsa3RNSzY4Zk1Dc2Yv?=
 =?utf-8?B?VmIraWtZRXFhd05INUJCTTZNY05jQysyaGZYYkFvb1ZPV1FnMU9FZjY4aWt0?=
 =?utf-8?B?UUwreUxPUEFpZ3N2UmtKc25lbkt4TlM3L1BrUVFTS0Z4M0tFbERjK3lscjVW?=
 =?utf-8?B?a0VpcWhFbzZnUmRoOERGV21XRldnS2xnNS9SRVc0ak5VNjFhWkllYU9RRitn?=
 =?utf-8?B?WG5jbEJMU2JnR21MQlFGZHVFN21GYmNoc1NFenRVaVdoVmRGRHRiMERwakYr?=
 =?utf-8?B?MEZCQ1BRdU4rSjY1REhyR1A2VkhDY1UwYVhPMFZoallCNHpXOWxHckRCd3Vz?=
 =?utf-8?B?UDlGU1NBVm9vbk1pdnlyS3kvbnBERzlIL3NLdjlYUkh0Ti81WlNVdEFVZkp6?=
 =?utf-8?B?MmV0R05zY1J6bGdWOVd6dkJ3K3hUVzY2eEphL3Q5Nkdpd3dCS0s1ekpZOE13?=
 =?utf-8?B?QmxMNTNyd1NsSzRsN2lERzBhWlRtMUxndmFEblhHY1puNkx5TGt6RHpOQ0hi?=
 =?utf-8?B?TUxBRUxFM0ZIMTBCalBieUkyb1ZMRkk2SUtKTlk3Y0ZpanZJMDJsMFVPWlZC?=
 =?utf-8?B?OVNTcjNOQkhWWGJZRjU4SmJqL0RWc2dFZExROTVpU0lEWmY1SHVia094VFl4?=
 =?utf-8?B?ZEJJR0M4TENtdld4WVIvNTdOWEVVR0N3RWdnNGZIdjU3UXErRUpRcjJHc1lk?=
 =?utf-8?B?djRLbXdBZDFPck9ZaVpFZnBLTGs0Qmh1YXp1VzdRYU0wUU8zNENySU9tblR0?=
 =?utf-8?B?azl1WFp1SHIxaXZMK2hSLzdXRFE2dnR2ckc3eVd6MWNWN0x1MnMwZjRQN2c4?=
 =?utf-8?B?c05JeXVsTWZTektFSGVXT09Dbm93Z3JUbmU2TXRwTEwrU1d1MmtmOFIzSTNQ?=
 =?utf-8?B?b1hPM1Q2aXpoS05iY1M3V21HZ3J3MEJiekJRNGVZOHprdm9wVjFHUjZnVmcv?=
 =?utf-8?B?V21VMWhPaVVDMWlhSFZjeGRFTkR3OWFROVdZUUhHOWdtMmg5QkJKdHdiY3Aw?=
 =?utf-8?B?TURlSDZpNFgyLzNSd3VzV3UzamJjV0lQbTdDUjJabFFPeStSQ2FGdEdVVDZV?=
 =?utf-8?B?S3FtZmEremo0ZlJXK2VmSURJOVZ5cEZQZ0Y1TEc5ZFU5N3MzTFBGb0d5MDBQ?=
 =?utf-8?Q?Z/bjsGSMiknrdS7w=3D?=
X-Exchange-RoutingPolicyChecked: DoU9r3aOAhs51M4BQ3RTdEPYjJPMTF28isItxnNuZqJv+QkIS4J+qAObbxk6lLqqaRbDkcZ7/R4frWVU3TtS5FJgvopNOdSNmEZH7k64r97aoz9UinWVejGIt/p9HOv/X+MmnvsySKu65fZuKBlFHwTs2pkPP4awfwTv96c0DkQ3kogg0B0B5AnHi7xNDQLlguE3mUg5eOMvkuNYAw70LzQ2EZWoFudMnyaQQmMchejzYOCBHm7oZ7fi+Z8kZcFz2Ho/yJxTG8rZsKLi70lDq5u4C9iZ4G+2L7uUXpGsBwXjInbxDwBj1Sqglt/nQr93TSA8FucoT79JE+mHBRtqWQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e29b607-ada1-4cd3-ca03-08df545e495a
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:24.5761 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: acG11z6qrarADVF1xVKGkXeCWFSTxbN8GOIz1vbRQQ0uTRKC+5GJmBzyu7XEljBRTEytwznWRfxjdwFrRIit7XQGvzB/DH5FXA6TvY7p9p0=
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

Convert the wait_for_atomic() in reset_prepare() to
poll_timeout_us_atomic() and update the adjacent comment.

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout. Each poll runs stop_ring(), which does several
MMIO accesses that are not counted, so use a 10us delay to keep the 20
ms budget close to wall-clock time.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_ring_submission.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_ring_submission.c b/drivers/gpu/drm/i915/gt/intel_ring_submission.c
index 064e7cce412f..571c8cd8a567 100644
--- a/drivers/gpu/drm/i915/gt/intel_ring_submission.c
+++ b/drivers/gpu/drm/i915/gt/intel_ring_submission.c
@@ -3,6 +3,8 @@
  * Copyright © 2008-2021 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_cache.h>
 #include <drm/intel/intel_gmd_interrupt_regs.h>
 #include <drm/intel/intel_gmd_misc_regs.h>
@@ -17,7 +19,6 @@
 #include "i915_irq.h"
 #include "i915_mitigations.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_context.h"
 #include "intel_engine_heartbeat.h"
@@ -359,6 +360,8 @@ static void reset_prepare(struct intel_engine_cs *engine)
 	intel_engine_stop_cs(engine);
 
 	if (!stop_ring(engine)) {
+		bool stopped;
+
 		/* G45 ring initialization often fails to reset head to zero */
 		ENGINE_TRACE(engine,
 			     "HEAD not reset to zero, "
@@ -369,11 +372,12 @@ static void reset_prepare(struct intel_engine_cs *engine)
 			     ENGINE_READ_FW(engine, RING_START));
 		/*
 		 * Sometimes engine head failed to set to zero even after writing into it.
-		 * Use wait_for_atomic() with 20ms delay to let engine resumes from
+		 * Use poll_timeout_us_atomic() with 20ms timeout to let engine resumes from
 		 * correct RING_HEAD. Experimented different values and determined
 		 * that 20ms works best based on testing.
 		 */
-		if (wait_for_atomic((!stop_ring(engine) == 0), 20)) {
+		if (poll_timeout_us_atomic(stopped = stop_ring(engine), stopped,
+					   10, 20 * 1000, false)) {
 			drm_err(&engine->i915->drm,
 				"failed to set %s head to zero "
 				"ctl %08x head %08x tail %08x start %08x\n",
-- 
2.56.1

