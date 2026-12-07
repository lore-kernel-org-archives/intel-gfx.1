Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B52606A33F
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TYMM0Z9i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 002AB10F305;
	Mon,  7 Dec 2026 12:33:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5C7C10F304
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646806; x=1828182806;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=emeE1v9VXB2MSFh5kWho9eUMspXEqZoRdt9jb0w+xME=;
 b=TYMM0Z9izyHRpstWkoD/Xzrs6LWNmlMtmwVVlQLkMeoJk776OTphsc4a
 qq12nuZE6uHNSeL6gRlsstWMmSFN6/zLnbHwqqmcaoThIp/9kAe1g/lns
 LqBRXkoyl6yB2MrIpVvupHeNGAzOhum08rZ3NcMOL57TXSc5KV5iMlKGV
 lRS2bSdrzN7il2mLHQSge7OpVp0uQR1omvKtP5JPy4V3uqHaE0UrZ1ddC
 h7x6Z7hX2NKkHdqX59aIPBTmvort4gSzR625nmKSzMoRaD2TnwgrQyUlg
 IOqqAQyQZ5n2ypF0aP9pSwl55IQCeemvXH4NHkhdcmKKjAVW4Bg6NwDv4 g==;
X-CSE-ConnectionGUID: bCSsYVivS0mljFMwi0GSFw==
X-CSE-MsgGUID: bNfjNC1uTR64OSRpsF+mZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5444827"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5444827"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:23 -0800
X-CSE-ConnectionGUID: nxXH+s3OSZ6aiJrix1PX9A==
X-CSE-MsgGUID: ggSNAanZTEa0p1oWU2AHkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14606096"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:22 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:22 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.48)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eJNc4zK0XNPY2dmxRhi/hyE51//B3mCBgscG1EjCdlhY5l4To1RcwV6nyWV4X53KPUNqQzKd34smhsGgB/fiZyYT2BEOPxcRWwNNHnysUs59MfDcDUke2uE30ylbxKC/7D3izsfirTAe1YrT4Yj6ty2jKpy8GkfHzDVDIMekrgHoGXxhDAVDZ8vN1hBFs5L9LQ1fEPtoGreONwDhcUQ7aQiCSr0PTrUg1On/TIeLbTXtZWudW3peSG3FWPWwQHQJgZyVns6AXiDaGKWDwK5B0kXLKqa6wO7PzGlbI6ctt/Ga+iWD9og+QYDXArTXwOw/7pHNhRe8ZGgEa/q+LUB7JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=emeE1v9VXB2MSFh5kWho9eUMspXEqZoRdt9jb0w+xME=;
 b=bruyc/xVpcVsv+cPKmRmk3Dm23nuUp4GgSYhQtGKLsaSq8lmS0WdRfvXoBO/kvG5KrbK6OSKM8kf54v+/dc/4YdHR5qZfyWUT7iS+NscHRXuf1oNov7LxJgeea7Ve/A7MzwmIFtxviNVZIg2PJkUU2aa/X+SyS2uu1Or8b5j0v0vQ4lzLG1zJ2aas8LVyoemSe1X2XpYIQwo35AkhRVKqWe+rQ0irt7jJeFB0BqZoKZxRE5ZCl4euYSFu8VzMAsDBUTD9Aj6Vg7UP/k6h1x8XyNdLFPUlBKCprI+lvJakdwDDhm0lrW3JbuOVS1N3ZGP4YMk63S3bdDgin2lKrwajQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4560.namprd11.prod.outlook.com (2603:10b6:806:93::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:20 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:20 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 11/25] drm/i915/rps: Convert
 wait_for()/wait_for_atomic() to poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:39 +0100
Message-ID: <87be34ff7f8b2cd02cc6c0e5a619147280bd048f.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4560:EE_
X-MS-Office365-Filtering-Correlation-Id: 42adf067-ad35-4c87-0a39-08df545e46fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022113327099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Z5+8+VKRF/2LrdnqjFgZIk+/tztcZnyCGKVUWj0H1a9cuxjFUx8SeMkGAUVszSTR9rewKYH/RfeJHRgG5Axq/K433+LW+int88TvBtAiGNDRjLbhOwliL1Y7jvhXWoX7irSVYnfY9XZEXLHwnyn1aVxL1wG7N9x2jA82dgtZRMm3tDd/f7bt3N0qVj2xYEZejFiGPA6W9aVq5Ls96EkNHGfqIZqigVJvzC1YUeurJvZgYlNxB50KTD3xM3yq+YIJn6x2ojvSTBjVWBtkHuXwCHv+9zBGFPnmS6oiBo/ipVA9hwM5wjFVdyb2D/1c5rzZAA/LCK08jWVGqfeCHoXPb22mYfBQf4pddPeaXupz0xfFSWZhZwqgE3D0IvycrYRotGrmvnOPtGbulLuo7BqBSUtoXLgr4DzMyW7iF6IbYCDNRplpK2UelGYfCQ0doCVBr0NrOqkj1rS/ce1H3bxY0rzAo6wi6ftX/dSS4tFG/CuVVqH+daQ2kxlWLAF0D7/d/M3+QD6QlHSlkXJbISe4NC6tyNsqPL+PZUtC1gjziZbs9AR81Gsn4IyaVyt/QU8bfce6jV9xeO8x1SRkWnHoHAaE77fCEfh4ORnurk9xgTHa+8wmO8TPhnqqCUR95C557V3Xz1bzqwYiaaw8KPD//YPpFdTi6X9/RD8kmqS+Y8Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022113327099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmtrM1ZJbzY0UWh0U0J6aHYwWHhyV1lMOTBLSVJ6cE9oUDRaM24vS2tUSjJ5?=
 =?utf-8?B?Z0tVNWJQaTh5N2haMEZubkFsQVVMM2xqbS9IZ2lxY1BoYnUxa0JicXJiaW14?=
 =?utf-8?B?cW1RQ0lyN1U3blZuNitJOXNzakNua1g1NzYyZmVmVWNDanZYTUxZQW5lZ0s3?=
 =?utf-8?B?cUNZUkdXUXJ4Z25XWnhvaEQvd0ViWlR6bi9xZzdzVVBQamU1MmdkTUZYaCtE?=
 =?utf-8?B?VWJKS1UwQ3Q3Z2k4cngrcXhMMGs2RTMwNkNRTHJSZ3pWcFRBNDBJZlFEZVJJ?=
 =?utf-8?B?bEVsYkVFNTh5S0RxelB0amZqWXRtNXBzblZsVjlHUDJJaEQxVFc4ZEp6Qm1B?=
 =?utf-8?B?R0Jka0sva3ZJY2ZZMFVzM2RVODRLd00ydHlZTnN6Z1lleXM3bGJzNDdxTC8x?=
 =?utf-8?B?T0JMUUY4WkpLbXRzcnhTVlVuQkowV1hzaE5SNFViOXBYWHhTRDJBWXFucExx?=
 =?utf-8?B?cjRjcHlodkYxUGRKMXVyRkdQVlVSSFUxV1dnQlc4cFRua3VZdUlpNjYxbmRP?=
 =?utf-8?B?RlJkSnE4K25iOUtvbnZXWDJ1S3VMaXdCaFNnNENxQi9vWHBaQ21yVEEwaE1x?=
 =?utf-8?B?S1QrOGExQ09CbUdZZ3FxaFRCU3kxeW1IMXVQeG9hZmJNa0lmN2VsOGxsQTZP?=
 =?utf-8?B?bGR3RUxRWWR5WmFSWGdLUXhNNEhrQ1UrS0oyb1ZqL0VDK241UXZlMDB6ZXZR?=
 =?utf-8?B?VC9Ea0E4cHJCWldEYktyOVJmTGI1ZElDY2NydU1FWnVleFlRRWNXSzRwd0lH?=
 =?utf-8?B?Umt6eHVjWEQ0ZXpLSXQ2WkdFZWtoci9QWXFrSHZPNzdRc1d4YVlXWFZDWHVE?=
 =?utf-8?B?Z3dWemNIbzdXbllKbnlXWXFTbUh3eUF6am56R3kwOFp3bFVvbXhXWkhHd2w2?=
 =?utf-8?B?VEJJMmRSUzNMK04rWmY5SDZBNDl2S1gwYjByem5mdWc3aWJITmU4ZmEveFJm?=
 =?utf-8?B?UjQvd3lKRjY3SDU0QUtxME82czFTcWxDNGUwS2RyQzdFcEdZbHl0SlUxelJq?=
 =?utf-8?B?MjdFWDBSeW9tN2l0WmhqdlI1QTcrNWcybXZveVhMRkxLTmRaZSt1L3kyU1J3?=
 =?utf-8?B?S21DTU4rK2FPNVA4NjgrR1k4YXNTZWYvajc2WFMzdzNlQ042QTA5SVFrUDJY?=
 =?utf-8?B?U2puRG1WVUdXOVpUd2FTczlxUHhDTjQxcGZQcng1SStEZU5CT3ZGZVhQTlll?=
 =?utf-8?B?cS9Iai9abkU1SC9JUWsrRVAyZWtwcitQL21PQ28zMWFjZWNzbXJBdGJKN0VO?=
 =?utf-8?B?MFRES25zdmZPNHl4V2RNTWFab1VRMTlaSlFWbWppRmNrNWVPV2duM0cwZ1ps?=
 =?utf-8?B?cGpIUVRFNXpWMjArMkl6aXBXWis3T0dRSzJnNUNnNTJudllsbU9oYWptdEgw?=
 =?utf-8?B?VFUzSTdWYUlINkpxVUZDWVFtNEN6UDZSOEJHOEZmN2RKbWZyaDlFRXlxTjFZ?=
 =?utf-8?B?ZmwyYTJ0WlE3QlBpblYxMkJEYWVBajMwUVU4YklKOHpXTFRtWVdzbWVhRVEz?=
 =?utf-8?B?SVdGUmc0REhDQVBmYS9ubnBrOGs3N1k5TmNGa241SWZQU3lHV1ZWQ1VuejdY?=
 =?utf-8?B?SW8xTXNSSFowM1FNalhKTDliZktQUFhqOE9YVVVYZndDRHRlajA4SHNIeEEz?=
 =?utf-8?B?R2ZpaVBhazBZYklLd2lYR0hJZmlFcFdoNE1CMFl4bE9oazdGdFhhV0ZKUGYx?=
 =?utf-8?B?M3pWdWl6U3VuWDB3RlFmM0FUcGlWWFNtdkhDcjUvQitDMW9PNDBDM3lzWG5O?=
 =?utf-8?B?ZnNCdWxsQ1Bma2NRQlVXVE8vU2JWMnZXczNvMDk5YkpjSkRsZEpMQnptZ3Zn?=
 =?utf-8?B?TzJLTWxzM0EvUnNmcHViUndmT2IwRUFRbGorMStTZ3ZWS1V1ZG5IbUdKdHRI?=
 =?utf-8?B?cHc4YmZCQ0ZMcGRFOFBqVDJNWmhTZW0yYmFOVVoxRSt1djdIZ2VyVzFZU1dk?=
 =?utf-8?B?aVRCTXJTcmx2SW9GS3dVdzU2eTZqdmVoYTc1Nkh4UWdmWkZuZEJVTDFDanFX?=
 =?utf-8?B?NlBWSEQ5ekhGZkJ0cmZWb0NjREh3WkZCQzZITkJZV2t4V3ZnOFlNNC91bCtX?=
 =?utf-8?B?Q1lmUW9NbFRETmNqbFV3WEU1c2ZvZE5VQjJIWmZoMk93dCtpdWhhSXpCVGF2?=
 =?utf-8?B?MkRUWDIxb1dJUVBUR3ZzdUZNTkJEMUlnblBUSFhXQkh4bE1SRVFzWXR0aktD?=
 =?utf-8?B?TFFZd29qYnV2V2RwcEpsVVN0a0NmWk05Y1QzVld3Vit1QkFjeGxuLzFQNVVP?=
 =?utf-8?B?am1sc3ZBa0tGOTIySE1Qcm5nVUpXcXJUbVllVlVoOFVNUEdZZU51WTdoditx?=
 =?utf-8?B?VVcwT3hZc1FNWGpwdm9rUWNnMFpIQTlZNkxMdVFZeCt3enBKdXNmWlB5NEJs?=
 =?utf-8?Q?oN6de+4STv7jSjRk=3D?=
X-Exchange-RoutingPolicyChecked: al9DxPVju6rF5GE3/W86bnplFqgkhkpSswh0iRXT14esZhRu3PQHV1TQx5pWKAaPfgWll29fTczsFc3LkRUYODE1G+23Wa41vSx37MDrLrhgwOb+rnkcQnTwEafKfszo13ip8QdJm5yqaaWsZpZ/VrhU5lPF096dKTnUNESSgw/qiuqpXGIl4gKGNoulBA1J4acht7cW44LOFEnESNe/pdiY7XgpJ5S6/1I/9VCyekVOTLIWNScPn9Y6uf2dQ0GAAsZmWrRtGZi2AbjEdVySWqh7U0/hSFuodY0jvzE4JdL7S1c250NcghWrHj/9lGlAckRbfThTW1EtsOj7flWN5A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 42adf067-ad35-4c87-0a39-08df545e46fd
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:20.6295 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 15EssJdsTockGX/n7wrCabr6KlhuZXoiU/lutJV/3fI3EkKuZdaQ5TtV8dNAT4fXu6lzS07XsY0aNUt7vrZO9Q09ABtifE7nb+w4wUWoGVA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4560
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

Convert the wait_for_atomic() in gen5_rps_enable() and the wait_for()
calls in the RPS selftests to poll_timeout_us_atomic()/poll_timeout_us().

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout, so use a 1us delay. The MMIO read time is not
counted, so a wait that times out can last longer than 10 ms.

poll_timeout_us() only takes a fixed interval, so the selftests poll
every 1% of their timeout (100us for 10 ms, 500us for 50 ms) instead of
backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_rps.c    |  9 +++++----
 drivers/gpu/drm/i915/gt/selftest_rps.c | 21 ++++++++++++++-------
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_rps.c b/drivers/gpu/drm/i915/gt/intel_rps.c
index 0f9b4f1dd3cb..cdc9a7143b98 100644
--- a/drivers/gpu/drm/i915/gt/intel_rps.c
+++ b/drivers/gpu/drm/i915/gt/intel_rps.c
@@ -3,6 +3,7 @@
  * Copyright © 2019 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/string_helpers.h>
 
 #include <drm/intel/display_parent_interface.h>
@@ -17,7 +18,6 @@
 #include "i915_freq.h"
 #include "i915_irq.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_gt.h"
 #include "intel_gt_clock_utils.h"
@@ -562,7 +562,7 @@ static bool gen5_rps_enable(struct intel_rps *rps)
 	struct intel_display *display = i915->display;
 	struct intel_uncore *uncore = rps_to_uncore(rps);
 	u8 fstart, vstart;
-	u32 rgvmodectl;
+	u32 rgvmodectl, memswctl;
 
 	spin_lock_irq(&mchdev_lock);
 
@@ -601,8 +601,9 @@ static bool gen5_rps_enable(struct intel_rps *rps)
 	rgvmodectl |= MEMMODE_SWMODE_EN;
 	intel_uncore_write(uncore, MEMMODECTL, rgvmodectl);
 
-	if (wait_for_atomic((intel_uncore_read(uncore, MEMSWCTL) &
-			     MEMCTL_CMD_STS) == 0, 10))
+	if (poll_timeout_us_atomic(memswctl = intel_uncore_read(uncore, MEMSWCTL),
+				   (memswctl & MEMCTL_CMD_STS) == 0,
+				   1, 10 * 1000, false))
 		drm_err(&uncore->i915->drm,
 			"stuck trying to change perf mode\n");
 	mdelay(1);
diff --git a/drivers/gpu/drm/i915/gt/selftest_rps.c b/drivers/gpu/drm/i915/gt/selftest_rps.c
index be77fba2ec49..1ccb751f899a 100644
--- a/drivers/gpu/drm/i915/gt/selftest_rps.c
+++ b/drivers/gpu/drm/i915/gt/selftest_rps.c
@@ -3,6 +3,7 @@
  * Copyright © 2020 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/pm_qos.h>
 #include <linux/sort.h>
 
@@ -187,9 +188,12 @@ static u8 wait_for_freq(struct intel_rps *rps, u8 freq, int timeout_ms)
 
 static u8 rps_set_check(struct intel_rps *rps, u8 freq)
 {
+	int err;
+
 	mutex_lock(&rps->lock);
 	GEM_BUG_ON(!intel_rps_is_active(rps));
-	if (wait_for(!intel_rps_set(rps, freq), 50)) {
+	if (poll_timeout_us(err = intel_rps_set(rps, freq), !err,
+			    500, 50 * 1000, false)) {
 		mutex_unlock(&rps->lock);
 		return 0;
 	}
@@ -225,6 +229,7 @@ int live_rps_clock_interval(void *arg)
 	enum intel_engine_id id;
 	struct igt_spinner spin;
 	intel_wakeref_t wakeref;
+	u32 up_ei;
 	int err = 0;
 
 	if (!intel_rps_is_enabled(rps) || GRAPHICS_VER(gt->i915) < 6)
@@ -286,9 +291,8 @@ int live_rps_clock_interval(void *arg)
 		intel_uncore_write_fw(gt->uncore, GEN6_RP_CONTROL,
 				      GEN6_RP_ENABLE | GEN6_RP_UP_BUSY_AVG);
 
-		if (wait_for(intel_uncore_read_fw(gt->uncore,
-						  GEN6_RP_CUR_UP_EI),
-			     10)) {
+		if (poll_timeout_us(up_ei = intel_uncore_read_fw(gt->uncore, GEN6_RP_CUR_UP_EI),
+				    up_ei, 100, 10 * 1000, false)) {
 			/* Just skip the test; assume lack of HW support */
 			pr_notice("%s: rps evaluation interval not ticking\n",
 				  engine->name);
@@ -611,6 +615,7 @@ int live_rps_frequency_cs(void *arg)
 	struct intel_engine_cs *engine;
 	struct pm_qos_request qos;
 	enum intel_engine_id id;
+	u32 gpr;
 	int err = 0;
 
 	/*
@@ -667,8 +672,8 @@ int live_rps_frequency_cs(void *arg)
 		if (err)
 			goto err_vma;
 
-		if (wait_for(intel_uncore_read(engine->uncore, CS_GPR(0)),
-			     10)) {
+		if (poll_timeout_us(gpr = intel_uncore_read(engine->uncore, CS_GPR(0)),
+				    gpr, 100, 10 * 1000, false)) {
 			pr_err("%s: timed loop did not start\n",
 			       engine->name);
 			goto err_vma;
@@ -750,6 +755,7 @@ int live_rps_frequency_srm(void *arg)
 	struct intel_engine_cs *engine;
 	struct pm_qos_request qos;
 	enum intel_engine_id id;
+	u32 count;
 	int err = 0;
 
 	/*
@@ -806,7 +812,8 @@ int live_rps_frequency_srm(void *arg)
 		if (err)
 			goto err_vma;
 
-		if (wait_for(READ_ONCE(*cntr), 10)) {
+		if (poll_timeout_us(count = READ_ONCE(*cntr), count,
+				    100, 10 * 1000, false)) {
 			pr_err("%s: timed loop did not start\n",
 			       engine->name);
 			goto err_vma;
-- 
2.56.1

