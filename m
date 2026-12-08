Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48449606A32D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wb9a+im6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7E1D10FA14;
	Tue,  8 Dec 2026 11:59:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4412810F9FC
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731164; x=1828267164;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=F7wsqKLkvblJk5P8SfSyq9t54v8V7XymadLYLmxWKrk=;
 b=Wb9a+im67U/LkCKLkYn7h+4PtuQVfTy+G2AIWLjcGV6R8JYG8dgKo2Ci
 TTRMqUAtDrz/OAdjEUDwDjxxxnD+1iIMoqc/6oZSbaicREqMftIeUyfWX
 WQp4ARiMHWYTW33dwWwACg+D9WpTMN7zgK96GFu5zGSKQzX+TGUxFeawr
 rvq3eBEiF21Hqmwq4DXbgZwiAH159Lswbk9IlseLIh6pPFBaLR1RaHKrO
 BaUTBoVlmBJCP1q9eXWo01vhnve7S+3a0ESP00hSrIGoypS+hINAc2DlU
 gBXxKMvfyV6dCz1h0zTlnRPYaUwNvZgi+2+IGrmEp++ld8DaHrT19rZGO A==;
X-CSE-ConnectionGUID: DRGtfpGRR3uEJge/K34jpA==
X-CSE-MsgGUID: tFCmKS9zRP6ZRUBF6vTpvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582306"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582306"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:23 -0800
X-CSE-ConnectionGUID: 4FwIrzDJQRax4iZOia87DA==
X-CSE-MsgGUID: g7a0+4UlRgSxYPf/RBp84Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557553"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:23 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:22 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.66) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y+kH7UTtBF5cr3LaD9X2jjUD/UpyHe2+aanr7rAsJ/5kEKeCuXWdaYp71A5b4d28cJCUZ8ONXUd6mMRqTWtb/KCoHjBrSgrZSPjXj8H8KtfxWoAcwiTzzOZkXyx+mM6cNF2WJKSXRWsmH2Vsw2XwZy1r/ewtDPHSOZ+yU6sjszINPbLc2/++WOr097csV+zgsHDbSu9NNtpHxeAqNjSJ0VoqBAyFRDvYCE8mSe0Au8X4bOoMNBnlMjQC+TdxZlhQ3nzMOWBUdFNAA73jfOLN0GPHx+QzqJKY/ytWVDhYALgG19keV50z0XYFEnOeK0ccltq0rUAm8zmNr6O/OPZZMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F7wsqKLkvblJk5P8SfSyq9t54v8V7XymadLYLmxWKrk=;
 b=N8F5/G7RiKvupzfP4bD51KSIlBPsac6/0ipqlYIS9pV1u7pL0pSIb4yKdP8YWol+u7e9miVdLiq2V2+qEIh4JtSd2i2Ddq/prwaxKnMapLDdWBtp9U8u2kwlhZAF3Sf0LSAPjVA3V5VI5R+cCLLhH17Q84bAqs/IqBFCXvYt1CyVamTLWoPJ81q70WgsqJ2RG/oRkEW2378ep6rxJ3Tpg8mpGOcF0FWxmUiXzlnLL0AmSlqPggHLAtjqjoOjxpB52+Heka4tMzSMl/t+ZpRoeNKsYHvewlZ70XDzgbT0T2CNdyZi85pLoYt1ats6kxlGlV+FA55lke59kc40W8Vu8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:20 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:20 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 21/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in vlv_suspend.c
Date: Tue,  8 Dec 2026 12:58:37 +0100
Message-ID: <21602d3b9e6cd24a7f269a17275ab942199b9810.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 1ec0175c-f586-4e50-f13d-08df5522b13c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Hqv2vaJ0aeaOMmijymB2QxRpDOLr25HBAUl6vypS0cXBBAIVy7I/mLheMp0s4kCBGiB6Y45slIFmWQ+xRzG5RZ4+Zm9swxFBa1yyj352U0Tqie8a/0RmasaVFTC1lV5j/d3DZHhiu8kCe+UMEO4YGsMsfqkjFZhc7tVFAPgdsRu0twz+Uocuy5OeCIBxlXybpMTJOX5xuW8Bk8B1nZfaeOkxtbV249IOziqiWSFR7ip33Dj51W9eeUyfdYYN3NOX13/uR9ZZKldyMJGY2+i1mkbebCz7/V1qzHm6ozEuixgkJM3Y22AeUw43aDwC8PEcA/BKPFzwMeHJ7ZEigpGUvg9WUAZNAxnaanVXN0MggA0uBfTlkioMIhFoMoZYPlI6m4jhgdQ1QdoHh5owQEH1QgDW7kuyZW73by3NNCfouPNee+T9TgQ869BdWoyUhO2MOGczM3ie7+IZaR9WLDXiyABqqxOKsbEFtqDrhrBpUy+yEVvf/f4tmMIOTigNMB4zgcJNNDy7wAkPnHbSvddK98845e8nbxppA0gMRg0+OOFrSsikAhOQoM8WzIMOnjK025FlhzGP3LZ+vcfIpMSOVuU2DpxLA948BLY0ATCWKIXA5kC8chjS7nHMHEN/8JgwyVREoQ2mqWVt72CAxCHG/LQFz3qCKi0KqedadLtMF8g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RjFoYzVJQWhZTUxnMnNDVGNWdzFWZVFxaDc0ZVVVTUgrNnBkS0haVkFldGtY?=
 =?utf-8?B?YlVmUzJ4MHkxOVFLMzFFZER5Wkt4THQ2U2c0YWs0b2orRkdraFJ4cXFESWVV?=
 =?utf-8?B?QUZuUjdzWlJ6NkNhYWJYTUx1cHhWa3V0emZTbmVlRmJuRm9WSjkvTzR6Z1Vw?=
 =?utf-8?B?VHR0dHF0a2kwZng3OXYwSUk0eW41MmJNUUtQLzIrZEl3K3hXTmZuQk1vc09X?=
 =?utf-8?B?VUVVdDkrcmV0RzZmeWdNa01oV3BmVlMvS0htdTMxOU9JUXorcEpDOURzWFdS?=
 =?utf-8?B?K0JnQ3QwdWVRNmxSVUlTcE9oYjFDVXFPb01FZk9QWUR1RENOZFAxL0g0V2lQ?=
 =?utf-8?B?ZVFvN3NMOEN1UjM4a3FybGxvekNmTVl6YVRYYnF3NkRRSTBPM0pDOTh2NStm?=
 =?utf-8?B?OHROd3dxU0VJenN1T1M3ODd3WUx0akNwRWdMbGVYUERac09Vd3MvVEVPUzIz?=
 =?utf-8?B?b3k4VlFVa1dmN3JQcW5kUnpoNEhGVmJNZHIvYTV3eGlWaW83alVJVzRBV1B6?=
 =?utf-8?B?bzVwNGJQdGJPaFNkRTcvMng2dnkremRwQ0Yrb0lNeGU2L0hFMVUvUC9NYkRK?=
 =?utf-8?B?ZEtsS1Jwb1FpU2lsMHdzN3JUcUtINWd3Z09GV1F1YlZpaUlQVm5WUWszYU5K?=
 =?utf-8?B?NHJxTEJPdGFqalJ6eDIxbnY0a3BZeGh3aFp2bmppMGM2TXVqbWxxNktGSklm?=
 =?utf-8?B?TjVHNFZ3YlBiOU00UDV1ZGN6QllKZjBaNXhNU0Y4YXk1VHR5aDRmY3IzZXNt?=
 =?utf-8?B?RlhZTE9XMkZiTm5JY05Nby9KOXA0aVZtL2NSaXA5Z3IvNDZySjhuUHJmdUo5?=
 =?utf-8?B?TU54bGJoR3ppcVRzcFVlMzBqU0NzRDhTVWE1ZFhKcDA4WTRGM0VkVTl0Wm5r?=
 =?utf-8?B?M3ppY3o1YzJ1dE9YZXdya1dFZ2pNVXNRTEtJN0VZVnlNczRyRGtOOS9aMFVQ?=
 =?utf-8?B?WmJJWFdUd2wyTjVoazU5Rm1VSHBCZnRDbmsyVnNTN2hTek1hbE01YkhwOFNi?=
 =?utf-8?B?T0F0Z0lPcXJtOTQ3Y29Qd1hUcWJzYkxWL0I4OWNVNHAwd2NaNlRmTVRvQWIr?=
 =?utf-8?B?WHBIZjI0TWtDcThrSjA2K3ZLRVgzWnVMRXdvRm5aTGpISDl1U1JkbDNJRWx4?=
 =?utf-8?B?dXdjR2k3bEpoeXZseEFMWjl3ZFp5UDNEaVVKbWNhVzBOQU96OEVSUXFkdCs0?=
 =?utf-8?B?UGJreDJCbytjZlRGbEtkbkVIUjc4SVRJeWViNlZ0MndiT2dERlJxMTF3WWNM?=
 =?utf-8?B?dVBOVVE1Q1pSeXF3UU5peldTTE50OXk2VVgyMXhVYUpVNmxSUjRRWGF0dTc2?=
 =?utf-8?B?aWlBWjVBdmVPRkc0UmlnWmJWaXJnR0wzREJsb2x2Tnl2OUNhM2lpOEdmYm1P?=
 =?utf-8?B?SkZ0Sk8zOVMvS1pJaS9KMVNqbXdYakkvTnlneVhBejBBL0JUN01kRXZTaTJG?=
 =?utf-8?B?R3Y0UnVKakFwWGJ0M2ZtakpKRkhDeWZlaUNDOVl2cTNFZmw2dUJHSHpJeldu?=
 =?utf-8?B?dkU2TzZickxxa1AvR3IzVUxTZjRwTjhINnRqY3R0cmhONDR3aEhETHF6MXRU?=
 =?utf-8?B?NFl3UXVPUmNzL2s5dW5BRjQxbEpVT1VoZU1VY1ZZUEw2aHFrOTBCTUVYczJ0?=
 =?utf-8?B?OUIwTG1aNkJhVTZYV1YxWWd4eFdkbFgxVHhpNC9LRmpMZVA1MEk2aTJkMmkz?=
 =?utf-8?B?d3VpcEVKeDNSSjhhZkNNL3VDRmFFK2FQNFg0UDY0NmtsQUVqNE1MZDBVNHJo?=
 =?utf-8?B?VXREU1hQQ043VE8xY3E4QlVUVVFKRWQxUjlsVDBxV1BGRWJud3dVOHlCMkN4?=
 =?utf-8?B?cDFvQTFuRE1ncHdhKzJ6SVRKRVMrdmtsRllRczFCbVd4TWdUK3BQUEgvcXdi?=
 =?utf-8?B?eDNIQlhOelROSDloTWJzeWJSMXdoZEtQU2YzZ1loc2ZZOGNMb1pGdy9INVN3?=
 =?utf-8?B?d0c3N0JrdE5tSlRsNjVSTmd5UEwra0hiZHFmMGVrWXBPZjdLU2xUa2VaaXZ4?=
 =?utf-8?B?S0pTVGJIRUg4YklrWjFNNWdqd0lTejhPZ21xT1ZXaWllNW40NE5taHJKUFlT?=
 =?utf-8?B?WGlmNXkvdTBMTzR0Y09zU3czSHJUeUxrd2ptekx5YTJBakRpenozQU1iRk1j?=
 =?utf-8?B?WnIvV2xtQTgxY0F5VHpmUndydDNXbmpXUGpndW5hYnZ4SGZLeHpJY0x4Y3ls?=
 =?utf-8?B?NVZRNVVpTzFVeFVCdXY2Z0ZBYk5YOXYyRW82NC9UQVNZQmxGeUpqS3Y0YnZt?=
 =?utf-8?B?QkkxWTVxOEtmT1ZxaXNoM1NGSGkrZGh1OXZqOGxrbDRwbkhZdjlMOWJ0Qkxu?=
 =?utf-8?B?cHN5bzdkaE5Ha2tzZXNpQWcvMGlndVRNVkhTeHdycURIUTdxc2ZVQ1pPb2VO?=
 =?utf-8?Q?SqAD/zpdwH/78Fzk=3D?=
X-Exchange-RoutingPolicyChecked: KJtHOl5qc9u59mWGDBgcULfPwGQs/J37qxk6d6rQoZoykgIX0ZY57qsf/pdH+tgpOtwz0dwRa1gWDYAXnORbueGH/Ch8WFjMKlrIRMrVvzTGfbJX9Wy+UJWWzQ8B/y0rg1HlTtWElGPo2OqzII0ieJXi49e8ED4yDnqvDWRSWfAvMq7RZEzhIKxRE/SwIDESjMq59Sb3YNR8XJtyAF8/0UUAbdAxtjL3qAmhT3232HUF6mqPaKfxcDePla98dvd93pHWaUZaEVwF4kVghabU5cDfPFpl0nHo2Hi3435SOIhDnBX7VvD9C39k7kIn4t3nv6eY7v+6vwEwyQqJdtQJww==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ec0175c-f586-4e50-f13d-08df5522b13c
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:20.1819 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oj6bPVkL0gH0dP7xze9UCr3Ccn/G6djk6H1IGRbMU9qQADFVG5C2wnvc3W3cI3Dz3Ha915b28038YYFJFKtfAvbf8s6MVumDHzjLchOYuN4=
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

