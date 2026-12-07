Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444EE606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J3u555F6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2A8E10F2EA;
	Mon,  7 Dec 2026 12:33:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C93B10E458
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646788; x=1828182788;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=pe++KIPj26V2fIDRNV7SmNnBBWbsBr+p3pM6mJmRY4g=;
 b=J3u555F6ADbNV1Emxwg/uQen4UjhmTvjGZXulxzoUr6+aKEDSvm7MnuE
 vlR2CXc/h1YYENxt31BVM1NzmR7Vq6QqhbqVzLhnk0pI/q4/GmKmJl6MW
 19dmjU6A4LxnJYlrc6EZ1bXSpuHTkl2UbBBgetIqCoAp7busjh0THaiAt
 tyzmZvTd1QJOGo7hwgrOfwhCd2tCj08orsjpe3wtuD9WKvoUKhGsKPAhF
 d4XOwU1X7Fgs34QHPeNCGNHFNewHeT8yLDEsyRc77EZfcqfbtvqBj0gHS
 WKUE4JuE5HvuB4BnOkQB+ho9628CjnGvKf5dOTTHTwQHSNd1ZrUpAMvZK g==;
X-CSE-ConnectionGUID: rI0KNjCpQBSS+O7CvGWvYQ==
X-CSE-MsgGUID: oXV9I1/KR2+wVv65WxU+cA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5657416"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5657416"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:07 -0800
X-CSE-ConnectionGUID: H32y0CQVS7CyHH0Ma9jI9w==
X-CSE-MsgGUID: NdFcya5gRiqZv9A/dexebQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14493416"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:08 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:07 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:07 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.32) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yzTKMCo0jtkOSuLIsLDfKI5JpNTxtG6wTL0F9fP2dgCHCyGh7vQRHjvhJ+jTBYAN5lwuhDy5EpIb8qKNRsU5shIgGtakqBOXWC6wziigE6GIuWciyIkDXeB1K8ws/41a9Fs6b1AzmKHHaML0hMpSKRfnwJPUQQSCHqflaFg5xAX2WgNudQ/nOYXy5ktBCnZ8Mo0EZrTW6dM8ELLj6phMAN1XeIk8dBzJg+yAhXtRiL/GeDruGMyyf1R/LylOJLWj6FHAIcJI3LfYxSQhv34hSs8c9ZTwayuggTgxRDIo56u9KS/K2FlZpJfUa9bp3bd9mKiKa9M2DsjmuqqCmHgi6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pe++KIPj26V2fIDRNV7SmNnBBWbsBr+p3pM6mJmRY4g=;
 b=nwTf4qiQkOEXsoTQ57bPfKQ3cU4KURHf2+cTdRooA0xsZVbW9eYeok2jyyZmoqFOyetCwYhEeDcRmQtIRYtYWkzT1P9FtApCiJQng2uVYwYTE5z/3dNOuSDlHZv4KZuUES9uGTRedahC50m8odQdWvmEVC1I+3tqrS45KySqSksSSv8A1jJ1dDaFo0mH5xCOBYz6oNTf2EhKvtdieHaRotO1mMT9wbxuzwJ4FqX1J3E+2a+M/g++7+V4JkjtzQ9YsEG1K3SN0S0CBSejEItP3ib2O2vD0OgsTJ8QgM6XCwes3g2mBNEXMVzD1eTLbf+PpAWLwtYp2C8LeyRn+Lox3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:04 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:04 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 03/25] drm/i915/guc: Convert intel_guc_send_mmio() to
 poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:31 +0100
Message-ID: <ce434a73e2947aee93f8088a9a32e6c4f119772f.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 92b38837-f179-45bd-b228-08df545e3d64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|10067099003|56012099006|261102123227099003|261022113327099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: CP0hyWKsC2adi0RCf1tEV09Qi0ToFhfsmLqYkMAuzh1vNT1I9KvCxaIjeOyeAHuUzoQIEPR9KJlnaATqZ1oA1ERmGoTPOs4c+UbwUtMoNozy8267YfjmmLkjAb0UGJduLbDGbOUdTDXdiTflG5cuGu92TlaF/SfuMb9KKgnNYLUHAzyQQtel+LcaqSJqJAwUFanWmGfAGHG37Np29cctFoGxqa7IhyeQtfmhu+Qr3NjMxMXFvEEgMPf7Hojx0CzbotFhB0adkNzHyKVdcCLtjGi8szIidkg6E4DpYVRMIfCzLVBBb0tSNoKK0zIOmjU/maO2pm89QoN9Nqucgjxmwku8w8bd8k7xv4vrO4dWL26GqGvpU3C8Pr5Vw1vhqDiaVC9qXNnkgxAQWe0h3RAH9lAN7YeAKHi0roQuYs0i682/st6V6Fq5Uy2wwEDMxAY6vRYaJcI4VVm4sVWlRjh7fp3NbcXCRpeYn+0r+LR8w6zYMoJSlXjyIcq0j1zSP+4o9LBJs3rCgidjSqg2QMrgStNyhRJv0moWMx5NmZgYSNpkPa6TjKAQET4lxAYcjit6Yvs9ea7CIWt/G0Az5DiGzqO1gjZV4bNRP1CWORxyiWDewE5CICbvyG28Xz/UbBfDu+qg/vYKS5HBOrx43sWhmccwfat44+ZxuM0GvMM9Was=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXkxRTE5L2FJU2RLU0ttNWp3cEdxV0ZyOG1qTWh1cWRzOHEyKzZsdHhmdGZw?=
 =?utf-8?B?U0lCMHBxYnhUeVpGUGdsUU5JV3pBc1A1YVNiaE0zRHA2WnNLN0xuS3V0ZjdZ?=
 =?utf-8?B?QVpBQ2hlZ3RzaVJyWmxsYzgrUEVzVklRUDc4dG9lK2FRSTBkZkVSWjQ2NGgy?=
 =?utf-8?B?YW9adzg3Z0o1R0RnVFl3ZzRJVUpodDJiS3FKR3NidkVlSUpNaEx0N0FoZ1Jp?=
 =?utf-8?B?L3dsK1pIQVpRU3VxZ3RrTHZiTzJRTnBhU1ZvcWhtNE96bGtBOExMWHpMdC9S?=
 =?utf-8?B?bzJ0QXVadFdEVjBub0YwSFNwenRQMWJQTjNJeXlQNW9vUjlPN2NzSE5zVUNk?=
 =?utf-8?B?RURwY1c2RzdOUUFIVGRzVWVnUm5uZTdhY3ozNzFQV3pmTkloV2N4U2gwV0F3?=
 =?utf-8?B?NmRiM3RmV0RoZ3Y2WC93Tmp2ZmYyL3pSZjFycC9STUpHMm0xMm1hSFRIUHFG?=
 =?utf-8?B?Q2pkTGM5OWNNd0Yvb0tyanpidld2U0pva1NFWWsxa3pzb1crMFdsQ2xRQlNq?=
 =?utf-8?B?aEc5SzN1TmZvZzJnVkpFQS9xTnNFazAxK3RFRWhraW04MzJ1N0pqMy9HS2hZ?=
 =?utf-8?B?NVZaWkFRN1NEWkM4YTRVVVo5R3RrQjVuWG5jN3FmaE9pNGV6bkhvVVpKeVkx?=
 =?utf-8?B?b0xKeHBtNkZWS0pFMWxHcVFxdUo2Um9XdXV5eHlHU3BoU01yTlBMak1sRXRO?=
 =?utf-8?B?NVNOQ0gzL3BtNG5zeDNWWC8wRDVsNE04aCtTYldTL0RZNFc4M0pHTFAwdWZu?=
 =?utf-8?B?TzNnU0pTUzVRM1o4bm8weGJUNmV3RUpaL1ZDQmJUbjdQazB5MW1YL1R4N1Fw?=
 =?utf-8?B?ZlhiUFpGdFNJbm90U3RCQkN1dWZta2F5a0ZTZE5tK1FVa0JmMGhrdjdTM3JL?=
 =?utf-8?B?L0FxNTdTWWNBa2V4ZkgrUW1RV1Y0enhrN1pPbzRsSkJkYTdBUS8xU3JQRWxV?=
 =?utf-8?B?VlZBZmkzRlF1bDZmZVhiWThRK1VqdHp1NlhYc0I5c1RPVnUxVFhTcmhIVitL?=
 =?utf-8?B?ZkV5TVN5Zno1aHdaMVpSU1UvV0NieFlNZHYrVEpaM3JNaU56UkYydzVubnhp?=
 =?utf-8?B?eVhNdmJsM0g3K2hCS1lVNDE5d2YvV3phdGM1dnIweFhVak8zc0JvOTlZakN3?=
 =?utf-8?B?cDdUMUhsNU8rdzJiM0p6TGRrekhTTHkzWnhsVktGbkNINTNBNjNrWnNqM1Fm?=
 =?utf-8?B?WTVGVitnZEZXTWlGRHJyaU53Yk1wU085SzFXeHdscGJGdEMweEN3dUlLQ0xY?=
 =?utf-8?B?c0VQNGlQME93c21DUkxDaDBPSmg1N0p3NmFBT1ZSZ0lOTzA4ekRCZEZ2OVhX?=
 =?utf-8?B?dkh0aVRGS1p0VC8xd2gwc2lxS05sbFlacERsb2lLQzNYRHNyM24rZElMV0pR?=
 =?utf-8?B?cW04MElOOFBjRTNzWXZDeFcxRWYrdVhpbysvS1ozRHdrZncxZGMyTXZ2aVlE?=
 =?utf-8?B?S2lqTUtBdnd5eUJhL04xb1QydThZcDFEWEJheXJ0MHg4eHZiUmVueWVpSVpm?=
 =?utf-8?B?K2JVbHIwQ0J0SmFaOUdtMGNTdFJNVFJYMDY4SEk5c0ZvTDE3ZkgzYVVlZlZl?=
 =?utf-8?B?cE9sQjNuMzdvQWQ1aXNmVmtNc0pNOHN4T3NSRGI1RTUxeUZNTThJUnNLeG1T?=
 =?utf-8?B?aDZJQzFJMkxPUVRHQUVTRlBrZjh5SHhrdm1tSEtoT3h5czMvYURMUEM2TXpr?=
 =?utf-8?B?Z3JiNDBGUTVlbFNMamZMcjYyVGdMbTQ5WlMwSjBTdFc1WDNXaVhyOWVOVEhN?=
 =?utf-8?B?SE5mNkYvWDhBRkdZcUhuWG9zOU1lQXVPa3IyQ3dHaEd0bitaTFBsbUQvUXpm?=
 =?utf-8?B?dXVvOWpxRWtKcCttY0F0T05ENEU4SkhMeVlZRlNYeUdGNEgyMnZLdEduc0Ro?=
 =?utf-8?B?OXRaSlNCQWQ0K1JzMWdJbnVVcGJBamNmUnJ3elF4cnFaZmtHWGpKU2VhemJs?=
 =?utf-8?B?R0NuSzNCNWZyNjQzc1JYODAxMDZnUTZuK242aWkxQVUxTTBiUC9LckpMbGw0?=
 =?utf-8?B?eUpwV2JuSGd6ZjVCNzZ4UTZ4VHpNUVBsblo5cXgvcS9KZ1lFUkc1OEFaSnJj?=
 =?utf-8?B?ZkFtQlp4L1JldmpjTElKUkZBUXFvZncvOHljRGpvNlJJbXBmUmhoWXR5c2R0?=
 =?utf-8?B?V2l5UTBpMTNlazZMQlRXOGRmR0pybGRjRGUyWmFwTUU2TEY4Mkg1dDdiSCtH?=
 =?utf-8?B?QTNiNy93Y21Nc052dWpzeDY4MWxSYTNTd2lFU2U3L0dmdDlJS1E3Y2xSQmVB?=
 =?utf-8?B?V2tjckpMN0xGMERmdVJNVzZFM3ZqeU54U2NvOGRWdWZPK2RjMjJDbm9KRmJD?=
 =?utf-8?B?UFFoNFZNUmpBbDlJdVo1NWZVck0vNGFhQ3R2em9qSHdFTjNGREpST3ZzUThX?=
 =?utf-8?Q?26b9oQSfP+03+kI8=3D?=
X-Exchange-RoutingPolicyChecked: Oadaj3QbFRn2Ah9HXb6K8nDFbi3eViT7bdv6AgZ6xxB3uX1lTr61ZNJkAO4qCocr82xSwHxe1EiuVpJibbmojWh8AHGjqJKIhwP96hBfjrQSDbsy0GyifDts1hfhMndqRT7rcc0JTzncsIqF6N0EiJH/MpDc6SDRx9lwBEvK7XwSFgvNGt1gZYpPo4Nq9bzK1jM+Lum6aKKsboBGaZ7T3HnknzviRJJWgFOP+vAdGzksJIK5y8J5g0ocdDyZhhYG3zuswsKytLpUQ1sZTduhhTVBbsWG0BJ6vhStmOjm1IjFtrdHhDyfzwvvnzhgPfoMjuRQo2JXu6MFIPBlk6BhLA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 92b38837-f179-45bd-b228-08df545e3d64
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:04.4840 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /kU50CgMWfGKGc6XM9VqvV8Pt6OqtBXps6Bo+qKTike7yfza0DBuEn1lcJeO4cLzXi3wCN1oAbn0iKb1n9i7D5/w00aexEIaCwA9iHpiTCQ=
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

Convert the wait_for() in intel_guc_send_mmio() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The wait stays 1000 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc.c b/drivers/gpu/drm/i915/gt/uc/intel_guc.c
index 1c2764440323..4eb2e1d48a29 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc.c
@@ -3,6 +3,8 @@
  * Copyright © 2014-2019 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include "gem/i915_gem_lmem.h"
 #include "gt/intel_gt.h"
 #include "gt/intel_gt_irq.h"
@@ -12,7 +14,6 @@
 #include "i915_drv.h"
 #include "i915_irq.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_guc.h"
 #include "intel_guc_ads.h"
 #include "intel_guc_capture.h"
@@ -551,11 +552,11 @@ int intel_guc_send_mmio(struct intel_guc *guc, const u32 *request, u32 len,
 	}
 
 	if (FIELD_GET(GUC_HXG_MSG_0_TYPE, header) == GUC_HXG_TYPE_NO_RESPONSE_BUSY) {
-#define done ({ header = intel_uncore_read(uncore, guc_send_reg(guc, 0)); \
-		FIELD_GET(GUC_HXG_MSG_0_ORIGIN, header) != GUC_HXG_ORIGIN_GUC || \
-		FIELD_GET(GUC_HXG_MSG_0_TYPE, header) != GUC_HXG_TYPE_NO_RESPONSE_BUSY; })
+#define done (FIELD_GET(GUC_HXG_MSG_0_ORIGIN, header) != GUC_HXG_ORIGIN_GUC || \
+		FIELD_GET(GUC_HXG_MSG_0_TYPE, header) != GUC_HXG_TYPE_NO_RESPONSE_BUSY)
 
-		ret = wait_for(done, 1000);
+		ret = poll_timeout_us(header = intel_uncore_read(uncore, guc_send_reg(guc, 0)),
+				      done, 1000, 1000 * 1000, false);
 		if (unlikely(ret))
 			goto timeout;
 		if (unlikely(FIELD_GET(GUC_HXG_MSG_0_ORIGIN, header) !=
-- 
2.56.1

