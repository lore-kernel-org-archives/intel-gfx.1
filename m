Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831A1606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HqH5mo2w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F57E112307;
	Wed,  2 Dec 2026 15:42:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EF41112320
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226118; x=1827762118;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=sUNj/NqmjHE9kAQoPjMe4IhRJSTscIP4WC1GjQGtVZE=;
 b=HqH5mo2wPq3/MRlqLWr/wBCDHLLm4gmm2B2Sjo6pu3R2OQEDj3C/BrZu
 KMSJlZDI+iNZqZ3IMY9H/d7YuvIKPZUdKxJAqp5MV/30GBx2GVTbuwsD1
 Bakj1CyiGwE68PqLDtK0sJnvyEzComy3ydyPbG1nw2KmhbdlN856S9iUM
 sY19/D31ZFfveGEFb2Og1/v0bNPNwDXKkUDasuJTwTXJKlWs43MLvHccC
 JWi33LghRqKlKkDwE8yc+lVUE1G33D0kKsEMiNBNvxEjr8QH2y1lQ4kHw
 0VI24+7CshLP1OWIEaLGPWiOR8VUFip0J5wM59jE+10EKveId/VIX/33+ w==;
X-CSE-ConnectionGUID: ZV5j+HQuRjeIUeE4RwEsRw==
X-CSE-MsgGUID: fP8fAtiwTziwLTC9OKdmAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5036992"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5036992"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:41:58 -0800
X-CSE-ConnectionGUID: CqUncEXRQraAs6YNKj13vA==
X-CSE-MsgGUID: Fc3Ilv8PRTm8eBMjLgNBQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13411299"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:41:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:41:57 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.45) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uXTjvp1WjnZmjnJB68R3/9rhSDbkxCHMA6sZNFGnFazQsAPLrO4E0k3zrX1/8+QfDXmEmG+pwFG64pItnbSr7t07da5YNLCJ1vrT+smfNSVFSOqMHhDB6dHba/oQF7FIOPh2WMIQUzArB6p5iWF4A3qOpD2iqtcC56uJKaPTRI2INcUWDH8OYMHmBJD5wx6qUlY0pNsZzWtwJMIR9yi5iBYglKpVtH2iCXXJCPK04rjiN2wfMtAE0tSaby2FIC63DtQfdrnctFXyIr3Ea4SwTiXO6QrNBOGPDlXm6xBu3JCoxkcI7EEoyvC2CFlrdMALFGDUjCQKQfPkFSB+LcyoNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sUNj/NqmjHE9kAQoPjMe4IhRJSTscIP4WC1GjQGtVZE=;
 b=RhstxwAlG6nqSHfkMxM3Z35D8BHfLKyJTWwdwVAx0L1i5TdqzF8fNzeI+l2Sp9XsF07f2D1lrcBZZsT8b4UI25k9VQCme1C8N/e5/afgKPC5N1dIY1Ty8DUQwW5vcz3bh9d/Mr0Hg0bE3UKzMT6XmZ7QI8PxtlrwOVBe0HPAsr2FWYHiNciu0nEGkWPvzIvjnIxgLkTkIKAc6zmd7C9f4nQXFHOo+3NTWTUSI4giiHWtV9Vv5Fb2CDxpEBea9cK/L5ckaixQGOvHn3V+1oFSr8P7AA94KtPVm+fePfG733rbcaT1WfRxxbzWUr/LI4wrgJsZcSk36umCJeBqqOm9VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH0PR11MB7711.namprd11.prod.outlook.com (2603:10b6:510:291::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:41:55 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:41:55 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 03/25] drm/i915/guc: Convert intel_guc_send_mmio() to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:45 +0100
Message-ID: <4c57c115590ffde613017474b1bac3a6ef220e2f.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH0PR11MB7711:EE_
X-MS-Office365-Filtering-Correlation-Id: 29090a23-42ce-4a24-86b1-08df508acb28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: gN1al7sRJXtWV16oaEfoZLImBWygj5CPu2DTkW0SeWLrAnZgmIgqKRNyDf1eAYf6QwDgIB74UTOjhOYnVON1Ske/MZNYUKEhK0dhnESo0xC1yqMC+GaiCRNkIre69hbfkQeqleYZCDiMWAXZYf0V0Cm8tBPWPBGV+nqd1meHJ/77zndFrfljGkf3AYx5785DnwqWoHLoj1T22bkfuN4tUml+cAqy8BPOokbtozIh9IjYdZxeYlr7bopyF141wcHQVrFyEGECybmy/tLkN2rbHjz2UHNBox/dAcCrVJCk5qqHubvX8iqH0u1OEMNjNpms6r9EzwW5NnNFqEI61OHBM/jurVVsoYMWQykwC4qL9f5eQTsTxTI9bAzksLSid5QNfFbBnxFlEArOfnm8dwrtOrK99rlU+M/7Ke856epSeZLpsKAUpiS2COLTqbhMW3X8SBHFTgugzsjjOB+A/7iMBed0tVN7t3YMoNLVAUc6lrWLZ89/A3vodFt8W5KvZgXuXjOQq4H2Q6Zb1VkyeQaLWQmb7j7tz1lLsc+RiEDOXlhAZqI4jDMVQYcOBdgxYyjATAu9T+adm00VEbSw4QrphQyTgoOgMGUTGs9e2GAHMAgFATXtbQ9PBdErq2oCCt5XOVF0/boA+XsW1Flss2LcsbliLxC6OT707P4xt/iSiWc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U3JuRml6ZXJoQzRMQXlNaEhKc3NGYnF5NStTOERldVVnVHhtYjZlNk9zNUNY?=
 =?utf-8?B?WU1hUUwvVkVac3Q2clV0aUxHeFUzYlNEcVlJeUFsdE0zVlV2OHZJZFpqdFRY?=
 =?utf-8?B?cFIxRlRvSFU2YVpZZVN3THFOQkZ3K1I5OXNXY0xhUlhGWkNkUFVSS3lhckRk?=
 =?utf-8?B?TDlOMitaZys4Q09BbS96YXNaRnNvTkVCb2dkZTFzNGVIb0lsRFoxS2wxaFRk?=
 =?utf-8?B?dXplMnRQelJHM21EdW4yUms5bXNKcEFEOUZQdk9UempOTjlIeGdmSzVtZWcw?=
 =?utf-8?B?bjZHRjZVZ1o5SUUxZHRtaHdMaUl1RXpvWjVSU3haZ1NReHh6RGhKUzZNWlZ1?=
 =?utf-8?B?RGpUY0F3dlZhazFpK1RCUy9oMFZNSHVLa29OWWd1Tm9TUmwrbk9IbmpRYk10?=
 =?utf-8?B?ME9wNEZXN0FwRHMvTEFxTlp1cFVjVDNlUE5oY3lHM0FLbUZpRUgrcVNnaHMr?=
 =?utf-8?B?UnFpUHpWSTJ4VUtWc2ZQQUxYa2NBdnZUZStZS3pmOWtQU005TWZqUDNZbWFi?=
 =?utf-8?B?eWJDYVBCSTRGRHU2bGZ3Y3J4YnI3d25iVVNQdURUTzFmYmVDOWhCT1Fhek9W?=
 =?utf-8?B?RlVKbG5vZWtVSWUyNzAydlB0MllrcVVlbVJ5cmpFVkwyaHdFR2RjNi9vUlF0?=
 =?utf-8?B?MXJmakJLcmdNa2hPOExnV05aNzlWUTVYU2d5eEQyQWhzSlR2c1hJbFE4WEc5?=
 =?utf-8?B?djg2SXUvazVHQkNTWm1TeXVKZVJVeE9XalVPY3JzdmRSWTRsQ2Y4TVFXaEpZ?=
 =?utf-8?B?OExTZ0xuSUVBSkZaakZFWXdWNnZGelBUTEN3bE5TaVNianNtanBzb0pQSmhT?=
 =?utf-8?B?eVFzTndMWTFMbndQdjVvbU8xSXlwcEN5VEY4ZEdxb0dDc2o2WFVENzhqMitp?=
 =?utf-8?B?S1Y2MGc0V1gyNm0wR1QycVhxWkhFUXZ5TG9DTitYa2xoQkpVNGFta1VLQ1c2?=
 =?utf-8?B?ZUt1Snp2aStGNUdPZDJadC9tMytTVVk3VGtuOGJFS21nZ1ZqWTd4WmJCbzZC?=
 =?utf-8?B?Z0JWQXkxOE4zVTZLa2p5a1BIc05WVUFoa3FWTk9Dc091N3MrYmh0VTVuUmUz?=
 =?utf-8?B?TEphTkdIVVZGY0g2SEQwd285VC9rbkRyTDR4WktwRHhnSDMwbmxHNzZkTjhu?=
 =?utf-8?B?TE82aEg3R2h5NndicTloejFNWEg1SExuYXVHZ0w3MnJsWG1PbGFEMUx3dEo5?=
 =?utf-8?B?VjM0MFR5dUtiV2FiZHFyQ2xVMExnRHFlQTVZRkJJd3dKc0E0TkwxR0JVZDkz?=
 =?utf-8?B?LzRDYnB2Y1doUUpjbVFWL0tkcVREWmJPUzhick53UHc2b1hjWUpKV0s1NHgv?=
 =?utf-8?B?NzZHZWVRQ1lTT1hibTFXZzlEUDJwYVdkR2poMFd6a0xuakZrQjRvME1tTWFL?=
 =?utf-8?B?WWs5ZFYvNHhORC9iU0dWTjladHJ2UkpKWm44VG1XYlpvVWs1SmdkQ3JGVjEr?=
 =?utf-8?B?QVU0RGd6RGg1LzFzTjZPMHBJd0wxU1d1NVNjOHdIdm5UbVROWnBRanFPY2lZ?=
 =?utf-8?B?SG80YUY4WHY5aUpXWGhRd2ozQjJ5SXFmWVVsUzltRC9iOGVsTlNYV01LVDIy?=
 =?utf-8?B?ZE5nOS9uNG9HQmdUa0VKRFNmMTNZRDFFSUE5clUzTisxSFAwWWlzOGhORUpD?=
 =?utf-8?B?T1dxcHcvTkE3RlFUbnVWeXE3ZnZYcDJTaEQ2ZTlaTGlzaDJPN3RvUit3Z0ZO?=
 =?utf-8?B?SldCcWpCWFFqc25Keld1K0pVeklPcGtOZWpuOW1LRTQvbWhoeWtuVGtoRm9U?=
 =?utf-8?B?dlNBd25xengyNklaNFdRa3JGWUJXYTY1bUVKQTlOeDBMR3FrVnZSYS9SeU1j?=
 =?utf-8?B?dTFQaDRyTE5VS0RBS05LNzdNa1NRSXdKQmQxZlRBeS9yVGVVM1oxMDZYVEQ2?=
 =?utf-8?B?Qkk1cE1vVjl4c3ZPSjhzQWgxQ0VsRDhkVE90bkgwc1pmM212d1AwSmw3K0FU?=
 =?utf-8?B?Sm5aK2d6cHlLQjRPMXkrVXF6WlhWM2l5UnhGaGMycVl0VW0rOGFmd1BUVStY?=
 =?utf-8?B?S0MrRFJOUWxqcUFRNzFTeVpCeVl0OVNMYTE0OVg2S0tyb3AwWlYzU1NIdzha?=
 =?utf-8?B?MEdjaFB2L0tOSlRzZ1kzYW42ckVGb0dST2xoSkZ3U0VKTjI2MzFpOVRLS1h4?=
 =?utf-8?B?Wk9XNHMzVFBBZHJQR1JQdHM2bDJNM1E5UDdGQ21tZXgvakhWSWdOVyszc2RO?=
 =?utf-8?B?bDU1NHlKQ2FDMUpuMGJpUUpFK1loTXIwUlorN29nMFp1eElRL3dZWjlmT254?=
 =?utf-8?B?a2lPY1NYa1JIcGtJNUFyQTVPZzUvSHdVbUgyR3NsUU93VlU1SjUrbk5JMkdh?=
 =?utf-8?B?VzRObXE2ZzJyWU5kOGdTbVRUbzlVWVlMR2p5YVVZckUrb1l0Q2pwUVBWeEpj?=
 =?utf-8?Q?Bdxv8W0q4i4tTTFk=3D?=
X-Exchange-RoutingPolicyChecked: AfHPBBx3NiX28L0a4hO8j2jQ9rpwejzSDEH5XEM6YlrhknJoB9UqeFBqp/n96llf0Zkb0PLZ28E9BjABYsRngFpYS7qcquCgfm8DFTFeqeCzMSHZNif1JDvG6f0Lu5rXeQYUB4+EdVzimVS1KIAlQ9anCjnVhdDG4LvuqKuRY7ErEU/DARdxyIiOAKyFbVPYqHF0hYJqQ+3AMeaZgNdky10mbR7s4sPdVPAtEa6sdfnwMG6b4MNEG9/plH8aH0aqF7/fX14fSkFNWIC07wPdjDXUIX8gBoUu1w8DJtz9o52XXD6DjMMONFX5UEinY1kcuqp7iHEpVEQAvE0zihwEuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 29090a23-42ce-4a24-86b1-08df508acb28
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:41:55.6550 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E+ZukG24ZAwLgjlxxFhuzfP+3+g68nPK+rvQWZxnAqnvU35EVObSMCnlhilXVVRbg+bYgxWXdVT4ckWZADnqjGWXhafAKWCQ57MnFI2sPi0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7711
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

Convert the wait_for() in intel_guc_send_mmio() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The wait stays 1000 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc.c b/drivers/gpu/drm/i915/gt/uc/intel_guc.c
index 1c2764440323..9cef066432f7 100644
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
@@ -555,7 +556,7 @@ int intel_guc_send_mmio(struct intel_guc *guc, const u32 *request, u32 len,
 		FIELD_GET(GUC_HXG_MSG_0_ORIGIN, header) != GUC_HXG_ORIGIN_GUC || \
 		FIELD_GET(GUC_HXG_MSG_0_TYPE, header) != GUC_HXG_TYPE_NO_RESPONSE_BUSY; })
 
-		ret = wait_for(done, 1000);
+		ret = poll_timeout_us(, done, 1000, 1000 * 1000, false);
 		if (unlikely(ret))
 			goto timeout;
 		if (unlikely(FIELD_GET(GUC_HXG_MSG_0_ORIGIN, header) !=
-- 
2.56.1

