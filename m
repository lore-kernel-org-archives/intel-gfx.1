Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673C0606A6BF
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ybd3YUT1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03FF010F314;
	Mon,  7 Dec 2026 12:33:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B574910F2F4
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646806; x=1828182806;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Ptb2UpWSdy3oYssmVjTSiiWZr99AYw5SIOZGW0YCmfk=;
 b=Ybd3YUT1wIQfUW5H3ympj1vj08okOOPALX4hG5NF57yhIiaIwHXDD7/g
 zUoFJ+o64SPIEj5RsCf37UYyuOv3Ow2nz8ik6eCgEQmgYGj/kORqQW748
 8lBQCEk7ssFUoLA+dKhYrNe5ViIx2hBLAz1PwazJTt0xyU7eBUsR6zX5V
 zgy8elG8fBkG1jZVVRdF9c4QvKwN0AUtcpKa474Y1r9WWj0YJFNBJtp15
 lyqeJ0xq0YdpmLHlhIRLVgqpZqKGDnX2xt3Utd1VvCGsNPEGAYCf38EjG
 WBAHo+/S5Oen6fwNqGtPXYcqhzqiww7hYkwvm3uNKAKVkVAe0hQzBteMn A==;
X-CSE-ConnectionGUID: NYSLxiLDR5uY2i6P+mxlqw==
X-CSE-MsgGUID: fzzEi75yTJuhCbWbhO2wQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5657440"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5657440"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:25 -0800
X-CSE-ConnectionGUID: OEkasDR+SvmmnDF34RW2iA==
X-CSE-MsgGUID: RRu/QuZoQ8umD2c/T9j5Dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14493459"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:26 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:25 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.12) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WxV33xbOM8H6zH9z2aoL5bUlnOP0DFlVS/tp78u4S/vYcNivPutd3vvjayLOT0kIdRdCTJqw2E5OXynxGbcY8uND4ZQM7KMEwrys4s3ZRn9tb+ET8h0M6e6+6hpNDbNGBY2mzo9AedCHMPH9lWP1hRisUsbVbia1b05g6sKPHJ2d4v/6fu3oyXI03FKmXwjQ0cncVB5BL5L21YAw51Bvn1x6nt19r0rmlRNTpRmSvSsYGt6Hj1ngpTnlOUQbCvsPxtyU1opH28uHSlGcxPt2tcu4FTRFdmmTtHj1wO2Q5ZMfIAFL9h9oE4F8gAQil317kXyw4PIb4IPapRE0YoVK9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ptb2UpWSdy3oYssmVjTSiiWZr99AYw5SIOZGW0YCmfk=;
 b=tz0NBPjq0GD/GXzfi4beBHlELEnUXRBgmcSkp+8BOhb8eTWYBZPyjmLyKwH0DPcS/MeirOmtQFfntVcq8aok+ipGmuy062Oe2ql0RH3CvrLjij3Ww8t/oJTlHFuL/VXqXHje3m6rgFvls9ZHbxMdsNxRXbge1dT6q+f+qWiQUo6ySWLBF4VFp4mH+aX79JmHH1yyEM8hCVWvbuinPUutTjnIKjKLZqgju3WwcW1fzxSoRo8Cp8MLumVdB/iiqI982IgmmuelUyFId9MYGnbrN9vpbeKI1Wpcz7XRQY+8RF0lK3+hgSlblWqxA1JIR9z89f1XHm7m1eoBePDdLiJXOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:16 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:16 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 09/25] drm/i915/gsc: Convert HECI packet submit waits
 to poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:37 +0100
Message-ID: <167f52d247f48bdd7b75b59198000a5e68600470.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4f7517cb-e2b6-4d4c-17a6-08df545e447d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022113327099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: vMTHykySrZzmIiURIPnFG5VsoZqJnuhL9dfh4xgIBSPGaaQXfwMR0gshmafJ7qod/ix852TAs55DKA266qTTbuPkydffZARA+LSGZryjqMQLSeRajHuLpi2LVzYxsg2t/f0GM3EKvTwa4euhlTGTwTNJPI4CbBqnZ0+wOB4tZWG8s7cvz3gYCRe/Igkfqk4gxZjj2iNZixfNOBMUumA40k8xYHodNRfitsUNRBmBkVW8Ak7GTaz4m9so+elmuXwnH16cmDFnfOhomT2bch9Ru8BXgI9r5XZ1u9Z3ewQWEPK9k5Qhit4rlEPw2qoEG1KrAOfFKHLPam++ZmnqYEokyWIQxLRgajXivGhmfuaPwA4PEqGFovufQqtzQjKx5VwxrGhM/W4UQqHFrM+3OOe+rMCWGkVLhfq8HmHef03XaafqHxwv/GgNBUeVqtQoDlFi2yDcg3dI4jhT+K8Z9q1c73AQ3TC250UNCWnxMKHGDAIj04MrDeDhyjeFBxwpPKm5bSgmU/9HqHNqfwx0F9o2elntYNPELoqK/a60zRoUHac19/MDOLJ+/RwhCjY1T6wwSsHl8HNhHhKcdydkyr/xrP0Mxkvddzg1qPUWZZk4zYoMZVz0tfOQeTmCfgs510iYqJsbES0KK7vhM04F4j8g+Qu8vfFzYHkq0/pD4HMu58Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2ZSUGY2a0xUd1pxRkh0UUZSdkdtTXQ4S3hFNGFLT2RDZGNiY1FJODBpQ09D?=
 =?utf-8?B?SWM1citiS3JjUWIrekdoYVdnM005NDlNWGpvMjBRMndMNVg0c2V1VWdycmpV?=
 =?utf-8?B?SzBGeTdWZWt4d1FIV2hhakZhSmpIbS9QSTZyQlF3OU1hdExPS3Uva29lcHMy?=
 =?utf-8?B?b2hac0dSNzk2OWJRRDhIZVk4Zm5PL0U5clFKSFB1enN2U25JYmtVRG9oNnRG?=
 =?utf-8?B?dHl3WGhEZ3RhS3Q0cTVXYkF6Q2MvL3JKVStCWUVHZ2d1WlRQMGovSHpqOTBU?=
 =?utf-8?B?cXlkYVI4S1FDTUdvaThUNC9panNjc1dIa2RBR3RqYm5FQ3E0Wlc2TmpoOWNP?=
 =?utf-8?B?MUpmOGpCRUpjVE1JRDRmb25EUTR6T3Raak8xTFRTcXlUL3FIeWV0MEZqR011?=
 =?utf-8?B?bGVScndNTTU1V2NPV3BUOHF5RnM3TTlMWGVuVy9PSWN0OStWLzlkNUI3QjIw?=
 =?utf-8?B?MngreEJJUmRRc1lwN0JET3ZpZXlnYTQzcGlVeU9IbFM5LzVXR01yWnhtbzY1?=
 =?utf-8?B?MHJ6d3VEMHRhYk1HejBHVzhUY3BuQ2d2RVhPcGVPaVVReFhFRmF3MGZqei9P?=
 =?utf-8?B?dnl2TUtxSnB3RG1pMWMxRHlZYit2MmpQTituNUNOWWQ1WE5EODJxZk1MZ0di?=
 =?utf-8?B?K1R5TjFpc09pWVl3ZXVneVE2L1ZGdjJxZXhSNFhNVzFWc0VjS3pUZXp3YmhZ?=
 =?utf-8?B?dWhTYU9KWHRaN3dxYmpRaGcwWmg2VS9RNW1FVGpWNTdwOFpZWGtwZWtHeml3?=
 =?utf-8?B?RzA4blBhTjZ6VExaTGhVV2NiNzc1WVpMdWl3WFlpQi94RXpkZVh5WDJjeTVZ?=
 =?utf-8?B?UEh1MjlWODNoQ3djZEtnK1BnUUFRdDdsY25CTFFlNmk0WFF1cmRNS0hOWHc0?=
 =?utf-8?B?aE0zS3ZQUDBldkJ1Y3ZpSnhpekN6S2ZHT3c2Y0wyc1EzTTVRMW1EV25aaW1G?=
 =?utf-8?B?NWRuUXdYMUdSRjRNdXJhVTZNSjgxdm1ibDYySTVGWTZKeWZvcTByZnZjYUJ2?=
 =?utf-8?B?UGFDWFJDMTZZZGlXYnU0eDVlSElyTllUQ0RJa3NLRGFJaXN4cmI3WmNqcWpQ?=
 =?utf-8?B?MUh1cGpKdGxWbDdrMGlUa1dLancxU2h3b01tRnhxeCtXQ21QNXUrVFhzQWRH?=
 =?utf-8?B?UCtTcGFzVVdtWmlyWFVXYjlBTVBkUFBEcVR5U0ZGWTR6YXpNdWhNc2wwMWYw?=
 =?utf-8?B?blVHRksvZytYUEhOQ21FWDBqbFVvV2VBdkRxU0Q5T0k4Q0JjZnZ0RFhVekg4?=
 =?utf-8?B?VkZuOExiaFpTMTNqb3pDc0JvSTdEWkRiM3FwbmRndlQvVGl6anJUajJyTS9F?=
 =?utf-8?B?ZHJBZk5IVkFvcnZOL1pXSEo0VGRFZnhZbE1odElYdEJ2YUlUSHBaYkRvcnBj?=
 =?utf-8?B?QzdHODhqdkprTkZzNUxqK0pXWmIremJEQ2NVaE9QMjJDTmhDYUxoUGp2NFhE?=
 =?utf-8?B?OXlhNWpsNXkrMloxM3dISGRlaFhSWHZFOVY5cGxGWTNzRDlkcUdPT2tQZDNo?=
 =?utf-8?B?WVNYbVhSc2NId2tESnZLQk5JU2d2SWl3UVFiMUJ0azY5OGIyVHYvSkJWczQ4?=
 =?utf-8?B?b1VROVFzWkZxdmVldnBZcTB5V0gxeG4wWldlYWRnOXR1eGZBdk83RCt6Sy9D?=
 =?utf-8?B?VG1IdXN2UkgzY2xFYVFiL1FhcUp3VzJkTWprT3l5di9tbGRSUlN5QllEYWh6?=
 =?utf-8?B?ZWFNS2RFbGVCKzUvZC9MSVJiaXFYOFlYbFF2dVJUSHdQenZrSk5CWGh4L2Vr?=
 =?utf-8?B?T2JuRVRUczA2UUFJZVFvOFFrQjhySEdlQWJZQnFTM3FCREliTGN6bjYyRitr?=
 =?utf-8?B?L0NYMGhVaWN4MFNrNW5mOTZqeGpNZDUzYXVnYnhSdjhZSjFoRlBkSXdQbnZl?=
 =?utf-8?B?ZXd6Y2p4YitHMml2M1R1KzBqZlJDSHY5eXJIV1BJeDJObURGcitKYkM0T3h0?=
 =?utf-8?B?MDYvZHFDb1R1WndFWWJ3Qk9pbEZxWkFjM1VsVzJ3cHpZcTZNdDByMkMweGxs?=
 =?utf-8?B?WW1KeTBUN2tGN3pHaW11Y2JvSHdnL2wzRVZudkJUVytncG1OQTg0RUZTNGZZ?=
 =?utf-8?B?Nkk2QWwwV3cwUWZvZTFRcmd6VmQwQWJZMVhzdm4wbEFvenpsMDRySkMxV0ZO?=
 =?utf-8?B?N25vYzV4NjMyOHY3R1l5SUxSb09ydWhOdmtYVDlIbStrd3dFTWFMUExaeXVi?=
 =?utf-8?B?SVNSdUpHSEtvdmNacFljbmdlYmdMREtacDFIUWlTQk80cldsdGdjNVkxeHN3?=
 =?utf-8?B?ejFkVDlvZm1QN3NkNVdjbUQrSENlRVVHRXdCelR2SVEyeEF3ZGZTRHNuM3Iy?=
 =?utf-8?B?akVFdFdkRHg2dFRieXhpazZHSjJDSmVsZDJKMERQeGFKVlpLQzIrTGhSZ0s3?=
 =?utf-8?Q?jqywgDxaEYjpsGA0=3D?=
X-Exchange-RoutingPolicyChecked: U1zIk+CMka1rZeybZm4aG1wRYD2yRfD9JV5DCVLT/nF7+7RPp3GMI70BI9K7Mo+FKJ+Kn+ylgTdRlkqYkCDiZaCy5bY85yCXYfj2QNEZLbveC/RGyI0xEjrm61ufWpvpaySy5FOKjgPVALDJsSJLRtGZcVauis5dRR3hRfFoAV2xKwRkeGHNjkik46NvgXJuNgeCBVJlbDAuqeCOYiB1uGi7zukxYnlsTR3INPY+5Y+8dRMA7aPPXvfwZemlVKeI0pH+/jRlL8tfgBQiUHW4jrketoV/cFfvyvxlx/7F+TT2f/3OZM4ap/OscmTX+UTX65O7bjunrDGAqCId6ONAUg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f7517cb-e2b6-4d4c-17a6-08df545e447d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:16.3948 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e7TiXP+nGIMZaaUE2h2rIiK7VYc56uXV2rsIuaX/nDfihoKrtlOE9M2VgjFTDkuAIDSaYCKwM8PESVMPxjhjkQ1RKpBu+wRWF13vLp1V038=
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

Convert the wait_for() calls in intel_gsc_uc_heci_cmd_submit_packet()
and intel_gsc_uc_heci_cmd_submit_nonpriv() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The waits are 500 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 .../gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
index dabb870dcdb1..3877bbdf9405 100644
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
@@ -55,6 +56,7 @@ int intel_gsc_uc_heci_cmd_submit_packet(struct intel_gsc_uc *gsc, u64 addr_in,
 	.addr_out = addr_out,
 	.size_out = size_out
 	};
+	bool started;
 	int err;
 
 	if (!ce)
@@ -90,7 +92,8 @@ int intel_gsc_uc_heci_cmd_submit_packet(struct intel_gsc_uc *gsc, u64 addr_in,
 		 * Start timeout for i915_request_wait only after considering one possible
 		 * pending GSC-HECI submission cycle on the other (non-privileged) path.
 		 */
-		if (wait_for(i915_request_started(rq), GSC_HECI_REPLY_LATENCY_MS))
+		if (poll_timeout_us(started = i915_request_started(rq), started, 1000,
+				    GSC_HECI_REPLY_LATENCY_MS * 1000, false))
 			drm_dbg(&gsc_uc_to_gt(gsc)->i915->drm,
 				"Delay in gsc-heci-priv submission to gsccs-hw");
 		if (i915_request_wait(rq, 0, msecs_to_jiffies(GSC_HECI_REPLY_LATENCY_MS)) < 0)
@@ -145,6 +148,7 @@ intel_gsc_uc_heci_cmd_submit_nonpriv(struct intel_gsc_uc *gsc,
 	struct intel_engine_cs *engine;
 	struct i915_gem_ww_ctx ww;
 	struct i915_request *rq;
+	bool started;
 	int err, trials = 0;
 
 	i915_gem_ww_ctx_init(&ww, false);
@@ -203,7 +207,8 @@ intel_gsc_uc_heci_cmd_submit_nonpriv(struct intel_gsc_uc *gsc,
 		 * Start timeout for i915_request_wait only after considering one possible
 		 * pending GSC-HECI submission cycle on the other (privileged) path.
 		 */
-		if (wait_for(i915_request_started(rq), GSC_HECI_REPLY_LATENCY_MS))
+		if (poll_timeout_us(started = i915_request_started(rq), started, 1000,
+				    GSC_HECI_REPLY_LATENCY_MS * 1000, false))
 			drm_dbg(&gsc_uc_to_gt(gsc)->i915->drm,
 				"Delay in gsc-heci-non-priv submission to gsccs-hw");
 		if (i915_request_wait(rq, I915_WAIT_INTERRUPTIBLE,
-- 
2.56.1

