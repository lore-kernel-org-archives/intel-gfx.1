Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD8F606A329
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMOJ2ZRx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D57F11232F;
	Wed,  2 Dec 2026 15:42:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AF8111233A
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226173; x=1827762173;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=jhVbRm9V9Hzds23qJXiiecAWFDkeRyNOEAFxcU07exM=;
 b=jMOJ2ZRxP2k+3q1uyEidZglChZ/aPVsVY/HXW+ILOw2fluWr/KPSZEGQ
 3ZnElhIuzYIO1abpmSyBcJVMinFa9zh/DZ1SxoOWNlKxnT1sqlpYV2YxJ
 aMlOjvlC4wXIfhWWUPVYVqQslgtbpw2DN7d7cnUjQJria2L+FahtmE8Fk
 tIHAOQvYj0mjJB6owfl5dQQfM1z/4Jjozth5IwHHit+huJJQvo1k+Dflm
 sJJ6zrVD9kgKcvb9zi4uIuDvwQRPN2pW60M9KPgvEZFC1Bk2urLHRBptB
 Qt4wXTrywI9sIXHGB29/w+OdXo3BBn4jc2BvXm3YyPAYyKpHpwDUeRvn0 w==;
X-CSE-ConnectionGUID: pX24LCAtTjGKrd2miU9ctw==
X-CSE-MsgGUID: iyuBwjLfQ6eNmE51e5qzSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065146"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065146"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:53 -0800
X-CSE-ConnectionGUID: qo/obQluSTGLdNUDZpEYiw==
X-CSE-MsgGUID: j9BYftAKRLe/ybYwvVbdbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772300"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:52 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:51 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:51 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.67) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=srWzMR4+0++LB4DLzzhOm2lInpMNeHxp2RabgF6eSL2MoKumlHHtfPMalGq2iaqJ82o8gzmqV4SQ5QaN/hVDE+nETw5oZAwYsNZzab/zMBu8ERXFUU9Bqh+lHy+dIunnhQJR1UoX5X10hcqerYlpNIHpY8TlblrYW//565EhrFnXd3C4f2ED/nKVd+XLuKl9zveDP+nDAuZk6KZ+MOPK62Pjc8GOB4fBO0g8DssmgcXWyzyu3MBWfNkAt+3sZS4t55FcWTN2AEnxJejLvgxcHtvKVM95luccKPX7YSFuwPqZ74HETUkakn9XsCIpb87pMmIBYB3dPm+hA8sAeikrHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jhVbRm9V9Hzds23qJXiiecAWFDkeRyNOEAFxcU07exM=;
 b=u8hkCReKtJBX1uEF9ROEfDUmCo85irDGW7DMLHhQxCdfGacRiYabmgC2GFUy2hfx/2oVirv+T2qaNaDwAKoG2JxSt/Yu9zSBiZWi2KqMBLfKxpMtzOZ/NfWK7gQqyA/zIyQy9JiA4CoUOmplyls57EcB9R9uS50PMI99mDCM7BpvJXzCopJ5gqv0ybI4jFpTx+6U1Gta3Xq87agsK/s8zQi5YcsGcQCi6jsIVufI1foyPWXPyAqllnHzkjpR9JU2TpViFYh3dqz0U0pSC1CRObsh5ikAyt9El49mBVRnir+ptuM4KWQOoSJRxc6NbCt6W0KBNhbawYORVRTf4lADFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CY8PR11MB7244.namprd11.prod.outlook.com (2603:10b6:930:97::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:39 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:39 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 24/25] drm/i915/selftests: Convert
 wait_for_us()/wait_for() to poll_timeout_us()
Date: Wed,  2 Dec 2026 16:41:06 +0100
Message-ID: <3eb5752d2e1311a705a7e49a5a5da50b549f95eb.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|CY8PR11MB7244:EE_
X-MS-Office365-Filtering-Correlation-Id: ae4b0eab-f0bf-4ad8-a51c-08df508ae54e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261022113327099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: XzE6S4UxAtULOhz3czlQ01CQGE1XxbKAxDBo0HVHTpmg95sS87wLTiyseWYxeM41vLcyoNZwQnmJwFB0w1/5tpEn0+b7OSpnRGoFNXVbZSKNHkKnDl1Ev/SsDh3flsFYtzK4mIfUvsr24LeQNJMw/YgEdmnOWa8UrDSv94AXPUOvurhheq+UKoDk2s5razEo2ERv642wM0RekBlwXgeUx8DOXayI++5fnk+la3sgilrZ1LKyD8HD5jF0WztKZq0IjUhbigKNZqw0NkJiSh5aJuDFBKNHJruYKF3jv+nKWDZEZXLiV+55WVIYo41zKTWIpLCQ6pC3mI6kX3mZf27CquAuX10MMNa0isnHd9cixw3lmN/RZRlo3LGwoefNRh/LGv1U4x3k4V4LYtNLTJBrBWkGrJHLZVc83x1vdRpuOwr07XCTH8SibQFcLfphTvq8by9wpd7gv0VmLB4r10s4FbYbMFZ2ANefhbf/2/lOEGfJUmj2EkgPbJE7AlCAA0949PvqE0+9iwKbYNeuZqtlQKOV+J6N6BlDZThfMsQjDn4qRMcOVbSfSeEIRIjTvqDL40FP1Wen7iO98G/o3/rXlR2tp65sNiaoP+oUBqTJRhIoxg4fH7Wl36Wsv72PVKDjDWP74ooXYEhunBVvpZY04ovdWjsQ3KpRcpvZ6xnB44c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NUlhNjIzSlZBQmRnVmlRRU1hMTRvVDc2T1VPR21wTzNKbzlFeEQwWDIwUFNk?=
 =?utf-8?B?SUU4L0M2MGE3azdUOUl3aFoyWUpoaWJnWTdDTkszWEJOK3lZbCs4MFArVGs5?=
 =?utf-8?B?ajBUOTBKc3pVZitoazlVWHpKb3U1aStPUXBhRmRnbjJLNVNKS2w2WmJRamNx?=
 =?utf-8?B?VDRSRWo3MnJWY0VDNms2SzlvbXQxN2xpN2RMMGxPQnRjc2Jyek9rais5aEJN?=
 =?utf-8?B?Y1NyT2o4ejkybWZTMXVkeFRjNTBBQ1BEd0hkak51YkFzQ0ZhMjd5YkRLbmxw?=
 =?utf-8?B?ZHhLZy9IOTR1NUt1YzJTOExyUUh1aXdZNFNHUFd1SXorSzd0U0FqM0RQbU1R?=
 =?utf-8?B?NXJWUXFQYmhFS2VnaE5Tb2luZC9wWkJNOUEvM2k1ZmpKbW04TUdJZThvR3Vi?=
 =?utf-8?B?WXBYR1BBUkVnQlVJZEtEMFpiMTd1VVN3d1EvbGgxbWx4TVBmTUJJak1OSCtn?=
 =?utf-8?B?M015cHUzK29EL2cvdnFYNmppTHQwZVFLMDJNMjgyOGV2ajZvODg1dVAzaEdi?=
 =?utf-8?B?Qnk3bW5IRUlQN3kwRXpTNGlGY2dPN2JEanc5bGY1N1QxNmw4ZjBvalRaRFBL?=
 =?utf-8?B?dGNpRVdDU0lIdHVvTGIvRlJsb0ZNeFg5R2tUSklTaE5CYjBqWDRtUmlrK29w?=
 =?utf-8?B?Q3lERHJQWjF6T0lOUVpaYXdmOTExckVWeE4wdWNYQ2xPVld3anVXT2NhbEVH?=
 =?utf-8?B?N2hWUHFHUm5ucUtOKzQ0MjdaSWtTVWFkZE5vUDZIR3UyVVJoOXBRblZ4bWpq?=
 =?utf-8?B?MWtMaXBqbUxFVmtGcEZCR2V5aEsvdUY0a0c3OFQ0a09EL09PNGZPVUFVNlQz?=
 =?utf-8?B?Q2FQUUNmZ1JlakN6OG5lc0N2MzV0SFhiMzdFT2ZOQVVIU3d5Z085NEhhZXlm?=
 =?utf-8?B?LzBXTUd0RGJxYlRYWkV6SlZRYzRZQ3o5c00rWEFwTGFibzJFbHhmK2ljZnVE?=
 =?utf-8?B?S2s4SmJCOEdKQVJDN0tncHhFM3BMaEI4dUpOajhTcE1tM2t4czVuYTN0S1pX?=
 =?utf-8?B?RXpYVktQd1NXSFhTVS91QzcyQmFEYzh1SFByRk0rYXhqMmRoQ24yZm1VNHkx?=
 =?utf-8?B?VEY1eGtYRm9CQ29pQkRVYjE3STlMMEdvQWpVbXNYeGE4MGRHK1ZSSnZEcWpq?=
 =?utf-8?B?d3NPL1lwYU9PRHN1UHBMMWFNSHZSM0N6M0h3VWIrZkRLeG0wbnEyOVQvN0t0?=
 =?utf-8?B?cVA0RUsybWZYbEM1Ymlyb1g3bG1mOWlGaEtYTXdwVGsvOCtPeWtFVUhUbjBM?=
 =?utf-8?B?SkE5L2tFdGlOR0dnV2tzU1d3Rk9kMEtERGlYS0NkWEdGUUhQbmR0d0lRUHE5?=
 =?utf-8?B?UUkxY2I1Um1JTzVCa1JSSFdGa1liazFtRnZ5eFUxSk9KQ1NNbVA0SEo1bnpI?=
 =?utf-8?B?d2h4cm1UYXJRNTVuMkxISlZHVnJrK2NDZCtvS3R6Nm81NDhmMlJhUGw4T29I?=
 =?utf-8?B?WlZXTm92eGFiL015ZGptbEpTVkhENE1Lc0VGMnhKOVg5ZnJJc3Q5VWhVemNR?=
 =?utf-8?B?c0gwS0lHb3ZLMTF6bnBJWWppeVFJdnBEamtqdXU4Tk05RFNpdk1nRHplRHhI?=
 =?utf-8?B?Z0gyemN5bHZmcW5qRE5WNDVITzMrNzBsVXpxTCsrVnBhejdMM0FkTzZaaUtX?=
 =?utf-8?B?bjhBZlc1dEtrTk8vaDV5UEZnSjN3aEM0R1NLYTkxTWJwVnJkQTR2M0sxdWxI?=
 =?utf-8?B?VFpHbjE1aU1ZdFlTank3NTh0a2hLUCtQLy9aWjlRMm1XYVJ3d2Q2b3lvaWVL?=
 =?utf-8?B?ck5ZNHNZVWdRdE53NnVDc244MnpUKzVmS1h3RWpYTk9EMDdPdHQyWEV5cDVE?=
 =?utf-8?B?dUpLMTBNVzBhRE5IMHNVd2ZtZGNJLzcxYUY0T3FEQU9JMnBicTBkSEsxcy9H?=
 =?utf-8?B?QUQ0Y3dmRDNCYVFFbURvZ1djUVUzUjJQVnJsS1NTMWdXUzArd0ZvU1VmaVpq?=
 =?utf-8?B?TGZBVG5CMXdIb0xnK0ljbEl0M3ExWnZaVXRoTjNjZGI2SmF6UlpHeTd6U0tU?=
 =?utf-8?B?Y0kzWkJHc2N5d3Q3cXdqV0pCSnhLeDlzc1VjRnBlUDg5QmV2anhEVWU0ZkRI?=
 =?utf-8?B?c3F2TjhVdytRakk0cFoyeE1hdkZOSjJWeE1zcFN3Nm92RXRmQ1IvZE0zZkRh?=
 =?utf-8?B?Znhsdk52MFgreVg2WFkvMWM0TTVkaE1kckE0UisrM1VPTUxKM3FBK3FYcktq?=
 =?utf-8?B?QXhKTFBYZDFDQ1drb0ltcVAxSFM2SGFtQmoxUGFZekVDSnRKNzBjSzRPNkww?=
 =?utf-8?B?QkJpRTRHTkhGQ2lLK1BLNlRUT2ZxTzRlVDhRWjZhN3lTa0RydUI4OVJqa2Z6?=
 =?utf-8?B?R0FNMEZESG01NTl0clNMSS9SKzE0dHJQMHRuM0VsNnhTMnJ3NWc0dVBUUldp?=
 =?utf-8?Q?GSFqPkYzaLIcY+0I=3D?=
X-Exchange-RoutingPolicyChecked: eejLUQjImgM+90fvWtC/oSbckmrsyxiBpHKh8VcAVu3Gu44CJYaTS1tp7cgLMs7vz+MP9qPlFM1OilBbQ+sJALqLXpVamSOw+Ji7OAsxjzYMnA8CO294H9L54OHfr68C7wu3BKg6JhO42LN8gRFv5qUE/dx0WpJXKoNupJr3aafwAqoGdjjPcAS7F1I6LeiMewbQlIphXdhbDWGiKv+DPVQF6iQ1zpqnFR6NMGSx/0+9WLQEVuvrqzC+Z1AL3MKHbzz9hq+/TB3y/MBtyh/nxhRTh1dOjyxjYdPlIAfmNpCMAHg055v6OBGzN30Asl5Du/pR7htTSjW19iq9JvLH4Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: ae4b0eab-f0bf-4ad8-a51c-08df508ae54e
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:39.3984 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ff90bO0NDSMRtZRxnHeYk1D7ArXD+LHBkzoRsow9Z7g5z0W3peqJchWABS8gEELfn/YCjQ5ra/L+oKTB1uddB+Q4rVst6P9ozmq2ZV/qyX8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7244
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

Convert the wait_for_us()/wait_for() pair in igt_wait_for_spinner() to
two poll_timeout_us() calls. wait_for_us() only busy waits for timeouts
of 10us or less, so both waits slept between polls.

poll_timeout_us() only takes a fixed interval, so the 100us wait polls
every 10us, and its sleep window narrows from 10..20us to 3..10us. The
50 ms wait polls every 100us instead of backing off from 10us, as this
helper is called from many selftest loops.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/selftests/igt_spinner.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/selftests/igt_spinner.c b/drivers/gpu/drm/i915/selftests/igt_spinner.c
index 820364171ebe..a7f62d40bb9a 100644
--- a/drivers/gpu/drm/i915/selftests/igt_spinner.c
+++ b/drivers/gpu/drm/i915/selftests/igt_spinner.c
@@ -4,12 +4,13 @@
  * Copyright © 2018 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include "gem/i915_gem_internal.h"
 #include "gem/selftests/igt_gem_utils.h"
 #include "gt/intel_gpu_commands.h"
 #include "gt/intel_gt.h"
 
-#include "i915_wait_util.h"
 #include "igt_spinner.h"
 
 int igt_spinner_init(struct igt_spinner *spin, struct intel_gt *gt)
@@ -256,10 +257,10 @@ bool igt_wait_for_spinner(struct igt_spinner *spin, struct i915_request *rq)
 	if (i915_request_is_ready(rq))
 		intel_engine_flush_submission(rq->engine);
 
-	return !(wait_for_us(i915_seqno_passed(hws_seqno(spin, rq),
-					       rq->fence.seqno),
-			     100) &&
-		 wait_for(i915_seqno_passed(hws_seqno(spin, rq),
-					    rq->fence.seqno),
-			  50));
+	return !(poll_timeout_us(, i915_seqno_passed(hws_seqno(spin, rq),
+						     rq->fence.seqno),
+				 10, 100, false) &&
+		 poll_timeout_us(, i915_seqno_passed(hws_seqno(spin, rq),
+						     rq->fence.seqno),
+				 100, 50 * 1000, false));
 }
-- 
2.56.1

