Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202C3606A335
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nx46qbQG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A571D10E6B3;
	Tue,  8 Dec 2026 11:59:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B25D10F9F3
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731138; x=1828267138;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Zf3Ar7Ohl0dUqNoNwbE8BKvQn6gBowZyY6bWoLPUp2Q=;
 b=Nx46qbQG/dnDfRvCMYiZUAVkJLX12srt7ENyCTJEPooIqi3dzNIH6GBr
 p8PKhNXhKuJUsqNWPagGeYb9JDyIPIkGBkB0bi7I5wXZwp13aYmw2iRC9
 MIxlT2xdewlchRrkuPe8BjeIkRdJNDUc36FGom3gMpNO0tIOz9dc5FQ0t
 AFRhL5GINyTNhYVIrMsyqosRUX05tRrdIfpOjrfa/aqRkNEGdyQe7G0NA
 BJH3T2j3GF/3MtisY++C3bIZcwNC/RuN3CnnvbPeLiPsxUCJPuEoNMbU7
 FeWuyjdRAAI2i/M2otDEA8OzSBPh95PS2y0/SjTJxsNy1konFWXqhp2qR Q==;
X-CSE-ConnectionGUID: OGnB3kDfRvW4cDkIsy8NTg==
X-CSE-MsgGUID: nb4aWWb7T1CU/lwDHC8uCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5780373"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5780373"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:55 -0800
X-CSE-ConnectionGUID: BOzOWNPtQoSiQ3so9SMPcA==
X-CSE-MsgGUID: MyO5gFSqR1uARiVnJQ5RGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14745744"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:55 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:54 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:54 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h9QpM0KmDy/1zO70aH1asNEZDCj6Ow47LUa041gjWTlDlGeqt2ajTZ+ggwLuRLsz0VGegZIvj0nuFmk1jvZ6p4NqzEeFRGd8yeULnCQui2+ztBbev3EDU2XK+q5IMopWW+gv8Wz3Ndy519qJNY92wNyzo3pLLEZkEvaprUcm0ErTpA7N2CobU8ftRsHFmtXrUU0hf/sljlZrnWOm470MT/J9EnHLUnEVn2UzB4qCinHZcKI0YxthXRr49OnaHP2UsvMuYctq8pwnqo1qv07+JBD42M7cqymT5sQ7OnlHDg+4/bnShFFdB5hk43ch4dGS0cgYwMx6xOSF83+egmdqkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zf3Ar7Ohl0dUqNoNwbE8BKvQn6gBowZyY6bWoLPUp2Q=;
 b=NxAGJXxidYaoibEfYspe8Ol4cSNYNVeQQtHujfAFtWxa20YPdY9dJW0Cw/zpD2SxhMJ+NB2KcAkOS6yRnbcoz4WBMwowlUg8j90kP/rwtDhUxno4YXQzM8zQy7gfVMRxlrN1sRaRbUiFunhNPl8iZi6IKMZBrEJmiu+Ot6nKxZsByuoBhij5ymFLpOciw2zErVlUBhVIw9G6ecxTp6CMAQEkoAyoPgN+524xTCriZ+5eUcYyPmLvtf5vafmfAmeD3SrsxomiZEoPsgBHQZcxqyu0GMmriw1n+nhUFsLrsYrLhW92nY9bMV7Ea4XqVKWOtuDffcMYSscSxkTr8PRkqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:51 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:51 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 08/25] drm/i915/guc: Convert slpc_reset() to
 poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:24 +0100
Message-ID: <56ca68ba8ed29267f007b57b60a6d3d00669ec16.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2dd966ef-5769-416c-7495-08df5522a047
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 6JWnAKR6G2gyzOKx1fPFvZ7gvKBqiqfF7BuGK8NIaPorEkiS/TKxiJlaQGqOfmjQvSrZ+GdY7C9G3VJlNsRH54/xGCZNDxsliwDOoAsCKIBXuO4JgkAb10B1FfZhEYNNj2p97CVTuAdHP0SnONBVxkBz4gLtUKwg+xb91nU0KuQBhZtI0xnFnnaMDgC/H/h7RcIiGgX65nja300333A7Hiul6wKl+FkpLq34QfLDA7BziFa4An1RauPp2C3HY+TO2wSZ5xnCuk9gWqHvzXu3IkDhR4vRD8WS92ao9GCbzkmV9UMqoCyhmpLaU6PeOhhKnKwkp2lBrlRvag9SWSsSz5Cr5jPeeQaH1sZu41Ko/Z29Mh3mpMroZOh+I4gyaboBaECRwS9aYsDinVD2JOC/uW8v84KxJEibG7X0UdbA6ixcePoJDV6weJnzydrFcdlnLdNYRpCcuargHFvQMY9D9Gan0aVDkv443SEAC3B+cLihrM3BPpzfCltssWSEVeNX6d5kBnSrXCvMw6SLeuF31M1xYnqEGi8FrY7tWgmIbKbzdQofryRdb9M/yD7MEzxzZWdtCBOsq2v96Me0QLpk5z26PF++dl+X9CwexU4dJdc7U7yWKHIL3CARiG5VLlcmiTTLw8CvmxuEPPK7w9pwMajJqMSqqLKMByc7aDTjIv0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c0UyTy9kZmJySEZzenlhL1dTNDZ5anpsVkcwdTU2bE5Jb0dONkJ3alVXTGNV?=
 =?utf-8?B?UENRMHVoc21vdXoybUZkdzAzYlRkTFBlMXdqMHo4aWdFcTJRL3V4VEdMZXl3?=
 =?utf-8?B?QUpQNEs1YU5udDR6Q0hNMmoxWVhKUG5OdXlpSGZJZi9mVDUram1uc3JKVWdE?=
 =?utf-8?B?ZjhQZkVQNzBoY3QwQUw3QWkvVFlVbm5lcUxTZUVsMng0WHpSWE90aTNrWlRY?=
 =?utf-8?B?RWVMM0Z3STNLUStwd2JxOERIKzd5dWhpMU5CeGZBeUtzU3ZUR0p3ODB3c2Vj?=
 =?utf-8?B?OTYrb3B4azRlM3duQVhWU2FRYXE3aXZGY2J1VmhUemppbnFER3k2UmVzbDN0?=
 =?utf-8?B?aTdmYm82SUlPR1h6eXlzWDFJUWdOeVdTdFZ4a1NyU3QvYUlVeGFKempBWHhr?=
 =?utf-8?B?UVhsVGRXQmFHY2ZyWDJJSGhvbUdLVzZobnVYb20yMUM5THp0N0lXNGpralc3?=
 =?utf-8?B?N3U2KzNveGJSdTFCZXhCS1cwcWlBY0JSMTU2OWFkbExhODJhYWwvamM0Q0d1?=
 =?utf-8?B?Um9ZaXhiS3I4MlZRV0tOaHp5NkhLckEvN2RxNmpVMEFoRHcvQlVLNHFZRkQz?=
 =?utf-8?B?WXVDZzlUQWE3Y1ZMV2w3bjV0NGpqYS8yUXc5ME1TQ3JhTlArMFBzRUd6RkVo?=
 =?utf-8?B?dDVoVXJzL1pNYkNaUCtTYzREMDQraG8wbjlUbVozS3ZwUDBwa0FWajlUTEdM?=
 =?utf-8?B?NnNPUGkydEllL2d1QkpEMGE5VFVmQk9CL3lvU096VUpLejBiSUFEYTZEZEdY?=
 =?utf-8?B?VDRRUG12QkczSEVQZ2JUSy9WZEdzWFZGT2ZTU3BXNzFWRFh5dE0yU0FSd284?=
 =?utf-8?B?czBKTGppQi9tNU5rZ1lZRisvUzB4WWk2ZEtqWittKzZRZlMyQ1R4TEZhSXpr?=
 =?utf-8?B?MHFuSG5tL2cvcDZtNVhqbFFYdmJrazRUZzdjTHI0RGI3bktDKy9lNlliQ3hu?=
 =?utf-8?B?Q0NVZm9Ua0ozZjFiZ2lwd3JoYVRPWHNmcUEzZFc2bTAvVEdBT0RqMDJtNit5?=
 =?utf-8?B?b0JUeVF5dUdXN0V2aUQ3WnBjQzAxNUpCWFJyYkJJMGdrY2xQTnNnbzdZYmhK?=
 =?utf-8?B?dEptMTZzdkh3SVU4NG91WGs4bTNOd3BiVEl4YVdiQWJ2eERuT1I4UlpGaWFP?=
 =?utf-8?B?RnduS0xLVmNYOWhiRC9ldHZuaFdzSWJGbkZFTlIxZFpNZmJreVF6VTViUk80?=
 =?utf-8?B?Vk1IeTVVcG1VZW9VU3NvTC9qcnVNK3VuelZxV3dnYWZNUVlYR0phSk9LOXVT?=
 =?utf-8?B?cExFcnQ1V0FtQUpJcTlPMU0veVkrZjVRelFlQ1JUMFNmb1Vxei9jdkszWU5z?=
 =?utf-8?B?dW03VG9nRHVDcXFna2pKTEtwN3Rxc0ozTjJYSEZia3orSkFnZ08xNWhFRjVV?=
 =?utf-8?B?dk8xcjQ0U1V0VGxxLzQ1TzdCV05Peno5YUdNMzhVdForQktqNEpOK1hGRFkr?=
 =?utf-8?B?MHpxQzdYVlZvNWFtNUZhTTFvK1ozVHpxZVZQS09SU3hWNzJib2tnTFdxRHZT?=
 =?utf-8?B?V0x5SXVSUytDa3hKUWs1L0dvbUFGYVhDR1UxM3lGZWQvNE1IUWg0Q1lPVVlL?=
 =?utf-8?B?RlFDUTVTL2kvcWZNdjQzandybHpGajB3elRWdnlmdDM1RkxZK21TWUhwT1B3?=
 =?utf-8?B?MWg0MlNheWpKLy9xc1NTa3dTWkg2ZjUrS2s1dlp5ZVh1SFI4LzNCK0p5blc4?=
 =?utf-8?B?QVRFVWZLMmZsR21PeWRZc1FKMFBOQnpuTUg3RUJOOWNheGZaR0ZuVnAybytp?=
 =?utf-8?B?T3dzNXY4NWZCdWRBZTArdzRPMmNTTTc2L3MxS2p5bC9KYk50S29xbll6WkdO?=
 =?utf-8?B?a1RVZGtnSktTTVhuSXc0RWhEK1FiRHVvYnVnS1ZlOUtOalJVUTFZei96UkRs?=
 =?utf-8?B?M3EzNkhzbzZtMVdkWHhvUDZud1NmYzY1dVhWbkRUOGlRSldUMWZyVmZONFFn?=
 =?utf-8?B?My9SaHNHeFFOejZEU240MG5NRGVIZE5OaTNrK2xxbWhHZDJVdEVEMlIvQjho?=
 =?utf-8?B?RkhjMCt6TmdUS3gvSUJrcmdaL21JejJjdmpLZjRMaUVldHlMZG9xMktOcHJG?=
 =?utf-8?B?eFAxakJkZXFuZE11L09zMlVxbzNOdmtQUE5EanZwRFVJRjkzWGlZVmwycDEy?=
 =?utf-8?B?VG5CTnU2YWZqLzFmZWg4VHNuNTdmNi9CYVhWVVZ4TkVrVXdiYkdGTXpoZUF4?=
 =?utf-8?B?aEcyVnhyWGVoZXN1dDJTNnFYQy9ZWHFMZkM2STdYclYxOTgza3JmZGtKQWlK?=
 =?utf-8?B?NjZsSUpxUUw2NnE3cGYwUjh6Ri9yRG85M1hYYk11d0pwT0tVTXZSR0VrdVhH?=
 =?utf-8?B?eHhubzNvMmhoRVZzM09TdHVPb2dQaXNmRHc0b29WQ0FRNkRaQUEra3VEZFMv?=
 =?utf-8?Q?jvP8YMnZnS3xxbLc=3D?=
X-Exchange-RoutingPolicyChecked: D1T7voq8CVqCh1pBe3/EvmAucXBwv88PmTQQjxE7Z2QjnnCiPHfL/WQSBWTI286FcdynPsvA4U26OGuvkF8JKi2j7sUmT/xcECO9l3dJSW4wIacHhhdZLL6/MPEro1NLHz83P6xMbULkGuUwm42s3Ne0vOXJn0JLGqr87/VR0wAOQms4M9nxd7SVKvvaVBLTu4fR7xp4J1ucl6B6bfnuHTDa2DlSiReJrvbQzzd3mVg8BGiDYH7c88YNF1SRtZQljyqY3kKYSlK9fbWw/8W40pQHoIhVt+0yUCVefei/PtQg2unLTN1E6zGRc3VzqH2t6e54X02jNrIEV70cMNdrPQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2dd966ef-5769-416c-7495-08df5522a047
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:51.7424 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rz1a78PUrUiCVoDzG6AC/GcTPx+HZb7fQ9YWE1cUUrJFLVdea1VMStFQq9qgoMOWTWU2SiaNiXK4aTZMfzGm/eeN020Krcj5VPvijyZZW/Y=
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

Convert the wait_for() in slpc_reset() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 50us
(1% of the 5 ms timeout) instead of backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c
index a75f05ff1110..f94b16446c02 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c
@@ -3,6 +3,7 @@
  * Copyright © 2021 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/string_helpers.h>
 
 #include <drm/drm_cache.h>
@@ -13,7 +14,6 @@
 
 #include "i915_drv.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_guc_print.h"
 #include "intel_guc_slpc.h"
 
@@ -347,6 +347,7 @@ static int slpc_reset(struct intel_guc_slpc *slpc)
 {
 	struct intel_guc *guc = slpc_to_guc(slpc);
 	u32 offset = intel_guc_ggtt_offset(guc, slpc->vma);
+	bool running;
 	int ret;
 
 	ret = guc_action_slpc_reset(guc, offset);
@@ -357,7 +358,8 @@ static int slpc_reset(struct intel_guc_slpc *slpc)
 	}
 
 	if (!ret) {
-		if (wait_for(slpc_is_running(slpc), SLPC_RESET_TIMEOUT_MS)) {
+		if (poll_timeout_us(running = slpc_is_running(slpc), running, 50,
+				    SLPC_RESET_TIMEOUT_MS * 1000, false)) {
 			guc_probe_error(guc, "SLPC not enabled! State = %s\n",
 					slpc_get_state_string(slpc));
 			return -EIO;
-- 
2.56.1

