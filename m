Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A846606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g4jXLnOR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEA0610F302;
	Mon,  7 Dec 2026 12:33:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50DE810F2FF
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646818; x=1828182818;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=kZ3poC5iT+0ZoZ9BpmAl8t5nVN1i2vJ8Whzy+nzMewk=;
 b=g4jXLnOR3qraCefAp1L3LMqml61X5/ppX8nlXbO3V2NTW5oFxxyhOV2w
 yRpIKrCw3E7r64a8fpbHLsc7VHnnD7R/Adp6yjcGd28KfWUrOHjK3ss34
 T3Skzv2JMTKMQZbnzNzRrSq2ScEYB/jTdYlZMmTckTFsN5jOZuC03SlJJ
 RMnPJSo5iwloTnNvKoCmHVKoXS1+du0xtmdkiNklu/YJk4EjRqmlJ56mD
 VzVnOglW/DzOmXDK2PPCl1GJ1NHpcKd4GUfHsvWus8Rl/PgcKOvtxpzPN
 j4aWlJG0m4f7gzrXdc4zoVwnbH9sMRdS5mJKqrgbvovY86+gb1pSyZfEJ A==;
X-CSE-ConnectionGUID: I2DYb+trTtKpO1KP5Z6MZA==
X-CSE-MsgGUID: 21xKrySjQMaHg/5bjm9Zew==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630290"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630290"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:37 -0800
X-CSE-ConnectionGUID: oFRI8WHnRLKkXE0SkwxUHw==
X-CSE-MsgGUID: eNKkpFC2SrSnpeWOAkbN9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937088"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:37 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:37 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OUvh7QOy1aZFU4Zhmkpak1uzaBKqUxkXOttwF1D4oHnTUklA0pLRm7NzCzFc6RaLr3JZECOQwOWUcpJwN2CFv23l85d73bV55XI0QRl/xGoWTHAwSXM//uSvQrCEYR5dpql9n5+GsKIA8S6jIP53QuRItYh7H1wafN53RzhpyGBhnXmZgUHHmy4njckD+Py5RB7u+7xVNNZ7go7tP0LfjpzkceksUon22E4+0ZdTt5E1si57ZJc+0uSA+tr7LKCWvGpOuz5SS7KRcc1oQzwu5kwUomPUsrAU2YBnxsUWZK+y+gqIaigrkIaK1PswrkiD1/jXjuOTnJVo6RBCPEakaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kZ3poC5iT+0ZoZ9BpmAl8t5nVN1i2vJ8Whzy+nzMewk=;
 b=y0m6ZfYHrDM76HPUmCKF3irJB6+nVMofPSq6lduMlkYQMzpCWNCSgImEzO7LNCELv0QO2FXlSbWQ6bt4tWohSf3cMeM/Vfag9KQDqgi1pGvWa7WNgKpFfC6CYNn8tmXN2ifDjTfurzo8avvJFpQb/o3TQ73/rUTQqRcTV8bx6BKooAuZUriUb5+z4O1OQyz4mfqVYv91em+EghDTdIz32N42HmeioH0JrGXo40JFQjEE8cjWsM3PX9NOTY9/v8+4suDSN0Rc4h7o1IS8Cik5EaEsnT8ydBV81duUbW2oYq1pI1y9LPbvsA6b6VMKDMY57Mk/oAEKhbRwZlC4CqStTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:28 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:28 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 15/25] drm/i915/gt: Convert
 _wait_for_atomic()/wait_for*() to poll_timeout_us*()
Date: Mon,  7 Dec 2026 13:32:43 +0100
Message-ID: <cfb965c4967349165abac57da5366a9e9d947f12.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6edbfa0b-0293-444d-52c5-08df545e4bc1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ci/s9z2RCTHWbkXkmKIcT+w3M0Elgln1t3IUy9xL0JI5O7m+179oMH0A1IQ6iLBDigziH5guvBHtQvS6BFs3kcawmmOccWsdIzikITb9VJ7l0cunJtRoud7J7Qfm0A2SUoOudtqa01TN6zPRJ8XpYpmXI7aBC5WFmNbOwltf3JRCScehUfPeC2cDcOakZ0GaB+a7ITVCgxIllM1xM0hgbaY1ZphOkIe1w7ZJo07Bug/mtuU+Rl0sl9K00iYlZ9/Fx/spv+fIT0WnbfLfqPXl/ljFRxlE12McTytT3SkfAhtHclmfZr7MpsY6bwsAVpKLCbfAzICW7W/WF8qWr0MbxuCk3zcrF2c5j793SFj3+hP3lfi/SnZ6X8IayWkz/vibcP46NsvI2VUfFl7MnQGxx8MPVn330fFsuX6aiQTTepS7mEApyXrKYfDOwtpHBDb8gHjx4ztLaTP859UP9BMZSzlcnI80buNpx3/+6deQL2N4kIm4q9n1/wT+xwd2qYI52G86h0S6s6pcESZ3o9Rag2t4H4SfJ18nlzH7KzZsxZXc3JrSC2LsPn9v/LPoapOFh8QPWtdjP87Jv17LOVQxuDX76jnWIV5nkZrbi/4zREA7w+i1cPFJLokrHXzPn3GnRLy/3zwhXtFakuh/SZkFEob08F+2F7xLbNS50v3pPrk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkFvd1NoeVlrcW9DdWRpVTNhbTE2VFpaaVhYb01mV3pHazBXVkVEaWQ1VEJB?=
 =?utf-8?B?MGh2U21RYnZJb2MzWnJFendlNytxOHJRRDdRR2VRVnpIbW1IdnhHNVdMNU80?=
 =?utf-8?B?dVlDK2k2RGNlUTJnZGZqbzVmcnZlemd2YVFzbFArN1Fwc3V1WDBJclIwb1hu?=
 =?utf-8?B?S2tacHkvYkdTNUw4aWJiM2V3bk5MYnUxNkJaeHVmLytpeUMwVzc0eHJUcFVO?=
 =?utf-8?B?UHg3STczdkUwOHREdXFUS1RyU01Scm5PaTVoUy9lRzVXZHpUbFRCS3VHVGdB?=
 =?utf-8?B?cjhaTzgydzhqVXJkV20xbEpod3Y5bzVrTnQ4UWVHL2dRN0JHaUJ3R0ZvTE5a?=
 =?utf-8?B?eFNWeld2NVVCVzI5TEtYUlNXdGNvNFllSU1nSldNVUpCaWtGSGJOamR2QWdw?=
 =?utf-8?B?THdleGpoWFlMYlQ2dU5kcWtRT1FTeDhjTThUb2JOYlhmRUNoM2NVT0lNUm9L?=
 =?utf-8?B?QVZTZUMydEdyWGdUU1NqVk9GcDhXemI2TjdRamZBNWNaWFFLQ2xhR2RyU3lv?=
 =?utf-8?B?R1pzTVQ4N3JNdC9mWVVISVByMmlwblo0Y0hoaWpaMWRzSFJNWkR2bEdxN2dJ?=
 =?utf-8?B?YUxtVGFnUU9zV3llNCtMNTNDT2l3dlF4N3pXQmxrSm91cCs5RmszeURyc2RC?=
 =?utf-8?B?NDJSRUxwOXZvSHdyTWt4SHBkSk04VnVaR1RrQlJxdHNaTkI0WWdDSXNaMVlx?=
 =?utf-8?B?OW8zMTBveXQxSVlJZXFXTlE5ZXhnR1ZKR290b2dBTXNQQTN3aGdoazZOVWZC?=
 =?utf-8?B?b0tGK09kU05HcTdtRzJSdGl6WktHb1lkTGhpcVF3eGVqZUhDWjdSUENqdWJn?=
 =?utf-8?B?b0gzN01nTUFqN2ZnZTd6RWhEdnh4WnJ4am9yeTlLRDNHRXgreHlQVmlmMFln?=
 =?utf-8?B?WjVQY2lQTFc0SUtFcFRkYUxubHhWY2wzTDVEWGczbUxqc3VSclpJT0o5TlVL?=
 =?utf-8?B?T3JUR0Y0SVRtT2wrSzMyM2hjenVnK2h2WmVBeFJlWk9sVTZ3cW92R2swT3k0?=
 =?utf-8?B?WFhOeFZCWHE0UDU0SitsUUZ1TlZnK3BWTzhpaFFodVcwTTljcUhiQVRIbEgr?=
 =?utf-8?B?S3FBRjVXK2ZFdVNjZlR0YXA4cXFrcUx3YmVCYTV2eUo1MFI3OXlWMjJvS1ZL?=
 =?utf-8?B?VmhFeUl2MmlSRmtxZjE5UlRmNzFBNjE4cWlvUHpMNmdOODdZWWIwc0psUUdo?=
 =?utf-8?B?enRHeWhGWkNmamV1NlJveGZxazRxdGZlTWwvUnhjL1I4SkhZU3B0R3FNaGlk?=
 =?utf-8?B?TitXU0cxVWpmM0RoRVhBMTRQcnh5ZE9OeEIvSVBnNmVENENYUkF1bEs3dFpD?=
 =?utf-8?B?RGRmWnV0dHlxdlNpUWtPck9TZjY5NVJjVjA2ak85TmdXSUJmSnc0MzEyeVNQ?=
 =?utf-8?B?QXQ3clk1Vi96c0crTnpGMEpDcGYzaVg4UDdWRG5CRzJySEJud0N6NS9LajR1?=
 =?utf-8?B?N29jb1E5cVV6YVBMSEhZalFrN28zWDN0MDFzY3MzSXNGV0EwckNvbVRDb1BE?=
 =?utf-8?B?L0I5Y1FrbmZ2dUFXMWEwQWpycGI1Wlovb0tsL0loWHJZUlBWR1llVW9wT2tP?=
 =?utf-8?B?UlN3RGVEV2hETHRFQkltY05HRlRRK0oxbE9PTmhwS1I1cklER0hHYzQzWmRG?=
 =?utf-8?B?TDErMXNXb0t4cEdTNHdCbStSYnoxaFNMK3hCdU0yTm11b20rZUc1bEpsc1lX?=
 =?utf-8?B?Zi9VOU9LeFlEbm9uczFlcjZnSnhwWDZHbmhIZVIwalk5bTM5eEM1UmNvZVU3?=
 =?utf-8?B?bEp3bktMaDE2aHBiSUREVjBoUzRhTWErVStEeHcvREFjNmhuOE1aYWpIMStM?=
 =?utf-8?B?cXU5L21kekxsdk8yWDdWbFlVY2o1YmFPU1FrL2NPcThZRWhnT2trdm91dTRs?=
 =?utf-8?B?ZzJLbWQ5ZzZGM2xZVUFFWTVKZ0NURXpyVnZSK0F4NVV1RGs0Y1dYM0xva0gw?=
 =?utf-8?B?b2lTNUdsMzQzZ0JEUS9kcDJBWmdlWkltTGdJZXlwM0RTSGliS1c5UTJlVHJ3?=
 =?utf-8?B?UVhram9IellaNjRqRXNkYUFjVjBQdm9EL3dtbXFCOE41b2o2S0Q3M1I3eXZk?=
 =?utf-8?B?L3loamNBNVNNcS9GU1VxUklZTmJrVkZiYldqS09rMFhDOUNCOU9KbmlpTjFi?=
 =?utf-8?B?cFo5T1M0eXBSazg2eE8zY1FrT0xHZURxWVArL0xVSzNXNEhBU2syK3dhUTNi?=
 =?utf-8?B?eXIrdnpYNEVFUkRPQ3VwZnNZbkV2YlFsc29XZkVQeVBNOTdOTXdndVVEakIw?=
 =?utf-8?B?VHF0bDFpZThFZHFuaFluNkpyQTJiSm1wcVRhbHBaMFkvajIrbDNtYmtSOUNs?=
 =?utf-8?B?em4ySllxenBLV1UxZ0x5YXF2SXlnWGd3U1h5VmJMTHlUejZSeVM2UENIa0cx?=
 =?utf-8?Q?XJXaW6rxvlRi4tHg=3D?=
X-Exchange-RoutingPolicyChecked: SuHIhbQnyFHJEusvTFDzA5etBNrSjecGrS3RmF+doXUj0gKI4P0pVzUBBd+XyEH8cJxRKcQcVAwqDW1XOGDVk9YE9AvJlo28csGeTehKImP/Sjoe14PYyqrTavi2qCfJYLtUSWYddvF4THFiBkJJ5TM2EMcS74QbLYKxBfDSfkNWR+qHhSA1NLTLqrI6wBz7YN/+1TWbbdhaDUhtujQ5haqxkz+MSBws7qJSZVPDYBSKSIGFD4JVdUE8IL9L0i882YvFSp9zWmRsMczhUc8WG15kcDMJvn7v5OjcKFvn2S8MfftRbFy5lbRlE9Oa4hwFWygkr+Rj74EnwHAX3DAs3A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6edbfa0b-0293-444d-52c5-08df545e4bc1
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:28.5862 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HCeOXG4F/fHtrxO5X7nhYPOEDDXuNyhxbcuZoX8IkJ+90wfrNWxum3NJiTjLDD89/wvxcMwTJ1arUoe6asenAlDnXxKtmBLnJFPbYwwfcYc=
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

Convert _wait_for_atomic() in i915_do_reset(), g33_do_reset() and
g4x_do_reset(), and wait_for_us()/wait_for() in the wait_until_running(),
wait_for_idle() and __igt_reset_evict_vma() selftests, to
poll_timeout_us*().

The old _wait_for_atomic() measured elapsed time with local_clock().
poll_timeout_us_atomic() only charges its udelay() against the timeout and
does not count the slow pci_read_config_byte() in each poll, so use a 10us
delay in the reset functions to keep the 50 ms budget closer to wall-clock
time. Use a 1us delay in wait_until_running(), which only reads memory.

poll_timeout_us() only takes a fixed interval, so poll every 1000us for
the 2000 ms wait in wait_until_running(), and every 1% of the timeout
(500us for 50 ms, 100us for 10 ms) for the others.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_reset.c        | 20 +++++++++++-----
 drivers/gpu/drm/i915/gt/selftest_hangcheck.c | 24 +++++++++++++-------
 2 files changed, 30 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_reset.c b/drivers/gpu/drm/i915/gt/intel_reset.c
index bd1f26336ac4..18c1266b4874 100644
--- a/drivers/gpu/drm/i915/gt/intel_reset.c
+++ b/drivers/gpu/drm/i915/gt/intel_reset.c
@@ -3,6 +3,7 @@
  * Copyright © 2008-2018 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/sched/mm.h>
 #include <linux/stop_machine.h>
 #include <linux/string_helpers.h>
@@ -22,7 +23,6 @@
 #include "i915_gpu_error.h"
 #include "i915_irq.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_engine_pm.h"
 #include "intel_engine_regs.h"
@@ -159,18 +159,21 @@ static int i915_do_reset(struct intel_gt *gt,
 			 unsigned int retry)
 {
 	struct pci_dev *pdev = to_pci_dev(gt->i915->drm.dev);
+	bool in_reset;
 	int err;
 
 	/* Assert reset for at least 50 usec, and wait for acknowledgement. */
 	pci_write_config_byte(pdev, I915_GDRST, GRDOM_RESET_ENABLE);
 	udelay(50);
-	err = _wait_for_atomic(i915_in_reset(pdev), 50000, 0);
+	err = poll_timeout_us_atomic(in_reset = i915_in_reset(pdev), in_reset,
+				     10, 50000, false);
 
 	/* Clear the reset request. */
 	pci_write_config_byte(pdev, I915_GDRST, 0);
 	udelay(50);
 	if (!err)
-		err = _wait_for_atomic(!i915_in_reset(pdev), 50000, 0);
+		err = poll_timeout_us_atomic(in_reset = i915_in_reset(pdev), !in_reset,
+					     10, 50000, false);
 
 	return err;
 }
@@ -188,9 +191,11 @@ static int g33_do_reset(struct intel_gt *gt,
 			unsigned int retry)
 {
 	struct pci_dev *pdev = to_pci_dev(gt->i915->drm.dev);
+	bool complete;
 
 	pci_write_config_byte(pdev, I915_GDRST, GRDOM_RESET_ENABLE);
-	return _wait_for_atomic(g4x_reset_complete(pdev), 50000, 0);
+	return poll_timeout_us_atomic(complete = g4x_reset_complete(pdev), complete,
+				      10, 50000, false);
 }
 
 static int g4x_do_reset(struct intel_gt *gt,
@@ -199,6 +204,7 @@ static int g4x_do_reset(struct intel_gt *gt,
 {
 	struct pci_dev *pdev = to_pci_dev(gt->i915->drm.dev);
 	struct intel_uncore *uncore = gt->uncore;
+	bool complete;
 	int ret;
 
 	/* WaVcpClkGateDisableForMediaReset:ctg,elk */
@@ -207,7 +213,8 @@ static int g4x_do_reset(struct intel_gt *gt,
 
 	pci_write_config_byte(pdev, I915_GDRST,
 			      GRDOM_MEDIA | GRDOM_RESET_ENABLE);
-	ret =  _wait_for_atomic(g4x_reset_complete(pdev), 50000, 0);
+	ret = poll_timeout_us_atomic(complete = g4x_reset_complete(pdev), complete,
+				     10, 50000, false);
 	if (ret) {
 		GT_TRACE(gt, "Wait for media reset failed\n");
 		goto out;
@@ -215,7 +222,8 @@ static int g4x_do_reset(struct intel_gt *gt,
 
 	pci_write_config_byte(pdev, I915_GDRST,
 			      GRDOM_RENDER | GRDOM_RESET_ENABLE);
-	ret =  _wait_for_atomic(g4x_reset_complete(pdev), 50000, 0);
+	ret = poll_timeout_us_atomic(complete = g4x_reset_complete(pdev), complete,
+				     10, 50000, false);
 	if (ret) {
 		GT_TRACE(gt, "Wait for render reset failed\n");
 		goto out;
diff --git a/drivers/gpu/drm/i915/gt/selftest_hangcheck.c b/drivers/gpu/drm/i915/gt/selftest_hangcheck.c
index 53f3ce5c33a4..d4207eadfdb6 100644
--- a/drivers/gpu/drm/i915/gt/selftest_hangcheck.c
+++ b/drivers/gpu/drm/i915/gt/selftest_hangcheck.c
@@ -3,6 +3,7 @@
  * Copyright © 2016 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/kthread.h>
 
 #include "gem/i915_gem_context.h"
@@ -273,12 +274,14 @@ static void hang_fini(struct hang *h)
 
 static bool wait_until_running(struct hang *h, struct i915_request *rq)
 {
-	return !(wait_for_us(i915_seqno_passed(hws_seqno(h, rq),
-					       rq->fence.seqno),
-			     10) &&
-		 wait_for(i915_seqno_passed(hws_seqno(h, rq),
-					    rq->fence.seqno),
-			  2000));
+	u32 seqno;
+
+	return !(poll_timeout_us_atomic(seqno = hws_seqno(h, rq),
+					i915_seqno_passed(seqno, rq->fence.seqno),
+					1, 10, false) &&
+		 poll_timeout_us(seqno = hws_seqno(h, rq),
+				 i915_seqno_passed(seqno, rq->fence.seqno),
+				 1000, 2000 * 1000, false));
 }
 
 static int igt_hang_sanitycheck(void *arg)
@@ -342,7 +345,10 @@ static int igt_hang_sanitycheck(void *arg)
 
 static bool wait_for_idle(struct intel_engine_cs *engine)
 {
-	return wait_for(intel_engine_is_idle(engine), IGT_IDLE_TIMEOUT) == 0;
+	bool idle;
+
+	return poll_timeout_us(idle = intel_engine_is_idle(engine), idle,
+			       500, IGT_IDLE_TIMEOUT * 1000, false) == 0;
 }
 
 static int igt_reset_nop(void *arg)
@@ -1435,6 +1441,7 @@ static int __igt_reset_evict_vma(struct intel_gt *gt,
 	struct evict_vma arg;
 	struct hang h;
 	unsigned int pin_flags;
+	bool waiting;
 	int err;
 
 	if (!gt->ggtt->num_fences && flags & EXEC_OBJECT_NEEDS_FENCE)
@@ -1541,7 +1548,8 @@ static int __igt_reset_evict_vma(struct intel_gt *gt,
 
 	wait_for_completion(&arg.completion);
 
-	if (wait_for(!list_empty(&rq->fence.cb_list), 10)) {
+	if (poll_timeout_us(waiting = !list_empty(&rq->fence.cb_list), waiting,
+			    100, 10 * 1000, false)) {
 		struct drm_printer p = drm_info_printer(gt->i915->drm.dev);
 
 		pr_err("igt/evict_vma kthread did not wait\n");
-- 
2.56.1

