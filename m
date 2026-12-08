Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4050606A32D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SXfdRkEf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56B3C10F9FC;
	Tue,  8 Dec 2026 11:59:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D1E510FA0A
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731170; x=1828267170;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=iiACkREumQe4Gqn+Zu4y7ufsBFtt0qqZdueDmD/C5w0=;
 b=SXfdRkEfn1TaMRAGr0CUd9NVw5cOkTBOmZZhixKakTGNRLWrND4iroCv
 JH/WTKpEg5pSFBpMr5LCNgBxYJZKZ6m+SLnxqIytkZSOyZUgf8Oqv0jml
 0R4d0C7YfkfYeG4WHjbW2Eb7JhFf+NdwN9vvxhUfTjFNDzbNA7QShtqto
 Ahkz69wIZZzVG+mLHJ3cpgoEUNYPoSH47XcUVbqcNB6Bqy5i21vyXgzbS
 McIzKGJMhR8sVYOLKjSHVXFGwaSqu1O7l9/q/oBGEj3Ovlrh3VoC0FOV7
 fUNLYhi2NJSITdbogL4nZnCe2F6K50vXLlSUlgR57aLV7MIds3kgY4kYK g==;
X-CSE-ConnectionGUID: sNCI9odvTZ2Bus9pTxKD0A==
X-CSE-MsgGUID: sa7odAqrQlyNEbE64ch6sw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582313"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582313"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:30 -0800
X-CSE-ConnectionGUID: W2zqPslAS4iVGx7oC2BI+g==
X-CSE-MsgGUID: AeRaPj9LS+2WnEH8ka0yFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557563"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:28 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:28 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.31) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fZJQBIN7FEWMnMEDjkftbdoDZSvzOyISELfhP+DiFrZDtDNFZAYD4CQyLyzxQ8j1UZaTlJ0m/IRg5SqmBW9peTxE1MWL0ReyxOm17fT+8cgw6nPA0x9i0ZTAHbyBbeOA25APdHY0ynJ3Jc9oyMV+jfDgBMOg/Se7GlhMn04DM9u1mTIao2sd8ieEoAdQbSvS678hIeaH+KcQZ0t0Cm71b9jyxU+EeAgn76xTEaDrWbRgDpiOpi0T2OEoZEhkXRBxs1XfsmQaE4d1G/VVclVcEPCb+CJjA7F71i8en2646GspBFKZ615lhJqj03hZ/CkQejhtu8zk7VfJEhZViGKHWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iiACkREumQe4Gqn+Zu4y7ufsBFtt0qqZdueDmD/C5w0=;
 b=pIB7M3ppdPvghyxcPes6SOlblNvkIuJfaKXNsEHYwGGv4igauaNJipN4K1bW4zk4eJTBS6X9afuLF+tagtC2/M3jOSaxKWLcQJXcRw2JP5lm1K4IsahI9+x/UFbc2Bw6voZ9IQ4KKSv1ZhxEHs+F5I3DFeEhrvI5+dpD87gDPnY0kHytVTPgO9zVirBf+zq0VbPqKcRS5iaWFoSFhXZ0wGzGsOJUfibdyV+fv73foIWejjCemjtbJcENP099v82T9QUFsv+lvrYvXwC364nOTfzVP4Wi5rEpG82PajMYgXEk8yaic/Bqb2yF3ojasOl4Jdt2emg8NzQtupVoHURlZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:26 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:26 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 24/25] drm/i915/selftests: Convert
 wait_for_us()/wait_for() to poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:40 +0100
Message-ID: <1c7f71ce3230c75da42bc18eba903b01777e5604.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SJ5PPF8F93806F5:EE_
X-MS-Office365-Filtering-Correlation-Id: 7be26f9b-ba3b-48d6-fd69-08df5522b4e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|3023799007|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: xEsnSXaJLlS5igkubsgmzWdYU6pmk9BjWYw1PVkdK09rEiTcEZdywtJjqxhk20+P8KzT4+qrJT+U4AH2Jmjgeib0kh75EmJT33FyZLfLsUpuhWnM3sEyhS3p4FXhsJFx2ziia+AcXvvI/zJjgKZRsp7Ag2soNOwtraGmV0F6yJFlT1qeXophfJb1czYIApahLiRj4lIVEzHzmTKf2BSQ73eIDvrW5zbSgRLtdWAZiSuyzK0+m4ml+VCCgr5n8lMkrsDTVFpacQH6d1HUl5FAEDKCHYej53EdGYyDLi/trz/kWXo30R5gx5s+BPPeN0Jx6/aBRerjmuTqEbwsjZmLlNnlpZSKoB+oOydob5VJU2Fh3JxSha9BNDP/vEzbK1gJjvHNuoOxaAJP7sX0DRB6Ab+dra72cQX1FGNlVQRyZ5Z8boiIyeuncsD2IgWXX3mOQxfsNvaoEYeI3fH29LyCSsF7hVC72pdgCY8P9AzL4M0CDgpctdvzLIXPrOz0rPb/T9fp2JRL0oLUMCbjXDYtm+l+vEakajGu0FOeVy8aJMLbARNeZvOCtSicR+Mm8Dlwq3GgFFMeOrX2oigE9CQQoVsVL8KQsVi3nzeoQ8OLEhJfOKNit/v1veaKEVfBgPXUipMG4LM8osr/HktZQYauxwT3hOJAuQEBm2lglHx40zs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(3023799007)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OVpyV0VQMHhoYmY0UVJjbXJFd2JnTHpwS01OKzlnaFI3VUtPUjhOaTFURTlv?=
 =?utf-8?B?UitKUE1aUThadXFKRUFTbnh2UWkycFp6RXRsVE9lUFpmd1Z1bUxtcFFWaXA4?=
 =?utf-8?B?eXp6MHNUQlNXTzJ5VDhrVFFuelFZRFl4VEt5Q1MxN3MxcDdOaGNxblN6Y2NB?=
 =?utf-8?B?d1lSVGs1YXdCcERSbEpXN2h4SGx0ZkFLSmhYZHJnKzVuQmVlcTZZVCt0andq?=
 =?utf-8?B?OFpzSldIVlRkRDlUNkV0dStTV25TTjdnWVhPM2RjZmhicVlEeFh2NEpoUmlY?=
 =?utf-8?B?UllvdFdRWWZmN2hGWUd4V2hiTFpBSUFIZ3Q3QnUvVXkwajc2ZHVUTi9tSXJo?=
 =?utf-8?B?VS9pNHl1N3JnTjNTNXNKR3pQWjV6S085Uk1EQ1pNT3RzZFhsTlVTWUNsQVEv?=
 =?utf-8?B?ckpZMzJhRmRCZ1JpOC9LTk5MRXlwYVJlcW9TaGV1RzlhZ2xvektoMzZxMkdh?=
 =?utf-8?B?eU0ydlBxMjZHclhLaDE2cDlPY3pVU0NLM2xLaHVFSlhtdm01WTFMUWlWcTFU?=
 =?utf-8?B?VUZ1UWFpWWRzelIwaXI2WFJNNDRML3pBSjgySkttUnNXUStORnhzM005K20w?=
 =?utf-8?B?QjBucXQ0cWo0SGxueDR0bFJwTWhpU3lhTTNwNzllOEdyRjZHQUNEODU4WU9M?=
 =?utf-8?B?SHNFYWRTNS9PZ2p3YkhWR2Rnd3BKMVl2ZnZBYzQ2d1ZwR3lXNHlBWWpnOERw?=
 =?utf-8?B?QUJCNkZ3dlA4RWVvanI5a2JKWDJNRmp4cnBBZHBvZytGdG1RU3lmZjYxU3hB?=
 =?utf-8?B?emQwdWoxeUlWNkVBZkVsYy9OVVpRUVRSL2wrbmhkTWd2RFd2THZtNFlaQ3ZZ?=
 =?utf-8?B?QzNhYVVJYjZQeHlSRUFrMWJFaTJoRkVneDNWSjloNXdTLzZaNXRjWTQzSDBR?=
 =?utf-8?B?RVllRHVCQUdMZXQ3VXBFcnN2UVdGRGN2SVV4bjM4Z2htdURMQ0VQMkJ1R3VH?=
 =?utf-8?B?WEdDSW40cHRxRjJQSm9tOHlyNDBXZ2haeC9ORVBSWURGNGlGd1c2eWwydFdh?=
 =?utf-8?B?WjFRR2NTYmVVaUJha0NzVVl0UGN2MlZGNDdrMytxSTVUSU0yTmZ4T3ZGb0Fv?=
 =?utf-8?B?YktJb0JrQ3E5NlFISVhtMml2dis0elpRNm04YWYwd0I0RFMrRWdoR1NtcHRh?=
 =?utf-8?B?bzAxYXJuQVVvcFhCbGFGZ0IyekdNS3lhVUMvdmV0bFBkTnN5SUZKdDNyNnFQ?=
 =?utf-8?B?YkpSbllpYzVHQ3plVEhEdjQrWTloZy9YN1hUZUZ2L1ExRFRaa0dwN0kzT0JQ?=
 =?utf-8?B?VmgzUGNjR1hjNVJDeVdHVHovSWpVSk1vODUrWXRYVk9Hai9mOXVTRDlrckFy?=
 =?utf-8?B?aS9hMTA3aGZIclJmQ1ZCVWxCSDBIOTNpWEJlVWc1TzN3VnBpQzVEMUpybVdm?=
 =?utf-8?B?ak1MeXBoS0RiNDl5Z2pVZENRWUJ5cGlIUkl2WE95YllGSTJKMmxDNy9iSFFy?=
 =?utf-8?B?VllEK0FZQ09tbXRqdXFLb0FpVGdBSkt1MkVwdXFJOU5aSlhNeDhCS09WK0Vl?=
 =?utf-8?B?bVhsS0xydEZUWGh1OFgwREpmR3Jkb1BRczZrN0RlM0pEYTI0amViNjZpenhJ?=
 =?utf-8?B?UnVFZWpUcHpZQUgzVUVsWHZjM0JIaE5Zc2dZZmRKUm9YUk9qTUdLcmlTN1lV?=
 =?utf-8?B?ZVVQYW5NTWlNeDBXTC9Vc2tiaDJ4WTJUOWJ4NmFsLzRRMllxNWtEZVRkYUxp?=
 =?utf-8?B?K1BnNUR2cnpYMXhlUitkU3J6OVBCQWRwakh6elRNTnR0dWtzR25OZVNuZlpB?=
 =?utf-8?B?YVdzVEswNVZCd0toY1V2NFhKQ1pqVkxGYjI2ZEthTSswY0ZWc01ncXp3N2dY?=
 =?utf-8?B?citPR3h1SFVTRWZYK24rc1U3WC92NnpQVlhwK3BkU2VabUdZdUZnNjRtalds?=
 =?utf-8?B?QUd1ZTdZTFBPREkxL1EzTElWYUdjYTc4dHNlNXhzNmErZVRBYktURzBnUzJn?=
 =?utf-8?B?d2w0WUFwTjFWN1ErYXQ1MHFWZnYxUUZub1hScWZkS3hTdWlqdFR4UWJ5cnNr?=
 =?utf-8?B?Qjk5Q3NvSzhmUk5kYWM3NXdKa2dCVUhXaHNPTVlMTWc0QlV3NWpkdHAxYWg4?=
 =?utf-8?B?VksxT0MzbFVGSW9FVUUvSmp1UGEwUkk0dTVFQUIvZzFsNTZRT2dmb0hyUkNk?=
 =?utf-8?B?SjlNR0Q4WTBldnhEWGh2SXNnWnBmT25ZOE44WGxYYXE3TGYvZHN3OFEycE0r?=
 =?utf-8?B?czIvN1kxbXdicENMSzdPWXFYZjZ4YzN5MjFEQkdHWnBoaUdmei9wUmZCcVVz?=
 =?utf-8?B?bkpWVVlrSlBhTHo0M25FVmRWMWJiTFpNcW40WDcvOVZSMmZjMXJOcVdDZkFU?=
 =?utf-8?B?VDV1cjhYYXVaRkV3SEY1QmFVKzBDSEc1N0lveTlTSlg5cmZPVHY0d0JPMlJF?=
 =?utf-8?Q?LPjHdyz9+5roz9Rc=3D?=
X-Exchange-RoutingPolicyChecked: USsi14kiTLXCp/MQUO7vsjyNtbAUNVRC8EYvbvMaKF73MljtJtMHmkEURtPIZJdDOolRlVx+6PdBABonpUXtKlqiyqZ9DBHp7VMOh98GRhz8ABz8tNOABRSdQO3pW5SeXaRRd/AjCtWPzfdmYygmQU7MbsviszWyv1UqZO80e3QSPa2AbTBTtx9xq+BUx9NpKxFDdwcsojqfLhAPpA9cw7dMMN2MGjOtXQtOQyPvRNMNE7zwSkJvC54KHdl+Isrd1fFOiw5XjkkxXO6AztejQeV5qQEmH+MjSPnRXWJZHuqYHLBbOYYsgDXIX9EJ2YV9puKphY+ByfytmQ6DejfXqg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7be26f9b-ba3b-48d6-fd69-08df5522b4e0
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:26.3051 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: teJ+0z/e/gwb8IBxFNvkKMDMmLj1LY0+MIfUPpsW38zMjZK1MAHMfDGGeWxuXckufShUDBtD5XHLz/exNui0gn4x++vr4ZxPXuByVqnfclw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8F93806F5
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

