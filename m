Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26623606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UFoPYu6a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEF7210FA19;
	Tue,  8 Dec 2026 12:01:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D20C410FA19
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731275; x=1828267275;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UjB9XtPzXxofyUtTS+dMUFKFvLq9+y+uPGgYNVKxeN4=;
 b=UFoPYu6aPRr1D+jz/ov7kIz4Fu66fVZZ9eo9Dy8tsslA28nbtVydcKZU
 k9RU3ZFgQl0JsQxGxEn9Ucl42XuuYy5T4t6iopD3BF++sKCMJUyjjmtoC
 w8ggif7ZozMHtjgVq1uZpu8HCGfZlhgnX7dtpVQj5f+VJCAGjMZHd6YBX
 d04ZwQr5CVMurMzoCTob54WetRMFhflAhuBObGCTHhqZpnXJImX/I+e2f
 7L1vusMj2PJNyWCblWhOODlUx2C4Me7ndQJvYa2vc8S5fV+FAVUWHRxlR
 nLHFs63nsIGQXWjKeITSZ6G5Q6NRASUd+Cl+O4yOuvGh9bof8VPl6hHK0 g==;
X-CSE-ConnectionGUID: msUjsbhJRT6p9nAVzHpYPg==
X-CSE-MsgGUID: GJPQpSh8QE6O5hROckmYpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5537012"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5537012"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:10 -0800
X-CSE-ConnectionGUID: NIk0pP2pQEOfL1TrrwoQQw==
X-CSE-MsgGUID: C3h33wCOTDatvlZrB03s3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14999330"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:10 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:09 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:09 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.40) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HSgrW1e17NaUKPmPy6+bV6iEjdNq/mRzDY6R7/phN3F2H25S+ebgRPP3RJbgrcsrg84qhBm+JDMPHgkKbghRLdpbFxy6bG6AwU7IEAWc6607ZEEH8cdCQaIzvGHsnz3Ji6Fcupwh9Ciybw0UzDugtYUbYWGijA7oBMOtAM6WlMrvR8FmefKnnR87PbAkGMf6Q4E65cIdGjXZkJx9muDPpZc2bg8XVgMftUeFkqvw1x/CcFGBQ2kSkhKNWj3ZFzhSc4vcBI+1VieM9khPUXbzlPXgtcd7VNdBvkcTSr2Ga0sM/Sa1Rr6GcPGjjf9tcsNhVK2pip43Y6kL1z7VQV0Whg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UjB9XtPzXxofyUtTS+dMUFKFvLq9+y+uPGgYNVKxeN4=;
 b=K65E74nt0aJALaEW3ryenoyn2EwbYKDLNE+SeVGD8bub876R9g4S0GuKiUOf6jL6BD+Fnxm41AXmt3jLZ5n4PkX7kRLX09PH14V8RdpPhyBa13NC10tUg6KbgjFsra+1ZgKCijNzINxoFzkCihiSL+0ep1/1s7Rbwsp41xcjSMtMycb/fleEAyH7uyX/LgHnqCAYGXcHrn5GKCTyclD86vOAdQe3o27HSlDk2XDJNbPLI+IBZ/SkPj+rx3MCJSlhX/xs/d2yr5cmFWmiIzlaE986dcSKBJm/zUpefw3ZL4j0aBF3JaynHlCM0GODNwLYOAEls62XuQI0+9FplC1Qug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:59:05 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:05 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 14/25] drm/i915/gt: Convert
 wait_for_atomic_us()/wait_for() to poll_timeout_us*()
Date: Tue,  8 Dec 2026 12:58:30 +0100
Message-ID: <ee55faed5c60cb9f605a2004daf79c5368523dcf.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: a41cb739-54d2-4322-6a40-08df5522a824
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: gIOMlCeXTr9zVFORv0vumNPAJSEFp/cK39UPKJbetUeamp35QWGg0eFxualAgPziYb016Bo1SVsBjDsoRKQrOcFbmwMJvb+8kyHHiFzPwoTmJcs1Wd9gg4MzzlbFiKcD4sEJjxqBCxnOA9IDP9Otmv3YWopf8Yo39+CTpVH6A90YA05VlYNR6EW11b/S8lZta4WY3QT9s2w6gMEWkuAU2alD9jnLuSlxdPOu4hQKEpc8q+JOI7SYjmXlUtluyiX9lQsjIrAnhUYFBVfLIv9zCG8ImcIkFgmXmGeiiGkT9btUN03PFWcAweIM/XQMZUzZ+FrisOAXXJKzLId/J+AqCVJRkmrt5Poz+wjgAXmLPmOXk9i9/J2ML4k/jknMb2ljSGv0BA4tkkuk/0ke93Z65sk54k3iTfmzOdBJsWr5Q3SfKH1UETyTghvOoXNrd7EhscOr2B9SgJlYG4NhwN6xXWlDcG0T4+tWqgzbLgNcHd+qbW5euO5M4xOfawKPlqCTYYm8RLRaEGv8e5YQakXcwhmPJ7KEnEy5VpK72tY6CH0p/nCUXIFDq1wY4J+dsGDldhA9LqUe9GTUA7td955vUDuy7I1hvlO9V5WqhtF+BHjK98uqQOwtNx5gF1Yvpwp/fb38XTQ+VaPCodsNV/j/HDcTSRL/wGut0ETaUxDCj2o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0MrVlFhMWRaWHg0NGNLQmdIMFhaUURSUVNIY1NGUloydDZZZmo3VjExdEVD?=
 =?utf-8?B?NEJBUGlSd2ZYSm9rUlhDaVRSZ0c0REw0MmNqK002STUxc3RYRmNkb3duSUNT?=
 =?utf-8?B?RmdIdDNwTnl1RnJSVUN0Zy9iZDUxempobnBOQTJrdU5OWGFTZG1GdFB1Ly8y?=
 =?utf-8?B?WDZjWUdzeUF0NkxwemU4Mmh3bmpOZzlWNitzNzZKcElMRWZuaHlaaElnaVMx?=
 =?utf-8?B?ajlDektQUGM3b3EwNXQ2dDNBNlF1TDcrUFlrdnBvem41WnVyeXZnMVU5V2R1?=
 =?utf-8?B?U1l4S0hvUm9BbmdMNWNuNHA5cE9yTUVYRXl3Q0FhdlR2SUtuZzh4bEZ4MnlM?=
 =?utf-8?B?SWFlbWZmL0dKSEQwLzhyNkw4Q083cDJQd0toemMzbUQydXN6NVBOb0FUR3dF?=
 =?utf-8?B?SzVYTmRzMFpmVDNIQVBITlFpMTFJWEl2SnlySDFYKzlyclI1OGhKRm1KaXNG?=
 =?utf-8?B?OWZpbTVDL0s0TmN5cVBQYW9kMzFHVEswZ2FvdW5qNWxYTzVJSDRoY1VUdDFm?=
 =?utf-8?B?NStRdWx3S2tUdG1jVEZCSG9uem40cW1NQmhYSkx4Q1F5SHZ5Slh5RVZSOFd2?=
 =?utf-8?B?WGFCUDR5cy9yQVNmeWhONURTbDNLMENXNmlhdUZkOXhPVDFSRnpPWURwZXJV?=
 =?utf-8?B?bXR3RDBSNjVPejlRMGhCOEdERi85SEdrNHhaakw4WkJRb2h6UkZBem1ydURN?=
 =?utf-8?B?WUM5dHVHc3NMNjAvbGl4MkFabWprbk9MUWZLVGo3bThHamhrUS9lVDV1Rys1?=
 =?utf-8?B?WHVVMXhaTHBaeGhXZE4wcUlxUXhKVmxDTDZQMkFFMnh3VTRFRm92akUvekdW?=
 =?utf-8?B?N3dObEFibmVucWRaQWFKUUFzT0dSTFZiSjl6Y1B6eWtCb0piSVMrRnBUK0Vq?=
 =?utf-8?B?R0dIVUMxZzJlRkQzU3U5NzNHamFZK0dKbGRZKzg3TkZ6YzQ1eHB0dXROSzgy?=
 =?utf-8?B?ZXpCSDJRSXNBSmxscjdpS1lCZ1FFNU1YWDY2cFRwMkJoWEU2SmFaM0NHT2ly?=
 =?utf-8?B?b0Y3KzJmKy9KcFNDMDdRK3Y4cjZnbFpQSXdxdmtyOFVCcFVDZU96TExxZDVp?=
 =?utf-8?B?VFZHVU11b0pJa0FndGFubzB1OFFpekhXRUZEZWsvRmc1K2dNNFRqMjRpQzk5?=
 =?utf-8?B?QnVkYlE4SDV5M1JLeFU0Kzd4SDRMMzg4TGpKdGRUTDJGbXF4ZisvWVd4cmZk?=
 =?utf-8?B?NVZPSXB0UGcxWXloMXNmMEo5MXV4dDdGWXlQN3pyZGhHU05lcEU2MXo1RDJO?=
 =?utf-8?B?SUQ3TlIrSjQwOXZmeWF2aFRNeFNWblI0NnhCOW9nSFpERHhnSkV4azd1ZnFI?=
 =?utf-8?B?ZkVWOHROd295K1pMMnlkcXc1WEZSVG45UlJVQVMwVkRveWlhYldNTngrcGQr?=
 =?utf-8?B?eWY2OWtxbGV2MFgvUlFxQ3d2NmNaSnFDL002d1pyWXBWQjJXY1I0TFZwRngy?=
 =?utf-8?B?dW5LY0xWUjZ3TUlxa2MwOEdlV095Z0ZkYVZPang2ZHBPYzNESHBMU3Y5ZVBP?=
 =?utf-8?B?aXJkNHNPdnRvZmE3RnBzbWJBSkZLWHo4WnZJQWRRWWF0Sk94TEJCSTVsaG1p?=
 =?utf-8?B?KzIxL3FnUjJ4ZDc4M29UT0h0Qlh6OER0czRTVnBWUFB2akM3UTJlQXZxQUlk?=
 =?utf-8?B?MkVJY3RzRXY0TGpWTWFwVGNkL0s5a0pRZUxlRG5BUU1XZStzQlpQcmVrNW1l?=
 =?utf-8?B?L0oyZU1IeThta1ZLMUE3dy96c0V3M2VrY3grWS94MXhrcm1aN2VpMlo3cjRN?=
 =?utf-8?B?NkszcmEyQm51aTBOMWd5ajdUdE8yTkZHKzR1Y3dtU3A0VklNVG1SUjUvTlZs?=
 =?utf-8?B?MUtQdE9qREV3L1VXeU85YWt4MWFjaG1sVUx4dmN3ejVZQUxLNW50aWI0ajk3?=
 =?utf-8?B?YytJUndIaUNkVS9wUE9nbkloR0V3YldnbGI5aFUraWNpSmo5Nm5rZk03U2Rr?=
 =?utf-8?B?RE1mdU4rbGRzbFEwanZKWlN5VW5jRnY0UkhSVENSMTVWLzNGNUlQMTN1ZXM3?=
 =?utf-8?B?c2hKSmZnMW5HRjUvclFFMDVOMy90WUo3ZUdENXF5WDNTK0xBOHQxWnRyOUJu?=
 =?utf-8?B?WDlBY1FGSDNYQ0lLMGI2MHZsT295SFdnazVlSjB6eTAzTUxodlUxaklYbFhj?=
 =?utf-8?B?UitMemZGL05CZmJGd1lDZFJGN1VNUFh6ekl1Z2JXc1ZMUTVMSW9jNUp2RXgv?=
 =?utf-8?B?RWh6NjRDTUhsOHoxN0FFcldTYXA5L0pJY2RpMFo3YnNyM2tGanZKUFVEZ2tt?=
 =?utf-8?B?c0NwbG9iLzNZU25nQWpNZzRaMTE4ZzQ3WUp2YkZiWnFtb3g3RGQ3ZitQM0Q2?=
 =?utf-8?B?WWs3SHlBMnJLd1ZJUW1iOERlQ2tiMUU0L3dqNkgwTUhhMnZVeGJNQkNPZ0Z3?=
 =?utf-8?Q?vypF265vWP99ILjM=3D?=
X-Exchange-RoutingPolicyChecked: dEYbtVt3hLsN9l2Bqe5e+XrSa0FbHI+gcSt/t8hkAF46WDo++57YJbGDfeZb9kJiwqPiIDoTGp8cC7Xl4uhSbtFj4A2+oJf1O7F9ANz6MNeOL/bAvII4JTMj2zCspRIuFJsCNu/dtAuHpEtfikhCnkWOq6uJXOLrnrmxaX1AL/nj0DBpqWzfkLchoLbP/qvDCyNsyjogbY3xl51iz4GVhizS9AhU1SKGmmzbwErjMwPdmNo6EOOfAJJqvhyRrHfHLoyn9uG34PVDRlWB71Fc+j2GFvTDctzlkPzBUhLbKhy3z0ed56E+qUGIOsCEws9HThFeS7XoGnkxfLkWi5WSWQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a41cb739-54d2-4322-6a40-08df5522a824
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:04.9276 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EQJUH3XeZT8VGK1AhMMyTGMK/6K8vVwFlvSvHKX9UvRoM57g5kcrP5DnVn35/g4NjbjNdPRPhX2QCimCVeQvuSN1V98ERyg/z4hYBy7hgE0=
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

Convert wait_for_atomic_us() in wa_csb_read() and wait_for() in the
live_busywait_preempt() selftest to poll_timeout_us*().

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout, so use a 1us delay in wa_csb_read(). The poll only
reads memory, so the 10us budget stays accurate, but a stale entry can
be noticed up to 1us later.

poll_timeout_us() only takes a fixed interval, so the selftest polls
every 100us (1% of its 10 ms timeout) instead of backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_execlists_submission.c | 7 +++++--
 drivers/gpu/drm/i915/gt/selftest_execlists.c         | 6 ++++--
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_execlists_submission.c b/drivers/gpu/drm/i915/gt/intel_execlists_submission.c
index 841f71932675..c97ca59225a7 100644
--- a/drivers/gpu/drm/i915/gt/intel_execlists_submission.c
+++ b/drivers/gpu/drm/i915/gt/intel_execlists_submission.c
@@ -108,6 +108,7 @@
  */
 
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
 #include <linux/string_helpers.h>
 
 #include <drm/drm_print.h>
@@ -119,7 +120,6 @@
 #include "i915_timer_util.h"
 #include "i915_trace.h"
 #include "i915_vgpu.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_context.h"
 #include "intel_engine_heartbeat.h"
@@ -1742,6 +1742,7 @@ static noinline u64
 wa_csb_read(const struct intel_engine_cs *engine, u64 * const csb)
 {
 	u64 entry;
+	int ret;
 
 	/*
 	 * Reading from the HWSP has one particular advantage: we can detect
@@ -1753,7 +1754,9 @@ wa_csb_read(const struct intel_engine_cs *engine, u64 * const csb)
 	 * tgl,dg1:HSDES#22011327657
 	 */
 	preempt_disable();
-	if (wait_for_atomic_us((entry = READ_ONCE(*csb)) != -1, 10)) {
+	ret = poll_timeout_us_atomic(entry = READ_ONCE(*csb), entry != -1,
+				     1, 10, false);
+	if (ret) {
 		int idx = csb - engine->execlists.csb_status;
 		int status;
 
diff --git a/drivers/gpu/drm/i915/gt/selftest_execlists.c b/drivers/gpu/drm/i915/gt/selftest_execlists.c
index 21e5ed9f72a3..99e58ec390e4 100644
--- a/drivers/gpu/drm/i915/gt/selftest_execlists.c
+++ b/drivers/gpu/drm/i915/gt/selftest_execlists.c
@@ -3,6 +3,7 @@
  * Copyright © 2018 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/prime_numbers.h>
 
 #include <drm/drm_print.h>
@@ -1533,7 +1534,7 @@ static int live_busywait_preempt(void *arg)
 	struct drm_i915_gem_object *obj;
 	struct i915_vma *vma;
 	enum intel_engine_id id;
-	u32 *map;
+	u32 *map, val;
 	int err;
 
 	/*
@@ -1639,7 +1640,8 @@ static int live_busywait_preempt(void *arg)
 		i915_request_get(lo);
 		i915_request_add(lo);
 
-		if (wait_for(READ_ONCE(*map), 10)) {
+		if (poll_timeout_us(val = READ_ONCE(*map), val,
+				    100, 10 * 1000, false)) {
 			i915_request_put(lo);
 			err = -ETIMEDOUT;
 			goto err_vma;
-- 
2.56.1

