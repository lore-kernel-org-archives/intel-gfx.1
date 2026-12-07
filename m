Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D020606A324
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZavaCBbc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C486810F307;
	Mon,  7 Dec 2026 12:33:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30A7C10F303
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646822; x=1828182822;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7pgtKRWiAkDSMyBru0/HjlDtaMMbdRxxR0rPs9EpyUk=;
 b=ZavaCBbc1Yw01swCh4x7tDSh1uw2JYGjrxxKIdbBofqrqBVjWNUzQKyt
 3909m+pQ4ZJHaTQeNtTBmjsC44zmPuNWcc+vd66YqBPZy7ESYOOy9ilYW
 j+U3p4RINJEt2TM7GQp6xK8wBI/spvjCDSpE2Vt8GEGMztICGDUqtlgpU
 dfFAI6e7wkMJ3asW0MWY+V+yCWFMsvsHId8mvwxe3BYVefQyLDMKpMo/r
 8gCAXZ+WmOrP+GIyIrbii0C8XO8cjFg/CYSi0yBmwuz/J+ir6neP1VlVi
 KYbmgHZLRqLuLaOls6lsUMR0LMjqYaakJ2SU834F6UFIfBYpgH5VhEzqA w==;
X-CSE-ConnectionGUID: u8bxMZ8uTOC8OsQDK4MnPA==
X-CSE-MsgGUID: STE+kO9oTnes9cX4pGz+kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5444904"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5444904"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:41 -0800
X-CSE-ConnectionGUID: kzxNB4ODQou+upjsx61e8g==
X-CSE-MsgGUID: yi0gI67ZQXy2B15RBV1rEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14606236"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:42 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:41 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:41 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.19) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5obgHU9fc2p4bRFZJn14EiHPO0v7vI8clIpiPCnIqZz94knA5VFWwMRrkAkVeeZyckMTTNK+rjPWTX2RzmlL2DkG0JmRxooJTnr9hsDD14eBI5WiH5tb+ZnHheSVSPB3s9ngOYmQm96u0w6Rb0W3BodCBIjN960JcOX9JUtNH2JNEkcs/42YW27v4vvXs4N/SufFVzxALd8QjyIGajP1Z0sAz0lpEEmC4VlEFa9AozjX/s83FCQCiAXntZbGJJ6hL0Bmtmcx3oqZ2fQHI8HhHhABNd02nBA7FXXJW0npy6hZB/Kv/ktWyoCS1lx7AzkuDRAOt99mZ1Ik1EuVaLJtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7pgtKRWiAkDSMyBru0/HjlDtaMMbdRxxR0rPs9EpyUk=;
 b=V5Ki/Tlu/yFtYEcsqLlGXr5Yn6NZ/cJYvg31kNKzZQgH1lR/vGqlj8NdexyRNTi3z5sd/1L6yFlKh1hAZxNwluX8qK4hHIGNAns6rCWB/UCwQnrMnOAdHhRfNZ8LS69BhvNJGYKABihh5pGH2v8S0sRTcEOJWMOuGy5PauBOADo4zRLQYlAZ0lw6Q/kD2FqorRHOTCruteYOX+C+8cH9HP7SBZf5zzXsoYq8i3219h9v50PzBmB0qeLuzaBUJC/1oIWtjU1dl6l8xXm5Utub7kZcOvWATWPn8UWcxcdmBLEjoHFSe9/zJ7yYoI781N6KpEsffMDjblUoy75QgUGTdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:36 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:36 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 19/25] drm/i915: Convert _wait_for()/wait_for_atomic()
 to poll_timeout_us*()
Date: Mon,  7 Dec 2026 13:32:47 +0100
Message-ID: <1abbfa785d38a20a4202449fd22d1ae0db3abc1c.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: eb054e5f-3d55-4808-865f-08df545e5099
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: gLubgA0U+T+fmipCrpuQ3zH9P0osMMPBQmuT0KA2zvLbC+gI6k0+ep0Ve4/PhH6tQGo1Ucj5EaQg6WKREoQJfJoqwx7mMHGvQvELxyZGYTcVp2ti5TRoCClfjJ8V2Pt9kvDrCWJsxEcpKBLwdHPGAHFLQoREypCWGHIzdv72N9vLhTjYFoAusJVsLRfbWCPAESiPA3VV1GfIHbNtKIiIE0yw18z2ua1/PoGxzLspO+VplUpCbasOviNNf3LwRg8JW3t3EQIyFXYj0adqvtF0UWRpvHpd9PF5qSszpWvApezK4dWpxGOtDLLMvWZBU1tbw1V03WFuLBJZM241pYRrM3QGTP42MaXhafx6koijQH0W5Url5A8YLFPRzHxujlYJLdEb0BZlVErf9QRnoJgu647EZ+preJsSDhLdP7f/RpgbphQVuNMGUTNUMYy6c13qArAr8D70Nx/4WPe0unnwXhA1Z6Lf0SQ5BArwYKFysUe44kIiJk/cl+8SAhoo/Lt/o6p4BtMW4MMlvmeSfrZRbSYZg+7IO79Jhyj7YBKKgihqsBzYpSglav2vMA7wrHWAmc/XvtM0E0+bEBCPm7aE1fNxjW46Jms/eASw7BWYr6zEWm/Ulnv0/2cwZ/PB3FHyCG0Wua19hRQManCGPDr/Cp6trag713kt7i293UQDxp0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YW80VGJlL2hvUmJNYzNWZGNOSFJxWTg4U0xyZmQzYkoydkQwNS84SjZzeTBG?=
 =?utf-8?B?RmpCdVVtWXI3ODRQQTVXL3hralM4VlNQT0NMd2JKdXZSSFpoUmxxUWdHTFRo?=
 =?utf-8?B?dUxuaTgwczF5b2RHcmpyMm5lSzJyZHN1QS9Xa1g4TWQ5UkJZb0NWSHJ4TStD?=
 =?utf-8?B?Zy91RWcwenZsRnE1WWdkMEd6emd1NUROajdWcTk0VFFHTmIxbmNqeGs5WCtw?=
 =?utf-8?B?a0p5MEc2d1c3SCs4NERtTERXYU1SQnFzOFhFdkErODNnZmlZSmp4UWFLdUQ2?=
 =?utf-8?B?YjZ2eG1RL242Q0h5RFVuckZjeHVwSW9LYnptdEFSYll6dldLNitCYi9FMzNM?=
 =?utf-8?B?UG5ZWVNZazNLR1cwamdvWWdGRUxVNUF2VkF6bGJtVHdRc3BjRERhODJ1cEpV?=
 =?utf-8?B?S0JVbXNyOWxHUDM2M2MvVFJXS2gzck8wYy9NQnFlUE5CZVpqU1ZvcXRQNVpN?=
 =?utf-8?B?MVlvdTFkejN6TnV5dThnVGpPY1E4aGhNYUNjUThPQ0svaDBOZkhGYmlYb0t1?=
 =?utf-8?B?bzhHNGZHODZHcXFqNDJ5aUlpYjJmb3k4WjVlWEt2aStBRC9KaElEU2t6THJ4?=
 =?utf-8?B?TGdkSlJKS1NkQzNJMjQ3QTBZZnRIZTVBQlhqdHV5b0w2UkxySFh6cmt4Mk9F?=
 =?utf-8?B?eXcrL2tsa1FuVHNWbThDellUV0VWenYvanJCRkh4OWNOTGRSZWZmOUpmTGJP?=
 =?utf-8?B?ZndQakhPSlBrSmZETkxLeXMwR1IzaC9xSXR1bkNRbzRrZE5Rbmd2ekZhcE1y?=
 =?utf-8?B?SndDWXRISFdqU1RaSnJtVXRlTnVqcDc1M2N4OUJuVm9Od0NYV2hOWnhQUlJG?=
 =?utf-8?B?U1d5QWFuZVFKUjlyQXhoNjhtdkJ0dzdUWGg3NHdtRXpwKythaDhUK1g1TGNO?=
 =?utf-8?B?cFlMWFlwNURQb2FseU1MQTVqaXk1ZXNqN0ZnQVdFWk9IQWVacFEwVHd2TThh?=
 =?utf-8?B?SGwzaEdXZllwUmhzTGIzZm1qL0JoMTBFcTdkaTFDdlFnNVU5OWdsS1o4aHM5?=
 =?utf-8?B?U21JeGNnWDc5K0hZNW5kQWhUUXhZcTFQR3RDdEUyczBLdHptV0dzaHlTTHd0?=
 =?utf-8?B?MUlXUUxza3RKYTl3SUoxaUU1NWdaSlIyL1RPY09GbEdMSVFuQ2RzZUNPVUR6?=
 =?utf-8?B?VC9Sd2hvQ0dKRHluYjFDOFdZWVNVN3M4MlpBenBwL0Y5eWw2TzlramRLSjdi?=
 =?utf-8?B?UDRRQ0s3d1Y2OUdJOFVHZ1MxR3lGY24yU3ZyLzRiaWVMQUVvTE8wN29nekkw?=
 =?utf-8?B?M0Z5Wi9KWUVoUVRCSGNzN2piWlBjV0VXTGI0TEttYTh3ZUtZTFJFajM2dHY3?=
 =?utf-8?B?ME5ZdHg1YzMzdWIwcTNUd3BleDJYdzRBTmp5RitURTR4cDhDYjdyVHZUT05t?=
 =?utf-8?B?SURCNkxnMUl3U1BPTW5CdEp2TkxtOEk3Y1RwNzdrNWwvOUNmRXJEeERpOHJI?=
 =?utf-8?B?Ui81Rm10a1daampSS3BYVUFNWDNYM09LWG0zei9PVkU4Sm1HOE1uSm01ZnRO?=
 =?utf-8?B?c1hxanl4WjF1bmpTMWErQVhIbDZXa2tkUUFxNmxpYmpyQkZ6ZWYzVGEyYTE2?=
 =?utf-8?B?TzVHekZwUVE3MUpnb2VXbVRJalpNUWFXNEVOOW1uWjFIcHh5VmcwUDFhTXR0?=
 =?utf-8?B?dVNaZ1pacW8zN21qZy9BWUs0VmJtYVB4ZFN3VVdnNGNmTEQ0OFRHeXJoYnlB?=
 =?utf-8?B?MGNtZWM1VnpVWjdzZE9EMDF2dnhzOFB0OFg1ejY3UW81NlZhUE5JSm8reEVw?=
 =?utf-8?B?QVY3T1IrbTZMRi9xd3RKQnJBeU9TMmhnMlVMbk1oMThTY1ZYMnVIdkI4MHVC?=
 =?utf-8?B?T1RHWmpNZk8yZWJwMHNZaDB0NUYrYmlLYy8vN2tmb3diTGZRcGhyTVdLM1kv?=
 =?utf-8?B?OHMvc2xTYlZaZEFuZVB1by9MQTVIeDhlUW5vTkxHQ0VvN2h2RjZoZGlYejZn?=
 =?utf-8?B?anBkL3VjeDZuSGcrRENlTlE5dElISlJZdGU2NXU5QzYrVXBRYTZEU1BXSVp2?=
 =?utf-8?B?R0tyM2ZPdXAvdEloaU1pYVVGSDdwbWNsQ2hKTXVaQytYd1FNcjdHTzJvOTRh?=
 =?utf-8?B?ZVh1eXNZYW5vcXIvK2JtSlo5QTdUUDI3ZFRXSGNYMURUaDV0SWhQOUhUZGdz?=
 =?utf-8?B?NWVubUVyb1FBQ01PeFA4cDJkYk9TcHZtTEt3ZDNhbkxmRTFlQXRWenV5ZmRi?=
 =?utf-8?B?QkxZeXhKNGIxS2U3OHB5NXJyREo5RlpzN0lnNlVpUGVIODZReVEzakhEL2M5?=
 =?utf-8?B?VFVwcjFkeWw4dVhNNEVreWJOMFVFbUsyK2dKeHVVNVdCekpQcHpoVUI1Wi9w?=
 =?utf-8?B?U2NvY1JrQkdsKy9DQXJWdlI1NXR2YVl2TzFnWnJJZFBJMENULzhhUFpmNFVy?=
 =?utf-8?Q?vV6+amCNuWa5hJ9w=3D?=
X-Exchange-RoutingPolicyChecked: Im++Dtxq4GPM41/bvpAKKcwiaue2pboZvucmn2DIcJUtV9Ma/ugoTGjoaUgcub8cuHU/kKI0O3yomnGdg5sTa+qY7ezYoVIMSMihT42RqFkqxK3jwyAWU15unUcLYsZHHXCcZXmW/V1p+pDI2ToiqN4UXwlTb2rVxYj0lvuAXd7Xup4mPIwX392Iiu4syvvcTqkTWF+SO1mDyvVjzVp+pC2jzbRgjWdGLmiTJV0cBf7nEnJ5zmAEHSAV1/36Ms5CxhGUgsLvRBEzpU1+jkJCa2A6QHqHLMgIHqNTf+tqnQoAy7Qzs3PFNL41itXtMm0ee44HCnqtSXkAnvL97KyxvQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: eb054e5f-3d55-4808-865f-08df545e5099
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:36.7245 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CRjcuI0iQethCXosRgVXcdzi8nU3s0Z/ITLhnjWTygAXCyn29S6ZgRxGIK/yY5LY6P+D20amEfW2m01dB1cuRTw8ll05PYzi1gjLjvhIKxU=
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

Convert the _wait_for()/wait_for_atomic() calls in skl_pcode_request()
to poll_timeout_us().

The sleeping wait used a fixed 10us interval, which poll_timeout_us()
passes as the upper bound of usleep_range(). Use 20us to keep the old
upper bound between requests.

The retry with preemption disabled polls a slow PCODE mailbox
transaction. poll_timeout_us_atomic() only charges its udelay() against
the timeout, so it would run far longer than 50 ms. Use poll_timeout_us()
with no sleep instead: it busya loops like the old code and bounds the
wait by wall clock time.

Also fix the comment above the priming request, which named _wait_for()
and wrongly suggested it may not evaluate the condition right away.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/intel_pcode.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_pcode.c b/drivers/gpu/drm/i915/intel_pcode.c
index 1c9d1f413757..00f7df826340 100644
--- a/drivers/gpu/drm/i915/intel_pcode.c
+++ b/drivers/gpu/drm/i915/intel_pcode.c
@@ -3,13 +3,14 @@
  * Copyright © 2013-2021 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_print.h>
 #include <drm/intel/display_parent_interface.h>
 #include <drm/intel/intel_pcode_regs.h>
 
 #include "i915_drv.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_pcode.h"
 
 static int gen6_check_mailbox_status(u32 mbox)
@@ -164,6 +165,7 @@ int skl_pcode_request(struct intel_uncore *uncore, u32 mbox, u32 request,
 		      u32 reply_mask, u32 reply, int timeout_base_ms)
 {
 	u32 status;
+	bool done;
 	int ret;
 
 	mutex_lock(&uncore->i915->sb_lock);
@@ -173,15 +175,14 @@ int skl_pcode_request(struct intel_uncore *uncore, u32 mbox, u32 request,
 
 	/*
 	 * Prime the PCODE by doing a request first. Normally it guarantees
-	 * that a subsequent request, at most @timeout_base_ms later, succeeds.
-	 * _wait_for() doesn't guarantee when its passed condition is evaluated
-	 * first, so send the first request explicitly.
+	 * that a subsequent request, at most @timeout_base_ms later, succeeds,
+	 * so send the first request explicitly before polling.
 	 */
 	if (COND) {
 		ret = 0;
 		goto out;
 	}
-	ret = _wait_for(COND, timeout_base_ms * 1000, 10, 10);
+	ret = poll_timeout_us(done = COND, done, 20, timeout_base_ms * 1000, false);
 	if (!ret)
 		goto out;
 
@@ -199,7 +200,12 @@ int skl_pcode_request(struct intel_uncore *uncore, u32 mbox, u32 request,
 		    "PCODE timeout, retrying with preemption disabled\n");
 	drm_WARN_ON_ONCE(&uncore->i915->drm, timeout_base_ms > 3);
 	preempt_disable();
-	ret = wait_for_atomic(COND, 50);
+	/*
+	 * Each request is a slow mailbox transaction, so bound the retry by
+	 * wall-clock time and don't sleep or delay between requests.
+	 * poll_timeout_us_atomic() only counts its udelay() time.
+	 */
+	ret = poll_timeout_us(done = COND, done, 0, 50 * USEC_PER_MSEC, false);
 	preempt_enable();
 
 out:
-- 
2.56.1

