Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0461606A68A
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bgTuWLZ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B2B910F2F1;
	Mon,  7 Dec 2026 12:33:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A63AF10F2F1
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646813; x=1828182813;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ORQ5QRIehjBlkU089XN37jyGVGJKDZ6Frfx3lMfhzvk=;
 b=bgTuWLZ5KbiGMNf62SI5Yk2eoFsmb6qMDEeMs7mT2EMBWzzX/Sl2O919
 wimvNNQ45Y8ZCZLHzW9S2llMOQgbv7rAKjNB4vI61U6zRl4RAFT3i1mIE
 C/Cb6r3nEAQozoYd9UlrChwKAY15DMgzc7D9MB6u+cfKWrI1R5LZumUOP
 VPoKpboy3d7gTz5alg2U59rpZbnph56YrRwzWkDTEqZZrTYsYY/HjuNsN
 1lvup/FY76k+nk7AyUjiZej2j8t2todB4mlbUjLBMoB2G3q0JHjSTXaiZ
 DNAONCdlU1H6pUL4mHp3Re+yjHH1sEzxowolQqu2Klip+CurPOMTpukVT g==;
X-CSE-ConnectionGUID: +Ley/M9XRsOuPiewNYdYsg==
X-CSE-MsgGUID: GB/wPvL7RMy4qHHEyHag6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5657449"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5657449"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:33 -0800
X-CSE-ConnectionGUID: KQUt/0dLSmapaA9dZ60GKQ==
X-CSE-MsgGUID: oipDZOeFTBiYjcSagkPvWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14493493"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:34 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:33 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:33 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=la2HClsTOgbMmzLCzx1cM1FtFhbxCv3t2+X7c1J6ZWOIlKD4Du1TzOW4JYhx1O9yLB8bE2CRKVJymmoRzjc9FfgyngWY0uM8IJFuLfn4Co650IzFp/FmxDgXAe1AJJuISzjElrPYVHnNhDv3ihGQPEY0+nrinDq/+InBRNVo4EB8QUucNC/Q76xk+vIDeVqy+NYoPc0QQngaS9p3Wn38WKrQCLzOuxmGo5XDSl48HsS3NSZyfsQJkJ/Kte1sYzt5e+/R0RzC3qS+mjqy+0Ao3HZQaEAWppscovjWQkHfN+xOpPXOdzt1Imd+ieyDkD62LdEsm2j9Gg1rgnBOPTY/Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ORQ5QRIehjBlkU089XN37jyGVGJKDZ6Frfx3lMfhzvk=;
 b=A3Ew6mY6GXq23i57jqrgHExJsiyLjDge2if+6bE1ieOFJaAMjbW4oP8jYRc1X4H9DRdevZoP5p2NZN/g/PykFX1MUxXyYGzzHa9m4SBr11ImSa6m9lkuuVQVgKYPEdHhmxLLDPlnnHCBOZb4/+ID/RZf1lVH6A+/DbAsO/HbIRP8u+eTMoAvTChCYQaM3dcpZO84xeWxFRVmjVKz78ae4mJBTaAWBYJuZLWCVlbbfJ44Sv3rkGxNdAWN/nGp7HD7vSS+twBirawbet3x8krPzZzUp9kfHOfE21EjMUHzpBW5EZJI8+96jbNkGAOML0TdLEPEhkCFRNenVgxNgdLQWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:22 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:22 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 12/25] drm/i915/gt: Convert
 wait_for()/wait_for_atomic() to poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:40 +0100
Message-ID: <134a4983a5ea7f03660384a6317c3fc601e8399d.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: cbbf1417-4ddb-4e5e-2a95-08df545e4833
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 4gDhu/Ve/9UR4Ie9gEJ3hKOFm3NNwZWTWrc2agmx0vRswOnnougSBWVFNOxo1rrB3uFJFOUan/q+cxYjjSJV//vZEBz0/IFT3D+04+Xr8UDGgwBsBOql7dcpNGq/kPDbGatA7WqJw7JT48Eua9aduRiDBLRa++4pLcLJTofoAV5GmeSP+Bu+3eJ6qYY/nJbWK2MxaZXJE9EpYcIis6zRnPIRQ9Cma+cdXlilGinUgmpEUqBylGwQm53ehKYc31lI1N46RY91gm3jZUzSyNrNjbOFBq1cRyAhm/Yb+wUMUqGCJzZEGXO183u0UrMuU5ZFxMFaVv2ly0ucDSFuokeg6PUw9SEIH3y4hvSYwwgUo+dUVWVNYC3lHl+s+33zBwZM5Y2mF6OY5vAYI8Nz6Bllykcbu3/OFaGLLfO1709BNY204OPhi7QBbjlnvjA+AjAylhQ7JlqofxBTUea3zOZrHC9dGzyJ7IwLjfD7b0oeP3kcSnV+N7fQgyxodqPaHSqISBu9yUMpNJ39aT+HzgmFZc7OM1ZmqcqxshPBOYdvJeO727qwj8LwI7akeRXP7D8rzCaPyUCSq9L86aBaJE3NT/7KJDbh6e8MEM2zIeAI1JQ89dlSMsqMeNRTfF6sEmjHSNbIqlWLagRlY+2rwH9FGSQpTdzZ04Cn+bD5t7FKgsM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YW5XUkpjZlFWZGZMYWVRWTRUcmZpcjlWM2MrOWoxUjkyZHVDLzJ1QjBwSGdO?=
 =?utf-8?B?aG1WQno4c25zcFl2YWlLNjVXWUFXZGw2OFpWVXF3OTNDYTJLdGtBM25UN0xx?=
 =?utf-8?B?OWRpUXZTVi85TDc3MjUxZWM2THFIWHJRL1BtbEZDZzZJclorVktvMHY0aDAx?=
 =?utf-8?B?eDV5WlFCbXNkZVJscTA2UVNjbnZnblpxVTJ1UTRFRjRtL0JWenl2THlhc3Zz?=
 =?utf-8?B?dWxUWVhCSXg3ZEtoNjlacWRaOFM0Y2UyZmxiSVVqZnQzRWdTcndyVXc0S1hY?=
 =?utf-8?B?MXJuTXlOS0RBY3Z3VXpncU8vUThuSkpaVFZaWGs1dU5QSHJrbVJ3U056aWJo?=
 =?utf-8?B?bDE2OG1KbGU3VGZ5Qnd3dXY4OFpIeG9LdjliMWxVcHAvM0lVdSt1eDl6K1E2?=
 =?utf-8?B?dmZXby9DYStUT2ZXT0xxNWYzNjcyUWg5cmtCbUIwR1JUbFdFd2JWSHRQQmYz?=
 =?utf-8?B?bUt5V1VnOFNmZDZVQzdTeGpOZjZQczVhb0dibkpvVXcxWDRoL2NVZ0hHZHR1?=
 =?utf-8?B?NGZKZnpScEkzNXVZNW5TekxJSWxycWkxbFNETUJHUTVLaUJzcmlIb1RxUWZ4?=
 =?utf-8?B?MFoydGFxdHhBTUw4TWtsWnJOT0NsVDVTSjV2bmRZbjk0YWswTmE2Z29vT0RI?=
 =?utf-8?B?MDZuc1cyT0x5aVR5bFhncGIyY3lXNXpaVWIrZTF2MUtQTkYreHZwV2pLZm5N?=
 =?utf-8?B?NVdvZkppMkYwYi80dVExdHdoSlNPWk9SY2I0bWdOZzhuUVlvc29rb1BnTkxw?=
 =?utf-8?B?WWo5M3VxT1d3RWdVc2dnZnViamJaU041YnAydGxkOEFNc1hhWURqRHd2TTJk?=
 =?utf-8?B?dGFaVldvQ3pSaTVXbnUyK3I2VXNxQUp2d3B4bnRMWWJUZWxmMmZVdUpzTlh0?=
 =?utf-8?B?Y1ZYTHNuTVZqVTVvLzJTK0ptbHVsU3F0eTlWalZKZGJKWitoNW8vVWszK052?=
 =?utf-8?B?T0djejVJenJLcmFsUzNRaFczck5TMDVLdUkrZndTVktkMHN0dk1FME96a1la?=
 =?utf-8?B?V2t0dlpyT0k4ZGgrZjdaendQRjFFeHphR1BPZkJQaDNJRUFHZU5RV3VKMTdN?=
 =?utf-8?B?UExaNXI4Njg3bGRoTHc1RU5mbnVJTW5lK29ET1J5blNuZXpzL1ZNSm9oRFNB?=
 =?utf-8?B?RWhta29TRVRWQnRXcVB0VXZIMjU2YjY4MTZZd21xL1VUYmJLSUJuMDgxVEdq?=
 =?utf-8?B?ZXRYQ1N2Wk5FNHgxRnZJem9QTUVUb3lVd2RnR0VWcis4UGxsQ29tRjhsRlRa?=
 =?utf-8?B?RnU1Tm9HNTBxaTB6cXkwQTBrNnFLV0RqdWp6REdDd2VHNkJ6a3k3Mm5TTGRZ?=
 =?utf-8?B?cTBWUS8yQzB3TGRmTTFIaWFFaVBqdDZQNDNWZko2dHVoWlYzcWx1QjNhNldk?=
 =?utf-8?B?b1JlUzZ2QkRPSjAzRGw3VHJvMFNhaUxWS0hCRlJ2MWR3b1dpUUFZOEVRUTBX?=
 =?utf-8?B?SE0zRlQ2REx0Q2V1d2lUc3dvU2ZVbFRMK1Azd0FIclc2ZkN0RUhPVThubHZF?=
 =?utf-8?B?Z2huTnNCbDNlZkpDUnNFemQ0OUFnMmk2eXhPaXZXVmc0dTgyeG1aOG1CNjcv?=
 =?utf-8?B?VjloRzRiSGt4V2JERVlEUjA4a0lZMTdUVzBvcmRyNGpCbm9QOFNmNGtadWJ0?=
 =?utf-8?B?RGpaNEZmamluQjkvUmtuaTluN2dsalluV0FDRHdkWDh6eVZOWlUwYTMrVS9a?=
 =?utf-8?B?SVYxMDk5QXBOT0ltTkZQQVpRMjFVbHlmRFgxd3YrWlZxVjNyQm9ybjlidDNT?=
 =?utf-8?B?Z3cwbUJKTzF3RGpsZEJnVnZtKzVzcGUzK0NEWDJnMzliUHhNMTFNVkdKNGRm?=
 =?utf-8?B?ekh2OWY2U3dZZE55L0ZsWG1FaWtyM1Zvd3c3QTV6Nm1MMklHd1psOGdqU3Z6?=
 =?utf-8?B?aEFJQWVXZ1VRdDRIcmhxcU1GMnlyemt6d1VJS2xZQjZwV1FEVERDWTZwaVEx?=
 =?utf-8?B?YUNaL3FJYjZSZjZ2RXF4NUNwRHc4Vy9oMUl4aEJRNit4NlVXNjFnL0w3eFln?=
 =?utf-8?B?VWF4YlVNR2tIci9BQlZxcUpWVmlKWVNTWURoamhsV2Z2QzRKN0lsMXlVcWkv?=
 =?utf-8?B?TFJFeGQwR0NxdFJVVk5rVmR5bFhHZkg5Wi91YytIQmVOMTF0Tyt5UUx1NjFM?=
 =?utf-8?B?RkdVUkR6amdzOGdUVElSZitxeWtyTGNyVGFvdGg2ZHg5NldDU0JnYTd1Uzh3?=
 =?utf-8?B?VkZyTGFVNGtzS3gvUWhpTitvUGtzUkpvdjNkb1YwbVRnUnBlWXlTaUgwTU1X?=
 =?utf-8?B?Z3FtbVNRSHBOdGRuMFpYaEs1eDdkcjIxem1HQmtkMnNWOWkxSTVVVytFKzho?=
 =?utf-8?B?TVY5QXJSdTlEY00yZUtnK2RmME1mbnNMN2VZKytnRVJKZ2hCSzdmcU1CVk13?=
 =?utf-8?Q?xn5qa0JA8sBV4/UY=3D?=
X-Exchange-RoutingPolicyChecked: gJFZvVyxDQRch91yEEeQm4KW+OgJ4uKrsAXf93D7zz781+kcC7MgwQxxQbfsk0lHr6w0xN67RsUmJwEKNrocAa60Mgjti7HtxiUrPEvd3x5QyiMxWqcAcgtHHUkEffSA9MEOM14chdVOx2bgkY3tJulxzFai0fHGt0q8JQkUruYeeK0oiKecUnOaaXA7VoTKz2hpsARrB/Boe81uKDbUHJ7qlXBkThjxJMWJFFIFdypZ2BRH50LPS1UR3N+2XAKEcAz78fZtfo/m6k7ViGpKk45NxLjyS5iR5gSDil086SxeTa4QiawbyGG57+qlG/bc9ZGP16XAUk3ssypp18FwOA==
X-MS-Exchange-CrossTenant-Network-Message-Id: cbbf1417-4ddb-4e5e-2a95-08df545e4833
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:22.6128 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FeTnqZbJwlqbZO4mVk7AiLg7vgraWcIsYY+vk8jkz4L78BPQvwCSiureHtsDxn7b5PIam/JZ+TnWSkz58xiYvzePs/1lEzAcq/HUkSh/zfw=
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

