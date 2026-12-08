Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10185606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D6UCuLAg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A468F10F9FE;
	Tue,  8 Dec 2026 12:01:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 499B210F9FE
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731280; x=1828267280;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7pgtKRWiAkDSMyBru0/HjlDtaMMbdRxxR0rPs9EpyUk=;
 b=D6UCuLAgHVyF7U33iXpfyqeeHBM56QrETtZQhYC28X17SBD/8deBGa51
 TKQZsnsHSDhyZqD3nn3ylatUyBWs5s1vur7Tri0oK/XP5nLYRYjGWuXn5
 SOxCCyQYOkf9+3+EpDxTEbq1Qq4nIlHA8AdXmZa6tRb/h5dpA75nz4nQn
 iXjRwOiSmYDuItCexR7kl8O+VFpz1pN67wJLgWtcPIXhegBlYFqZywY5z
 qzxl2OLffXcmvexxQWp57U5ge7TkNn2plRCDwz0WJCqorkOyP/8cB3j7j
 32TNAfAt2Kwg/+Myp0e4fEu+cBoxpGek4a0+eV2WWL7VYPT7tPouzY6Jt Q==;
X-CSE-ConnectionGUID: jgjGFoZzTHWQue/8yyAVVw==
X-CSE-MsgGUID: OrdViywKSmS5ZnizkhCymQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5537023"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5537023"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:18 -0800
X-CSE-ConnectionGUID: kLhoHc+YTxiIUUYjiAwAhw==
X-CSE-MsgGUID: opfveMqwQzOdbrulcZBxdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14999375"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:19 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:18 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.68) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WhU9RbuBl25zlEezADcM/+gtgD8U5FPU4cOVO5GqS9aMjj89rpZX6NCSmBMPMFuloKUMQ9YVbE9X0P3KbhxAMISA391Kn1LG/RxsN2dCG7bXwFuz3tJOTtRBoppbJkNAtY9K3jLxHKyQNZTiJ30njL8+M2i8aVYO3ntnTXVgyr+WuxWHdMjzii+VrX9cKdkUx7UtBCSx9SSHygQoYPF+SbKs46ACaM0YDszENomifiKBuG0K4ulF9zt1JBqsPipv66gX+O5mFStaYSL0HQw4Ltez3+LR5/mUOvwaAfMaxcTMCGHLkYyJ1X7YM0+nOiJQ5b3Pr4id6rb6MnencfJ7Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7pgtKRWiAkDSMyBru0/HjlDtaMMbdRxxR0rPs9EpyUk=;
 b=Irbj0nK/lXuLJvY+esk2708JKDZdSmRdWf3w6a/oTzahm2GMI0C3WuyOtZjuUY/giydG0LVU0kAmvs3S9L+j+7podwRHG3eyDnu1IaOHXV0+D/UaATlbBODSvUdtKgHJVlu0X0LO2ZIaxFUhF9ZSEQ6tm30WgKl8WILG3UYUE7GHOO0lH2ajLFjz7ktzg4NgU0DWwO8dGVG0BzUita8rSey3wpr14szJEJZyxPwiiHQzJgGpl1mF5dQ/nQgf2qEfgC8px4/QP8z4h6DM6xKx5ZAy9crfw8Tw9GBV92h9m7l2hpmmq0dj4/XpX/ES78UnJ9dDAB6gElelvnw3ufSstg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:16 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:16 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 19/25] drm/i915: Convert _wait_for()/wait_for_atomic()
 to poll_timeout_us*()
Date: Tue,  8 Dec 2026 12:58:35 +0100
Message-ID: <1f7cba5f35eefd0ff68a60e12655599d3015d252.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SJ5PPF8F93806F5:EE_
X-MS-Office365-Filtering-Correlation-Id: 7811f7ad-7bbf-4da4-7e2c-08df5522aebc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: t/xbTUlSbgIz1s3kLvD1mVaYX2kGSDAumJnpb1zmAgd2rHfK9lqMQKhq76kDaZus4kPypm5s1pm4lq1D6zqo4s+VYFTTlWJkk61onn3JVBNOUhln515GjlWzrnliVqkfxSheln3vuxCaykmSYK+xYGhLblPIYYEpgfescxuru1X89dGxylAfooBwB7KMGVNC75gwR/dioUsiQfD0h1OXEYoMXXC09xHa1TuafOSR/jogo/Ri6dOAzbbIM+oW31b4EB77ubHAXjGfAKqhmDspAAs4vnjbU8BPxye/VShra+p15uSMyUNI0qK9Qh2AWBGSJ32kCquTpeWKTW+MFNdF0wSxyIIG+hrcBCv1qHqLrNqgHAqcHYZ3uE5MivqHC9tTswHEeLP5/MdbW0D9cB7h5OK7tsL8C8SE5d0PzCAQ378wdbjugE/GalCabkqiMMSGo3yDiU6PZcEetHP90QymE3pNw5f64c81Hyw4SMTcm7VpB1mY+T0EuKJ4nyJUY9Wvu9qbCxxetD+V83YCRD9lKFQI+W3Xtxu+0jO3nsTFPi8DGIxGwYG9ind4ZGdk61925W/WeUqOvBZXs/52O8kb/seSWVFQm/LoEsZFY7tsnKJWM9u8FG9gzUyDjS9Ih+9+3ttpRPzKCooC/7VI2HdFBQWQvXO0useYqTNTy+saWls=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WTJ6WS9TYXpiWUNnS2VaVm5tSzZ1NFVXYzJKbVJqb0ZsVHVURy9zSjdBNlcy?=
 =?utf-8?B?YWdjWjJsazNzN2xIMUFqWU1kVUdxUEJtS25Oa2pHZlkyN3RjS29IeDh5bFkv?=
 =?utf-8?B?NUxaeTM5SWJmSForeXV3bXltUHJpd09nRXEzeDFqWHBhWGZ6SlFqOElSWmRP?=
 =?utf-8?B?blNKRDRGM1RUTmlnbDhsdURUQkRsbitISkQwSzZrSEREWnpwSEtPb25KeDc4?=
 =?utf-8?B?K0kwWWFYU0NsVllWYXRESklBRUN0UWZ5VHA0a0pxMmJFcGZiQXQycE5Sck9V?=
 =?utf-8?B?dG1XOWloQ2gwWHFvbzZpQzZoWitqUTAyVnZMdE14aGtHMm1ZVUZ3dzRMK0xr?=
 =?utf-8?B?RGpIL0RRTFN3L3JpWVVTMmZwelJDV0pOUkp0bC9mZmR0ZG1uTVVSenR1RGVE?=
 =?utf-8?B?eDQyNEVBeTdxQUFsZWdXMGZId1JoV0luV2FYOHNCU2ZNYnFsRVNJWnE1dm0v?=
 =?utf-8?B?M3JvM0Y5eGxQSjF4MkRJb2RDVUZsejQ4UHRlSTE3N3lHMnZ1UkZUR2g2cUFs?=
 =?utf-8?B?OVAyVjdRakpXYzdhLzJXSkx6ajdDVUFsd3JMSjd3SVlvMTFnWGlOQTA3NGVk?=
 =?utf-8?B?eDdqOGt2ZVlmcVJtRVRCek0zRkNIYS9aLytYbVFzYlhYSndkWlVFV2pmb2tm?=
 =?utf-8?B?eEFZU1pycVdrMHlFR3BXMnNXUUdCcFY2bGNNcjl4MWJBYS9jNzhXTXVUcHZy?=
 =?utf-8?B?eG0vUmNzWmtuWXRmMEl4MVBjK25BTW1NaE1yVkJKR3J1KzljQ3pTY1FwcUJI?=
 =?utf-8?B?b0RoQ0hUa0xiVStIQTdnNnh3TXVSS202dDRBWnFERzYrbmZDSGpUcmhvalVE?=
 =?utf-8?B?b2t6ZFQvQVhVakVPOGVrbGxVeEpXWFFtcHdSaTJISUVwVXFXeXo3U2k1ZlZj?=
 =?utf-8?B?K2tkb0s4RTJNeWdEYVQ0NGRlKzYveGhUWkxvUE9QOU5XbXVVUnJKQ25McEY1?=
 =?utf-8?B?UkxISERpdTJOTFVSYW1Wc3pyY0RGR2NwZ2FqMkpDbWd5cHBIM1o1UWF6K3hm?=
 =?utf-8?B?b1NpNEx2NGgwQVkySW96RlVSWHdpeGh4bmVBOVNKNU1mdDBxblhrZTdVY3dy?=
 =?utf-8?B?a3l6WDQxcC8ydXlab3hveW90MmxuTnJFNWE2czZrMEFZRTV4SHFNRXdRV3g0?=
 =?utf-8?B?OUgyWkhxczh6NjJpei94bWR1L3pCTDFlUWhuUzhKSUU3U1lieTgvVm15eWlz?=
 =?utf-8?B?ak5INDc3R3B4YkFYd3VnMklvblkxUldqSG5WSHhJaGEvZFM3SFBwSTd5WWxh?=
 =?utf-8?B?ZTV5VHJtOGFNaVRIVlduWkpnazNmRENheXplV21vODVuQjRTamU5UVNEUUZq?=
 =?utf-8?B?MlZoWFU1dVU1WXpWWWNqTVpESVl3ZGxubmZISzhqSjlDQytZMFFKOE9YUzlN?=
 =?utf-8?B?LzFic3VTZm5heDYwb2RSYmhoMGJwc0ZzOWVzMENHd2VDa1pGQjduQ2lwTmFv?=
 =?utf-8?B?NGtDemdiT24wenNFT2FMamljZWhkNVk5ZVc0bXF0WUhkTnBkUEk5TER3UnV1?=
 =?utf-8?B?aTNtN1V5dXBIWk9TdE5VRUhFaTM2SFNyRUVuVFA3VXZvWWxmZ2dvM1F2RVNs?=
 =?utf-8?B?UEw0cUg5TVJiYU14ZkF5RHNWZGRackFpbmFxSTFHSUNLV2FoY2dsM0RtMVlK?=
 =?utf-8?B?Z0dXcENPTE40RmYzK3lHbGVrNXlMUndTVVEvWWF5dFFnbkFyNlJGZHZvSzhi?=
 =?utf-8?B?Q1VBaUR2UmxLS2Z0NHh5bVpJNHV0aHI5TzFhS0dtRmk4STRwbjFzbW5IZGR5?=
 =?utf-8?B?OUJSYjVNYWJBMTIrTnpmMTNrZFcweG9BdnRRZTBkZEIzNDd0TnFMODZOdkpr?=
 =?utf-8?B?VHpDYmhZVi9tVDdyckFOcHdMcWx6dkVJc1FEYUxVMHBxb1BaREhYZWgwWnNv?=
 =?utf-8?B?dmJmak5NVmsrdkdrOUZ6bExTTUc1T0VDNG5iZEdzMjlqYmtQQVpxdUMrTndB?=
 =?utf-8?B?VUdBU0o2UEc4aUwzdEs3NS8zYWhjOUg1SWcwYXp1UEVvaEU5dkxKNU4vMUNC?=
 =?utf-8?B?clNSOE44Tjg5WGx6TU5PeG9LWmVHTjhtU1czUGJUOVJ3R1Z0S1NHS2pxZjJU?=
 =?utf-8?B?V0VQbHFEM0Z0WXJPR3BOa1dLUGUyQjdubXVtQkRTYXY0NWtoRDF5K1M2ZnRB?=
 =?utf-8?B?VzZDV29iVE5vOHBZRlI2ZHNOeGRBL0RGUWNyUk43Mm42c1NwNkkvT0dNWTVp?=
 =?utf-8?B?WnYyVFJnb0JPSnNnNVpRaVhHdFk5VlJIZExNaXVxTlRRRmErZ1dOc3ZDSHht?=
 =?utf-8?B?clRDZjRMMXdBSnBGSE9Hb05mcHRnUUI3Q01wMXhuckVQZmNjWG40bk1BS0xH?=
 =?utf-8?B?K0JWdnptYm9xZVg5WHVtUXI5ZVIzMVhOTHdZUzRadmEwc210MDRYaGtlbjQy?=
 =?utf-8?Q?HfzCO76oKzFXC0Zo=3D?=
X-Exchange-RoutingPolicyChecked: UuFmOOfgY6R96OeckXrNRKu0fsUqz4cR10Pvfi5VrotTLHW9rGSTsCtUSJjVgjdTyMUTena3sl19AKSZUPB82L2Vpz+1E99c0NdJBPj/L8nbRqQqsLN/zbbOuD6p0lK2xKEVom2yhrApfPRB2A1/DzWTxks5gN5Ax4YHfFkQ9uI7h7NYMqkWMKwccyoe1bnt0Mvqg1xztVm/jxvK6dRDm5Z8l5W4HqFts2XGyTuMjON+KAh4eUPmjNVyKWq7HxyO/xVLpxfvxTzrlPZes6h4lQJ3C3JkgKpfL586iCpxRQsQv7caMmgZHFNtMIHc8Y19FYWYwjYrhF7JIh/KM7sftA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7811f7ad-7bbf-4da4-7e2c-08df5522aebc
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:16.0018 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dZWHI9e7DDFc9gLQG2i7H0TuyVTnCTaZ7yZRxo8ufMc4cvetp8aDEiTD7PVLFpHQt+cbcPuIwC+Ff1WYX1ntIwdXkW/fQvTusny1YZ50O0k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8F93806F5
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

Convert the _wait_for()/wait_for_atomic() calls in skl_pcode_request()
to poll_timeout_us().

The sleeping wait used a fixed 10us interval, which poll_timeout_us()
passes as the upper bound of usleep_range(). Use 20us to keep the old
upper bound between requests.

The retry with preemption disabled polls a slow PCODE mailbox
transaction. poll_timeout_us_atomic() only charges its udelay() against
the timeout, so it would run far longer than 50 ms. Use poll_timeout_us()
with no sleep instead: it busya loops like the old code and bounds the
wait by wall clock time.

Also fix the comment above the priming request, which named _wait_for()
and wrongly suggested it may not evaluate the condition right away.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/intel_pcode.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_pcode.c b/drivers/gpu/drm/i915/intel_pcode.c
index 1c9d1f413757..00f7df826340 100644
--- a/drivers/gpu/drm/i915/intel_pcode.c
+++ b/drivers/gpu/drm/i915/intel_pcode.c
@@ -3,13 +3,14 @@
  * Copyright © 2013-2021 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_print.h>
 #include <drm/intel/display_parent_interface.h>
 #include <drm/intel/intel_pcode_regs.h>
 
 #include "i915_drv.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_pcode.h"
 
 static int gen6_check_mailbox_status(u32 mbox)
@@ -164,6 +165,7 @@ int skl_pcode_request(struct intel_uncore *uncore, u32 mbox, u32 request,
 		      u32 reply_mask, u32 reply, int timeout_base_ms)
 {
 	u32 status;
+	bool done;
 	int ret;
 
 	mutex_lock(&uncore->i915->sb_lock);
@@ -173,15 +175,14 @@ int skl_pcode_request(struct intel_uncore *uncore, u32 mbox, u32 request,
 
 	/*
 	 * Prime the PCODE by doing a request first. Normally it guarantees
-	 * that a subsequent request, at most @timeout_base_ms later, succeeds.
-	 * _wait_for() doesn't guarantee when its passed condition is evaluated
-	 * first, so send the first request explicitly.
+	 * that a subsequent request, at most @timeout_base_ms later, succeeds,
+	 * so send the first request explicitly before polling.
 	 */
 	if (COND) {
 		ret = 0;
 		goto out;
 	}
-	ret = _wait_for(COND, timeout_base_ms * 1000, 10, 10);
+	ret = poll_timeout_us(done = COND, done, 20, timeout_base_ms * 1000, false);
 	if (!ret)
 		goto out;
 
@@ -199,7 +200,12 @@ int skl_pcode_request(struct intel_uncore *uncore, u32 mbox, u32 request,
 		    "PCODE timeout, retrying with preemption disabled\n");
 	drm_WARN_ON_ONCE(&uncore->i915->drm, timeout_base_ms > 3);
 	preempt_disable();
-	ret = wait_for_atomic(COND, 50);
+	/*
+	 * Each request is a slow mailbox transaction, so bound the retry by
+	 * wall-clock time and don't sleep or delay between requests.
+	 * poll_timeout_us_atomic() only counts its udelay() time.
+	 */
+	ret = poll_timeout_us(done = COND, done, 0, 50 * USEC_PER_MSEC, false);
 	preempt_enable();
 
 out:
-- 
2.56.1

