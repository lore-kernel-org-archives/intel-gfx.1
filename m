Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D687E606A31F
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n7rcC1oN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 657AB10F303;
	Mon,  7 Dec 2026 12:33:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0C8110F311
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646820; x=1828182820;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=GAJ1vz+7XmoL6/Y4Xs4srqP4TRS72qmxy0FHXeXR6uo=;
 b=n7rcC1oNFk9IxWtCJ4WyQa5LH79K6qhoLTgQN7f8oR/rQ8aVTuh2jYrQ
 tTZGYKGprG6KHZFqtYK5gnpquYwevfYijpgFzOlmR0Km/7enj9ou7k6Ou
 3uIXHdF9FmfIdnp7NmdY/FMMgg/25aHTt23MXWbYFvbKbQ24lXsIxRboD
 2LgMbxNfviZPOG3wJLeNXAMWugM0Wqwdm/qmdt0mDAvvehXgZ2S5HZHBA
 H66NvPGzMvbRZP3btSbKTycx+Oltpvy9bW57RHm6I5JBiFystSIaDOOIa
 On1FpMB0Uc08q5Iyp5OXP9ayluhB2hSl1yhqV3F5OSlxaxNAG7P5szQTs Q==;
X-CSE-ConnectionGUID: eorS2ludR16E4SCQZGmXAQ==
X-CSE-MsgGUID: dCB+Qw9bRfSRoVfdnh6UxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630291"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630291"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:39 -0800
X-CSE-ConnectionGUID: gUDhN5OURlSxi2sLlKIBvQ==
X-CSE-MsgGUID: IOg6utCWQ7awb4YfFZTV4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937097"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:39 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:38 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZJs7hubcevSbptmCIUXoZNRpB7SM7KicXROis692PmO7PByDD4nXdXivNDIRNMMMsIx0rNYFAFSvOhB+WISrY4Z7wZVOFSxGByNYYQ0m0yaTL4rwkgUsPBFMpX1uIfGdSj8hANFhOvN/3MG49zPWc0G27LoTORwKoxDs4zOUEdVluAOQKR4mW3nzsjqMcN0GpiMoyeB6xbBQm/Y1BLji2yiWj/to/NTDAT1EvWxFPsbdpfQancknrZJJCYq0o+2UHOlXoTDVup2EuwvmKrM7o8BMgqqShMjCvEbm47udlrG7LNHopXMX5W2akqSWq1JSnpW4UgTCjTtFY0bCStaW3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GAJ1vz+7XmoL6/Y4Xs4srqP4TRS72qmxy0FHXeXR6uo=;
 b=I7j5RlQIU8JJzoNSmVkz/CC/n89qewkeshH7FN12Tjv92QBjSi9fyfveOba7Dle6OpkWPoETFES3YrAQ/RH14xSPJSN1B9R9QUoeKe46j48pPLZsg4eZLUmiE+m8lOKCRW8qlmr3Zh6G2x3airB981LKSDQMFSswCAHMM7U8Zzx8DxguEo65sCpH1KPtUoJx5/FMGUKf1nBNWVSGk3fgr+mW7kJiQl2bUp58YLxOuWipErb2sRruNPmFGvIaL2+TSIFKy6s+jjcwIGGGkeATJeIUZITPZYiJ7+S6v8c7WdXJsW0Ma0aBP+CzgZHF9PodDxq57uHTun3ftFAUyZp9gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:30 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:30 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 16/25] drm/i915/gt: Convert pte_tlbinv() selftest wait
 to poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:44 +0100
Message-ID: <1f48662c1d0c438a4346920f70208c787b33ba9d.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: f1a51807-685c-4e03-ec50-08df545e4cef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Vsd3vpSrkE1lsHbZMHsBfgNglard73vHC0nJnrQrwqaGLNgNBS1UIaDPjknpGugL15N4mVP8Y4GSzeid3gG653xjvGitGzBkrZ3XkQ2Ylpqv01lpvu/vuEUlrsqUh85gxcHShpXFQ5+sE19/Hqsxyd6EjaxcdhxnqMJnts5yNRpcdUclnD/q7Hb5scYP6X18loUhnP6oiz7/RJs3G4cO9STwyZqkWLXPSGLF6sPUdx6ddcOYFtzX32314UUJZTDv8jUAkYYfMJNii++Ml/ZiiVVjJvMzl3t41+X3VuVxQoXL/+EM1ZVfqXE6luxMqhvECcbSl4nn+WFAOgJdDUUVRnVbsl9Lm/zjJpffNZDi+9g2ALwsWZ0YF5c1V1MfTEbJODLh13AjU4rtmxxP+zxexyoAIq/mDqh1p6bkqhmVEW7nMyaRL0vrb3kAEZPtXwyxVSm42fN44AthQPvh4DxSvdx70i9xFsZeysuLNYOfIHVHluoWO2NIZ85v9UL6+kcyC5/Ni/ke7tdXXETcFC/1WMlHSVlgeLqoMaUjV5OgKp/Er5YMPZl78JVT+RK3pgSnUJt0VTqd4o9i6mPN8pOpnLRTj90tDDu+p2dficXua2/PlGRIDdc0zQU1vQwY3Otxwfke8Ld81S0vDj/RX7ejaA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUdHbStLNFRvYUs0VXBWNkY2Q1VWSHdiM3EzQStPbnlJcHluQ1U5K2F1YUVn?=
 =?utf-8?B?RXlGS2g3dTdQd3lxTVdPallreG8wMDBJZzBwVkFGSnFBWUpJRkgrUFRzcjlG?=
 =?utf-8?B?V3dEbUpxTUUvblNWRHpNVXUzWXN0QzF4Rjh2b2ppSG9YQVpjUjNFNjVCbjdp?=
 =?utf-8?B?NWM0b0wwY1J1Q1M1TVFUcTdGU0ZEa000UU52Mng4YzMyUWxiSUovcEFkZURY?=
 =?utf-8?B?RmFNQXdpenY5aG56MUp3N2tKMmJUVUowOFdkdVp3ajFZQUhVbXdoZUpDZTJI?=
 =?utf-8?B?dnhFbHBkSXhHNjczN3NMbkFyNEJnZmxVaHpzZXBiSk15MXRqaGlEWWF1UFAx?=
 =?utf-8?B?SlhveWtqTTFsbEpJR0crbmVVWHhPTjJmaERCcE9qMFA5Z3hBZjZqNGptazN6?=
 =?utf-8?B?RnJGVmFSdHBPSjl5T21JdDBwZitIYjVhNnFrMUszaks4aGtZOFdhUVF3YnM5?=
 =?utf-8?B?U2Fmd3dJdGlOMW5VYnBKRUlrZ1JBK0tkTjRDZkZNMEdjaWc2WTBqTExJNldW?=
 =?utf-8?B?NUU3TVVDUVNSLzNvRzNlN2xwS1d5K2Fzc1g4MlBkUG1EWW9TREk5WklZWDdl?=
 =?utf-8?B?ZHF3NjBHbGs1NTFmTzI3aFA3T0lsNFJEUG0yRzVPM09Ld05NWjJwME9tRGhX?=
 =?utf-8?B?SThyYW1RVE53SmQ0TU5wOGtnRFpJUW1qNzRTZlV2cXJhTkF5aC9VWERDbStT?=
 =?utf-8?B?Qjg1R2RuV1hmVlUrMXlzV2JJcGF6VDRiVzRnNWpGWTFJSXgrSTlNL1VMZmxv?=
 =?utf-8?B?dGxiNVIxY3RQaENyY24vYzcrNnNPMlByTDAwMVlqZkVqbTJndFZBTXVRRVNi?=
 =?utf-8?B?OG4zSkg2MlVKUXh0aTVyRTFqZ0Y0WURQWVowZUhhSWhvYWlFWHBPaDdqS2Qx?=
 =?utf-8?B?a3FjeU1SNzN3ODhlOUNLWVZYR0FPTzdtZWJVZzhCWnpLTlRTUTVpTXpxdkYz?=
 =?utf-8?B?NHUxSkR3NEY0TTVCQi9BYWsvd3IxWjNVRFplamNTeDF2TnQwdWZrUG5DU3Bm?=
 =?utf-8?B?a2laTG1RUm8yZkxwODdoTWtUOGs2WVZxeEhnNTRHcUJjcEFWam9YM293QWpV?=
 =?utf-8?B?WnFMQytETk1mWTAxelNZOTdxMG9wSFNMWVJDWFh4NnJJU2QveGMyTWtaNFAx?=
 =?utf-8?B?Z2hFNlgrQnpUQjE3anFaZkRwdXlUb1FMcGYrcmsreUxtcWZYSUM1akVNSHBm?=
 =?utf-8?B?OFhBblJqYWwxT2w0cEZseWVFN1J1WmZHRW1WMWZsbTJYSlkvbjEvUkRxQ3ln?=
 =?utf-8?B?SVkxWmlwTWI3TEtrQjlOanRldE9JTFBNYS8weXlMMFVqanY2RVhRZTFGNGMy?=
 =?utf-8?B?ZVBQNFErdU5pbVQ2TUN3WkhNKzdWQ3IzcFlHU1BpVHNhQUdqQ2JnZ0oyNW53?=
 =?utf-8?B?c2VmV0d1cE1wcllmNmt3SVlZVXpMZFBneXYxNkNYMEZaV0tEc2gwQjhwU1k4?=
 =?utf-8?B?bHU3MjFDR0JUczQ4bDYzL3duYmk4MkNkRHdZRjZZaTNFYzl6Rm9LM052R0Va?=
 =?utf-8?B?S0hiM1ZhK3U1NGdOL0RaMnVVc2tIWWNyU1VFS1JIYm81UHo0SHNoQ2xXM1dS?=
 =?utf-8?B?ZmNaYnp0UklQVEpCaFVrTTVYQnpURGRPRStjdHlVS2hsWUxPWGt4SnVsUkw3?=
 =?utf-8?B?Qk1IUkJKYTBXVXhpQmgwVXYvaXVDM0toeklTTjNiZkRaTGxHRjF2dzJsMkxn?=
 =?utf-8?B?anVxbkQ0S2x0RC83c21XMlltQlpSb3h0dkJqekVSL1ArTFpqUElwTkZ2Ri9B?=
 =?utf-8?B?bnVZNlByNzYwb0g3a2lHSzVPZktJQzZQbklBRXdxZzN5RUVSN0p2cC9DUG1U?=
 =?utf-8?B?YWErcjZ4dEFVdEQ4UUNka0hVeFQwdWdoS2ZHQ0ozN2RIL0F0TkRzdDY1U1Rj?=
 =?utf-8?B?R2J3MmpMUmlqOG0rR0swZXo2Q24rSGVKdFdrNDdmZHJ5cXQ0Z1VVTGFLYnVo?=
 =?utf-8?B?dGNsazFOKyswdDAvblcycGppVUVjZlMrYzdJb1BpKzFrRTQ1eVdnRFRKa2hi?=
 =?utf-8?B?ckdLcUJZTDQ4SDJvengvcE81aGdZanEzSHl1TGMrSEl1YUYzUDg3Nk5seWdz?=
 =?utf-8?B?R1VkZGVPMi90b29GcWl1L05CUTdKTUNvbWtZenhEQkhZTDdCNDRxSzdPMlZ6?=
 =?utf-8?B?SlZGNGhtYnUwWnMydDBFN01JN1JRVm5UU2JqbHRUalhORG0rQ2pqc0ozbEFX?=
 =?utf-8?B?YVFxNCttYTNFellNczUwLyt2UGFjcjlSZWF2akN4MTNmVFdaZkRhbTVmS0tR?=
 =?utf-8?B?aHp3NFhadFVwdmNkMzVZcmpWRWZqcnVBMTJpb1ZkdHBicEhJb3BJY0xLN3hQ?=
 =?utf-8?B?a1oybEJCbi9XOGw4alZZdnFzcEN0SWhZV1Q1S1ExeWYwdGpXdHNmVUFDSVFa?=
 =?utf-8?Q?yUTrdOnIzmRUozb0=3D?=
X-Exchange-RoutingPolicyChecked: K8sGLIqJZr345wxvhfY2w2vWmfTWudPsuBFmjthfTAL+cmdFGBWMjMLFdf3zbd9t6fI0Yv5arc7C172NBmKY02zLLXjpXWBrIYF/47R9dY8vmFfqzzKCSExVYvNWsmOc15vAbnypivWvrbnPW2tlHWk02x2tZ72qmpBq4qU3SV7OCoiu482VPDgsVy2QCGq6qpkmHbhVhNQ7+HS9GY+h56NQxY6bHZHvXmPBu7pzuH5ZEfL9+2DrJReMWfFSthI3CPRgqcTNTiNAAvSj//yZESqqIXdVaqjBG3Ojr2kgOpPFnk+6etg/Pos64s2rzk19ZbP4TievD/068cR+ofDAnA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f1a51807-685c-4e03-ec50-08df545e4cef
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:30.5657 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vu3WtoAHGg1BHD6rVsLnSAMeowuubeVXssEb27Q6g0HjX1YyIvnR0etZmJ2puC08PpGnyC55rbFKnK0fVqaUhl0Xt/aKXudgKHa0vBDEixQ=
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

Convert the wait_for() in the pte_tlbinv() selftest to
poll_timeout_us(). poll_timeout_us() only takes a fixed interval, so
poll every 1000us instead of backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/selftest_tlb.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/selftest_tlb.c b/drivers/gpu/drm/i915/gt/selftest_tlb.c
index a5184f09d1de..e8db689201ec 100644
--- a/drivers/gpu/drm/i915/gt/selftest_tlb.c
+++ b/drivers/gpu/drm/i915/gt/selftest_tlb.c
@@ -3,6 +3,8 @@
  * Copyright © 2022 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include "gem/i915_gem_internal.h"
 #include "gem/i915_gem_lmem.h"
 #include "gem/i915_gem_region.h"
@@ -10,7 +12,6 @@
 #include "gen8_engine_cs.h"
 #include "i915_gem_ww.h"
 #include "i915_selftest.h"
-#include "i915_wait_util.h"
 #include "intel_context.h"
 #include "intel_engine_regs.h"
 #include "intel_gpu_commands.h"
@@ -43,6 +44,7 @@ pte_tlbinv(struct intel_context *ce,
 	struct drm_mm_node vb_node;
 	struct i915_request *rq;
 	struct i915_vma *vma;
+	bool completed;
 	u64 addr;
 	int err;
 	u32 *cs;
@@ -170,7 +172,8 @@ pte_tlbinv(struct intel_context *ce,
 		/* Flush the PTE update to concurrent HW */
 		tlbinv(ce->vm, addr & -length, length);
 
-		if (wait_for(i915_request_completed(rq), HZ / 2)) {
+		if (poll_timeout_us(completed = i915_request_completed(rq), completed,
+				    1000, (HZ / 2) * 1000, false)) {
 			pr_err("%s: Request did not complete; the COND_BBE did not read the updated PTE\n",
 			       ce->engine->name);
 			err = -EINVAL;
-- 
2.56.1

