Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55019606A31A
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FbhLsPUy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E18A6112E2F;
	Thu, 10 Dec 2026 19:56:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC627112E2F
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796932591; x=1828468591;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=aYtOz3a8sMJ5vEmoC9xhrl3NF0looMqiV9EiMyqkeAU=;
 b=FbhLsPUyvlhC+hvXDRhrkeiZgtnAfciIeUur1r4fNqhGVMMKnAoq6NoF
 AKJaMPk8VpOP/D+J5cRgWdFFBjTj/w9bjBOA10F0ZADKzcS47gwY20M+H
 30w+V9G/SN9sJSF1cMvFdlxhVqZegQ+hx6kKFQHFGz9/LR7lUX6S0USSU
 ACwdDnVwmjXanAMGu4pIAh7e1bP7EIXO+Kc8cpzCRUk0/uGDZwyzycS3X
 BCuyRATDJdriA3+2v5Vg0MipOLw3qfjPMR04gQgn37y8oBo5roYmDwqm9
 zgnEa5nA6lVjoDk4uJRhNSv6r/q3MJYB7gaMuD6Axmvka31xrhYOo7EKj A==;
X-CSE-ConnectionGUID: bwbA3ff/RlSL4zIdHI5qIw==
X-CSE-MsgGUID: T66vzdZlRwSMwq/LzWXIgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5927693"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5927693"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:56:31 -0800
X-CSE-ConnectionGUID: tbq1l+YmTySwZrAvPotHdg==
X-CSE-MsgGUID: myUSUiIBQemd1stUQFrCzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15724160"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:56:31 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:56:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 11:56:29 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.70) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:56:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K8KZ1v6nSUR471rxijm4Y73j0p7g+Ra0aptjxnNHYu9IFY2bZzE1ttf0b03M3W1vpw4RGgiQ1xaHuSE5LSCxaDnr594aMoefEZxp73xjOUTUOwmNurITdgDTZ78MSFZ/M3Wnl/V3LuzNOUiiv01o7HSzuK4IakL6VN15EPsE0yrBSRm0oFPxsYIpFz/L9ZlC+XfYsJt97LEDhJx2RFInoVH+jSvUs3a+GOcuXMGOAwZcuG2tC6tx0NbQMqeAMXHqGt6t71rvs8tabvpBT1ykd/7BJnojVpEuik3FN0eJVcZohLSB09NKe9xoAQg4dgnQxIO9TqNK1FhnZ07FYARiSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aYtOz3a8sMJ5vEmoC9xhrl3NF0looMqiV9EiMyqkeAU=;
 b=MN3bUuy5Q4Y6mwlfWkTVVdYGVb7kbxJ8FXaSpYeP1olthyp/LWUxMBiilXq7+letp9hwAri8h6UpdRbfiO8gbrubZlrtUQzDMRj85kaWZu+qD3jwNaHKHJCq0BzISbIPW1Fv/Uotjcqul5qg9U9M83IX4HD6Gn9u0XE0zxEE/gVkwEUOJGctHHKIZVHlWshbRgpQnTjlmBe6loZvnSl/W4IRZlDulmdmQZtMG6cF5smwGyLoO6K2iIYzFrEG/OUKOa8TK7EvxypEQsk4ykRL567fvG/9nn73yJ3elBswalg1Gcu3YkETHY/I9zac1FQZ4NwwcJ0yFhdDRXXtT5Mx7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by LV0PR11MB9863.namprd11.prod.outlook.com (2603:10b6:408:385::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:56:26 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 19:56:25 +0000
Date: Thu, 10 Dec 2026 11:56:22 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Shekhar Chauhan <shekhar.chauhan@intel.com>
CC: <intel-gfx@lists.freedesktop.org>
Subject: Re: [PATCH 1/2] drm/i915/perf: Enable the stream before installing
 its fd
Message-ID: <axsD5i0CHgpdkwPR@soc-5CG1426VCC.clients.intel.com>
References: <20261209222623.4080906-4-umesh.nerlige.ramappa@intel.com>
 <20261209222623.4080906-5-umesh.nerlige.ramappa@intel.com>
 <1643b1cc-b677-4aef-b9be-6336ee5f34ca@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1643b1cc-b677-4aef-b9be-6336ee5f34ca@intel.com>
X-ClientProxiedBy: MW4PR03CA0025.namprd03.prod.outlook.com
 (2603:10b6:303:8f::30) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|LV0PR11MB9863:EE_
X-MS-Office365-Filtering-Correlation-Id: af93bee6-dd98-4d34-e56c-08df56f7abe1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|261022113327099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261026121527099003|18002099003|22082099003|4143699003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: B/XjOoqI87gnu+i7OoG5D47b9DE7eMv8aYUwKN0vskjm1coiSGp4aUBlbqQ36ms4dXM0fTWurMN0I3KtK7xhFWfnlg0d7KlQE9KF02FCwlW2DaAuM4vF81ELRzBgR7SV/dMgncgJIC4NhdpTisA2kwuyqmCxNgYix3oSfzV8l9C39BYasNYZRuL29dRsmRjlURNofk+1EzATbqV0aMCTOGPiiFFDB4xxGN8sOdN0IWRX9dJ8z+r8W6b/UXFmQSl3m/9l/pHVKyEzJ8nqiCGZ5YCPjWKvOeIQTPMZcu+64V2VrnNJLvs5A4RtGz00vo1fZfugOGZdbXJf7qv/AvtSCdJCT4HGDYjERT7eym5rB+RRXbCWnQiThxlR44izNx/LWAaFgLoTaJPRLsvPOtxJWIluo2Z0QrDHgyrFlycKG0hnBa2ETNbX5k9fdYJNDuS0N4xkEUd8vxUGlQiwequCS10WnDrF3E0GMqtTeM7wkW67zZOL0o2C4+x5eNl1lYOZ16oShZfyFtcg3vwUzZa2389dUUOlqS6Fxyg2Mw61aL/lNnP/hXD3Sp9rVIcGmJn5bbnnqChR4fAVflZyCBwlplqQ9ZCEVX89HjesSdOtW50RCGN2MiTUu5Q5EnTcy0N+PXCet1QUT0oANATSY5Qek4smDPCy98uPbn8XS/k8tWw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(261022113327099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d2VsOWtmNnd1V1gweDRwUHdtMnRqeWlCMnhPcndtYk56VlJaYWRQdVNpOHFr?=
 =?utf-8?B?SGZGYnEwdDlNaG52bDNxTEZnMGFPMHJtMndZSks5R0RjcDJYTTJZeWkwN2Fv?=
 =?utf-8?B?N28vUEx0WXVTMmFEdG1nU1NFcGJzWUFPUXp0L1crTWg1Mk8rTHpSVlZNSUQ1?=
 =?utf-8?B?MzFJbGdWNVhhSS9Rb0dHUktXRVg1NnMxQzlPU0FibG5yZi9MUmEvZEFxQ0E0?=
 =?utf-8?B?Qk8zZmRFSmQxdm9QUElVcU1Qa2tGTnZOWXRIY0RqaVpXMzM2aldXQ2lRbEY3?=
 =?utf-8?B?bStxb1cxdlJTeHVodkZkdW96LzJJV2x5SnAyRmNxNFBtL3cvelBjUGNDSVZx?=
 =?utf-8?B?Y3kzMC95S2lkRlpCTHY3Y0Y4QWVJbzFHSVE1RnFnRkg3RjJzQXF0d0tkZDJi?=
 =?utf-8?B?RE0zN0tacXV2Q0FTNVpQQ3l4bDRqMXBDQjlNb1RyREJlL3VTN0JLaVN5Mm8x?=
 =?utf-8?B?anJQWVBMWFQxaTVDTWVDb1BkQ0JRZlFsTEo2YnNYaWxlTnJYWkxZNlczYkNP?=
 =?utf-8?B?eERVZkFIVVRnaWVEZ2dDSFlUemgveU00UDBpeWFkWlZpeG9pVXAvK0hyaEZp?=
 =?utf-8?B?VFRXVXE2S09ab0RhQm5wZU93SHEzK09iNUYvV3BESGk2RnhJSW9XOUpPRjJy?=
 =?utf-8?B?dkMxYkx1Qmx5SnU2MWVnL0pCL2wwNXM1SFBiUXBuN3dKaE0weGNSOWFqVWJk?=
 =?utf-8?B?ZGRCR1g4SDV6NkFkQVRZOVozTHpTbDB6Z1FsOURaeHBCODZvdFA0M1JFeTRK?=
 =?utf-8?B?d29vRW9JdXRSZEdqZVhUanpaTU5WUytVZ1B1c01VN2o1bkFYL3haSVdpeWVi?=
 =?utf-8?B?cWI0NkczMnlUcnhaRll0ZlAweG5mc0JrYTMzdm9TbU0zbWlYYlhsY1RzSm9V?=
 =?utf-8?B?b2JkUjdOUDYvMUtKcFpxM1pvQi9wVmZlVTR3Z2dsYlIxZ3AzZGxrR2wxWi80?=
 =?utf-8?B?WGxleEc2L2tsRExUcVVka1hGOWRVRFhkWTcxTG8xZ3EwK1JESDNTS3VuWTBw?=
 =?utf-8?B?bVVoU0FxR3F5R25TdVR4T2xKMllYRXBDay9lbHZXamsyWEFFUklEb1FNSDRM?=
 =?utf-8?B?TnVuRFQvUmJBeFVhMmVjd1FCdVJtNktPTEN1WkZEb0k3cmNwT3VaVCswaDhN?=
 =?utf-8?B?cFVRbHBpU0pXNnh5OWU1U0lhdEVSRFdpZnAyQWFaSGdFVk1YTnZWZUhYcWtB?=
 =?utf-8?B?dDNvUys1RWRIUmVRcEptalNSMEE3MkhTRm5hcFNXcSsyOWtKSjRucWNHb2JB?=
 =?utf-8?B?YjJYZlZpcFUrdk9XZjNwdmQ2WERqNTB6QnFqblZSMS93M3BFMDg4Qjcxdndo?=
 =?utf-8?B?ZlJtbkt5Um5Sd3VZdnlFQVhwV2l0TjNiZlFsNFdST3lXMXIwU2thSWt4eDBO?=
 =?utf-8?B?VTJYc2ZueU10czQzNk1GWUhQR0o3cGhkR21qN3RhZnNSTmppOU5wSWxzR2NY?=
 =?utf-8?B?dDFpSFVjOG5GRkl0cFhvT1hEbVlpTExoNmZoYWNqZWpraENTemQ5RkVGM3cv?=
 =?utf-8?B?OS9idzJMWUJUcWI4cE54MktGWWtPL2NDL1BpUjZuYnNlODNLYklkdG9PMkFM?=
 =?utf-8?B?d3Z3TzI0NDF5cHFwUkhyVU5OdXlveTNqL253Y2U4TUJETnZ0NkNkM2RodnU5?=
 =?utf-8?B?b1FiMzZielpTLzc5dWJGR0E1V2dKdWQ3RHYxRkhQVzZ3NzhhbG0zRkhBOWNK?=
 =?utf-8?B?RlZpZGlnK21QZTIvdi8xWStXVk5jd0ZPajR5WEMrUURSbUxtcStjWDRoUzhO?=
 =?utf-8?B?U2xMM0p3aFpKdU1JcDgzNG9uQy9yYWJWcDByaUlMUWtvOTdaaXFkcGl2UWVB?=
 =?utf-8?B?aUZ2ZlJpd3UyV2k4MDVlSVI0Q0NoZTAzaUhvU3BnNFBpS0Yzckl2RE02Q0tX?=
 =?utf-8?B?NGxIYmZRWnJvR2hFWWFsenNEd3RFM0lXSmpEN2YyRTJRMXd5clZpNkk2dFoz?=
 =?utf-8?B?YTFoWHU0WUJrYmhQSElHYVE2aHZpalZKODFSL1FNaTFVdnFBMzZ3aS95dVRu?=
 =?utf-8?B?TlhBMWNhUXk3QVZ2UFBjNlp3d3BFeG9NVHU3MlVSQmFLNEdyOUgrWHg5S21X?=
 =?utf-8?B?eS9Eck9qYTdzK1MxeVVuejlEOXRXLzVockJMOXlFaUl3REw0VXdzOThvd0tO?=
 =?utf-8?B?ZjJZQTFycGI0bXFWL29xSkhGUUU0Z2Zuc0o1d091M3kxQ1B2SlJIRmNrb0ZI?=
 =?utf-8?B?QlNNbThNMTlvazA2V1Bla0NyUEdlYmV0WFdiS1RCVndBZ2hGTk9IeUhGemNi?=
 =?utf-8?B?R1NwSHZ2Ni8vMnFvaTlDTmFiYzU3RlJrRGFaYVBJOHYwbGRoNVd5bzlOblpL?=
 =?utf-8?B?YzhVUzU1anhjQXdETU03ZU9FV3k3R3dyREkyL0taTXBYOEJWeG9UYU9GUk9x?=
 =?utf-8?Q?fvddmAvkdmfZK5XShWDUYdE2Vduj0kR5i/qo3?=
X-Exchange-RoutingPolicyChecked: LhKTKhFAVivNXROJPp+9JoodkXI62alSDqo4KDXXPX7VAJTXxUaNDHkp/ar24wId2TEyPvoi19sPW/RinPzsP3f4ZPQ8Mi/jZTnIxTg4sjlihOOSL/QWyN3lEcZq25dfJ3HdjFlBRH85PAOUE+U5+kusUHcjoVP0szQgEIukoVDVSfikXfyOppk3joTJQqbzyNHHntvGmKRQNWA2riw/P5wJW3mPRT73qxMruB5BxQncbwfQ6IAttqQaw8RP+OJhUdKNe8+q/AMZwPgo/IMcyMpOuCDuparBfzkfd8immMgRH3Q5ALNKfaCANo+upUfnNsasaDByYzKzO1PAyloIyg==
X-MS-Exchange-CrossTenant-Network-Message-Id: af93bee6-dd98-4d34-e56c-08df56f7abe1
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:56:25.6444 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aImTLzdVPl7wMgU15qR+Q/B9/KvNiyK/b5qqByohD39gufdcAKYRX8Z60YoPxC0D3Ua7guht/1jKQA5yb4AKdsUimqr7tqfMweaN6k8U19Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB9863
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:04:45AM +0530, Shekhar Chauhan wrote:
>
>On 12/10/2026 3:56, Umesh Nerlige Ramappa wrote:
>>Enable the stream before installing the fd. Once the fd is visible
>>to userspace, file operations can run concurrently with this thread
>>and they only take stream->lock, which is not held here. In
>>particular, an I915_PERF_IOCTL_DISABLE racing with the middle of
>>i915_perf_enable_locked() could clear stream->enabled and cancel a
>>poll timer that has not been started yet, leaving the stream with
>>enabled == false and the timer armed. Nothing would then cancel that
>>timer before the stream is freed on release.
>>
>>Fixes: 2db609c01495 ("drm/i915/perf: Replace gt->perf.lock with stream->lock for file ops")
>>Reported-by: Martin Hodo <martin.hodo@intel.com>
>>Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
>
>I didn't check, but I do remember that most of the Xe-OA code was 
>brought up via a port from i915.  Can you please check if a similar 
>thing needs to be addressed there as well?  Other than that,

The unbind/rebind series takes care of this in Xe, so we should be good.
>
>LGTM, and with that,
>
>Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>

Thanks,
Umesh
>
>>Assisted-by: Claude:claude-opus-5
>>---
>>  drivers/gpu/drm/i915/i915_perf.c | 20 ++++++++++++++++----
>>  1 file changed, 16 insertions(+), 4 deletions(-)
>>
>>diff --git a/drivers/gpu/drm/i915/i915_perf.c b/drivers/gpu/drm/i915/i915_perf.c
>>index 19b82427aa41..96823dcd3fae 100644
>>--- a/drivers/gpu/drm/i915/i915_perf.c
>>+++ b/drivers/gpu/drm/i915/i915_perf.c
>>@@ -3900,15 +3900,25 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
>>  	if (param->flags & I915_PERF_FLAG_FD_NONBLOCK)
>>  		f_flags |= O_NONBLOCK;
>>+	/*
>>+	 * Enable the stream before installing the fd. Once the fd is visible
>>+	 * to userspace, file operations can run concurrently with this thread
>>+	 * and they only take stream->lock, which is not held here. In
>>+	 * particular, an I915_PERF_IOCTL_DISABLE racing with the middle of
>>+	 * i915_perf_enable_locked() could clear stream->enabled and cancel a
>>+	 * poll timer that has not been started yet, leaving the stream with
>>+	 * enabled == false and the timer armed. Nothing would then cancel that
>>+	 * timer before the stream is freed on release.
>>+	 */
>>+	if (!(param->flags & I915_PERF_FLAG_DISABLED))
>>+		i915_perf_enable_locked(stream);
>>+
>>  	stream_fd = anon_inode_getfd("[i915_perf]", &fops, stream, f_flags);
>>  	if (stream_fd < 0) {
>>  		ret = stream_fd;
>>-		goto err_flags;
>>+		goto err_enable;
>>  	}
>>-	if (!(param->flags & I915_PERF_FLAG_DISABLED))
>>-		i915_perf_enable_locked(stream);
>>-
>>  	/* Take a reference on the driver that will be kept with stream_fd
>>  	 * until its release.
>>  	 */
>>@@ -3916,6 +3926,8 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
>>  	return stream_fd;
>>+err_enable:
>>+	i915_perf_disable_locked(stream);
>>  err_flags:
>>  	if (stream->ops->destroy)
>>  		stream->ops->destroy(stream);
>
>-- 
>Shekhar Chauhan
>Linux Graphics Software Engineer
>Linux Platform Enabling
>Intel Corporation
>
