Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D69A606A68C
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FxxGxh4A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0C05112326;
	Wed,  2 Dec 2026 15:42:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4FE4112328
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226145; x=1827762145;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=tZGO0MK7MKEBOwRv7YJX6fAr7MQyeqwCUZLoEkJEpZY=;
 b=FxxGxh4A+L3HYv+qCEPZb0yTmwhv++3mhX/Y06iDPV/gU3PwrogPsffB
 M9q3q9dvWCyIV0fBbitkvpvHM82HeB2sJgsx90xcnFdiGNGUsMKMiCm2G
 RBUhhi7Yf0/11AZQnUuQ5UpETnANwU9zW4sjskG4s4IYnIjQpjTrPTDfj
 vQOsWdxW+Rqvr9yI/8tbu6GcM7DwiGvCvMUJlwWx3faFKSQxmGjiSJnS2
 F5qbveP4zD1EtpSy6oywYwtgxG4WKCirGDsM4zra73sHvUjqrkIQteQqW
 3EJVDhHDpDPQy022sEu4I4RgyyzkgNYXJ0uQ6+cy3fmOjo1TjFtsHJe2S Q==;
X-CSE-ConnectionGUID: ECr4DgVATKW131kWdoHCJw==
X-CSE-MsgGUID: ls3V6GbdRHGzPZ0JpihzTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198772"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5198772"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:24 -0800
X-CSE-ConnectionGUID: QNOsq1gyTj6NKItICFRlPA==
X-CSE-MsgGUID: qtC/FYM5S0SOw/LnXGTcHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15308297"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:23 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:22 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.1) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ChcSOio+hRrEt6AI9oW9zoUiAazlTVFcTnoAPp9jfSC29Qvjoe62w6CJP9PT24rjXYSK0zHQvZU0n4rcB7msOiE2w6dWLpopzrnTiShx4ULw51oY7I3nEacqasZTopZhBNAIllRnrQ3/AdOLIfVJ/CbupFNJbFccROhJ/UFZDNTg+rUXihWwPfCNF+ltRPZEmEHYBKZ6/QvLFsUiabxijpYxkO9S6r7rDkuufxBkgMoRpSaPG+VAgaCq3P95YlJvuAoVArPfztgDpuD0QO5ZpNxPuxWMzZFQZToaTt0n71yi8xlAJiyQ4QsqngSD85eT24ula21sKNRx0TvRb5QLPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tZGO0MK7MKEBOwRv7YJX6fAr7MQyeqwCUZLoEkJEpZY=;
 b=GpYAgmubhNnkl9hPxOhJYuYvPWLXsByys/P2Bq5gKCg9anDqFHMdXSPm7m/AJuBqcgvL9fBMckuO/jQaqSSDcUkfRiqUU4c3WYsmAe9ROnWb25V2EVp1j6KwFA6CEriXBRdrDNg1B6fZZNRx+nU7nyarYyRt4k75vsGs838NmNgNM6IG0RBP2ZaIH6F0itkdf4fXZZ/CikesdJ2+blmPcCTy2An/oCJlu7l7MRkdd07JkMuK8se0gzd1yvO+otkcZvghTGkYPXFD7xnzDs36NtPA9XmKPSzYoTEBsW99GYSr2vADYSyYRm+7YN6rvQSaOWI93rJZttC0ZPnRfHvNug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:20 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:20 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 15/25] drm/i915/gt: Convert _wait_for_atomic()/wait_for*()
 to poll_timeout_us*()
Date: Wed,  2 Dec 2026 16:40:57 +0100
Message-ID: <fc4a80473d3cf1d3ac4735aef91ee64bd4097d09.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|CO1PR11MB4898:EE_
X-MS-Office365-Filtering-Correlation-Id: f82836fb-59d1-46fc-114e-08df508ada2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 32Jot7HH4nxTnA5pBWT7wwbB86yHCxSH6zetbUdV3vf6eU7ZEXrtXbJ7GHRuFqzdrob6PvRcPbgF1Fic+TlXx9cnU/tWFRdGDipOMIMuEMB+ldvH7FVQCoWOnsbLOm+fOttJa3HK7d/T8m+1JfFalwOgmzY98CpzwUfWf1/JyxdXxCgkXn/xS2QRyi632qBaXfN/sU7luZT2m/boI3AMTMpLEfEW+BBoHK3Ftbgz/r3BZvMObFh5xO6nvH2rnPKMmdA8uahS7aBYP/3BpUQU27EFt9EAMqRWkH/ZHEHXsM6x+tpbSxVsFKzHXIOwCse6adRbr6gweaNs/qHxpy5JFjIGEAqIwfxB7DAAtjd+XQIZIO7ULd5bNWuw5z1/8b+ab1eLaXqSNbNVtLYRZWbx9MSvazR9JBiE1/x/m/BhyKT35gZo4bSwocNTmTo05D0VqBq7oIUWLsD9haz1iOoJ3cwAHhUbmWTP53lzpFvWQxg/V7A0JqwFTkA0qSEs0oAhbxBLn9I9xGL05A3sIUzaoN43gLYDSafsCZaaOlJDVP3zDeiFRGMtHvTeDuagnl0adi1MRNT3VmP9h9WyuWa5+GKNTRxXSjjDTimZgFSRWt5lnFIUgmPSufM4c6CpIfbF2R/BNGWQqxUZz6Rnx8114kv7kH7idzZ5qY+JgA32pPE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHY5YkhTN1B6Q1lrRHdOTWI5L0ZsNjh6KzhsRGJUWndieXFzWmp3K1JTZENn?=
 =?utf-8?B?aWhmTnl3RjIxTHdzSFZmSWVOV3pRSncyMWx3MEpIa200WmFxN1llTlhpcDB5?=
 =?utf-8?B?bm9KYm1IS28ycElMdDVhNzNsZVQzUmpHN0JidHhwWmE0ZjdDbklYbkZHMWhz?=
 =?utf-8?B?Ukx2bWhxaGN2VGxGeDVXdVZkSjFod0x2TXJhZGx6N1A4TkhvMWg2bVNXM1JQ?=
 =?utf-8?B?Z09rSzhvbS8rOWNqZGR1L25qVjBhTUlBNWJGTHpRTXg2UHpvM2Y2MUpkcUZD?=
 =?utf-8?B?dXd4cWFabWFaM2M5Q2JFbjFnRmorL2h1bjV2UUxmWnc2Z25Cblg1QVdCZ29m?=
 =?utf-8?B?d3JGc3h0ZWM2VWdKdGpqWDA1b200dk9GNy8xUjBEWUJ6d3h1K0RnRHZJT0Zm?=
 =?utf-8?B?aW00N01wY056VldMTlhZM08xZ2xHV09zNXlySFA1T2xydWRDd0twcVd5andP?=
 =?utf-8?B?NDloTmU1dkR1RHhJSXhvdGhMaFlFUlE4aDhNVmRjcVBIR29WOUgwRHZNNGVY?=
 =?utf-8?B?QzZvNmZ6cGN2V2JJS2NXQW4vMWdicHRHZzB5amhkV0hwN2xENTdXZ2FPQjVV?=
 =?utf-8?B?bXhjWXRMbytpNXZEdyt1MHpDS0VYc29CSEZrVlNHMythQkVkUWt4SlBkRTkr?=
 =?utf-8?B?aldQZmxqK2d1MmxpMFhkbUtDMEFPYUk5cDhpMk9wNUtqbnJZZ1lYd2J1RU5D?=
 =?utf-8?B?czN3ZzA2clZ2b082bXhTTCtIM3duWFhrWHRoRjVwMVB5N3VMZUxGS2F4b1o4?=
 =?utf-8?B?TWVPcDArc0pTWUtyWE11OHdZUDd6aWJXNEtDSzRrOEQvREdhSUtHV3hpbU9R?=
 =?utf-8?B?UG1jSHVnTVN6VFhJbU1CV0ZyNHVQaEcyWGxmS1lRTTNCSlFJWis2NkR6ci90?=
 =?utf-8?B?MmxyUVB6Mk1Ra0pyQ25HbTdCZE4zR0M5bTZuN2xQY3lTRnY4RWlCc21CTFA4?=
 =?utf-8?B?OFVNNGlGVGhQZDVpRlhJOFowUWNaeXVwdWRuZFdvU1k4MEtEVktWTXc2dUM3?=
 =?utf-8?B?SDllUUJTQWMxaEg5ZUJRSTZ3Tzd0NFBEZlU5bFJtbGw1S1EyZXA5RnFlZVFN?=
 =?utf-8?B?aXdROUx1MDlNWWFDdU5UWk0rZXk3WmdLOUNmMWZKR0xobEYrZXIzM09jbktj?=
 =?utf-8?B?NHRMVThlNk1ET0hMdVU0eVRralJSakJ6MnNhU2N1YXdqVm9GbHpOenVtM3lG?=
 =?utf-8?B?SG9vd1pDTitQYm9Cbm1xRG84VFBCMlVIYVNkRGRiek42WmpJdjdFdzJrVWZE?=
 =?utf-8?B?eENxa1pmOXNSNk10ZUt6MExsY29qYXZFWjI3K0dQQWgydkdHdXlKNnhhNkVu?=
 =?utf-8?B?SUJpRnJGa01pWXo1dURqR3N6U1dtZVNCTFB4cXc4Q2JhNGppM0Q1MUNubndI?=
 =?utf-8?B?VDNINUhvYzRMZnlzSzgvQkpPeWJtRllESlhKb1poayttU1ZjMzNXUUUrVGVO?=
 =?utf-8?B?SDlYZkhRdW9ra0J1WkY4aTlzOHRjUHpIbVFVQ2h1LzhMK1orMmVESjUrT2JD?=
 =?utf-8?B?RTAxMmV5MXNBVE5WWnAwSUdhaG96Z283TmFVZVdtMzRacnNneXFmVWtKSXMw?=
 =?utf-8?B?OHVuV3MvRTd1OWIzRFVKNmNYNjh4VURBMFd2NzYyVTlYOFZjYTc0NkdHMUQ2?=
 =?utf-8?B?Y3hlY1F1bTcyMU1SMEovZlZreENqeDh1eUdrazMxOEc2WjhURUNXakJsWEty?=
 =?utf-8?B?MnVsdUxQSk1xRVZ3bHAvS1U3VjBjZStsUUw1MHVMdHdRRFdIelVzK2psZFd1?=
 =?utf-8?B?cTI3Zkd5SHR1T3pKaTBkRUJtY0NOT1Z6VVl0aE45dU1QRHVLWDlmUVllbHEr?=
 =?utf-8?B?S0tBYVlzNDczbjluaFcveWgxLzNoRCtQVnpuaGNMSmR2QWlHejlWQ0daRWNn?=
 =?utf-8?B?ZUVySFJTNnBJbnJJeW5ZZkhoNkZ4NUJFVTJiRldJMDNseTBXcTM3Rklhdnhh?=
 =?utf-8?B?Z0xwcWxHcXZ5Q2ZiYS9ESVN5RE9SNjVYYVFmbnBnczhaaGY0TnBDOG5QdGVM?=
 =?utf-8?B?S1BXU2E4aU44Z3hTdVFuRmQ0NzVoWC9ob2NnY1NYenRyaDdnaDRLTXQ0QmQ4?=
 =?utf-8?B?aW91OGZuWi9rWDZkRFZXM09OcS9IOUVNdGI0WEtVb2dJQk1CcnhWbUh1Ukps?=
 =?utf-8?B?QzcxSTh4K0JnS1RiTWxNZUFtaUM1MGdrM2lvYktKUkJJU1V1bXh1OGdFQk5l?=
 =?utf-8?B?bjZhcXBsL0xCZ3d4d2duYVJSaVVldCtOakpRRXJveFRVWU8yRGRKMGpWMUZE?=
 =?utf-8?B?U1RtajhqTEVmbWpzZEJmMkg3WUhrZkhYVmg5bEd5azlUa2JhVzJickU1RXBF?=
 =?utf-8?B?dXJxRE1PK3RpaUJmNmdpNEZEa0VPeEY3ejVYZWxPM1pjYUxHYkxzSW9VUXVn?=
 =?utf-8?Q?rX1SdQNlGlPGNRMo=3D?=
X-Exchange-RoutingPolicyChecked: E/y1eRd98v61uXrYDKr3BFXElNBYFmG+lqKk1rOAE3VVUoMTD3ESEO9FVeeiP0komBJyzdcHKMtPAx3+3bwHT9M5sfZo3IPWciwC80toFZkmAunho/MzxQQnlfGMr/VrkA0U+N10sIX12VcFoPa540jo/zd5pW9DWvKbyRro19z2nwxrn1mOkkgT4QAJPWFtSk2xIOYnfrxUkyrpQHx4AOg+sdEO5DFs/8heHSKnHCSgiRLyH835fP+aTTMQ8XpYptVO5uW2zSv7JKvCnaYfJ99EhUI1zTjZKXfstvyGIaFphrzbSAn6fy9EnW8UxCISEeMe0L51ZCoLTdTgtBYkhg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f82836fb-59d1-46fc-114e-08df508ada2c
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:20.7320 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pWb0IEZJ2wKXudiIcjlGKidkBlO86zNykbrKf3lhALGKguvON1ViDT8YilUCG9y4/sLk+Fysquvq7X831AGFqvVP29k7Vb3J0PcXusrqXLQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4898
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

Convert _wait_for_atomic() in i915_do_reset(), g33_do_reset() and
g4x_do_reset(), and wait_for_us()/wait_for() in the wait_until_running(),
wait_for_idle() and __igt_reset_evict_vma() selftests, to
poll_timeout_us*().

The old _wait_for_atomic() measured elapsed time with local_clock().
poll_timeout_us_atomic() only charges its udelay() against the timeout and
does not count the slow pci_read_config_byte() in each poll, so use a 10us
delay in the reset functions to keep the 50 ms budget closer to wall-clock
time. Use a 1us delay in wait_until_running(), which only reads memory.

poll_timeout_us() only takes a fixed interval, so poll every 1000us for
the 2000 ms wait in wait_until_running(), and every 1% of the timeout
(500us for 50 ms, 100us for 10 ms) for the others.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_reset.c        | 12 ++++++------
 drivers/gpu/drm/i915/gt/selftest_hangcheck.c | 18 ++++++++++--------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_reset.c b/drivers/gpu/drm/i915/gt/intel_reset.c
index bd1f26336ac4..a6d4a692f646 100644
--- a/drivers/gpu/drm/i915/gt/intel_reset.c
+++ b/drivers/gpu/drm/i915/gt/intel_reset.c
@@ -3,6 +3,7 @@
  * Copyright © 2008-2018 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/sched/mm.h>
 #include <linux/stop_machine.h>
 #include <linux/string_helpers.h>
@@ -22,7 +23,6 @@
 #include "i915_gpu_error.h"
 #include "i915_irq.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_engine_pm.h"
 #include "intel_engine_regs.h"
@@ -164,13 +164,13 @@ static int i915_do_reset(struct intel_gt *gt,
 	/* Assert reset for at least 50 usec, and wait for acknowledgement. */
 	pci_write_config_byte(pdev, I915_GDRST, GRDOM_RESET_ENABLE);
 	udelay(50);
-	err = _wait_for_atomic(i915_in_reset(pdev), 50000, 0);
+	err = poll_timeout_us_atomic(, i915_in_reset(pdev), 10, 50000, false);
 
 	/* Clear the reset request. */
 	pci_write_config_byte(pdev, I915_GDRST, 0);
 	udelay(50);
 	if (!err)
-		err = _wait_for_atomic(!i915_in_reset(pdev), 50000, 0);
+		err = poll_timeout_us_atomic(, !i915_in_reset(pdev), 10, 50000, false);
 
 	return err;
 }
@@ -190,7 +190,7 @@ static int g33_do_reset(struct intel_gt *gt,
 	struct pci_dev *pdev = to_pci_dev(gt->i915->drm.dev);
 
 	pci_write_config_byte(pdev, I915_GDRST, GRDOM_RESET_ENABLE);
-	return _wait_for_atomic(g4x_reset_complete(pdev), 50000, 0);
+	return poll_timeout_us_atomic(, g4x_reset_complete(pdev), 10, 50000, false);
 }
 
 static int g4x_do_reset(struct intel_gt *gt,
@@ -207,7 +207,7 @@ static int g4x_do_reset(struct intel_gt *gt,
 
 	pci_write_config_byte(pdev, I915_GDRST,
 			      GRDOM_MEDIA | GRDOM_RESET_ENABLE);
-	ret =  _wait_for_atomic(g4x_reset_complete(pdev), 50000, 0);
+	ret = poll_timeout_us_atomic(, g4x_reset_complete(pdev), 10, 50000, false);
 	if (ret) {
 		GT_TRACE(gt, "Wait for media reset failed\n");
 		goto out;
@@ -215,7 +215,7 @@ static int g4x_do_reset(struct intel_gt *gt,
 
 	pci_write_config_byte(pdev, I915_GDRST,
 			      GRDOM_RENDER | GRDOM_RESET_ENABLE);
-	ret =  _wait_for_atomic(g4x_reset_complete(pdev), 50000, 0);
+	ret = poll_timeout_us_atomic(, g4x_reset_complete(pdev), 10, 50000, false);
 	if (ret) {
 		GT_TRACE(gt, "Wait for render reset failed\n");
 		goto out;
diff --git a/drivers/gpu/drm/i915/gt/selftest_hangcheck.c b/drivers/gpu/drm/i915/gt/selftest_hangcheck.c
index 53f3ce5c33a4..e0c8fdef03a6 100644
--- a/drivers/gpu/drm/i915/gt/selftest_hangcheck.c
+++ b/drivers/gpu/drm/i915/gt/selftest_hangcheck.c
@@ -3,6 +3,7 @@
  * Copyright © 2016 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/kthread.h>
 
 #include "gem/i915_gem_context.h"
@@ -273,12 +274,12 @@ static void hang_fini(struct hang *h)
 
 static bool wait_until_running(struct hang *h, struct i915_request *rq)
 {
-	return !(wait_for_us(i915_seqno_passed(hws_seqno(h, rq),
-					       rq->fence.seqno),
-			     10) &&
-		 wait_for(i915_seqno_passed(hws_seqno(h, rq),
-					    rq->fence.seqno),
-			  2000));
+	return !(poll_timeout_us_atomic(, i915_seqno_passed(hws_seqno(h, rq),
+							    rq->fence.seqno),
+					1, 10, false) &&
+		 poll_timeout_us(, i915_seqno_passed(hws_seqno(h, rq),
+						     rq->fence.seqno),
+				 1000, 2000 * 1000, false));
 }
 
 static int igt_hang_sanitycheck(void *arg)
@@ -342,7 +343,8 @@ static int igt_hang_sanitycheck(void *arg)
 
 static bool wait_for_idle(struct intel_engine_cs *engine)
 {
-	return wait_for(intel_engine_is_idle(engine), IGT_IDLE_TIMEOUT) == 0;
+	return poll_timeout_us(, intel_engine_is_idle(engine),
+				500, IGT_IDLE_TIMEOUT * 1000, false) == 0;
 }
 
 static int igt_reset_nop(void *arg)
@@ -1541,7 +1543,7 @@ static int __igt_reset_evict_vma(struct intel_gt *gt,
 
 	wait_for_completion(&arg.completion);
 
-	if (wait_for(!list_empty(&rq->fence.cb_list), 10)) {
+	if (poll_timeout_us(, !list_empty(&rq->fence.cb_list), 100, 10 * 1000, false)) {
 		struct drm_printer p = drm_info_printer(gt->i915->drm.dev);
 
 		pr_err("igt/evict_vma kthread did not wait\n");
-- 
2.56.1

