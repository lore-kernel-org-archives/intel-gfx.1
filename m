Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165A0606A333
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JPhF4iSo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9222112337;
	Wed,  2 Dec 2026 15:42:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BE2B1122F8
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226157; x=1827762157;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=F7wsqKLkvblJk5P8SfSyq9t54v8V7XymadLYLmxWKrk=;
 b=JPhF4iSoInAWhmz/rL2KbHSBeFc4hCaObONCaufDh/riEa/QuHHc7ZWl
 b001eojYkehRPlIrTJaM6qNiKIGeQoyFEGXsT6M+GpQu9Pkx8isujoGe1
 AmGv4uvgVjfSgVUk08hPcLvbZeSB4PtZH91GF2F+vortJL8hvj+X51MCQ
 UCbWzT1b51R66StPSrpSb9KJe2aVwAchW4cYxayb4NDLD0PfQ5LOeOaTK
 JHaFKjLKAXPTiHvpoSFq3QsdLHEX0+aT+0LUtZ4Qd5r8OmTTD22WXxlzq
 Jc58qGTVn1C0faA0FLk+hoIx4x4HCyKboZp+WRabDJT7OxaElhkpGE5iX w==;
X-CSE-ConnectionGUID: sRUb1qqiQkStRuggcEUNrQ==
X-CSE-MsgGUID: FsINDkejTIiCH07uKMHW5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5071678"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5071678"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:37 -0800
X-CSE-ConnectionGUID: 4AzyRv+8TT+CnKtu9fJlpg==
X-CSE-MsgGUID: c5wA5wDpQyWmLD8w5iCZww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13939743"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:37 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:36 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.71) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u19b0HYS6YiurjX/xCcLIKn1eyfU9zH1Uc/j0MtXe6h2spTum32o8UbNcn3iUSRlCHxmxgq7ugwx3EBNXO9H9PM+hCXfOwiWyI/tzEYdcSQYYdqGSoNQ5+Gn4DHFLUCXqOc3KuX1fXL+5K94aPOl80RvIUaMzSQr38frI0UB5NgfrOG7o8OO/fQ8HnKzhdq6n0EjsXhQnBw/1uorwjTyhqeIzjBNJCvDfqTF4Snj4jPqX3cN0cZKAMBNbdUpwOCF8gao3Dfn25p9k43VCssC/sgxCmSC8WIQmYW87qXXdwb8mAXb+c7gStSn8oyxBdI6vxFj5NU9BhqRSAKq6gBq1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F7wsqKLkvblJk5P8SfSyq9t54v8V7XymadLYLmxWKrk=;
 b=jIIsv9aGHw7IoTuFX2jHndZGg0j6IyDF0NZMubu7DTXallEoTrMVlXzmfVN0qy8DuWA+g3S4gw8EI0xmSrCEn/dM9GiS8bfJ7S9dfTWpRu7XE6swrbE9P3pbGfY3BD1CZNTtm/LaouX6wafOORo+goDV3SBCD7tBBiJ/580u8HFU3RCCqbx/+zWCg250nxWsfZxADIKPdmzLOo5xB3gy59b9ad1BK+9nGw362Z5NYbPsfoaQ7hytkTFxRacOd7LfxIcXAR/Fq7Nj4VtY9cZ2KyHmTr3W07awJbvu0TgoXUgb6fUVg9d1qgHBw0Wv1JUw4fpQLP/MOLD2/RJHtG3EGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by IA3PR11MB546668.namprd11.prod.outlook.com (2603:10b6:208:620::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:33 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:33 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 21/25] drm/i915: Convert wait_for() to poll_timeout_us()
 in vlv_suspend.c
Date: Wed,  2 Dec 2026 16:41:03 +0100
Message-ID: <4ec50e5102181a27a8975c2de1575e5409977c6b.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: f93e713c-81cd-47db-8816-08df508ae18b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: jrD26DCYxI3IgR+zqHxEMFZehoBkGFNrLnJxJt2iDxExzGe7aK1FfKm1e/YJaIn3+FkNNvzycqGpEbBQcyIbTcDMkCFdq0dkfk5+tC3hKhJIp0hByZYtOSXxMTQbrIFQ4yHMFN5kH+YlWFZNJ9zpaB49z7GfjEDwefWJl6694VsadjHGnO0c+wdQX51D0XRUSmP1iNW8DSVPQGnaXcA6ZlUwVtyrGuaYmqwZIHT9MMdujA9Bj1nE8V+5aoV6vfxTvlD1NA4WANLUq6NlUeLaTMtZwxH3kxLHdR/7iM1eqVWbu14X1/1c+jsxHtvKWOh+O8HFZRFGIflRGD3CJ6DH41eUsZpzuaDDqDAViD8eHhi3/b4mUe+7Q5ly1A4zy2CRlA21cKs6HO36sYlXUN2SeZ5yrR2dUvJ14T+cGc0/2oUpgjxbnUmcf7wGaujUbBwRpOzp5D1IXxTnw+bIXxXuH8vv9Tyse92da/7wA4O9gnA7fgRysm3/KV4AJ0/CjHHELKOHUW8VIBJJDKxMYpt5jM/m4qWmxaTnx4FK09FXIKUm4VsAZYijQYwujPRXdNyVO3EBtsF91QMM98SB14HfBL0jOdcuNSVj3G1V+GQUiDukNS2BzL9cvzdDiEXvOJIBrGINVboJNNWFn1kQ1YDwsnNFXe8gxwqiAGwukmDdkxA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SytxNk9rVW84ejhsV2RsQzBvSVBZdHI4cFVZazJLK2VSWnRweWlYNnpMVU1p?=
 =?utf-8?B?WDZzZ0ZGRDhjai9Nd0VEU0tEMGphd1NIcUs3cncxS2RhM0dDelNQbUJ5aHNG?=
 =?utf-8?B?SDk2ZFdzSy8rYWpnWlBFd2xReGNGSG1OdEZERDdqTExpRWUzTnZJTzdvMmJU?=
 =?utf-8?B?czRTNDFGdmxJL3hlWWthVEZxbnpjd0x2dW9XVllUckhmdXNZZTNobHlSejUy?=
 =?utf-8?B?Z2M4V1ErN0VzV1I5c0dGK3dhbTdxLzB4NmRLRHNQak1RdGJtbXJYWFl4Zmh2?=
 =?utf-8?B?ZmJ4anBrOFUyejg2WnlxMTh5RHJoeEZKMFNVTE1XK3V1UjNLUEVzKzZ1WCtF?=
 =?utf-8?B?YVNGYk42UUN1bnJQNm1uVHRubkNiRUp1aVJaZXZUQXRrc1RSMXB3T1QvYnlF?=
 =?utf-8?B?dVNIQjJXMDNxbDFnOXZ5QmZFZkw3cThteXJCQVB6dnhpRldyNnB2ZVJuVXIx?=
 =?utf-8?B?NlZ5TTlaVjhGVDNMWHZBbU9TUnhwTDdJV2RGQVpsT2lPbkZoU1pPN0MxYzAr?=
 =?utf-8?B?WjNGcUp0SmdIRDF6ZFFON1l3V0RqYThoSUVEZG9jNTZOQmxtZjNuNCt1VWlU?=
 =?utf-8?B?eXpWUS9VSTl3RjZWSC9panBHS2NrR2dOZjBaL3JhVzllTWxZUVFzSE5IaDhq?=
 =?utf-8?B?dUdwaVp3a2FHZlVRKy9keHpHa0l2ZDk3WTdSMGhxeHBVdFlLUXlNMlBxbDVE?=
 =?utf-8?B?ekkwTEZ5ZU9Wd3NEbUhUQm9JTitTNjV6VWNpQUZWWGZiNW5pOU9NaGplYjQw?=
 =?utf-8?B?bXdQSE5YVWZUWjJPMjhSaUpSVlpEemdQbnZhdldrTnlMMTF4dW1rdkNnQ0N5?=
 =?utf-8?B?TEZyQzJnbnh6eThtd2VaakZHTWVUUjFxd3hPM1FSSW1COHhSS2NtSDZUajEv?=
 =?utf-8?B?V2pxb0dvVElwMEFUUWdNblJZTW9xaGlNbTJWV2dkQ01VV3R0RzV2TmdOc05t?=
 =?utf-8?B?dFNVbzdxOXcrYlZwZlhvZTd5SURONWQwK2RiNmtQMFBZNXB0Tmg5NXNoWVRJ?=
 =?utf-8?B?K0RTZUtpbUx4VEJDLzRBcE50SkNkUHBSYk0wUTlGKzFEVTVQUDhkSHlaTVJO?=
 =?utf-8?B?bzN0ZWxXRXN5cWxDZGxTcEE2QVZ1OUExdzdHT2o4ekpMNCtudkVZYlQ2N0pU?=
 =?utf-8?B?WStoOURFa1FTMWx0Q09JOHVZVlY3WDBjMU5QZ2xnWlJheUdmODNBMUlRcUxN?=
 =?utf-8?B?bHRZR2J4WHcxdjRsWmg5UGoxdXA2SUV2RVJkTkpmTHhGK0paZTJOaDRFWUht?=
 =?utf-8?B?eWRxOGVwTFc4Yk9HUDE5N0djWlVLanVtNmMwR2VNY3EzTzZKc2NhRXdEV3g1?=
 =?utf-8?B?Z3h1M3RQMkpOenNNdnc4M2NSd1gwYUcyL2N3UGVLZnhyS3FZT1dLTFFYb3hp?=
 =?utf-8?B?YjFvYWZuS2xZMUZXVm93cW9IdEtzQ3pYeDdkekZHT1FjRTZLaGpob0kyb1VT?=
 =?utf-8?B?V1hTR3JuY3Ftc0lsVFlMMXZSWW1pa2wwaHUwN1FTeWNqR0NXTlhsUXMrYWRC?=
 =?utf-8?B?QmVoaXBOMmlpQ0g1Y0tqa3NNT2MwSWs0elBqbzRpQlZaK3RkaDlnZzBySVlB?=
 =?utf-8?B?UGwvYStJdFd4THo0Q3Ixb1JyaE5FdGIzYmF1dW1lUnBqbDNINjVralZka05j?=
 =?utf-8?B?TTNQOW9Zc1FndE43bCtOeTZpYXRFTkpubit6eWFST2U1Zmh2WG9aQUtzZEZV?=
 =?utf-8?B?cjMvRnhHVUtSZGZMZGlYZWhQSU9GNXEyWi82RXZKMFZUMit1RzFxaXZhTDZq?=
 =?utf-8?B?OVRBUTl6VXloRldRcmJ1eFEvL0ptaUJRZVl6TEx2dE9JMVEyYTNiSVc5QjJx?=
 =?utf-8?B?aTdPbGoyOWNtK3NvdFVDZ2NtaEs1L1kzNDcyMWxlTXV2bnZWbWUwNVJZYUxx?=
 =?utf-8?B?THFkSnZLdzJ6NkNiVGhlS0NhaWd3VkhMTmtENTdKTnBhbGhyZ1BWOE9zWC9S?=
 =?utf-8?B?dHNmMlMwVXo4Q1lXZmdoRGhBUmhzbW5XMFAwdGJTclozRlFUdWtuRHUvTlJH?=
 =?utf-8?B?cjZBeFBqOGs3bkdhSUpjVVpZZGJNRjlyUFBIc3liZjdEdStDZ0VzME1qakZv?=
 =?utf-8?B?emt2NUMxVUtMcXp0ZE5USFRVM0c2TVE1RW1XanRWd09DeGhvOXV1ckRoWk1S?=
 =?utf-8?B?OUZ2V1hpYUhvRGNadXYxTkFsNXlPeVN2bVh6NEJsOFU3QmxtT1o5bXp0Tm41?=
 =?utf-8?B?eS9NdE5paUdSQXRlcUREQUx3aWVaVnNvRmpxck9ia1FsRjlOeVVUdlJ1eXZC?=
 =?utf-8?B?aFNDRDlVcE5reFNGRGd4Rys4RGNIZGpsaWdSVi96Q3orK3BTRFgzeHo0MFJN?=
 =?utf-8?B?OW9zaG1neXVzWlZ3VmQ5alZyNlc1dFl1SUdVVExLR1d2UzJWRmwxQjFDOEt5?=
 =?utf-8?Q?+GCFLFTcpbR7o7Cc=3D?=
X-Exchange-RoutingPolicyChecked: lw9FSFw9xQlCsEmDG+HIqdnfNu44K5M5ptWhbiqmh/3IzUHkZTQg09jNqwMsOeUZl4A5uhkmlv2kUDQ660ok6W1edSMKN/OiY2E2whqtdchBuEdZLoOSX//Lh+OA7+kzyIy3PeB9xRxwBTUZNKydLsYsmUyHU1e5/0s8Q+hPRnpXcAAYZNsQZc5XLKBnnCz5nifviNNU13qHJRkjWWFpsoRKbwHtvjC7kYgozMbysOOMA4FFgX0rmvUQatJue2MbYLNWapLovCk8vCrITtJZI0SiOuwWXycL08Y8Z9eB8kaVgnfllikHjnL7rqoeraGcZS7DF6vwiOabp/rWQEwpfg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f93e713c-81cd-47db-8816-08df508ae18b
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:33.3057 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: naLVo0PAkeqgvmaOCy/bPo7qA1fusst63rSS87SI8QwLMNC7o4KxMhaBkT897YFMwv4D9qAaDu+60uMicAIL4tvroMiHZIqye5kbNcmvy7k=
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

