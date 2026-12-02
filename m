Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D04C606A322
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NBHFqRO7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A023D112323;
	Wed,  2 Dec 2026 15:42:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DA4A112322
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226138; x=1827762138;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=FEeW2aEwOReNX35EYOGS8eopQ7qFNi8/F4iDDZr1/Rg=;
 b=NBHFqRO7ffAdsIFAl8cYMQrCX5DOmoXyz6sBkrNzZr9jI3f1b0/l2NRT
 TX3w0ufVx3L/LzyMJYqqislxJdpnkjlpg5ikXlPL6wydNRWAqBvVmUgnk
 sjzGzGbIUH1/ng6XvRHpROoVThng5dO9BxIP1X6Bt8QBUDeZU3AlRoqRd
 Ytuf4rkBo5jmRr3uDydO1eeWr/abuo7EhOOI7nkwuTMYt2Mbi15v1Bi0V
 I1qp1IhemdurDK8rFSgGK+XpjnAh12QwS/T1oMXqXuu2z6Tf0glMEud9z
 wgl/91x/xQX3Rg2lsghCuNWMSGcekTjI76kmh6RHmqHy4BUaZ1eMg5qY7 w==;
X-CSE-ConnectionGUID: ytkKqRy3R42JqMQTnjU5iQ==
X-CSE-MsgGUID: HyxMYgsfS3W0yJv/pSw0Ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198765"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5198765"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:18 -0800
X-CSE-ConnectionGUID: cBySbJFLSdeQIOOHPVRqHA==
X-CSE-MsgGUID: svIhI0P3Th29ytK5Ff4kOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15308287"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:17 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:17 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:17 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.56) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AR02w06iVEpJWTlkQ+KuAa2VsE2DlxC2uwZFbHwgezDu6aP89Y8Hal8DhGUe2mDqORrdXGdj0r2OqvdcZSDfaBgGJb4Jejshd5ArRhIKwLTPytgxroFDnpJ2FP31uYtxOTe/x5t/2nUL0o8cJ+pBbiEeZfAUndkgOP3wyXmPezVfnsLhFrWUx3zMbE6/dDgQycWzdSI6G+aAA+s0BNYMLD6LFRhPXG/hq+F7Hc3gQr0Q+PPSa+hN7DJP/OSDE92Fnk9Yw+/R0lCKzJaRHVtA35coLt/y3YqozXPViUk68o+Dz/ZZ81gOyIevEf8qDFI+p2Aqks1cM6I78iaopdD7IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FEeW2aEwOReNX35EYOGS8eopQ7qFNi8/F4iDDZr1/Rg=;
 b=ySyW/fnGRfUrT17OrfgIo+2itOylsxqp/zn6SRwE0UdPoRYZZ9I5A8tmurm6/QFdSfnpFNlGaFni3QBPV4GNDUPCokkgTIpd/mp8oFp4epVUk9yzCJO5C2JNKu6/S4IrOzLuoW3c881LW0kiFbMAk2Q/1+875GOMKtLu+3p28Mr/RfkyXEVOxoznn/TyPUJew1WbozHYqS7ASuoHuj9hGLjLN/JnH1XjiaZDoXrZdbYXOIN5etbor6E/r1iYayZKYZB4TDUTJYwT5IMxlgml+vEDSxZPaAsem8X6g0Y19+FXdK6BHGV5qO02VzCFZss3QrFX/qtVUdgubOeOG+7Zxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:14 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:14 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 12/25] drm/i915/gt: Convert wait_for()/wait_for_atomic()
 to poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:54 +0100
Message-ID: <dde469c68627fbc20bc99b7676832ea60c76d113.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 13962406-f738-420a-2fe6-08df508ad696
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 1AQTFpde6Pq5ZeWIIgQFAF9OoMqQBHcOwZkDK7zJgy3kh2Sx2lho/R1GL86aOaQJdcz0MYDwjThBeo3BFF5t6a4QshnM4IaRb6ZD+P3VyOfDFsJ9N2iVT8JHE4qifxNcu47L2dyua+GnIIVAtTggeBIiuritBb6C8RkeDLUi7ykJXv5gABtS02bsWl851P31srVFPL5vXwOHk5FstrW2IJaoKSzLmif/X61+TifxQV2ed7t8gOwsaybTyVuc+nrlmJtMqnsLpBoujM8QdYScyAcNa2XRHN9vNbk0+6ExJxT3B5cD8mPN/9DjnGtkkluFzyzFPeBEO5R8cb3HehuaV/XGBT3fBB5myB6oWePxmLO6GwmUDxA5Zccs/bfyY9tbA5ZzIX/CBE9gfnS4lYY0jqRO2pFlFXFAD6zWDqsUXP5kWVz2LqG/EucGn6xAm34tlzli5i469PMNFpClZRKSbaU8xZf56yhJsmUccySokEpEQ/86fbdzhyaK1X0Y5QdQfxqHAsrxsf3C2c1I1/PS34BgO3cIp5QJ0wD7ql7njS3X0FPRLZ+xB9QBAdePeXOF8Lk605oqWgkRhj2HQnx3pdOIUAm2af6jzYkAKLUDS1AuIXAQ2uW3R/DyUsGVd2jerwlB2v2iTb9YWdTqQJ8Wg/5rlBUwaUh4CEuPzt4CvJQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZUhvT3prMlBZdkNydFlqbVFRU01yL2ZYUVNnblgzOTNBQVVrY09GUmtvN0lt?=
 =?utf-8?B?bGV2M0ZSZG9ER1pmU05SanZ0cHB2Z0RXV1pPbEo5Tk4wZlh5VTQ1Uk1EeXk1?=
 =?utf-8?B?aG1SSDNsZ3ozWnpLT1RoVi9FSC9OQXpSWi9FTTQ3QUN4RUNnR3FKd3lrUU5C?=
 =?utf-8?B?RUlEdUo2TzdUdFRLQjhnUHpqUUdSOFo3dlExT2d3ZERKUUNkanM4QXYxblov?=
 =?utf-8?B?UkQrVTN6RHV4S1d1TW9CdWZWamFJMUlzUUZMcVJDS2JaRlY2N3RFMUJmZUlU?=
 =?utf-8?B?Vm1WbW9aR1lqOEx4Y3B4UzNwTUZET0l0bktpM3pTMzM3UG81Wk5HMWpkMnRD?=
 =?utf-8?B?dmszYlg0TnBOVmFySzZuU0dRUlk4Q0JvNjJOTTZXNWlBUXZLTStBM3F0bDRy?=
 =?utf-8?B?cDEzVm5FYWlKSERidEt5V1RETm1EVlYrd3UxaFpkZ2ZXSmV4cTV2UFZwRnVN?=
 =?utf-8?B?Wi8rdzIyd2RGV0kwdmczR2N5RmNWbzJoVUZQZXdCV09vMGlnV3FHMDBqbHRS?=
 =?utf-8?B?Rk45d3dOQjVaSnk3OUlablA1QndBdUNzR2xFMWlqWWRCelloR1lYNEVvSGI2?=
 =?utf-8?B?WG1HSzNXRldrVWFsaXJNbU5RS29EU2VaSXBrdVV1ckRyTlR4aFRSWmNGd0ls?=
 =?utf-8?B?aTI5OXRDTDFLOUZkTmJoU0syUi9IMy9JOWIxY1Fjdms0Wll4WGQ5YS9hOUZ2?=
 =?utf-8?B?bGV1bHRlV29IL0YxNEh4SkJJLzArL0hOOXMxK2VhVmtXbG5xVDNGOVdyYzlT?=
 =?utf-8?B?bzNPTkszV2FVZlRzNXlpa3RHakYxa0pxd291bVp6eGgwdEQzdnhEK0xPd0I5?=
 =?utf-8?B?Nmd2aWdVSjJqVCs3ZWRyZG5kd0tRaC9uMTN1ZkJWVmhzMGo5M1YyTm9iT2tQ?=
 =?utf-8?B?bUxUa2RYTDVYVHgyUVRRc3ZoR3BMZ1pacnp4L3F6b0RsYWZLekdlMWgvb3JI?=
 =?utf-8?B?eU54Q3BCRER5dTNxVVpES3ViSXhpdUtqa01tZWgyY25GVjNwYjNJaW93ZThk?=
 =?utf-8?B?NmdJL2s3TTVKRWpPYXZ4alM5WDdYbWR0d3BVQkZoRTNuZFQ4b2JoSXFqN0ox?=
 =?utf-8?B?cEdkcllmLzZLWUd4ZG1kTWp1RU42VDFXS0NPcDNUd0doL3NTRzlJR2IxOTNE?=
 =?utf-8?B?ZzhoTVVDc2N2NVFpbk92cldWckNDOFpBUC9jSm5jdUpaSngxaFp5QXRwOEUw?=
 =?utf-8?B?OFlEQnBrWnNJUzRxN0U2MmdLdUN4M2ZEenBlMi9lZ1MxSk1jMHJEK2Q0U0du?=
 =?utf-8?B?d3BFZUU4S2lCU1RUSW95dU5KTnlod29YS1NaZ0l0YjhmVjl1bVJtTHpyZEs0?=
 =?utf-8?B?Z0VoWmhjVVByY3VwMjRLTU53eWh5dzh2WGNETzFjdmx5NmE3UzVxbVA3OUJE?=
 =?utf-8?B?WXdjZ3A5NnBWZWx1Vmo1cTV1MGUyZXlxcnB6dXZpYldiaGNjV1dSM1kyaE9t?=
 =?utf-8?B?NWZTN3RpQXRkaDFEMVY1Z2F4YkJIWjhDQnFSK1ZZSnlFZW9QdUR1K0llQ3k5?=
 =?utf-8?B?VnNZV3VFQ2RFNzNpRmdrbGRBRUhzNHNIUTBJQlEwakhZbGx1UGRpQmxZWTNQ?=
 =?utf-8?B?d0ZoV3o1TGQxQzlQMkxmOWFlYkFjcXhWS2V1bDJ3R1J1clJVeVo2RDlrOXhP?=
 =?utf-8?B?aFA3Uks2RzVybGJGSGdHdCtmSWtuV1ZlRDRnSHNJM2M4Q1N1NS9YQUEyd1pY?=
 =?utf-8?B?QW1FTVdRMnVmTHRvWmVMVEU1UkNnWkx5U3lwN0lYTjd1Sm1aZ2ZFYTdacFNu?=
 =?utf-8?B?K3oxd3kycXdrMnFyRUgxckZMT0RUa240Um1OdWZ4V3ZweTBwdGdkaW5ya2NS?=
 =?utf-8?B?RXR2TFdxT0w3K1I0SnVUQnNHRTRrUHFHQmh2cERHQXBNU2UxMHh1ZFVCKy9W?=
 =?utf-8?B?Ly8wdytGaEVzTjNpUFVOeEtJcTlWNGpLNWs2U1A0Ky92ZnQxOEtPQ2t5TlBT?=
 =?utf-8?B?azVpVW5FbkFkUU1RMmxjQnRoWCtZTDk3T3pQVGF3aHdER01YR2QzQ1NyT0FK?=
 =?utf-8?B?bnVoZTl5cExkVVorak5YN00zNXlLVDdQaDdtTVdhdzVUaStBZDd2T1ZIYkRn?=
 =?utf-8?B?SXcxUmlEZkNrWjVvUisrM0ppbXpUQUdUYWJDa1NoOTRKY0s4dzc5MmtYWG5Z?=
 =?utf-8?B?ekdrVzZOUU1RRE5WT05IK0ZLMmZyYlpjaG9nbm5McndCUHFIUGhxNXBsWi83?=
 =?utf-8?B?TzlaWkdOSGczYldndnFDTkxZaGdTeGM4TGNZRWNsNGVORXFtdkZEN2pqcVA5?=
 =?utf-8?B?TzIzMkxRbzl5WFF5bThrRnZjdDg3eFcrQlVsK1JzS0trcENOVDBVTUlsYysx?=
 =?utf-8?B?dkVMYXdGRDdKSmJxUDhIVVV0REt1dm12dXRZYUtRbmJ6RTZ0N1IwdkZmVjBO?=
 =?utf-8?Q?uFeew+LTCIXAlcC0=3D?=
X-Exchange-RoutingPolicyChecked: V2PYfVNqb9w7dNQYKyKubRKPyFJLI1e42XetkJQe8Bg0DSvIcZseq07E793Bt/S/2zxGRD50emU64vBncZiZ2usGrHI3dpijPxb1IPyXP3Vj1dJaHSiPkelWbR3Q03Zgr5TOOAg6kBFE0/uianjxDGytG2pFq7idUC7B16Y0xHw3XPwlpOu3QVMeqqkxugteOg8WJMOrFblUOixQX8Oetys8lVEIaHm2RWa0ljDKK9zaR+ACtt22CpZWh98DPgjL+ydvxOE4ZWNPtXy+OEnP8oSUVNH3kMM8r5RN4cwcDaDOwJwpkfXxxT24uWzAAQ2wYLVokGhf7rDZ+4+raAKs/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 13962406-f738-420a-2fe6-08df508ad696
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:14.7024 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YQkz+1aw/TrBbKQ7NXiivwQ5NS2VYvD4S69C6zBwZQY5P1O7NRdxnv7Ez1uazdHpvtQKyv5eyB6JLEjKgiQ27kQgCK/1mHJgY3Cp8Ii41NA=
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

Convert the wait_for() in intel_gt_mcr_lock() and the
wait_for()/_wait_for_atomic() calls in intel_gt_mcr_wait_for_reg()
to poll_timeout_us*().

poll_timeout_us_atomic() has no clock and only charges its
udelay() against the timeout, so use a 1us delay. Each poll in
intel_gt_mcr_wait_for_reg() does steered MMIO that is not counted,
so a wait that times out can last much longer than fast_timeout_us.

poll_timeout_us() only takes a fixed interval. The MCR semaphore is only
held briefly, so poll it every 50us in intel_gt_mcr_lock(). The slow
leg of intel_gt_mcr_wait_for_reg() polls every 1% of the caller supplied
timeout, capped at 1000us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_gt_mcr.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_gt_mcr.c b/drivers/gpu/drm/i915/gt/intel_gt_mcr.c
index c3afa321fe30..afda40f1b33d 100644
--- a/drivers/gpu/drm/i915/gt/intel_gt_mcr.c
+++ b/drivers/gpu/drm/i915/gt/intel_gt_mcr.c
@@ -3,8 +3,9 @@
  * Copyright © 2022 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_gt.h"
 #include "intel_gt_mcr.h"
 #include "intel_gt_print.h"
@@ -353,8 +354,9 @@ void intel_gt_mcr_lock(struct intel_gt *gt, unsigned long *flags)
 		 */
 		intel_uncore_forcewake_get(gt->uncore, FORCEWAKE_GT);
 
-		err = wait_for(intel_uncore_read_fw(gt->uncore,
-						    MTL_STEER_SEMAPHORE) == 0x1, 100);
+		err = poll_timeout_us(, intel_uncore_read_fw(gt->uncore,
+							     MTL_STEER_SEMAPHORE) == 0x1,
+				      50, 100 * 1000, false);
 	}
 
 	/*
@@ -861,9 +863,11 @@ int intel_gt_mcr_wait_for_reg(struct intel_gt *gt,
 
 	ret = -ETIMEDOUT;
 	if (fast_timeout_us && fast_timeout_us <= 20000)
-		ret = _wait_for_atomic(done, fast_timeout_us, 0);
+		ret = poll_timeout_us_atomic(, done, 1, fast_timeout_us, false);
 	if (ret && slow_timeout_ms)
-		ret = wait_for(done, slow_timeout_ms);
+		ret = poll_timeout_us(, done,
+				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
+				      slow_timeout_ms * 1000, false);
 
 	return ret;
 #undef done
-- 
2.56.1

