Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1120E606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aGqSrscw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D89010F9F0;
	Tue,  8 Dec 2026 11:58:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76EE910E6B3
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731132; x=1828267132;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=pe++KIPj26V2fIDRNV7SmNnBBWbsBr+p3pM6mJmRY4g=;
 b=aGqSrscwX9sidqxAbPzzRgZsVKJ3HohcWm3ACHL/ngAWLWcdfxA+XVnu
 w/ebm6oFWvi4u0tKhV5yJ9LZkYLaLFcpKn8FrAXBGpo1m8trRAPcaeez0
 qI/b1ik3gdIr0H9CyG05JIk9p0gcg4M46XuxnwP23J49omFAwnUwonuoe
 mIHkk1eAnURR5fravQ1aOj+3Ks6zuWMVqiued5XLVdsd8utq8GfCjOvJ3
 +QCrl/xsEdE/7UTgyHqN/5l2RM+QniitindFgPbecUJsjhVTkDWwM2u0C
 l2V4YTmyJ+u29XQNYGeLmrCHYJs6l1mmjJs9+NMi9UQooZYI30pvRiMga Q==;
X-CSE-ConnectionGUID: E9d2KHLTSx21rjWlpYQ9JQ==
X-CSE-MsgGUID: lRznFEYbTs2Dj9GHHN15UA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5717225"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5717225"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:49 -0800
X-CSE-ConnectionGUID: cuieI7KUTq6ZDXRpwt26mA==
X-CSE-MsgGUID: 3IndHS8MQoSO0Z/pBUhkhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15503162"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:47 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.10) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TgDJ2duPzn/6mvlqiJ7ED1RRH45J+i4dfiX60bRR/sZZNXIxYtFvKbbg6/3kZ79/VzHGMjWn8NeGBq5ofOqSSDmWavfe8k7utQsJe3COgp6aLqMaJKK+RAZsivpyo73YWjyuA0LvsjAmdLfrNKPpqlfTQUIDUO4zBrh5Ei1RSnMiGqvwx/gBJDcGKjdaMgFczj4a5svT6tlxEAjgku7QBRUwCxbr02v+TVGMV++AaQz1axdyb46BYLI0rcI13hN6LQ5j972WYk7neuO5z5fg1ad9yHsl4+Wic5LxM1RRpZPsg5kXKUOW+ULdhMb+Ha8t4k7RwiXhthl1LyK6ZTJSIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pe++KIPj26V2fIDRNV7SmNnBBWbsBr+p3pM6mJmRY4g=;
 b=wg9TK9cyDHIavKKru3Juiny4hDioBDCNtYqi8Xi6u8CXDosBtY2aUU8oenuyFxar4G4qPHQCNU9XLgIS5CksFS6Zp8yL1HdunjXz4TwwIZBiNPA0puitpS9raNzqnS70eJWLZUDyyALcryESpfJzWmCb87xW/mCHKo/hjOnasyFU45k8iMXf99/Dsbrb+eWDSX+T1RRiG2arA2ulQyfOjYmZZQHbzDK6DzFDaVUUYjKaKkjBy06tRXozI2Oq6nQM8umALYCtaioVNAgXVSoqKIDFX/gt6rF+tfuoeOjvvKHuKIlBj8J+tHaIil8v7WyDt1bN4KjsP5kzYi01+7ooDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:40 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:40 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 03/25] drm/i915/guc: Convert intel_guc_send_mmio() to
 poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:19 +0100
Message-ID: <e84897ae13316a550d8ccc44a4f94f2b038859c9.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 53f24faf-ed56-48fa-ac34-08df552299bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261026121527099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: aQc2zimdWA2dKd9DzQNs2Qziu4tj21+9UpxoRpqYzznn7ogasNDdYfNE/OLC6pdSoYuW6ePGgRCFyCvEkbLNwmSkxvx94zKjaDqvvSfkgIdAAs26OZDwuvq5meg2fTHHGGVuUk37ww9j0/2hz87QsxkuVF948u86voTYLI7AuZtj49YwyEfGkBmk6rsitegohTP7RW84zbMkvg72imDOYQe4hr9wJuKJNse02vAr5lfje4+PlIifcfdmJLR2uCZDd7npuxptgWPVBnspWflDYy2OJ3NCFbT6vgeEXWFySR5oHGLIkJJeqAPL8CfyVcJmUclwYjL+/RCGBPx40+jDnDEM80sdPODhS+3geW+CB0oCfKuw/kwFmrZeoALVAkeQMze2FCUPtWP1Sit5MAxAs1EFPN/yOywFmLsQJqOAHOE/mDcBSjVNJ31+qRPzg3S2E6ow3nbZDYCdYHoT5GClvAy1KhbqPDuTBJyvVlEiSbMMwgdKMcqb+etMHCiAdHtVcwFP6V2u/6iYbbNf9HaL/18LdtgfwB1bQnbfIGA49/zFB8palMbslDBWUxXts370K5ktL7H443EIGv42qaeaGxhmf8olffhBl39x/GbAVIKcz9QQD85r6dqfor2EG1ZtHROuC+1fjVmNiuFBelO5GLSyP0kjPZUPDuNykvlciTI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261026121527099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZUg4N0ZsWWUvWnh1bUY4VmhBV3ZOY0JvUnJOb3BtekRveUxwL0RlVFZwNEJp?=
 =?utf-8?B?bC93Q3hOTGw4L0RZZDJkc090T0d4K2QxZEl5czlrZjRxWUdzdDhLVnVYQ21C?=
 =?utf-8?B?REh4dkk3YnlnaStlamc1L2pQbzU1UGphSkUxNEFEYU40bEpmRkM2anFyU0Ez?=
 =?utf-8?B?c2dmYzJITDljU1hEdEhTN2FFTXl2QnZGWlA0dFJRbmVGaERIZldIK1BTdFJp?=
 =?utf-8?B?RDFYTCt2QlRrVWhCeThGNW1MOC9zUjlzMFhIZStNSnJJeVJjeDhDUXRGYy95?=
 =?utf-8?B?SXEvdDJjYmEyM1NRUHpoOHQ0aFZUamFaaE8zbjNXVUw3VnZZZ2ZHOTk1a2V5?=
 =?utf-8?B?MUhuNS9FeVZIUEJ3dFgzOGhRb2kydElVOFY4Nk5OVXhQaE9BWUtwUUdwNzha?=
 =?utf-8?B?R0Q0YVdRQkdXWjRhWFFFc3JXYVBzRmhUd0h6MWRZWi9GSWN6VXpJR250VHJT?=
 =?utf-8?B?aG94SzRQdXNzYUZoeHVTWXBuM1k4OWdmVm1UWDgxMGViRDRKbXlxdVBuVm9X?=
 =?utf-8?B?dkZvbGRSRytqaGZvM2Nwb0JSZHFJY1JidFFIL3phZ1o0TGQrUmpkOS9rbXNY?=
 =?utf-8?B?cTg0VFJheTBiaU9EWjRtKzFsUGxnT3dpL1IvVDF6ZFRNRzZOZmpkdVlVYXBF?=
 =?utf-8?B?Ryttdk8rSlZWaVJ1b21iR1VqbktYVTBEQnJCYkdyZ01LT1B4T3VLbklUejhi?=
 =?utf-8?B?RnhTcSszenV6cTRSMTV2V3NtNnRQQ0xpNWhwU200d0ZNOWVnMGZHV3ROVzBO?=
 =?utf-8?B?NFdDU29LWXZ4S25BbmZ2UmxxYUNIVkNKanU4YVBCTEY4dGJ6eVpjdkRMNkMz?=
 =?utf-8?B?M2pnRklYVWdrZS83TjMvOEFHUllMSzJYN1FSOEJPZHNyMGhMTjNqd29NMjVv?=
 =?utf-8?B?TVNxbERVa0VoWnk5YnhWbmJMU3VhdDlhcTFUc2hGdjYrd2h4ZG82YVFBU0lq?=
 =?utf-8?B?UzBiT0w1cWNZUVQ0aFlGeWkwcUc3WU1GWnNrTWhvTGU2S0FTSlBJaXI5Wjlz?=
 =?utf-8?B?T2ZaWWtWcFViL3lNT0RoYjlXUXhYQUtteDlTWlUrMGFqNmorZGlhNW1Pbk1j?=
 =?utf-8?B?UHQ1b2VJYmlmKzdJMWY0cTBPWURzWnZPcXV0ckJldmFWRVJOS3BXaDIwRXpS?=
 =?utf-8?B?ZXFISGhISE5GbEkxUGJiSjVjMnFHQ1dXMlRaTTkrWGF1d3hUV25BVk44VFdI?=
 =?utf-8?B?WWs2SjNiWnpYUlNiQzVhR21ia2k4dDZQWjVjQlJhYWF6WFdhc2lQWlBaak1z?=
 =?utf-8?B?ZEtONTMyODk0MS8zODY3S2lKeUwxTGVRakhtdVdhNHJUc0hFbU1xWVk3eVlx?=
 =?utf-8?B?eTNheVlVSXFTT3F3b3c4OStOZkhSU2d0cnc5b3lFcCtQZVRNRUlPM0tFMUdC?=
 =?utf-8?B?Rnhnc2NUc0E4VmZoV1BiREo0RUQ0QTh1d1Nta1JNSzZTWkx3SWw0djZWYXRG?=
 =?utf-8?B?cmpRZk5LcXZkNzQ5RUF2SGVodW1JOThkRFM4SVlmSWNKN203bXUvQkhvaDZP?=
 =?utf-8?B?bm5NM0I4b1JNZWlFbnNhZmx3Ukxyc3ROWElrS3RPSkZXeDh2OHY2NW5UVTJ3?=
 =?utf-8?B?c2JNWUpOS1JtMWFpclBUTlBBR2s3Qmorb3JoNGJnemEvc0VrYVRyK21WZm1m?=
 =?utf-8?B?OVlheVVSMUoyaHlQTi93SjhPRWROditsRHhWTGxpVktraE92cW56OER1M2dM?=
 =?utf-8?B?cW9RWmFuY3pUUHFtdzBtVU5iZ1JqbVM2ZGRDRGxma3JwOWxzLy9kTncxalkv?=
 =?utf-8?B?VFBGRnRNSkdRTmpmKzB5TUVjaGMxZ1FPeXBINjZRbFYySTdhRHRkelVYeUla?=
 =?utf-8?B?b0tRNmJYZkVTdDEwcmwzOUJ5SkxsM1VPb0NZL1NadXB4bThacGlUWHZEaFNo?=
 =?utf-8?B?OUFRNlNMYUIwLzNiZ0E3eGo1VVJnbDd5c05OaGszOEExak1pUll3bll3RTA5?=
 =?utf-8?B?Yk1vQWVOb3I5MG90VlBVR0Zxdzhiei9XeXBSWW5TN0Rxc25QbXBUY0tQY0VC?=
 =?utf-8?B?eUF1aUlCVGpmc1JwcTlMeDFCVTRtTzBkRnkrNCtkTUxXVVczVXhvdUtyU2E5?=
 =?utf-8?B?QjBzN1FCcHhqVEh3WWtBRDl5UFJDWXZtNkRJUEdxZ1FyRUpwS2ZPdlVPN0E5?=
 =?utf-8?B?Tis1UURkSUZDWDNNNXNMWVU4clExNnJTc1k0SUFNWUIreXREb0xZVFFMcWNY?=
 =?utf-8?B?Q0hrLy9ZcnlscHVLMDlsbkFMSTE0YjU0Um0xUWxwQUtDckhZOXdFbTZqMzZn?=
 =?utf-8?B?TEZYbVN6bUU1Zk9kdXEyMGwxRnE4K3Y2MHF4ZzErOWxoYVZObEl4eVpJWDZF?=
 =?utf-8?B?VkgrMmd2cGt0Zk5Vc0dXTW9FOHhqTUNpcHpCL3JIWXNONmdEa3Q5emd1UXo4?=
 =?utf-8?Q?uvhwUyR1apfGMFh0=3D?=
X-Exchange-RoutingPolicyChecked: do6nbw/C6/z6ssaYyUAHwxGDTzjdPQ/deyv1YB+LpuyOkHS/aS5xdGCAFVrM4dPi1HX6yQNmLFhf8vE6vlwzooyzi5delKoVbbIei/eb/D/spuU2SwvKBSQtXUfRJWyc8vqvvHpKhxONd/N0CwXkXDn+hkJCV3ihn6HzMLOGQiteYRToxZEYmKebOliVvQMszG+oJnfxMoiEHHdxHzHujz2JQkeUnTuaFQ28iHWx20lfuH0rIUzlsUToSER1JbJVwHwZhD1VZ0deT3qbJe18DSwvK+/ByCt6VXL1G/wczWYz/LjSfRzTdDjHyK42oRKCAOVedfxRccO1f1USPxazJw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 53f24faf-ed56-48fa-ac34-08df552299bc
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:40.7569 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DM5tEJO27Otn7sgbPTG77jIp5SIM2UmSR3CQXxOeOXxTkiU8n4odnwKvLvcWH7++Z6AnAH0C8+fKEroN95LljY2G226aQdkN/oMjCRxuHVY=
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

