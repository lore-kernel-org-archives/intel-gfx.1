Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754C6606A32A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cKSLEyMu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 139E011232B;
	Wed,  2 Dec 2026 15:42:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A21711232F
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226160; x=1827762160;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ifY8MQ7KQDLp2sefmakVNqeeDpVO2WmMD/JPHjJV31A=;
 b=cKSLEyMuFoyuPQqUcFzXuhHEcNHDigT3VIskGskqiJBPLl2LaxXKLbq/
 kBYNyTp9dotWEFr2pviImtrEum1xO8Y5lCuh+qOM0jZk1HcTYZMkqJuEd
 VmO9eIEk50HTAexCt5lfqe3313qt9NAMQSF1BM3DCH5dwO2zKTBxW8tE+
 XzzfafX0ByVECpbTBIENwtUjfXmxlGQR3G2e62Vjf2rv01rPv5Sv0hM5h
 ksMuN11BmcFl0T1jVSbimCbCUSx6VxgjBw9XbNYIiRHCT+Yj3dQpcBH/2
 DBUeEAcRR1pmWS0w7wK9xCoS7gW2D6csjF9gkHbD2wOYWhHHqxCk46xAM w==;
X-CSE-ConnectionGUID: m+78wVo4T/SaSSDebB4LOQ==
X-CSE-MsgGUID: sqodOqsQQe2Fod/XCRMWsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5158022"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5158022"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:40 -0800
X-CSE-ConnectionGUID: 0woOGhgXR/WXdks5It8FWg==
X-CSE-MsgGUID: CV9EWiCuTliFJiq/Yx7c0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13510178"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:39 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:39 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eJZqm2GVE0I56zSj/v1IQ72yPHWiMuQ3Eb9VRenZvXIfnJSl0UFnAFd+nZa6oU6Megx3ca8oy2ZVjvzU56lowxG3q5Ymbpq/CQMG2wI/oDgNOq5VwNJ4rgM1i+s978AYTbg3vN9yVVqDTLVwP3bbR1c4KRXQwdAaGwTTcRT4aLbEmkp1UB3jDzYegoeJheyz3B8cPVa3F5aM9KIzrh9SmX8EDA5CgjPj83ty3kAgrUOn2rZxLSMsVGv2T8Y0ZxY9DYbpxojr9/qE00KhNi08WubZB6HRF40g3QDcZL/+cRrlc17XrosbU1evdm+f/bbzCxA/h25C2Q/vLXbpkZu7Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ifY8MQ7KQDLp2sefmakVNqeeDpVO2WmMD/JPHjJV31A=;
 b=BAccr3aUesbmcxa0e29EBcgEhKkgUm491FjH6pThROYmtRD6k8+Mtgk8FTOolcAfyf+OPw5U/R17ZFFaTC8w2A95hBRelFa8xrC9/nGAPs7AHxi3g9xsplYyv3of6G/X1jB3cLTv3qRDtSSn5i4coE7TL9v5edNTA5o0nG3XUNeZrQcnJ1sMzEuWcew4tfUZvpCM2pSmqXhB7DfFkfLZRnT9hVb29HmaTRb6G0ybmRh98NssNgjcLAYB6yDsJawEPdeJhpo32GFKMdQKP5ARtN7UYA0aeKDjuRPrYO9Y/eFXb+sHBQMBt66Ztyp/N9mRoS0kuAyy7/PUnRWwH4qYVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CY8PR11MB7244.namprd11.prod.outlook.com (2603:10b6:930:97::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:29 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:29 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 19/25] drm/i915: Convert _wait_for()/wait_for_atomic() to
 poll_timeout_us*()
Date: Wed,  2 Dec 2026 16:41:01 +0100
Message-ID: <c5a94cced12f844a130df1254dd8182b110a6b19.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2a1f7b10-2796-4471-7982-08df508adf24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261022113327099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: RiklZWfe2o0HIsx1oubAEhT9NZ3812M5aP67WAunkwcYrtPEwFh+AuBblR8LdopAm9Oysu36ah3XnrUCf2uQ34DE61wpVX7iFbc17pmY+PCrFrm4BwtC43O7D+P9lmaNxHJG7s508ixKTI4NcSuTM57vQ0HZnmGq5XR7WHMC2aOatdlIiVOk1zoOHQ3mIscIonuD6BP2gYjj81x8ROo1YwF0WIWToCDpeqJwkwxuTR0EpzJNarkzJx9fBObVEyCds5A+pjIcDD3QSNzUd5WLoel9Bk/WcQ/0hC8u1IevdOQkhtdzpizGiT/pVhl+n3ybJzRu1z3kaOyzqRZce0d2Nm7Pl105NNXGdVQ3eunrJxKEvz8nUi88ILmcagyrDORhp87CFLoV7aOnkimasFn7YEiI/LCmRXgpS1tnUxEw1r5nhhSP25IZv/H0QYZmSvoBD1CUtFlqYNOo8lggJRBRNOjq3NmDdHuHYba6+i1YmLM77mQ5/7TTEPUeiia7BgsXEQOUMm9+aw19CXHhxOryMQ3eunnD8LW3gdHl9/3yoIzuNaNfTRENGwtq44b6YRvBagrF14Gz3nOEfOwIGzzRpGSUkovGdaQS1Zf0wEkvG4WKAAygGiLWeNwf4Lq1LCUSjy9ReF3ON/lM9Be02bCX/QDD2x2SPG8otbhOr/0qHMc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VmZlSzlzSzZrUmdab0xldk9zdHU3dXAxVklFZENPQmhDU1ZEZmxaUDdmMTda?=
 =?utf-8?B?NUlMNHcwVEt4Uk8ySjVHUEtOdmVNZ0c5NGVOTFV1elg2bC8wNVgxaCt5b05t?=
 =?utf-8?B?OEpSU2dNTTFoUloxelVpQTdqUTg2cnl2eEZ5MXZMQndzUEt6TWNMa0hkVU1s?=
 =?utf-8?B?eWhxaE9OaUtzY3ZMeGdWNENNMk1PVDIrYURiTmg5RlI5c3B3SnF4VFZkSWFi?=
 =?utf-8?B?VHdWNkQ4TXhsb1Fjdm9LblhFaE5zRHdoYWdSRUFuZmkwNzZFOWdhZ1VxNlAy?=
 =?utf-8?B?WHI5cHV3WTJianRoTTNzQm1aUDFQZnpJZDFwNDFLL2s1L0k2ZHExK3N2cksy?=
 =?utf-8?B?eW5wRnBKaTB4bmlyUnlEU0RBdk9vVDNaMkNaUUF1Mk03Nk9KdnhrWDcyNThB?=
 =?utf-8?B?MTNJSi93aE9RaHlBUWM4R1ZaZjNZTUdTcGhuaVZYczlzeU1IQUZYaXdNSnNh?=
 =?utf-8?B?c0tqeWw1d1Evc0NhRE40SG9TK2U1NGY4Z01SaDJIM09aUm1INFFZYlhMeWVN?=
 =?utf-8?B?S2NhZlVXK05kZGNxSnJ0Rnd6QUJzaHBCd3UzOUVwMzBVWkZSVHpzSVk1elVs?=
 =?utf-8?B?ajFzMU42eVoyQm80MGtlTDRUeVVpb2ZmY2VuMk9qc1V6Rk1tVGVyNmZDT3Z2?=
 =?utf-8?B?NVpWcUtUS3BnYVhhOWdUUUxlUHU4aVlwM2YrWjA5VzAybWo4dllrV094UTNr?=
 =?utf-8?B?YURIeDgzM2F0ODZUWFZqcEdMK2k3NUk4dVpUNHhWckdPdnNwVVJ1YWV6a3NE?=
 =?utf-8?B?OFM2dTltR3pUUWc5T0xrMFBlOCtNaE54ZjJZRVEvaUFHenZlREw2Y2tCWkFM?=
 =?utf-8?B?RnIwZjg1MmczTlc4WUdQcmdFMzROQXVicFZkNFdodkduTnhwTjRqU0lBRXgv?=
 =?utf-8?B?NjVDOUFzT0xXYjF6SVdjK1Zya2ovSkppVzJsUzBGUGtvT0EyaEJydG9vTE41?=
 =?utf-8?B?V244Rm5kRFU5MWJDeW5mbWxZTXhKUElQRUFGelc0YUFKWDlDTE5kbklSaVpI?=
 =?utf-8?B?VWIyc0ZkRUZVOVhGUlk2SmdvMk91Y0JNaHJBZWJ6SjgzZVV5SkoxTEVKeE1Z?=
 =?utf-8?B?WnI4TWE1aEZFVm1KcTVvUWxwTmdHZ1k3SXlaK3l3a0JUdUpwSmR4S0JKOGxn?=
 =?utf-8?B?aXBJQzZyYWdQek16dzVSd29Ycm1rUEJlLytsZ2JZQ2ppZ2Z4ZS85MlZqMlJk?=
 =?utf-8?B?WE5hSUF5M2dCNUZqOGtwNnFVZTdDem8zU09ZblhuN0VTZEtjUDhkaEh4WmVs?=
 =?utf-8?B?ZTFJTW4wMGxlUTQ2ZkxIRXhJNnVlRGZSNXVqWm5ZYkQvVitWQStRanR4eUFa?=
 =?utf-8?B?YXhuZWZnNFk3enBpV0k1cW9UUzBCVmVUWG1uMTRGQmZQNERneGZuV0hOaGlV?=
 =?utf-8?B?Y1Y1L0ljdVh2c3NtclZUUzJWL2VOemZzVUI0K1UrTk96MmhaOHZ2VGNPd1ht?=
 =?utf-8?B?dlN0NGdxREYwbFc5N09JcE0yYW1iSm5CbmY0dkhubHJoUlREdXVkdDc1OWlp?=
 =?utf-8?B?UGIwV3JLTFdRbUNDNEMwcVBxYVJIQThBaFh1bjl6NjVGU25HV0tXSjUvWlpw?=
 =?utf-8?B?WlNrblFYQmZmMDJCS1M3NndNZTVTUEcwUXFST2tyM1Q0SEJrdDhLRWtoa2No?=
 =?utf-8?B?OUtRRHMrcWcySVJpUUZoRmFLZjl5bFhFVEozT1g4SjZDeFNZUzJVYWQwaFJS?=
 =?utf-8?B?UlpJYWlYNGNuakhocGFGSjBtSGMySjlGK25vSlBGMGJMNVVrNWZ3NkFHS3Jv?=
 =?utf-8?B?UWtxMEZYdWN5bnVLdi94eUM1anlzRGJreTRvOFozTnZzZnhJa0trN0xXeWZU?=
 =?utf-8?B?M3BJZzc4VWF4ck5xaW01SjZ6QUVDc2dtL1JoL0Z0NGlwZklvcUl5ajFGb1B4?=
 =?utf-8?B?V2JDR294KzZUanFBN3RqSk9nL1lNcHZhY1lIc3VHeklKWkUxdTc5NGdCUlcx?=
 =?utf-8?B?SHNEYTgvSExPd2xMeitZcEVpM2FZbkRUU0Iva0E4aGZEZm5PUVJ1d21uTVBF?=
 =?utf-8?B?dlJpdi9HMno0bUNkbU5vTUFVcE1KR1RMeGMwOGtPV2dheVBDTGJpeElDaUJy?=
 =?utf-8?B?N3RRdXAxUzZ4OE9RaDdRWC9ndUNobXBBck82Nlg4VWxxd0s5Y3JxV2o3a01p?=
 =?utf-8?B?bllOV1ZheUhySFpaRHBXdXBzdzBiamI2Qm5vWFQ2emZWN1ZqWHFOYU90eXla?=
 =?utf-8?B?emtPbVdPck5Dc29rYTdjUkI1YUtuMUNjQ2ZLWHduMHlIaHNZSzFKZUk1a2lF?=
 =?utf-8?B?NUpkYzlxbHBlSDNmVkVwa0ZZRm41TVR6dHFtQmpNZkhpSzkvQ3BOWVhseHAv?=
 =?utf-8?B?bW16NkdjVm1teS9hays3MHNsMFpUWXVpaC9FUWdGR3BhZFE4ek9MU21DZ1BQ?=
 =?utf-8?Q?NgGCwEszQaaPrec0=3D?=
X-Exchange-RoutingPolicyChecked: OD4uy7rinxZeBk2u0Lz8PICQ3oOmAzzEjcjDz/nEPm8T209YB0eT+5wyCvE1w/uxyL7d1F4z86bXMmwP3ymYSE1SLzO3BF7F8muajObx+CT8KfB8OGqCj6PdLWdk27yDRyMv+5bW4tVXVWFROzhAVkxH4Q0Go4fm3VcwWlBKG3Xv6su8kWb1QETdiRBmAPuh9pp0aUXkHJxH2RRAfWMsHWd3vMHpY6UwxxXM44CT5ZWutpTV0+BMzwVQz/92ttxxJ35fvhhnrhvwOlHVSEFhDGRiVk8UoO+DrxJFYgGuJqWMs278N1h+EswstkUU5sIoMsp6AuxfDpN+GbovKbwV/w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a1f7b10-2796-4471-7982-08df508adf24
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:29.0598 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vry+MsYWRg+1jaf0hDCyrfKw/lkPCPu70rg9Jf36mo1p3IidXwb4UZHcdB7mNz7M2ApZCwhL5Qxad8ieKGZoJpZV6ZQ8l10wuz8IYvqEwVs=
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
 drivers/gpu/drm/i915/intel_pcode.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_pcode.c b/drivers/gpu/drm/i915/intel_pcode.c
index 1c9d1f413757..c826ffbbf48a 100644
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
@@ -173,15 +174,14 @@ int skl_pcode_request(struct intel_uncore *uncore, u32 mbox, u32 request,
 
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
+	ret = poll_timeout_us(, COND, 20, timeout_base_ms * 1000, false);
 	if (!ret)
 		goto out;
 
@@ -199,7 +199,12 @@ int skl_pcode_request(struct intel_uncore *uncore, u32 mbox, u32 request,
 		    "PCODE timeout, retrying with preemption disabled\n");
 	drm_WARN_ON_ONCE(&uncore->i915->drm, timeout_base_ms > 3);
 	preempt_disable();
-	ret = wait_for_atomic(COND, 50);
+	/*
+	 * Each request is a slow mailbox transaction, so bound the retry by
+	 * wall-clock time and don't sleep or delay between requests.
+	 * poll_timeout_us_atomic() only counts its udelay() time.
+	 */
+	ret = poll_timeout_us(, COND, 0, 50 * USEC_PER_MSEC, false);
 	preempt_enable();
 
 out:
-- 
2.56.1

