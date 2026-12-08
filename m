Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5E8606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 19:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdmzZopt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D517010EB38;
	Tue,  8 Dec 2026 19:41:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D155E10EB38
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 19:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796758868; x=1828294868;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=3F6eOWh0UVFKe4Cbh7fCy/W60i0oC+knofnvrfP+DOI=;
 b=mdmzZoptnO3FAe5IUy/fWKzb0BWAGqZF+MiNkEqqpZgIDAmwg/eQcz5W
 1lhe14BASyWWxv4s5K66+2dxaGOdNyTLvJEvknn9cXqZBcMRz1YOEUY85
 oUG0rKb3EjTwdKgeI6ru1t9nEZSwl00UsqzDv6ua7y7UW7H97LxbqqgG/
 7Na4JpflG5w+E5cGb4LOL24qdRnfXBwcESHp7s+XCgqAnOmvuGSdP5IAj
 fHY/VwBk9bibBxIgMxqxLw2k81FpmAQn7VDVTFksjoxpy6ZNm5vt1e1Gp
 rl91uaD+86cdMc9vKW7idB6XArbBkRw5LgzvvIhTjig0EolEfPW4nrFq9 g==;
X-CSE-ConnectionGUID: BZ1agBXIRKq9FLoRhc3jmQ==
X-CSE-MsgGUID: Tmi7GJ+KQA2d2b5YIYwedQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5725454"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5725454"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 11:41:08 -0800
X-CSE-ConnectionGUID: xs/3KdZcQ6K/VInM64lBAg==
X-CSE-MsgGUID: 0UU3NnWEQjey2DqTRrxQaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16802399"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 11:41:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 11:41:08 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 11:41:08 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.33)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 11:41:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FvtJpw9AkzN9xsbtmYU/WgRY40gMqKArcqL0IqNJF9UL4u7I2hp96Vu1LW442pnPd8/4JuYm8zFJaDEgQpEuaY2PpUJc8VIa702DakPdqBhj629T7xAlWXM/gBSP9O7nRLufisPhCknvvAAgswLgAYjyPOj0r874TnruUqLRYDIOTZycO38qYIr5eQcV3uGhLf4RwlaMdmEbYE0kOlxsR8/9Lv47G2VfuRqIzZji+gVr/OKwtnpppPrS9IefyvuYWg/uI1CQHYvT/3jc1+NsUiX+KD2YWIWSN0PZKBxuKM33lGiJrIdnQrqEYDei5Lc2KSPwT45U6PjJIlH7J26RZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3F6eOWh0UVFKe4Cbh7fCy/W60i0oC+knofnvrfP+DOI=;
 b=jd+0c+hDb/J5IgQqPYhE2UIeEjv5sfDoRLkxo133K/ArE+edzqpSA/Ad5iMbSVk9NqQYuJ85+lFj3VhWxPGHk4pCijEw0PMiVnKLn+217Tqkk4HZVDivTUWb8O2TH1bCDb7PQQ7xeN/V/FXZ9z0+r1avF019/DM5JE1rDpXSyLkIF6HqYwJvqPmzLdz3o+BOeamdkGK8xNBXLM+FlmSw9a6GdC9zuZDFFJbaabFsFPXCl3MkG8QRW8buXEIm6QfyG9cE8TQUJs4l4sKdh0dVMDlQy8Qux7BCr8BS+bbLy/WK4FOhEGedYYL6goixgX+WhxtaDNFCZ4d9XVFjfLvZlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by CO1PR11MB4772.namprd11.prod.outlook.com (2603:10b6:303:97::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 19:41:00 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 19:40:59 +0000
Date: Tue, 8 Dec 2026 11:40:57 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
CC: <intel-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v3 1/2] drm/i915/guc: Use a delayed wakeref put in
 guc_engine_busyness()
Message-ID: <axhdSU7QNIRZ/+fL@soc-5CG1426VCC.clients.intel.com>
References: <20261203194610.2030696-4-umesh.nerlige.ramappa@intel.com>
 <20261203194610.2030696-5-umesh.nerlige.ramappa@intel.com>
 <a7d11f32-94ba-4e76-a5c4-95fa30280062@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <a7d11f32-94ba-4e76-a5c4-95fa30280062@intel.com>
X-ClientProxiedBy: MW4PR03CA0200.namprd03.prod.outlook.com
 (2603:10b6:303:b8::25) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|CO1PR11MB4772:EE_
X-MS-Office365-Filtering-Correlation-Id: 46113a38-b7ac-4a29-477a-08df55632f1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003|261021123027099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 1jOVfgkl7SjwNeCGnFNvvDqb/8w1ZxbKueJG8IbI9+8+FScedxzIwAnmi06MfpTtRPuJEnKyZ5QDE3OS0YQXjzFqnh61jlIHxkCBKvI6j+QahCjFSHGyIKiFdHzsjhWw9u7FMVfHbfv136X5haFSl1kZMKo9uFeC4n8/ntH4irBkvQyr4cLaxEB5aEf7Bk7nGv7ZpOOQ3D0UDEjJY0DY8snrKpOk0zyX5OvFZ61oFR61/GMfRLot9V0gXvxsNe7Kw/kU/v7YdnBZY0VPYrGwZ6FZyBPEGH3qXNS9SoPpaLteWk8jgHy2JjETKBYIV8wf3U9dueAx4cUpis8NFYSDSCDn77xKt4kyYwnLX+Q1tiBxUgSGagrZfbx0ACgBT3vBadAUf3TdIIrTDoSn0GMzDMpTJbjel8zpATN25uZ0yEKywfR1SAdAX/WVzpKke889QdTV1x0RcTAvPrFQ941COqSNndp2bM5O9pe+ZmOyND4ZV5hp9ZGVZ8JHb7ZR4NsrDVwmimLlcAZs03QMQEo9w5bLcMKeaIe8FryNkLCPZj1urjHsNdemz2MN3Vg+sbuSrVpzlXallRd5Z6tkcTl+26Jva5X+6buoHWGSUiuA6FTdwiCZ7+lAntVy/yvXW+ra
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003)(261021123027099003)(11063799006)(5023799004)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eG9GUXk3YStIZXVZaTY2REJWdjBIdUswOTUrWXBmSjZIWmhhWjhkdlNBUFYr?=
 =?utf-8?B?Y0RucHk0TThqNis3V1d2eTY4Z0FlZDRWOFJLUk16djExMEE4UjQ5QktHQk80?=
 =?utf-8?B?cm13eFBkcUJSb0d3ZVg2dGl0RmNXTHpXQk5TZmRmSHlzUHd2TnhtemR0cXZF?=
 =?utf-8?B?bnU1VXhHMzhRYzNYSVRrN0JOLzR4Q2QxZDJGdkptM2RBVVo0NVpPa0FaKzlD?=
 =?utf-8?B?NXUyV0VBdk5tVVc2bDl4dHNsUUxHclhvazdrRjMvR3MxUFJubXpWdjVDMzVY?=
 =?utf-8?B?Q2k5YkpuQzlFcnRPaTVwbVFua2xHL2VRSDBEd1ZNL2hXWlg0c0RoazltWlN3?=
 =?utf-8?B?NFdPRlBacGVIOXU3UWgxSkdlNHNEK3pxS2U2NEdxUEt4aFZKM3hXUTF1S05z?=
 =?utf-8?B?eU55UUh0ZDJJVkxueWJ4RHhEaDNDYmMrTnN3UXMyWWhvcnA0ZWdmYUsrSUZ2?=
 =?utf-8?B?d2ZVT0NWYmdjOU9yUnVSU1pRdDRLY0xNaWZPWko5NlhyZ2hUT0JzaVpFNzdt?=
 =?utf-8?B?NkM5UVhjUXdydVdKT2tYSllIcEhNM1VWV01Ic2IxSEVUaExGbXJSUk50dUtu?=
 =?utf-8?B?RkgyTTRSYktLb25VRDVQczlZZm9qU2JPUU43T05Ia3RrOWV4d1V5NVhrbmE1?=
 =?utf-8?B?QnBsQTNvQTd5c1IwNUREc2d5RHRHbW10ZXhpckcvTjArVElvS1RwS04vclAz?=
 =?utf-8?B?bmIrZmlhRm9PTGtqNVA4K1ZMSXMyV2pIN1lLK1dsT29MVnNEeit1U3JTN0ND?=
 =?utf-8?B?SlRDbEJZOFA0eEJ4T3JISmJrVW9BSFlSYWV4YVVObHV3L0htZFhmNkEvbEtt?=
 =?utf-8?B?TEMyTkMxeU0zYmxtcktDbjM0eVg5elJhZThtYlpTOU11NzBkTlJhbDhlSGUx?=
 =?utf-8?B?dkgvRFk2aGhjRjNBNENWcmhWaE9HOWpWOU9MbFc0L2tRNmkzTDhJeWJHVFE2?=
 =?utf-8?B?Zit2TEpEUDNDV1NiVkZEaCtPb0VWVlVJajlnaWlnaVpiRjRUbWhKbmF2U0Qz?=
 =?utf-8?B?S2VQaTA0dEoxUjZhaW40WUFLRnlDMXYxOGFvR3YzaFBmUmw2d0hTTzVzUHlL?=
 =?utf-8?B?RWFBRTFTVldEK1NIY1FSdEhESG9GMFNKdDFwb2E0ZnhOdzAwbmdBUVNJNUpJ?=
 =?utf-8?B?TFoyNVBReVlkcTZ0TTd5SExlcFFtTnRTZjlBc0RYSVNadUV5SDNwSVhiVENl?=
 =?utf-8?B?VnZoUXAwODc1YjFTOEVQblRBWmRGdFpNREF6UThycnBPRUxzVlJZSUhmcGhv?=
 =?utf-8?B?N1hWOTlFVEdMcHFlVWgrMS8xWU51N3dTNVdHRHJPYWNWZWphemh4bkxWQi80?=
 =?utf-8?B?TjlwQU9nRTR1UkxkL1FvNzhHTU84TXo2bHdRZUdGeUJsTU5vZmFyRHZDT2N2?=
 =?utf-8?B?Q01wcnR4RkpHSndpWUhPRExEdG9idWhob0ZKdGg4eFE5WkJUUmdvOXlETThu?=
 =?utf-8?B?aFF5QmgrVGptNkxWUnNXNEtmV0p5ZWxtTUMvYWhXZHRsZEFoaHZoYmhWVFFp?=
 =?utf-8?B?eTI2ZUhob1d0YStVamE3c2NTODlIaEh2bUkvcVBVbithMklaTmxtNFYyUVdt?=
 =?utf-8?B?ZVllVDY2b1p3UzJVVVJFSjA5azNBcC9WMmVXVlh5WHlSSnk4SGEyYmprUDlZ?=
 =?utf-8?B?WnpLRXovV1NRZlVvaHlkZ1NzQ2JTbnFvR1o1UXBxZUJhTXBOMW9oZk0xa2Fz?=
 =?utf-8?B?ZVQvRjg0QjF6dFpsajRFbGF1NUVnNEtIbndoMExpY2pKOWxncWFMUnZmT0VX?=
 =?utf-8?B?bllPV2JaaU9DbDkrVkcyTkxDQWkzNEhZc3liTUp6MjdRTDQxSWhjekd1QzBa?=
 =?utf-8?B?ZlBLbStrVVVWUXhmWWloK28vUC9ZTjl2bU9GVE11TnlKZ2sxcjV4a0lNQ21K?=
 =?utf-8?B?SFBNUjFVM2c4MkFJOFdwRU03WGNNcDJwMGRxOHZsdFNZeGVsdEZicWx0WGxm?=
 =?utf-8?B?cFhUTEdaSUFBcXZZRzRvMmhCOS92YzQ0eTFLWklXMUUyakE3cWRFSmV2OWRh?=
 =?utf-8?B?dEwvbi9CWitCN29uL0pwVlc5QjdzNnZCR1F0aDlhWFZDTUxtYmRRTzdKSmtz?=
 =?utf-8?B?WGtlVnpRQTF1bnh5MHRYM1gyU3VJTkNnVm9vbVVvSVBIbjh5eDlNZjArcndB?=
 =?utf-8?B?ZjNGaFdudEVnSy9mRmlxWmovSUNnaVNJdE9BZStMak1RVU9LeTlBT1daSm1l?=
 =?utf-8?B?SDNLK09RSHcyOVUybjliQVBGSmJ1bkk0WTA5VTI3Q0RKQktKOXNHMDhMR2R6?=
 =?utf-8?B?SUUvY3FXVFFMMFd0K2VDZmxDdytsRjVid0g5Vm16WUY2dkJwbTFUUVdkSmhJ?=
 =?utf-8?B?d1dJbW0zZnc2Z2J0NTNVMFMvV0NsRlBDcHpBRUZtNGJwNk5nT0c1NTFuZEFG?=
 =?utf-8?Q?O/dy3U45jAdj+Hv2ZB77XJhFOQxErIlyttp32?=
X-Exchange-RoutingPolicyChecked: GGX/NMpdF0Mwfku8HalEH2TPrSfR70tiR4OBUboTZXQx7xhlBngdOJenoM29lhHw17/AEgsFLKCerEPShDYvJqC9+0YHIBmU/xLitcSxBxlA+o1UDMO0Scp/C2/ZqyrvWdNTo0c/wBCqp/aJ9hzISkKdcDMs6KAkRxPTvLucMHaycvroNZSDVEonrSpJBglDbOUAlHboISGDFJDVJuj/Flr8KIdx9Ll5gAR5Ks9PVQnzxyQfH2mX5PjAdlk7HiZq5JYt8dMl032x2SH9vJL3Apvz1dYXfB6nHcRzAQxuUnFHrPx5G05QD+fuACvRvuUESFxgopFaEf4JWL4863sauw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 46113a38-b7ac-4a29-477a-08df55632f1f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:40:59.4122 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 71RHIxM0oW990QDVKZ0546YNxYMxJWCpm6G9RRDLRxukcyCxlnq1RYWHEdqKS+0ENboHF7tTvYQDFfbZ+Rvnu2adlxP5ZgxfsFhftkBcc2U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4772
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:16:31PM -0800, Belgaumkar, Vinay wrote:
>
>On 12/3/2026 11:46 AM, Umesh Nerlige Ramappa wrote:
>>perf can invoke the PMU callbacks from the scheduler with the runqueue
>>lock held, e.g. pmu->del() via perf_cgroup_switch() from
>>finish_task_switch(). guc_engine_busyness() drops its GT wakeref there
>>with intel_gt_pm_put_async(), which lands in mod_delayed_work() with a
>>zero delay. That queues the work immediately and wakes a worker via
>>try_to_wake_up(), which then deadlocks on the runqueue lock we are
>>already holding. The put also happens under guc->timestamp.lock, so the
>>stall blocks any concurrent __guc_context_update_stats() too, and the
>>machine hard locks up.
>>
>>Only reachable when a concurrent put drops the refcount to 1 inside the
>>get_if_awake()/put_async() window, which makes it rare and load
>>dependent.
>>
>>Add intel_gt_pm_put_delay() and use it with a 1 jiffy delay. A non-zero
>>delay takes the add_timer_on() path in __queue_delayed_work() instead,
>>so no task is ever woken from here.
>
>Is there any scenario where 1 jiffy delay is not enough? Other than that,

Trying to maintain the similar logic as before. Earlier, there would be 
no delay, so the change adds minimum delay here.

>
>LGTM,
>
>Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

Thanks,
Umesh

>
>>
>>Fixes: 77cdd054dd2c ("drm/i915/pmu: Connect engine busyness stats from GuC to pmu")
>>Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16984
>>Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
>>---
>>  drivers/gpu/drm/i915/gt/intel_gt_pm.h         | 24 +++++++++++++++++++
>>  .../gpu/drm/i915/gt/uc/intel_guc_submission.c |  7 +++++-
>>  2 files changed, 30 insertions(+), 1 deletion(-)
>>
>>diff --git a/drivers/gpu/drm/i915/gt/intel_gt_pm.h b/drivers/gpu/drm/i915/gt/intel_gt_pm.h
>>index 6f25c747bc29..24c8b014864d 100644
>>--- a/drivers/gpu/drm/i915/gt/intel_gt_pm.h
>>+++ b/drivers/gpu/drm/i915/gt/intel_gt_pm.h
>>@@ -72,6 +72,30 @@ static inline void intel_gt_pm_put_async(struct intel_gt *gt, intel_wakeref_t ha
>>  	intel_gt_pm_put_async_untracked(gt);
>>  }
>>+/**
>>+ * intel_gt_pm_put_delay - release the GT wakeref, deferred by a timer
>>+ *
>>+ * @gt: pointer to the gt
>>+ * @handle: the handle returned by the matching intel_gt_pm_get*()
>>+ * @delay: delay, in jiffies, before the release is processed
>>+ *
>>+ * As intel_gt_pm_put_async(), except that dropping the last reference arms a
>>+ * timer instead of queueing the release immediately.
>>+ *
>>+ * intel_gt_pm_put_async() ends up in mod_delayed_work() with a zero delay,
>>+ * which queues the work straight away and so wakes a workqueue worker through
>>+ * try_to_wake_up(). That deadlocks if the caller already holds a runqueue
>>+ * lock, since try_to_wake_up() then tries to take it again. Callers which can
>>+ * run from inside the scheduler must use this variant with a non-zero @delay,
>>+ * which takes the add_timer_on() path and never wakes a task.
>>+ */
>>+static inline void intel_gt_pm_put_delay(struct intel_gt *gt, intel_wakeref_t handle,
>>+					 unsigned long delay)
>>+{
>>+	intel_wakeref_untrack(&gt->wakeref, handle);
>>+	intel_wakeref_put_delay(&gt->wakeref, delay);
>>+}
>>+
>>  #define with_intel_gt_pm(gt, wf) \
>>  	for ((wf) = intel_gt_pm_get(gt); (wf); intel_gt_pm_put((gt), (wf)), (wf) = NULL)
>>diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
>>index 788e59cdfac9..32d722c378e8 100644
>>--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
>>+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
>>@@ -1361,7 +1361,12 @@ static ktime_t guc_engine_busyness(struct intel_engine_cs *engine, ktime_t *now)
>>  		 */
>>  		guc_update_engine_gt_clks(engine);
>>  		guc_update_pm_timestamp(guc, now);
>>-		intel_gt_pm_put_async(gt, wakeref);
>>+		/*
>>+		 * We are reached from the perf callbacks, which perf may invoke
>>+		 * from the scheduler with the runqueue lock held. Defer the put
>>+		 * on a timer so that it can never wake a task from here.
>>+		 */
>>+		intel_gt_pm_put_delay(gt, wakeref, 1);
>>  		if (i915_reset_count(gpu_error) != reset_count) {
>>  			*stats = stats_saved;
>>  			guc->timestamp.gt_stamp = gt_stamp_saved;
