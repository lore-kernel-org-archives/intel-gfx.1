Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD7C606A31D
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 11:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kz8GZ9+u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F46C1127CB;
	Wed, 16 Dec 2026 11:51:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 732711127CB
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 11:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797421869; x=1828957869;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=VcdZjGgm/QHRoou2q4iW43AVqIrfKtjn3THP5OTahCk=;
 b=Kz8GZ9+upiUi6wX1IS7Bc68lv7u+CoeY78bAUOTLO3ElsP4kZlNtmnhU
 qHeIzAoLaVI4T6qfIsOCXHg/LgTK79J3TKqXifydqCw9eRXo3l75gK92F
 bgyerpK+4BwXtuP24Ng/BhlQ4IrUJm0EyXGJ5oz6bUz3eGzutj9T0qQlH
 lBbgkhnfxnswuBDXC/zUAU9ZV0pn8Kog0pgoEAX5pgLIaMDwUeeTzL1G9
 pZXbFhQo0ZkCdjrFAiJoP5tjJ2fLocj8nbACuRsnC4G+rDNcG8pXoEg0N
 HgaP7TtZbsz3LtauxmItLc1MS4lbc0w9F+Vu5a+wr2KdK6din+CnRhYwF g==;
X-CSE-ConnectionGUID: 5Q6BE+IWR02kZhy7VkcdmQ==
X-CSE-MsgGUID: vpeRabUPT76eVEIWd5KDDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6366275"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6366275"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:51:09 -0800
X-CSE-ConnectionGUID: nDZ4fihBQWa3x+94iqcmBw==
X-CSE-MsgGUID: dAEDQgdtSmKUdS0xryrJhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17568253"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:51:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:51:08 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:51:08 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.30) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:51:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dy6ugbQxzLH0Xp9Au6gjU5J1k26h9psyelVjWyXzIwnd80YsYNmHxySRAz4YBBFd0YZqy5Q2T0ZsfI00yzYadNkpsKwZpmcl3uYRWp7q/Sj0K8TRDMaOzSF3gaF2U9SZZ00nFnQIJc2hUddMLi1nvSSiGMrC4GnwPYCM4ynro8QE0WlA1bTQqcIA2AUZvy2YwACdB/6xPQYSh8AnDZA28jbWljFhdE87hjHzNalZzZNhpZdOPfHwh9K0VzOTicA/0RH0Gsw1NyHp1One+/ksNjZqgQ3wtnx8HmPjpa7JNXRrIRf5H0Fcl1YHrLR4Yqmqxi5RuZo5y9Rw9JBNBfiVmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VcdZjGgm/QHRoou2q4iW43AVqIrfKtjn3THP5OTahCk=;
 b=Dk5y6PF6JVgmzzMT0TtEyW9qheLT6/BAu2vz22CXL0FTGJDBdVQ9l0Q+rDnWNOJHcAkagZz5JZ5xIPm9ZyI5czyLN+MgXfCr2MZYoUrpiY+I14PDp0eZsIMHUiMi6DcKT/orVGwtrZaoFEotNos9fx6H9kiLS75+Ru1IG0Ffu33BXvmsFKJSlQsWOJ2mrilaY7YRrdqFwheElw47V0rzczjdWYRwNjtRpdcXx1KDKzkyaVSNDKjUqeXPiUI4jGraSXn6UaHl+/VQiMYd+yTcvi/0qYRTIQrSE5VqSPKWZ37IzbJLvKf13HHtdEk39ujjYQx2oi3n+dosLWF5joUyVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by DM6PR11MB488532.namprd11.prod.outlook.com
 (2603:10b6:5:83::33) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:51:05 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 11:51:05 +0000
Date: Wed, 16 Dec 2026 11:50:55 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <andi.shyti@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: Re: [RFC PATCH v3 01/25] drm/i915: Convert wait_for() wrappers to
 poll_timeout_us()
Message-ID: <djn5a237p5t7em7aad3sbxm5zew2qt7f7amcsqqttpinq3uyml@gdf3zsspqlmd>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
 <16f250cefe45af311503104d80d7a17921359cf3.1796722009.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <16f250cefe45af311503104d80d7a17921359cf3.1796722009.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DU7P251CA0010.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:10:551::27) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|DM6PR11MB488532:EE_
X-MS-Office365-Filtering-Correlation-Id: ddbe694d-2c9d-4fba-7d31-08df5b6addd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: e7HFx2sP+wY8NfEByMVJRwWwm6UStR34kmHf4eXXPDFW0+kQnRzCI8DAELFM1XRlqN3iOv3ezxOSWsPl7aZ14mcqMnVs8CZeB2B6nFaHuwWsiwrezq5nbAUm0sBfztYtzSUHEwfokCgGmaZET4toIaVfH+LtP1NIPow/PTMT9O3jD9KK5dTHewHfq4ETfNP1YayuUQWn0lH3q1p+QtbqbWb+CPrpJ8bKjnGCyjmrhpeScYRQLCZ3txSs4Pp1nPgBhbpiFcgih94yc6t5GhKL2m3CxXaBJJn0UaHpc4LjP8fjIYNQGwRQjytLNPuL+KSWk9mWZV89sUNPlQY7v/MGzwEJVxllBSfjZ8r90kvkK+deXQJmA/fFgxc9gVIGwZJthp2OJ7hyULOuBP7C2qx5wPvoq/lqAW9KoGFOdZJOvx4WqSui31iPrwXQv0KhtIbIm7KAOd4ou5Caq3jlDAezH9cES4H1TZWphX3uy+xDrpH3VewaSH4YFl2Ml6i8Wp000SaBqkuZHM5siNtmXOdbb3/BzYAKN+94sojjSf2Jci8slt7CzrntYhlcOHOKZQVk/j8S68Ir8Ge9l1MlSoCQO81z8+RzZya1LjW4R889vWJt4VyUsNB1PJjGEGXw42v3RYbonV8yK6jru+yEEBFx4d4r9S2PJxth0ehWa3kZk5M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V2xoVitPSWpoZWZIb2t4enpMYnM2NGNReEhEUWtYdW9pSTNuL0FjR1MvczdW?=
 =?utf-8?B?TTlFNlZFNlNBY01QNlJ6RVdBZGtlZFR3bWczVTdralBxblRnUnNiK1pYdTEx?=
 =?utf-8?B?MmowaDdKbWN1WHA3M1NaNjRNSE8ySnVJYStyeUd4QXUvZXlYUkR6RW9oR2FF?=
 =?utf-8?B?UTFmeUFvNkJrTEVPeTJzd3BYa2FSL2orQWtPWTgrRDM4WDFOQUswSU5xdEF3?=
 =?utf-8?B?OXBFdVJ6OHNEZTBvY1VNWjNKa3RkQnMreG5UbGJXZy9WQ2hmSDhQT0tZSjFy?=
 =?utf-8?B?SnRaMHJHcWtmK0l3RGNDWThpWWhHcXdLcVNsNGtpY2U3YmxIeEJFMmdGcE00?=
 =?utf-8?B?aU1HcWJFRndnVXBrK3VtZ09OT0lyMkg2aE5iaGJVVWJFb0dPMUdhdzVmNStx?=
 =?utf-8?B?RkQ1SDZnZ0ozZ05WSm8vdmZaR242ZDBENDFEeDNXU2NQRU9KQnZLN3U4V3dt?=
 =?utf-8?B?T0FPdW85NkNQbHc0ekZEYlUvU0ptYSs5TnNTMGJtdEhaemRvai95dkxPazB2?=
 =?utf-8?B?eEsyYlJLYTQ0WDRSUldKbEdvbVdrVnUwYnA1UkVoVjEzWDRmSHNPK3k1dnlM?=
 =?utf-8?B?b3djamxneHVLRHZxRHo2WXU4UFNjVFJ4dys5TlpOdHRJREtkME43OVFXQTlT?=
 =?utf-8?B?UGJFejFuclNvUWtvMkZ4czQ2Y1FET0FSVTh3TzcyeVRLVVR0Y3pHOUxGdXFT?=
 =?utf-8?B?OE5YQnpqMkZEM0ZaelZ1emdESWpsd1Q5UE5PN2M4SjRIQmhldGhrVGl5YXdZ?=
 =?utf-8?B?alNpWVAzY0V1NDhXZHFtZUlRMEFHcHptbWk4U0VQcGNwRnFJcEEzMW11WENy?=
 =?utf-8?B?bWVsVEdIRVYrSjhtVGowQmgyOFRnSGxZU2o2c0l4YzZlL253QXhlSC9rZ1pt?=
 =?utf-8?B?S3R0VFlhM3dLcnlpR1oxZ2EwQVYzK0JVcTdXZVQyVktrZEFMeDk5SXlrUVUz?=
 =?utf-8?B?M2o1dm55TnQzdnpPakkrTkIvTkZybDd2bGRReWRhc3RMRnpnemhVQVdHb3g4?=
 =?utf-8?B?VTRrZ1BvN2o0WkVteTcrSzM3ZU5OcnlLQTJEbTZsVE5KQkJqU3hIWTlKRXlV?=
 =?utf-8?B?V1ZtRHVBNkNsTldWSDM1Qk9NbmJEWTFSZGpEM3hhZWRldlNlNGpaa2VKT0Ew?=
 =?utf-8?B?aWJFUm14UmpQbjR1TW00c1lwanAzZWFtQTZHYUptYUhnYW5FMFNsZHJFMGE3?=
 =?utf-8?B?MW5Gci9rLyt0WkJOMmFmcWJxNWYzT3dVS1JNS0d6dHdOdTRuQ0dpWUJwdmpS?=
 =?utf-8?B?d3RSdVdGcDRLOGlyZlF3RDVPbFZYZys2WS9jZXIwaExXcWZtMkhqbHg5Ykt6?=
 =?utf-8?B?WVhJREk4NjVwYm9SOXE5ZmdScGFLQWFCZmU5R2pYMTNyc2lPQTFNaFE2dTVa?=
 =?utf-8?B?RGdhc3pmQWZPOUVnbkhEZVpYTG9ESGdRRGRpZ2JpY2E3T0pNRE8wcm1KbTVQ?=
 =?utf-8?B?SmUyVkxoaEZxUm9OWXBmc1I1VmVES0RKNlBsM0hSMUJhRGlNSlp6NUpVSm53?=
 =?utf-8?B?R3ZkbStzWjZzOWMwc05JSXhMZUpNYVJyYmJvU1pGeTBxb0pQL2RRZ29NQlVP?=
 =?utf-8?B?YzNMNVREUFdhT1AvQVpRZE1EVytubWNZSkFGQk5WSERZQVhPeUVEbFFBOW5w?=
 =?utf-8?B?QW13SkV0SEh0TjgzbTEyWWQ1amFySU5YTC9GT2xLSXNFam52NHdubDZjcUEy?=
 =?utf-8?B?aWVWOFZhaUdUeVg1K0twaWgvS0JKbTRWOGVMa0hMN0M3U09YSmdMS2dMM1Zx?=
 =?utf-8?B?b2NQOEFCbHZLdXRCY2lhM28xbFBzV2ZVVi95Z2Q5dldybUFxRFpTQllrdGt3?=
 =?utf-8?B?eEZHbGx6QXhQbFdoRmhiN3ZYQTllOEtucXFaZUpDdXR1Mm1QR1hNZnFwM0Zx?=
 =?utf-8?B?V3Z2VTNhRjNQQjlwMThUYm45MEJqaWdZMHJvZGFkUjRxa3hKNEZPd3o4QlRO?=
 =?utf-8?B?NWZTN3I1RFVVRFQxMmlKRldnUXFuMnV2L0FiMjNuaTczbUlzWkphRld2V0N5?=
 =?utf-8?B?NXBwRWpQVmNuM0ZnL3FnMExhNStoNmtUaWM0dzhQVTJXM0drdWlON2RUTXBW?=
 =?utf-8?B?RlVtUlhpVGgvaHhmWXJObEZ5MUVqZytNOXFQTU4vWXg4NEsxNTM2YnU1SWFZ?=
 =?utf-8?B?U3VZOHQ2bUNrYnlwdHJCekpxdXZnV3NVakF6dy9Xc3pFQ0IzeU5iM3h0YUpP?=
 =?utf-8?B?Y2IrbUhMZWYwQzBRSUpTbTF2eUZmNFdKTUdKQmRKbGdUWndsTXY5U05PeE9w?=
 =?utf-8?B?c1hVUGdqY0JzeEl5SUpGQndFMUphV0taOGllcUdqc2d3S2RIaFlXK3A0VVJO?=
 =?utf-8?B?aGxHR21BLy9pdGFzcnJ4dlVoeVhSN3pzeDV6RVVObFV4WnNPVlBjdmQxZExF?=
 =?utf-8?Q?xQ11dqIA/dS/TiVw=3D?=
X-Exchange-RoutingPolicyChecked: P7gAbqsMoRV/zx9zg5eAzW6ctoW5DZ9PdEv4Must+MTqqZE9IspLhM3IeEObDr3/F6Zf14uYmIH2fDyud/ZlcAR0otHTo8MG+p6XvqcJDoIqnmy6auhWLbcUav9miQKBnSi6torwU/egZkLh29K+O/hW3WGD4L3oEl21L+8MDMzzN7coegKIqDWZhRZweEfgH7ayMlqmZRs4WV5/LnZL8CuMF513Z5D6Cj/9nHNnTM6sgUb6KP6fXyIO3hsylgSIFv4I/bDAuFWPcCoNz5NvQEOrec0JL5bGppKdPYMuqqTGHorGJqbzUzz0XAHd4CMI+g3btm7sRzp5Bp7oLdRW2g==
X-MS-Exchange-CrossTenant-Network-Message-Id: ddbe694d-2c9d-4fba-7d31-08df5b6addd4
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:51:05.7540 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qZ4RNoWoASHmA9y8Qba81aypPqFqOolt8vitN0uvDMJgXxOcA1JW0I+VizfgeSX+ckNV2a2AAnWlGdp5mNoAefC1hFngHuWthoYbb/mX1wE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB488532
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 12:58:17 +0100, Sebastian Brzezinka wrote:
> Convert __intel_wait_for_register_fw() and __intel_wait_for_register()
> to poll_timeout_us() and poll_timeout_us_atomic().
> 
> The atomic fast path used to busy-loop and measure time with
> local_clock(). poll_timeout_us_atomic() has no clock and only charges
> its udelay() against the timeout, so use a 1us delay. The register
> read time is not counted, so a wait that times out can last longer than
> fast_timeout_us, and a wait that succeeds can be noticed up to 1us later.
> 
> The sleeping paths backed off from 10us to 1000us, but poll_timeout_us()
> only takes a fixed interval. Poll every 1% of the timeout, capped at
> 1000us. A register that settles shortly after the fast phase is now
> noticed up to that interval later, instead of after about 10us.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  drivers/gpu/drm/i915/intel_uncore.c | 19 ++++++++++++-------
>  1 file changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/intel_uncore.c
> index cefcec468963..29cde8897302 100644
> --- a/drivers/gpu/drm/i915/intel_uncore.c
> +++ b/drivers/gpu/drm/i915/intel_uncore.c
> @@ -22,6 +22,7 @@
>   */
>  
>  #include <linux/error-injection.h>
> +#include <linux/iopoll.h>
>  #include <linux/pm_runtime.h>
>  
>  #include <drm/drm_managed.h>
> @@ -2583,7 +2584,8 @@ int __intel_wait_for_register_fw(struct intel_uncore *uncore,
>  				 u32 *out_value)
>  {
>  	u32 reg_value = 0;
> -#define done (((reg_value = intel_uncore_read_fw(uncore, reg)) & mask) == value)
> +#define read_reg (reg_value = intel_uncore_read_fw(uncore, reg))
> +#define done ((reg_value & mask) == value)
>  	int ret;
>  
>  	/* Catch any overuse of this function */
> @@ -2593,15 +2595,18 @@ int __intel_wait_for_register_fw(struct intel_uncore *uncore,
>  
>  	ret = -ETIMEDOUT;
>  	if (fast_timeout_us && fast_timeout_us <= 20000)
> -		ret = _wait_for_atomic(done, fast_timeout_us, 0);
> +		ret = poll_timeout_us_atomic(read_reg, done, 1, fast_timeout_us, false);
>  	if (ret && slow_timeout_ms)
> -		ret = wait_for(done, slow_timeout_ms);
> +		ret = poll_timeout_us(read_reg, done,
> +				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
> +				      slow_timeout_ms * 1000, false);
>  
>  	if (out_value)
>  		*out_value = reg_value;
>  
>  	return ret;
>  #undef done
> +#undef read_reg
>  }
>  
>  /**
> @@ -2649,10 +2654,10 @@ int __intel_wait_for_register(struct intel_uncore *uncore,
>  	spin_unlock_irq(&uncore->lock);
>  
>  	if (ret && slow_timeout_ms)
> -		ret = __wait_for(reg_value = intel_uncore_read_notrace(uncore,
> -								       reg),
> -				 (reg_value & mask) == value,
> -				 slow_timeout_ms * 1000, 10, 1000);
> +		ret = poll_timeout_us(reg_value = intel_uncore_read_notrace(uncore, reg),
> +				      (reg_value & mask) == value,
> +				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
> +				      slow_timeout_ms * 1000, false);
>  
>  	/* just trace the final value */
>  	trace_i915_reg_rw(false, reg, reg_value, sizeof(reg_value), true);
> -- 
> 2.56.1
> 

The change looks sane, but sashiko bot brought up valid points.
Also, previous fast path code counted time spent on the same CPU,
including preemption time, as opposed to poll_timeout_us_atomic()
which does not have its own clock.

This series will require benchmarking to check how GPU efficiency
is impacted and help determine places that need tweaking.

-- 
Best Regards,
Krzysztof
