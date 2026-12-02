Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F4E606A33A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ofjv6DYP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F62A112329;
	Wed,  2 Dec 2026 15:42:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 151241122F8
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226146; x=1827762146;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=QRvzzOFOQnJnwep6XDWdhK8asqSVcluRLiODyoOCg/w=;
 b=Ofjv6DYPXBMu4zUit1dn6cPfqAKGyBPXUyezoPuqGlzg6ntT5wx2SLVd
 VrkssJ/md+SiDGDol42nt7RkZBe+xa2vQDLL6nTZRlf8ydFretdm38LQb
 3d/qLZp4qQNuytfgvOctCK0UbfyIXtiyM0QviUQFpWoZ2B09Rks8KRAVY
 vnqftu5E2svMOh3IVqAG64dVsxVsILdP18XpJWCosiPSAM3ofoV+a8Hv7
 c3GhhzwqQiYd6+rCycLCHIITBXtVQ/g8MMWAFixm4m2kupfIe1afFLpfV
 RNQKR9zjWHuz9bG6LBGBBbhD1Loi6IXfvNow8IqSwDzQ0RnC2Tz7EJs2R g==;
X-CSE-ConnectionGUID: 8ne55CQpTTKKIMvR3Ra86Q==
X-CSE-MsgGUID: MS6D6s7VR26NITuplk/vmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065099"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065099"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:26 -0800
X-CSE-ConnectionGUID: m7wJmrC2TL6HcuMBW5ENJg==
X-CSE-MsgGUID: lh6pZQQ+QbCWSSaKA6tJDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772231"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:26 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:25 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:25 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.54)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iX1EOTHfPB+h7KQBS3wYzeOL1eEZFbnu6RgmpvxIfTxkZVoJ76UjHl4k6OWKoqI3VaRZmQWJaabYX+5uDYSmEnAZgBCILI0BmbpFdt1IWOmRX1X+PZeD96T5GmLL/+BhtOgxcb97TZWFLpWK5vm7iMi0Ap8ZpReoSpl1SgUuf7zwFaTv4W6Gt6FjSh05SHqnDzoGAUeRw07wOiXWrUOzY4J1flZ8C3oV1k8VKsXds5f6vBX2ttoRXLIt7qN+O1h3Q1hYNzidYjdgKnc8v9qwCeJhW289o/z3thpi6B767FfP5c75I3ylQKZfWl7YtJ+LnOb1O9HCA1CN1LKgKeju0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QRvzzOFOQnJnwep6XDWdhK8asqSVcluRLiODyoOCg/w=;
 b=l2R57zccVp69J4XlEYya6wqYIpKMBwVqXpR6UXsgZ6Y+att1twdjdkYi92o6NJ5tJD2UAVE5deMVXJONce5hhJN/K2wD0U5tbkuiKNVs/Ka6vM5PzBFVd6QVrOGij3FCW8NMYOZF4QXYM+1d/uzHNscQ6TQXV0yF+YQZtwh8XgzO2koN20B6P6GFtZP92bwr06j+7dHDHh4mZaUkKVEGwG04f/4WFjp7uDW90YAub4Y7qLzp6ACftkftGCZVsAO42jv42TzA8Lc6WL9V+tVKu242gH3icfxbaAC3WQi2ZBQXzXLOpPeLxrf4sJDXnwxjX9kHHOckMP5jzCl0siZF7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:22 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:22 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 16/25] drm/i915/gt: Convert pte_tlbinv() selftest wait to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:58 +0100
Message-ID: <25ef94fc60b94e7b4a0d1e001207fd67a089bfe6.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 367c3e1c-6214-4656-57a7-08df508adb62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: O7EVGzk7EiJ5quNLrWF+YGbmA5zEJZFrUXmPcnyK8GUhGEEXnDa8EPyZgPHO9ZIStxpk0xlB+Ktl8TWmLGUuefpCMJi+SeSs9JTGp2ujZeS9HcXcVdP3JvnH+zJu6GzUPSB6jiME/RBT9KGSFPckoZddqrjs36+0xZqBBdwxzU7QOnPGF3oUoiJObiAIEHXbpUijq+zLyDVmJ7zZe6ZZakUYBebjAIgKh9whLi4kkcx1G7vxEZh0ZwndvmLGnoTq0losP/C6WtMuV43ltYXS/OlfgnNyZasoXbclgwhFs6xtsPIxsmCtXZ0tL4Pxv2wyh5KM96/WqGpvkbysAB7T1CGcEYv9jxUlTn2EtePfvSlPUi8nsFoagQmHYfIr1cyOt1Zx0X6IF0puWLl47Hq1JklGazwRESDOa/AHWsc3f28PVFsiAClBtbdJjrB2mQUGzXyNQb/Yfq5WZdtCOdBC8HMPcE1VhaWNiqE0jjp2a6otiUAf4GJIpJShg8lJie8P8pBZNFqRJW1Ql9tsd05uBjw+VptWo/Qu2Rtp+tToyTjT+4xqDtsQBUrAeCZoXqWxTkStGc1r15HcrfqARWmb5Op9LNo1X7JyiuIynxl+WbZkyILawY4XGgMGRF9UixH1PtgaruomBalnXGiC2nIf2zaw/M+UkAJ+5uXWTXAyR30=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TTE4OFRRakh5aG0yaVp4MjZKeDMzR0pxVFpITUVidnFONDlKOVczWXBhVTZB?=
 =?utf-8?B?b1R3NThEWmttMTFsS3Y5blRTWmdkUTZ0dmdTb1dIeEN3MWJSS0VnVDltWHJO?=
 =?utf-8?B?bCt2SFdNVmUzZDRvYnB5aXNsT0syU3F2aTdZalIva2ZjVTE4MFc2elNjc21R?=
 =?utf-8?B?NFc3OSs0b0laOXlGL2k4dHNYZXE0ZGVsV1U3TWlramgrd0ZKbmZFM0c3MHlR?=
 =?utf-8?B?b3hNRjdVWXJISWlUOUxiL1g0NGpjbHhlUDZTVER2a1hvTUhvU3p6QmJZNzRz?=
 =?utf-8?B?cDVQazJLQjlucXZBNmxvaW9ZK1BubjRMOUpIKzBSckIxVGl1Qk02S2V4V2Ru?=
 =?utf-8?B?cklGMGx5MWJMYlkwQnFrdWw3YldQOEtKNE5oRG5YWWUzUkpYd2hWS1c5SFFu?=
 =?utf-8?B?YzJjWFdza2E5d3c5Y0lFY3B2N0VaM2tjSDVCMktKWnRTaGY2UXVOS0tQWmlm?=
 =?utf-8?B?NzgwSGgrcGlEOENUY3ZMVE5WZXNRUkJ3dFBsWmR3OFBSSFhoUkxpOHdIU3Vk?=
 =?utf-8?B?UUtKL1VhaUNaMUJ2UzJHeWVUMU5JNk1yQ2QxMnFrTUxNazFjSFkwakh3TVdK?=
 =?utf-8?B?bm5DOTZ0Wit0a1lRT1pwc093SGYwQUI1NjNTUnNPWDJnSEwzYmNWMEQ4aDNK?=
 =?utf-8?B?cVhXelVqeGhJVlhMMU16Qk1QOE9uUURrM0RxSmhwYmltWGNLbnFwOHlaYTNC?=
 =?utf-8?B?QlhPbExjNWFXd3N0MzduNEFiWGhmOWlvMzA3U2hsdlVBMWZ3V2VOdThtTzRt?=
 =?utf-8?B?OTE0emZZM2ZkVTFVcisxYTdCTkRBVHpLN2FGODhVVkVxMGo3UXJTMFNkTnM1?=
 =?utf-8?B?UUNNK0xLV1ZnSEdXOUZBZndoM2FOYThZUjlMRVBueHhYTko5U2JxWXp5bG9s?=
 =?utf-8?B?UFVsYStWYjk5QTVLKzhka0hPMy83MDlxK0FVZ2R6WlJFM0lyakhWbWlKdFI2?=
 =?utf-8?B?cWY2R0IzaFlIK3RQaityUVdFR0hGR1RORmp1TXNSVnloUWVEZCtUMEh1MEJ2?=
 =?utf-8?B?RFdqaWRwTnpUc1l3R1Z1Vkw4enhSMDBYTnFMY251M21UdFZuVkZ2MFU0Um1p?=
 =?utf-8?B?VVF6ZlhyL0lzdUtML2Zrazl6S2JxQmhncHdweXZEZUQ0ckVHNHgweFM5RjRI?=
 =?utf-8?B?c3lwM21NSzZSLzdCa2ttWXdsMkN6Y0F4WlJKME9DT2h4ak9zQkgyTjlJbUZN?=
 =?utf-8?B?cTdPRTd5bWk2Z1JwNWFweTNQUUdlSjNLTHBXeDBkcXQrTHdKa3lzTGpkaUtM?=
 =?utf-8?B?WWpyMU8vQ2NSVGFqbkxKTFlFNGFPSEgyazc0ZTNQMUtpTkpRaTJaQWVvSFNP?=
 =?utf-8?B?b2h3SG5adGE0NXYrQThxcDhzaGRtNFFwK3NtTTQrM01iZDROSmE0dmE0dlZ0?=
 =?utf-8?B?YUVub1hWeER5Tkd4dDJxL21sT0xiZHVQUzBLSDBObkpORHdKSzA2RHR6Z0Vx?=
 =?utf-8?B?a0RpOWd3WThHVWhqUXVNVUplK1o1cVhHMkVkY2wxTnRMSjRuYWZuTW5NNlN4?=
 =?utf-8?B?SHE0SmxsM3FOODI3NVBTYUpGa0xtNXk0R3ZaWmVVSi9hZ2NwMGJkTVp5ZUxI?=
 =?utf-8?B?QXE0TFRKaGpTRXlzWEtwczZJaHNVRWg5WmdaUFplcGgyZXIwT0w5UHBaTmQ3?=
 =?utf-8?B?N1loUWdJbG1oSFZkeFcreW5ncyt2Z3ozNzljSCtiQStBOC9GWmxhL2hFMmp2?=
 =?utf-8?B?ajBmaDV3aTBBOWZOL2E2aitsWWFqQ1NRSTRIU2JsdEtEVmllTmpNS3NNQm1W?=
 =?utf-8?B?TGQxYy8vOHVtWUk0WUNIUEFrcUdtMFozT05IeUJQb1lXa0w1QUlKVjNBZHNQ?=
 =?utf-8?B?Nm41clJrb3E2M1R2Snkvano4eTFqYzJSUDI4L2VXbVpCalhXRkE1ZGVDLzBY?=
 =?utf-8?B?K3cwdE10SzNFa0lGeFpiaDJxeVl2azVER0VaT3pwUzVJdFh6MWg2cFYxNGtu?=
 =?utf-8?B?blF0MDg0N1NmTktaZ2FWZDlXQmJOTWtOM2RoS1k2OENGZW85cjVXVXlNaFhQ?=
 =?utf-8?B?QWRLSDBqM2M5c3hYZ2ZWSWd5ZHVNbjl0VVNHdzlENGNhUUVrTEF6b3l3Njdl?=
 =?utf-8?B?MkFFdzhqUUMyS1lzd3VqbENuQXZPWDdCVnVVYWpQa2FSeXRXMGVCbGlUdEVl?=
 =?utf-8?B?amQvUGVSWFZOaU9IZmwvU2FCdUJlQXJCTmlKZGloTit5bGNKSHNYaGtkNFZQ?=
 =?utf-8?B?SFh4L3E4aU5FM0lJRGkvWHVjcWpqU1IvUzI1QXRwQlJPcWZrcWt1WE56MWx6?=
 =?utf-8?B?bld4SjJZQncxRkRzWnJvK0dLR0xPS0hNNmJzOTJWRlY3ZXBlWnorbmZtR1pT?=
 =?utf-8?B?K0tOOFdCWUNGeTJ0aGt6QUhTaUZscmRCdnZ1YXBydWFSdDc3dnMvRFVlaXU1?=
 =?utf-8?Q?yvfmU1nGy0CJ3bJ8=3D?=
X-Exchange-RoutingPolicyChecked: LkIY2s6YZJz4cTbf6aXZ9JB7+4ZudFuAZNAlPxEf/bFC1JgiTL9SSX+W8wl94CewHP9GshG78Mck2VoKdIghrZFvjFqUijLjCTxjIfC0dVv1AWx8Yx448nSwWRpN6QCFZ8IfRGuaCWka4IH6l6YbEloQtZ4RH57sbEaHyeSo9fJYBinqU9FyO/Iw7oOtNEdj6cKuWXZo1s7GdpXYqlAM31cj9AW3Coa4Bt5O+QcHEu81rGNjeaxo5/2dQdxyeH6kG+gvYdpew8mgwPDDqakTGyl9juIiN6ImiDDFGJc22vUTecBixdsxsg3etDXw/e7t4E6RbWOVkcUjjqnZZ37rOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 367c3e1c-6214-4656-57a7-08df508adb62
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:22.7511 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bteyXdHaf4jf/rA2sL5vW1TIkFJ0tLAYVlxWY99v/gVjlgtxnaQl0++NVEQtY7k72Dy9K8pEFb065fjLfMH6AOAFmRkDLUy0RZBWn552Qcs=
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

Convert the wait_for() in the pte_tlbinv() selftest to
poll_timeout_us(). poll_timeout_us() only takes a fixed interval, so
poll every 1000us instead of backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/selftest_tlb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/selftest_tlb.c b/drivers/gpu/drm/i915/gt/selftest_tlb.c
index a5184f09d1de..8992f800a099 100644
--- a/drivers/gpu/drm/i915/gt/selftest_tlb.c
+++ b/drivers/gpu/drm/i915/gt/selftest_tlb.c
@@ -3,6 +3,8 @@
  * Copyright © 2022 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include "gem/i915_gem_internal.h"
 #include "gem/i915_gem_lmem.h"
 #include "gem/i915_gem_region.h"
@@ -10,7 +12,6 @@
 #include "gen8_engine_cs.h"
 #include "i915_gem_ww.h"
 #include "i915_selftest.h"
-#include "i915_wait_util.h"
 #include "intel_context.h"
 #include "intel_engine_regs.h"
 #include "intel_gpu_commands.h"
@@ -170,7 +171,8 @@ pte_tlbinv(struct intel_context *ce,
 		/* Flush the PTE update to concurrent HW */
 		tlbinv(ce->vm, addr & -length, length);
 
-		if (wait_for(i915_request_completed(rq), HZ / 2)) {
+		if (poll_timeout_us(, i915_request_completed(rq),
+				    1000, (HZ / 2) * 1000, false)) {
 			pr_err("%s: Request did not complete; the COND_BBE did not read the updated PTE\n",
 			       ce->engine->name);
 			err = -EINVAL;
-- 
2.56.1

