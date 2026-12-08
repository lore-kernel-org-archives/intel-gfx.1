Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DC8606A32D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GE/Zqvox
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB8CC10FA21;
	Tue,  8 Dec 2026 11:59:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 770D710F9F3
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731147; x=1828267147;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=jkkH3Yf5ZLgXaR17IZPlx2dG+NY0ZBiOIbq+5DCLx1E=;
 b=GE/ZqvoxcZdnzylAQ339pIEYKRUv8JscNB2co5IUVfEImONIR5gBwAt8
 hLPzdpsxc14iuLthvQtsD+wSMUYKKwQZOkVlD375Ew9MNs/uELhlvO2O8
 zOrs9D4P97Nz/VECndYrvzc5ch3x1hCq/MhiBOGWzb236Yjbd3pdkeMJy
 hIt70oUFPe/Uxg+JVjAaz/ATn/CCOWb/VYLF4zFcaj/jYnuLhrWMV3cKd
 Yhuo9RL1aDkaPLAhjOr9B6/RPKJUe9s35RSxm2huQqCvrkviw+Mlswsor
 Y4APbp/YXeHASRncdo84pzvQVfiR2Zhu1Svde0zk7rOPgDAHGIvg8nvt7 w==;
X-CSE-ConnectionGUID: PxCWI4LdSI6qD+tga/jbAw==
X-CSE-MsgGUID: xKJSYri+QtKUlYPI+gE8pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582227"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582227"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:06 -0800
X-CSE-ConnectionGUID: OIaYIeMCQkeFThKuAtNYuQ==
X-CSE-MsgGUID: A6tx8buYRvqbAjZS8tLPUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557461"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:06 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:05 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:05 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.13) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I+K2gitbZJ6lf3Y7WqGuZpE7exdZyK50C5+2X3YNmQEwtkSrxxZToUYnVSsWbm0LgjAWS52C6fMA4/JMWRgk+cTDTDqlfaErZw8c7xNRwhoweGjD4xLkc0Varpgl7K132Vd40s61oNXTcFMqB4ONJDTYSXI3/KBkof3hx7lobVHgf9K1P2dcKOJP8AaostPQAZc1lKJmvRYsZAFiWJcjzHXxHsUeT9O848jFijDQh5f09A+RgPFlL1Ps/mIn/8fucWhpCicTSWccLEIU+1c0P7NGHZsK8hQaP+t94CRIRl9Liuc22J4dA3pLCOTi6syBlxcxY/J4U5XQ5RLfwt4ktQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jkkH3Yf5ZLgXaR17IZPlx2dG+NY0ZBiOIbq+5DCLx1E=;
 b=QBxRsZyuIqdmcupZKj5iGzFaHEKE/b1NSe+tCBqfig+uD7bKwqoHBAl/jNDaqZkl4nWlrvTW3ohVJFnHHGrBqAfagqT6StE5Jvj/bwU9ht2AY/sRsHkFCJaK2bCEVi0zOXZfYJ7hqleY//zTHK1ZcYHZnqXFCG54hYPzHRm8CNB8VxH6j0RQj2LNGlfwCAk6wZ8Lt8oDCrIiARTp9UCx7vqp1xTDenfVg/SVQv5PYK1xJ8IfPJRJN6SFBD2PJs85LqdfKNwB9Q1AxFh0DTo/w7X2qpJ3fT/YBXnSh3FPKc4hhk1pKHgR1j8rP3B0aTpmw6ZFEAnaJ2G6y5c3tepHaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:59:02 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:02 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 13/25] drm/i915/gt: Convert wait_for_atomic() to
 poll_timeout_us_atomic()
Date: Tue,  8 Dec 2026 12:58:29 +0100
Message-ID: <8777516bc9a5a47b7293cdc2124af00c59a1592e.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: f6620401-d0ae-411f-f97c-08df5522a6db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 7N6DBndPYIoB3G7UdN+G7ZkEeC+g229N/VgEzCnNE+tUQkSDBle96JqZ/7n3Tl8vAxt/H6k5SJkumOJvH2KKa/p3zXEZkiKVVDM9G2oZ4bMif1bPAMV3ENvmhsSJ/UApYAEKEuPSGsV/gPoVaFaAvBcG/1pdox7BkHD/mIIukAxQADkRAyOM0a4oFQogbCC/LMTuv4BnKlKWJaAZTKaE8UVa9blXeqNE+bG7Fvmi0AobqGbnN7I/wkjLacVE7GK+cyKDjWp/jUQRcmHff2Z3lvgGXyXcJ1PFfJYJQ2phdPGWZeJ/+Ukw1jwB6qt+KodFqSTsSMALYwxckISk5RSG/UX7y9mj6qHVCbC/N39n/MPe7LxOuH/1HkT1rzseSDBdQCoDUlSOBZeZ2OHaOLXYoULwv3MPOY65/HQAOVUE4dxjuIP9Wx66gYacgAXZkzapPkpoWJx8LlU0Oyol/swnwBmKi+OpkYJstZZLeI4RB/QlYanGENyXxXYwlCRg7+ZjT+IfScjhM1tOnK/nJXMH1AgFzCS8d+Mc4zWPkILeg+8pO0zaw1SuyLJ4c4NXGDGTs0vxD33SAOCQ2oVKz6BKIOku6Ltj7ghSZAcfOY/4cKMjK6g4J2IG8TMjec9kaawu+omxvrJrgJBMXJ95e+XOPlyjRBxqavcY9tH9Zz1HnuE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFBSRW94TjFZbjUyMlJ2am41Y1QwMTU1MzJGSUp5SkJSb2FwTElKejVZNTVF?=
 =?utf-8?B?WTIzY3c3eC9DZzVqaU41SmFBUDhURlpPajZRRUEzUCtXaTk1MEtydjgzVU9q?=
 =?utf-8?B?aVRxd3ZmcUZWcDFraW9Oa2lCalNXbU0wTERTc05ocTI5b1N2dU5TYXhVL2dy?=
 =?utf-8?B?MTJodUlzMEdDcmZranNoQzRVTGptckNDdm5SdGFuNlcveCtyTVo4cjltVjVa?=
 =?utf-8?B?NERDM2l5cU50S3dPVlJjTldabEtMV2t3VVM2WXZqM3YrUW9tM2hza3dSNDZp?=
 =?utf-8?B?SnBCcGxJeVp1Q0ZJcE14bTl2US92QUFIZS9yVFB0eTFEUHZsSmJiWnprdXF1?=
 =?utf-8?B?RHhyUExQUXg4UE9YNytMcm9laXZNUWtLWEgrMktzV09MbWZsSVhQUnQ5bGhP?=
 =?utf-8?B?MWJDQVZiVWhDT1c0WkNkK29kL0xmS2I3SEpDMGlTZTQ4Unh2ZzRhY1N3UzlX?=
 =?utf-8?B?YjRRbjRjMTkxdkw5dmFnR0w5czZvSkZ4bDZvVG9STGFVS2RIdkliUkl2SGJa?=
 =?utf-8?B?UXhnZXNtWFhzaDRyV2lMV3lEdVJKeEo4cFFVNFJKZHdEYU56Nzlad1Zka3Nq?=
 =?utf-8?B?S2JXOWtPaEM5VTdlMmV5eFhzaUx2UXo3WGNHOVlVTWVna3ZhY0pBMHBSckZ6?=
 =?utf-8?B?RUFEeTVjc1dmUWFmNFAvMURIcTdUSHFDVGhnTGJUSHUyUDJvMFRnWS9CWUtK?=
 =?utf-8?B?LzhUZS9RbkRyREJpVm5sZ0s0SXpsSllOMTJRR0tZWVA4UmRCMEpKSG4wYVR0?=
 =?utf-8?B?L3pueWFFNEpVWHNicG9pQzR0dXhlMEJPak50ZmltZG4rcVVsRGVySUtJRWda?=
 =?utf-8?B?d0F1Qzlqc0gwTGYrd1lrcHUwTVAyNUxwSHU2OHhqTVN6VTRVWUR0NU9LSm1p?=
 =?utf-8?B?QXZLK2dkZmY1NXRjbXhnWk94OU5PWGEvKytOOUcyS3BwUkI0MHdSekFtbHVU?=
 =?utf-8?B?NDdCaGVKZk0yeFdXOFphZUZ6aEc4aFhjUWVTbFFEWVZycTRCTTRWYWdYMkJk?=
 =?utf-8?B?OW85ZnV2WVNPelQyOXhrREpFWElscnFlNDhNY01NcEFHcngzRFFCZUQwdHlY?=
 =?utf-8?B?MlRWTTlRQkFML01tL0lUZWJRaVEvL25iSXpqSzc5SUdTYVZaeHptd0FXaWhW?=
 =?utf-8?B?eDNYUUtSeFFLQ0RjZmVGYTYwc3dxYjZBMU1ubEhjTHJiV3EwUndocERHd2JG?=
 =?utf-8?B?ZDFRekFEck1xR1J0aWo2RlFYWGRSaTY0ampiM2xqZGJoT0xMcC9GVjRpSHdr?=
 =?utf-8?B?Nzcwb1VSY2V5eTRFRzdtalprbFREaHkrYnBMSUdRZldlTklLd0pibjhiaFpU?=
 =?utf-8?B?RGdQekNNRGpjaUxyRXJ0SVlYSzhCSUVlYkkrS1pjWTlLeWNDNERDZmI0VGJi?=
 =?utf-8?B?Q3dyNVJQOURsa2RoVitiWUJ2aFpBMmhleVhIYlY5b1IrdTRTSE9QMFE5OGlG?=
 =?utf-8?B?Y1N6bXpQckRKTmsyTWUvb3AvVDVjclMxUU1LbGhRMFE0ZXFjd1dVdHJuREVy?=
 =?utf-8?B?ZjlxWnZFL1dIdHJJbStFN05PTFpQVGdzZXVWdi9FOGxzN0VIdWIyYU1uSUVx?=
 =?utf-8?B?TW1SOHNvdCtHSXp4TEgvMmF0d0QzQWEyV3JZOXRPVG1IRHlCaUpBUmhHUER3?=
 =?utf-8?B?K0Q3UmZaODg1aWtoQmVZQmZXLzVsZGVFMlRMMFBaZE8xbFArZkU1L3hIS2RF?=
 =?utf-8?B?V2xVdGdZbEFYOFRsMHJ1T0N1anBsOTJHdExpdjk3TXhSMWFhbGM1V29vazZl?=
 =?utf-8?B?NkkydE5xVFBzU0QvZWR5ekZMdU5VWG8vRFJaL2EyUzN1OCtOclZFTU1FNFJN?=
 =?utf-8?B?Rk94U0VNTjF4TGR6aE9uTGhKK21GVmRnYzdtVm1CNnhXV0VqazBoTDJHK0x3?=
 =?utf-8?B?d2tGYnVIcEZjektVQWpDelZlQ0JDa2FITDBBdkE3ZnJrM3RrYUNlbEJMb1JM?=
 =?utf-8?B?Y2hPcktHMTRlbXNKMXJQZDQ1TWc3QTEvNnduTGFLQmg1U3RJbzZZZFNMYS85?=
 =?utf-8?B?MU14ekN5VlF2TkZZRmJ4RjJJMUs4MVRaKzJOSEpyZTVvYW41Z055MHB0aWpN?=
 =?utf-8?B?YzQ3dnM3bFdNbmxuQnZvL25QOUZTTTBFUVdjbTNYWE5RL2hBRVZBbGpkSlND?=
 =?utf-8?B?L0c4Q2t0WTlYSm1oT1ZHVzU0dkRxQk15cStQOWxhUktTMjNtZXBzYWZnUlh4?=
 =?utf-8?B?QU1mbnZhMlVHSDMrdXJXQUtXa2Z3UUJjL09NcUtiVW8wN016S2V6MVFPTzA3?=
 =?utf-8?B?RDVSdGg3cXhsYXVvbXlhNlBYd1VIbzczNWNUa2ltWjE4bjFFWCsvVGFWUjJR?=
 =?utf-8?B?enBjbk83em5EWWRPbUxPekVpRGhjb3kxcXdySjhudTRjQVIrZGFMQS8vKzZY?=
 =?utf-8?Q?NDtHBqzn86UFsT00=3D?=
X-Exchange-RoutingPolicyChecked: ThD+iv0XRpBt5xenlPL77Pk9sRUd/fhlGqN2BXtEYlRJg9hRt13w8W2jyzzYra8zqczMK64yTihZ4BblTwHCvnW71kzYy8MVjAleEL+LrhwhqBV+3KZ6nklAKL/N+WSkmlZMO2XzIbJ8HjYEnVOi2Ckizysf+9H9ot3cgQ0SEa4uUA8n09O3g2nftkKrPg6NpdQob12S1K2fzm/IIq977tZd8RFs5yynBUgXDVGn06rEOUDLLpQ9dN1dzzWl0WcJEgUvmR4wIygzUfmqxfqrigdvP8RTS7f1wUsFkH15KrN3snLTjXDe1T8Z52HFx2ZMfdGz7bwa+Tk7sQDLhKH5yQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f6620401-d0ae-411f-f97c-08df5522a6db
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:02.7406 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eH0kK26/beX4RMb9EBtBbZgQx+/jiIK1Jl166uS0Mld6D+7+fsPkqur6JtKtJxN8iR92Prk60cPKyxM96SgsiXkNzEzx0SwmwUz29VuCMIA=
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

Convert the wait_for_atomic() in reset_prepare() to
poll_timeout_us_atomic() and update the adjacent comment.

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout. Each poll runs stop_ring(), which does several
MMIO accesses that are not counted, so use a 10us delay to keep the 20
ms budget close to wall-clock time.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_ring_submission.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_ring_submission.c b/drivers/gpu/drm/i915/gt/intel_ring_submission.c
index 064e7cce412f..571c8cd8a567 100644
--- a/drivers/gpu/drm/i915/gt/intel_ring_submission.c
+++ b/drivers/gpu/drm/i915/gt/intel_ring_submission.c
@@ -3,6 +3,8 @@
  * Copyright © 2008-2021 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_cache.h>
 #include <drm/intel/intel_gmd_interrupt_regs.h>
 #include <drm/intel/intel_gmd_misc_regs.h>
@@ -17,7 +19,6 @@
 #include "i915_irq.h"
 #include "i915_mitigations.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_context.h"
 #include "intel_engine_heartbeat.h"
@@ -359,6 +360,8 @@ static void reset_prepare(struct intel_engine_cs *engine)
 	intel_engine_stop_cs(engine);
 
 	if (!stop_ring(engine)) {
+		bool stopped;
+
 		/* G45 ring initialization often fails to reset head to zero */
 		ENGINE_TRACE(engine,
 			     "HEAD not reset to zero, "
@@ -369,11 +372,12 @@ static void reset_prepare(struct intel_engine_cs *engine)
 			     ENGINE_READ_FW(engine, RING_START));
 		/*
 		 * Sometimes engine head failed to set to zero even after writing into it.
-		 * Use wait_for_atomic() with 20ms delay to let engine resumes from
+		 * Use poll_timeout_us_atomic() with 20ms timeout to let engine resumes from
 		 * correct RING_HEAD. Experimented different values and determined
 		 * that 20ms works best based on testing.
 		 */
-		if (wait_for_atomic((!stop_ring(engine) == 0), 20)) {
+		if (poll_timeout_us_atomic(stopped = stop_ring(engine), stopped,
+					   10, 20 * 1000, false)) {
 			drm_err(&engine->i915->drm,
 				"failed to set %s head to zero "
 				"ctl %08x head %08x tail %08x start %08x\n",
-- 
2.56.1

