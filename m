Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D171606A32D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aUIvZl5g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA4B210F30C;
	Mon,  7 Dec 2026 12:34:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E586210F30C
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646839; x=1828182839;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=iiACkREumQe4Gqn+Zu4y7ufsBFtt0qqZdueDmD/C5w0=;
 b=aUIvZl5gOTLXN5CSsGgBhnMZGQ7+G5liHlZEaFa4q5TsYlgsLWXGi4YC
 fVkvtLUOcMbtdfmsghg/9Latf3hzecDSLnZQeG6cPSuxfIoLoNKJFLxkf
 4+BErL415hDOUIId5I87c7s2ZND35EA9ZMmd6ij7x+EB8waKkpVtszGpl
 MyQ22TG/b9YffhL8AvCoVrTVaESfg9wooYVniTNT37CBuynuj4JoD6JAv
 bF7jjZsBDpT22T9FaL43aknbQBoEuUoVj5Gl7SvPttEJtLosBjY6XDq9k
 NkSMX5ioEwcUPDZrD934DePe+CKQWmxTjuEjrgwl3skImTr9cFf7TKxhY g==;
X-CSE-ConnectionGUID: 6j0/3A3yRimf/upxTz3l5g==
X-CSE-MsgGUID: fvSNio2rTFS+FsxUhDMNtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630324"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630324"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:55 -0800
X-CSE-ConnectionGUID: P9WoGCHOSKif7ZBt0R6eDg==
X-CSE-MsgGUID: n6ixsB74TU+BgmLqhAUTdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937242"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:55 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:55 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eTJwH++y6X3hNulTxVnUwx42ZZaFzE/XxYbddJarCuYifBXfOR9qvgtmz42qj3GJth/LgpdTu2gmOUlRqKOzH2vIG0zuB96gUKpMXsiJi5+N94eXFuQY2mJ5Gan2dhMensAEGbrJKdIZXFYZVtlcM4HvpXefOf/iVSnk3d7vLZT1DehmLKho4Mk1U0dIskGpA4jTudTyLpVfQhAdoIjCKdxBqq60dFoSZRIEKVq+fxj8V8bG7+pVBjpmiJabtdiPlPqb0TnZGA4QWZ7ahb53PqFoQNQxicX//FFrTw20RiXfh5z021Izl+5r15Vbb8OGrQhQx+CJ8LvKWvDcaA2sHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iiACkREumQe4Gqn+Zu4y7ufsBFtt0qqZdueDmD/C5w0=;
 b=f2yJKQJKjmpC05TheSoLdrRFRlC7SAZkhNIP24P2kbBhzomLjIdn7daefAjLDeiPjRvb/Y0qSr12dAXQB7WMGnHFpMngrcIQH7CNlnquWP86y/famM2tgRt7r7cGm5XIACi2bo1epxYxHWwNH29YVE3QopKjgAr0AqFTpLJvgbRy6OIdZMkmxzKBABJ/4UjHE9gxnFG83Uqpogr6XmAYLDB7BUQ0xeJi0gQPIJeQgMPK00xlKQPJbLGqt5W0gco5zkKNKcY60VapPnFr8NTZg3HYlSsSI2Mhi/DRPoupT6hkVUwpmuwxbYOH9AhSmZjZlI3lgZ4/Kkrz1GZhuWOSsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:48 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:48 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 24/25] drm/i915/selftests: Convert
 wait_for_us()/wait_for() to poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:52 +0100
Message-ID: <d00bc5ada9aaf55e1703db6a657978e3fb6238df.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9cefe1c1-f4bb-40af-bff0-08df545e569a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: GidIi6R4HmlX1wfmxmx3Rn6WkDgsvSKNcfn89DCahHFgIclRXIdNL9Yna1WIlq7CzHpZlNJ+ECgvhbV8D6Lqwlyc01K02ctkEDEj2ITDcn8UVhBfqbNWABLrLl9KZtrDhSA23b1cYm0w64MppqTJRWtKX2z8rFGNql1ZS3fU2JdLOiYJge1lbSYL31JTup3OV2gwyjmhQ1LLV/DWCU5/lunjVIkbQOXMOX/GGrwqsBI5n9hW7+Yvj9J6Bv1Uq1dO0hdKcslglbaRgL+Ol+IlXZ8UGHFIbq32c21lW1sAugILR9MwBzdXAwRMEox/FLkWd621itJ5TWC0de5yB3nvpUaAC4YnxzZEisQpqxyKCnAmy5IAvCZQ78vhZFpuB9vVDcP7NcLytTGaOL5FORT/tkIGMUlJajwxVGTjaWUGgLjSnOccbUN3Q3j0AkW5710qPrFRhTzneRHmFMIndAl5ThEcQT2CI5Z/eGuO5i9MPVdtTFWFvX8XU9zzrp/8rMVDLVoOkAErHz6Mb1iCgQQpB5KXkvngzEcx+zkez6aI1WltnMhr1S0vk+gFh+UiIiwI7BJGNvc9hA14cRVYxbLmEIEjtYMv80q//LG3VYgN6czDCpgzdBxJ11Wkxuvh453lblv1QcLZxHGcK4D+veXc5Hin5I0oDa4wdG/VxsveUas=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NThCN1paTHZZWnNaQnBWM0k2RUFjeExVVFNPM2pramp6d0xTSGlyaGh1T1pm?=
 =?utf-8?B?bi94SUZHdzZiNEc5L20wdXRKTklvQmowdmkvY254K2ttRkU0TXRUc05HQW5n?=
 =?utf-8?B?ckFRZWEzUFhTUnJzZjBVNXgvclJBNjA5L2R4Nm0wZnZrUmZzVnJQTmhqWUFs?=
 =?utf-8?B?R3k3N0NGa1J5cVZjM0VkVTlqOVAzU0o1Vk83WFdqNUorUjZoSGRTelIraGx5?=
 =?utf-8?B?SUVJK09WbFg2L2dLcm1RK1BEUWxLRWlIUi9TYkg0WklmamtkcUNxVk5pUlFy?=
 =?utf-8?B?VzU1NkRYQ1BLNzBtZ1BmUTZCTDNTVUtZNmw3U2xuNHc5RjI4MUJzbjJqY2R0?=
 =?utf-8?B?Rk9Uc2ljbDh2cC9ad0xac0duSmsvWnZhcUg1Qk5WekZXTTFTSk5vUE5wMnVm?=
 =?utf-8?B?MWd2bHBleENJb25hQjNPaVdTeTRmYUhTQzRZRFRMWENGVkE2cTZwa2FRNGJ0?=
 =?utf-8?B?VGxkZ001eVBVVUdrZXEzNFp4VDRoQktGcmpiaTQvWmN0MEZKbzhPdFlvRzBm?=
 =?utf-8?B?c0FjMUdIQ1JyMDdIQUwrcGIrdjBYa2twa2g2d1IwNkQ3cFkyUDBCNTNHZldi?=
 =?utf-8?B?SHp1SEE3UHE2YkNyNEpXUG9SaGRpR2htK0xJYkVzNk44OXhIRGRLcFFmL0wx?=
 =?utf-8?B?Rm5rT0NJcmVQVEtpOE5JdTRZR0tjTTdBME1pWVBMSmFsTWFmV3NIdjlHR21L?=
 =?utf-8?B?TWxld2FHdURqcUZoeEhOVU9QeDlqaUVTQmdQOVFlWTdYKy9VUEJkSnVrOTdo?=
 =?utf-8?B?N3QyMnlwcGVwZUhlRTQ0MElTL1NxU1pTNEM5NjFXQ3RUcjZrOVBEWXVaZ2JF?=
 =?utf-8?B?TlVqQm9JWEcxQ0s3MlhRYU1ab2dhVjRqMDFKT3JxalNzQ3ZYMXE4amRjUTBY?=
 =?utf-8?B?ZVBoVEJ5dnlPcTZYbmFPNzNQV2JSVGdDQ1dxSFZoanBoMXNHVVR0aGRRUXFQ?=
 =?utf-8?B?ZUEwMFdxNGdhREh4WnM3Q3l3YUxockFmUzh5OGZVZTcvNVNYZDFyNlVFOWxI?=
 =?utf-8?B?amZMeTZWbGwvRHNIVlFkQWovVzBTajBXZzRkK0hKcVAxMHRFbG16R1gvbEox?=
 =?utf-8?B?Y3RzaFVPTjh0WXdmT2J5eVB2OHp3aXl0T0Jlb2hkVEpTOTF3SldYVFd5Zm5S?=
 =?utf-8?B?R0lnNHBPdHM3QjZRdDBqaHUrVlFTdzcwVFlnNFlBSjFYdFJrdTlyTldiT0NL?=
 =?utf-8?B?bWJsN3V5cU5xU0EzelYwSmVpUjRVdXRsd1lRcDlyR0JWMHNPQTFnL0RqcWZ6?=
 =?utf-8?B?T2cxVkVpUlJETU80Yi9IallYajlQVk9WTU1kRHpXYVFlNXJsZHNqdzRGekJL?=
 =?utf-8?B?VGFGVnY2cm9wWnVkRWVXRjhINDEvM0hWYjdHbUN1Zy9rRVBSbW1Na1BGNEMz?=
 =?utf-8?B?bk5QMkpYaHBSTjZYb0Y3MldIS1ZjTE9RUHVlV3dSNEZEYS9HS0V2ZzI5Vzla?=
 =?utf-8?B?RWhJeldTcFRWN0h2TGpmbWRZTkp1Y2lJMzB0K2tpamZ1d1ZReEhPNFNjTE9y?=
 =?utf-8?B?ZWc3VmZ3cEtlck00Y090d2p3eUQ1OXJZd3JTU3BzNCtJbUZzdXJzbUpLRm5u?=
 =?utf-8?B?TitFeUc0VEJHaDlzY1JBZEhjVUMzYnhZT1RMUHg3NjlTTkhVZEJGc3NLRlN6?=
 =?utf-8?B?Z09ndVkvSmpEMHN2eFdLQURDQTZRdDFibk1BQnAxQjFCTWt0bVBFUjNLRVRx?=
 =?utf-8?B?bUt3eFh3d3Zra3gwMzVGTGhyMVhsdkhud05XVHFyUGJRaWhOYk4rZ0hkTWhy?=
 =?utf-8?B?UEtmbXQxdGtuZ0xLVmtYbTdjZklhRThWUy9CV2FZMzBiMldxZStOd3oyUytF?=
 =?utf-8?B?OHEzRVc1enRWYmJLd2I4UkxDc2VhSTVwSEM2NWNrMjBUNXlKRFZTUmpjSFA4?=
 =?utf-8?B?TVBlMDRxcWN5RXJZN21OVFlJUHVOUEtqeGRGTlFoZG1vY05GcXZDN05tZ0pD?=
 =?utf-8?B?cC94d1dycllKOXdlSTUyY0oxMjROZWJhT2o0RjJjSlpRRVo3M2RSZlNQUjJr?=
 =?utf-8?B?dThYN2J3S2duQUZseUZLSXhSSG1aUW80RW9FNFVudTFtUVJ3TnduUFg2RHJm?=
 =?utf-8?B?b3hBckNIRTdianI2SEZTTlpNN0J5TEtVRnVxUkFzUnV3d09hclFiL3RkQ3I0?=
 =?utf-8?B?MHV3MnJXTWU4MWxXOXdlWTVCMHRhVkpsOFYvYjN4c3VkSlBsV2MxajRpZDlh?=
 =?utf-8?B?N1lXTS8yamQwSG5IaUtiOEpjakxvRVEvNzB6NkJZemtCSWFCL21DbXlFVTMy?=
 =?utf-8?B?b1NoelBBdTNGUE5UQTdBYllsMmhJcGJJL3B1eFZxUGJVUUJjS0FRRUlIKytl?=
 =?utf-8?B?YVFlcUZTNFF2cVhqVW5pdmJlTDZOZDgxS2haUjVPSS9hd2hwSFV0NEozOE83?=
 =?utf-8?Q?ANvIw44ksXmx6OUY=3D?=
X-Exchange-RoutingPolicyChecked: OaHuebL60KSsvOguRgAv9rNa+v5MEEqMcGUm9som91pbXko/PUXE+cymTw592vuqy8prbQlQ7QlfpctsRZ97LZmATRSZzMR3cMBqO+LHBCMDW/TDXbwR1/+D24KtxaN2JnM6LkxCZJ8Ljx88Q5SL9plJoRdhtvIa447y1wI1dtR8E1QWOcH8Di7m9jz9Vv+ZKc8ZYodR938XrNWjQOSV6/raT2UEBAO0CYbrAN1nb83gXKVDScyjluCfrkmpIBHB9p5QrIP3RzbmfU8stWpcv3rKgPDG4e55SGJ9tTD+065HZ5CWX72760qTARvBe8raphA3H7niXvW6Bz3Mz+dv6g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cefe1c1-f4bb-40af-bff0-08df545e569a
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:46.8001 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iSxz8HrnGRlxCpZIMyyAd4a0IwyVBCrc74iimm81Llc7sZ3ZNepA5WaaqXu/QMRcggYIauvxQsE4B4Wr8EcN55b0zIJkrCLveSHGsgoYZIw=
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

Convert the wait_for_us()/wait_for() pair in igt_wait_for_spinner() to
two poll_timeout_us() calls. wait_for_us() only busy waits for timeouts
of 10us or less, so both waits slept between polls.

poll_timeout_us() only takes a fixed interval, so the 100us wait polls
every 10us, and its sleep window narrows from 10..20us to 3..10us. The
50 ms wait polls every 100us instead of backing off from 10us, as this
helper is called from many selftest loops.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/selftests/igt_spinner.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/selftests/igt_spinner.c b/drivers/gpu/drm/i915/selftests/igt_spinner.c
index 820364171ebe..b12e82fcd0de 100644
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
@@ -253,13 +254,15 @@ void igt_spinner_fini(struct igt_spinner *spin)
 
 bool igt_wait_for_spinner(struct igt_spinner *spin, struct i915_request *rq)
 {
+	u32 seqno;
+
 	if (i915_request_is_ready(rq))
 		intel_engine_flush_submission(rq->engine);
 
-	return !(wait_for_us(i915_seqno_passed(hws_seqno(spin, rq),
-					       rq->fence.seqno),
-			     100) &&
-		 wait_for(i915_seqno_passed(hws_seqno(spin, rq),
-					    rq->fence.seqno),
-			  50));
+	return !(poll_timeout_us(seqno = hws_seqno(spin, rq),
+				 i915_seqno_passed(seqno, rq->fence.seqno),
+				 10, 100, false) &&
+		 poll_timeout_us(seqno = hws_seqno(spin, rq),
+				 i915_seqno_passed(seqno, rq->fence.seqno),
+				 100, 50 * 1000, false));
 }
-- 
2.56.1

