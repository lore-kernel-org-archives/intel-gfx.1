Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FF7606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AO7PR1ik
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D467112324;
	Wed,  2 Dec 2026 15:42:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D6161122F8
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226136; x=1827762136;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=n7zJa5AGtJPRzAbKXrmEyNPShodA/fSx8ZFhC5l6duQ=;
 b=AO7PR1ikinl9QSZMs5Ov+O/7qs8zf+WmFrfbX+Y2rFb3vqmfP0+71iId
 d1IrnncoKZRq2zVaVhb0JE6jQf4JUqw7uKhPCbPzCCVzzxw0U1Pik2n31
 dXATZpruWKuQqboBLwaN5MPmvKAu9U351HOH7vcwOd6Im2ABgIwF/dlGq
 DH5flrRmCA+mlW1ZLMa6qVaKqBBSo0MCo7j+7M/5YDDtM411vrv9OH1Wv
 +bU7vYOniFs3ms9K9KlXUQZuPGCEBptz/xflN/DSVj/H+9q2oPuem0Cx4
 m6is1xFxkGuP+7oXl063FJHCm4CH9AaHx9wgy97Wl2P/VWcbQicJPTAwM w==;
X-CSE-ConnectionGUID: /ohGWql1QC+cC/5pAkLztg==
X-CSE-MsgGUID: XJo7QpZDT+ylVWzUMvTfrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5071650"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5071650"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:15 -0800
X-CSE-ConnectionGUID: /WmxMf4lTyqhmJ9ny3AzgQ==
X-CSE-MsgGUID: wKVRBzAjTrqTdu95TtRHpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13939666"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:10 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:10 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.64)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V4/CZ211xao0HjM9b21n9Iqt7o3hxQg8w4+0tSh/2lfdvJuRU2IqjvnC2qyP+sXngbgX35s5IF39egdVPpPOMC+3BJ3ghBQU0bOCPX/fzpYLItCekZE/iIeklOkBzmx9WRiMON8IIsXsMv/6nJE4dpQNc+PUXAqTdpdesBJ/NhlK/drJxR60CTyXUVOz4o7hWB+FbxjGGJAExp33/G5JI6G0UYuDYDi7krn+WDtG3WJdTH1RCflkPpto8ICsabuE+fWOCdG7T6ROiEIVeCZA/SSOWO8aDNLeyDB0/DejPhPEyvID4eJj0zIdPy5k1zd+yXRMcnHlOBgOHPNKnrcOBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n7zJa5AGtJPRzAbKXrmEyNPShodA/fSx8ZFhC5l6duQ=;
 b=wvZJdsTEOzcjtPz8AyVIOysilzj+jk+kmejkjFU/k+G6RjxE+v9Mo1s8E0p+B/QND8TVmyE4h9CkX/Lhbvd6Uz4qptZpOQbOjCkmeh4iBTOJT9Ve/PoZeQFqX7NgIzuhrrQfLkIcaYgsVKi8Xnm6AFzKaL4mnirU/aoKoXntESZtRRbWRoZJteLHqNYYMBzmVWoLDLASjVPJpyMW+u+ZOEHcUs++NrPOl4qtYLPfW33v4WTaC2BCQRWsLdACvVJDCLlq0+3YXN5C5FUi9qiQLcfPY0snzlSsdtsQeLA/azr0UarjUc7aYoFjRY8HOjE6M4oObhcspgDLORweZ1Ohtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by IA3PR11MB546668.namprd11.prod.outlook.com (2603:10b6:208:620::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:08 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:08 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 09/25] drm/i915/gsc: Convert HECI packet submit waits to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:51 +0100
Message-ID: <b91faab3e75964efa8178d4fc4a80095741bb431.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|IA3PR11MB546668:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f8a1090-8b87-48fb-e1f9-08df508ad2c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: Ex5J3tcy88fG7d1CL4gkhwsSib5LvUWfcAfJ7CZzOWzRZmQwiCl4EgqwyYTCNpHknrqMBK8w2+FF7kI3vww7+wU8Nrbfe3I6zPStAJ6ZlgYiIlfbz0miUfb0P9ea9RZXmYVfFCSGDzBUFIw98xdXSHJ4lIHkva2/sCTqSZ6fLcFOFjcSzz1nUfP+Y9tvphsklEjo5GYZbU6V0XAP9Txscc1USeT4pD5ggCVpPy99zkoB1FcLXUEcdCwS4haO+UF0p5rMrrbWLetvqo9MgTJonU/7IunCOINhXeFq0ZJwurOmzjY5l6kHtDezc7iTpTyOt96rJzWvNn8kK73pRJmzHjKwedj2HfSkuiz69EAmfOBbFAorKz2QjvfmfC6itSxllvGpIFMbNXrltdPx02jXQgWFW+Zfj10gClBLoPsaWkVkEZKA5WPI02x772DVLSnp+XyXjb9EpiP+V0ReEGixWEyKg6OEuyh3bHTMhaNl6Wts3etE/8alJu4Abc7bCwCEUfS9IOMq89O7Yz+yHYGrSL998e14bA7PGLABa4pe60R1q1aSUDOM02ISCT9akx7p15Tcrv15pvtxpBnV2rDqwKfpFAJq7q3sV7c2JRjo1HHcth/Mq2Nmj5PWLb4z5ykN2z2VZpLKrwvPFKEd1EAFgO+bry3c9N9i8oV59p79rcc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SE1abzBsOWF6NXh0RFdURG5QMlZ2RDJpcTUxS0hINEpKSEZHQU5TV3JwaUd0?=
 =?utf-8?B?NktPVDJNUFRhTjA2Vk1qd0VLNDhEdisvbW5yZW9QeDJNbUU2STZ0UmdaTWpC?=
 =?utf-8?B?YVR3YU01SFBKVElLMFZTOHlFclIvdWlIWU9jZzBGYVc3VWhTcURBVE1PYmpn?=
 =?utf-8?B?WU1IbW40ZFptR3d6d2prUnp6V0FrME04QTVIZjBJd1RkMnl5aE42QU1FTVVp?=
 =?utf-8?B?MG5NRmtmOUZpT20wOC96Q3N2U29nNUtKSktucmFpcTRQVDI0ZXZlQTVMUHhE?=
 =?utf-8?B?NHYrYVV2Q0NveXNiV0VsQ25wTThFTW9TUVV1WnZmeXUxenRDb3BDRXk3RkQ1?=
 =?utf-8?B?TXJTdUJJYVlkZmZ3OFhNU3N3TVRJMEdJQm54ZWZPaXlXb3kyc0NwRGltNEZq?=
 =?utf-8?B?UWgzMUlVRXlaaFZYRWtCaE9NU2ZvVm1kOFkxKzQwbVR6MG9ZOW1iOHkzTG5V?=
 =?utf-8?B?MXdWOWJzZVlCcVdnTDN2Q0s1a3BYTnh5VUhpNXNic1pxTVZhbEZrMTVuUk5s?=
 =?utf-8?B?TDU2bnlFNm0xREEyWXd3WHZVK3h1d2tZWC9wWUR6MHYwK2R3SnlyVUNWeGRi?=
 =?utf-8?B?alkwVXVpcFk0OEVNT0k3ZUk0aDJJZ0Z6cUMweVJ0ZDlZLzdqaytvNHRGeFdt?=
 =?utf-8?B?cjdxUTBER3BIT0JOVFRpU2ZIQUlBQ3RRMW1YMkxsSytDRW0wL1p5akpvVlYy?=
 =?utf-8?B?WGNud0VGU1hlb3RuME9OaEczeGRiU3JxajhRMjQ2T0ZRRjhSMU9XM2FSQmhD?=
 =?utf-8?B?YmJud2k3RnZyNW1MMjdRMmVPQ0NMZGNSQTlySld2dkFUSk40djM2cHFRRVNM?=
 =?utf-8?B?WC8zREFqVmtlZldvREVRd3VsVjlqc1lURmxFd01UdEQxYWVRaVBTbFZUL1Zl?=
 =?utf-8?B?bWxVdHdueU41K0MyQzhFdWNEeFIwUTdHeS8wZjFId25rQTIydFAvR2prWXY1?=
 =?utf-8?B?am1QazBIZlBuZEgvZGhXMkQvdEwvQXJxZTBpMURIZkJlTWRqVXU3cFhSb0hC?=
 =?utf-8?B?bG9MaGxWdUoreUk4MktPa21ZdHN1SnBic2oxVnJWbkdyNjRsYzlkVm5ZZ01s?=
 =?utf-8?B?N1BYWjZpMmNjTWRMYi9OdTQrN3Z2RXNvZVU1VCszNkp4U2dlcjN6NjN2M09G?=
 =?utf-8?B?c3dJbWl3MlhuRWc4dk9iUHNmSUR6MURUcjBXWWRITjVRK0E1ZldLMzVOTlhh?=
 =?utf-8?B?L0x0ZmJ3KzVzSWJEcXVFMi8za3NFTEhJSW5mYjF6YTFTa3FEcjlraXF5K0Mv?=
 =?utf-8?B?ZUN5RFp5UWI4YzlXTjlxZ0NQanVwZHY3MTFqdVdaM3Q5OWZrZzVaUzFqejd6?=
 =?utf-8?B?bjVLUVcwbDUrTjY1d2JzNzQvV1hTTGkzbHNMOVpUTXlvUVRvRG1GWW9HcDlZ?=
 =?utf-8?B?dURaQWFtdFBmYUZ1byszREtIS3RBOXhhcWhkVU9rMkNCK1Q3K3RHNTFpVGFk?=
 =?utf-8?B?blpLbnJuMFVtSFMrRVAzcGlqcGt3azRqei81cUVFTjE2eEwwV0tNa1VyREJT?=
 =?utf-8?B?b3lBS1VVbDJ2b3JybVJtK2ljSWZ5dHdRYm1XOVJSZlJyUTVTNzI3U3RZYmRw?=
 =?utf-8?B?Znl0aGNVbDVlYUhVZDhjYWxGaDVCVzBraFUxNHRWNEs1ajFtQzBzTTM1Z1dV?=
 =?utf-8?B?MnZoY3c0ZVVpS0d6NTF5Um5pZG9WcUtCUFhOeUNmWTdIMG1UVU5SM1kxdkF1?=
 =?utf-8?B?U2tXMVBrSWl4OFFnY3V4Q09hZUQrRS9OdkIxcFZ5SCtOM2h6TVFwa204TnhO?=
 =?utf-8?B?RVJJMExpeFZnWHhpamVVTGZTUXZNcXNQY3hqQjc3NkhvSmFqd0Y1clN5Y3Yr?=
 =?utf-8?B?VVUxNXExdTlWOUZrNkFaTi9vNHdsQ1R2SXpMSTQxSzZFTFZCaFZXajcyR01l?=
 =?utf-8?B?VGpvN2l4MjYyL1JqN3N2cjJCQndPRmdvWSsxUk9QNFV0Mm5UMmV3V3VjSFFq?=
 =?utf-8?B?cldsV2ZBTXhMUG1oSFJFY01uUlMrVEhMc2pMUE1sOVZUc1NkSkFVSG93OEJQ?=
 =?utf-8?B?TC9aNnRSK0QySzZGR3JPaE9uMGJUNC9JbHFDcDdHZVd1K1NQYTFCRktkQS9F?=
 =?utf-8?B?VkFueEdRYlBtLzBXS05mSnlOTk1yMW5US1FYTk00WTRWV3g1alJWUVYyTi8z?=
 =?utf-8?B?RCtSOC8zdlBKZklFMjdiQTh6VnNOSXZRNGFEd0tWdDBmTEZSSlF5YWhTbk9w?=
 =?utf-8?B?amNUZDZFdEw2bzRONUg0a0Q1UWFsM1NJTG5YUjZrbTF6M0haRlFYNnQwMzZ4?=
 =?utf-8?B?MnQ3U2cra2EzZE8zRzZLd0tIVnZBTzJaMDY3ZkVSU0xscmFyL1VxUWt4UHZT?=
 =?utf-8?B?S1lDemxEMHB5U2NFOXh6cVNYUGRDSi9NSGMzejVWTWFoVlc4amV3ejFDVlBM?=
 =?utf-8?Q?7qgz6nX8AtUTAxOg=3D?=
X-Exchange-RoutingPolicyChecked: NNAcXPI6tmdBifPruu3U8t7Is0EW2TZVAykSS1z7jBm2gjR7cloD8u6CxZLF8wnMw5v2B/1BuRhw2JKokSb59qh6wIhEth+ce8sY+LfaXGC7FxaD8ZhUs8WHzdTrScRka19dyBBVAQy5Jvbd356iEFgmxVGzmKVPdAYsA9OPnhocmMKV4PS7J9fw5XooyfjGgfOlzaAo47vEkPeynq6VKi14T7VNGidx/3JgxGYaVHTxhLrtXxAlqvahS11iYzcw8y6lze4ZKDayV6iRByeoJaal/uLaG4kwtDNNX2RWiDINKiQInZJBRwM0chFzVQCB0iTePvJn8tGEuSfn7SeDBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f8a1090-8b87-48fb-e1f9-08df508ad2c9
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:08.3402 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w/tiOLWhByDuw3kYVd9suUjE0t3eZBPOoYEGQYOSLB4MaIMi2KQ1hsdBjZVPHxIPYjtxfLtUQ7bh2aOdJBdlY/CAydMwOeaTHNU+5DOb4bo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB546668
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

Convert the wait_for() calls in intel_gsc_uc_heci_cmd_submit_packet()
and intel_gsc_uc_heci_cmd_submit_nonpriv() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The waits are 500 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 .../gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c    | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
index dabb870dcdb1..68bf74ab0b9d 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
@@ -3,6 +3,8 @@
  * Copyright © 2023 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_print.h>
 
 #include "gt/intel_context.h"
@@ -11,7 +13,6 @@
 #include "gt/intel_gt.h"
 #include "gt/intel_ring.h"
 
-#include "i915_wait_util.h"
 #include "intel_gsc_uc_heci_cmd_submit.h"
 
 struct gsc_heci_pkt {
@@ -90,7 +91,8 @@ int intel_gsc_uc_heci_cmd_submit_packet(struct intel_gsc_uc *gsc, u64 addr_in,
 		 * Start timeout for i915_request_wait only after considering one possible
 		 * pending GSC-HECI submission cycle on the other (non-privileged) path.
 		 */
-		if (wait_for(i915_request_started(rq), GSC_HECI_REPLY_LATENCY_MS))
+		if (poll_timeout_us(, i915_request_started(rq), 1000,
+				    GSC_HECI_REPLY_LATENCY_MS * 1000, false))
 			drm_dbg(&gsc_uc_to_gt(gsc)->i915->drm,
 				"Delay in gsc-heci-priv submission to gsccs-hw");
 		if (i915_request_wait(rq, 0, msecs_to_jiffies(GSC_HECI_REPLY_LATENCY_MS)) < 0)
@@ -203,7 +205,8 @@ intel_gsc_uc_heci_cmd_submit_nonpriv(struct intel_gsc_uc *gsc,
 		 * Start timeout for i915_request_wait only after considering one possible
 		 * pending GSC-HECI submission cycle on the other (privileged) path.
 		 */
-		if (wait_for(i915_request_started(rq), GSC_HECI_REPLY_LATENCY_MS))
+		if (poll_timeout_us(, i915_request_started(rq), 1000,
+				    GSC_HECI_REPLY_LATENCY_MS * 1000, false))
 			drm_dbg(&gsc_uc_to_gt(gsc)->i915->drm,
 				"Delay in gsc-heci-non-priv submission to gsccs-hw");
 		if (i915_request_wait(rq, I915_WAIT_INTERRUPTIBLE,
-- 
2.56.1

