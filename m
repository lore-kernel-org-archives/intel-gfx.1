Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE684606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SdNeHULV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8142510F9F1;
	Tue,  8 Dec 2026 11:59:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F06B10F9FE
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731154; x=1828267154;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=qAtcMqrzMjVGNiVUpP7ixoQWQCb82AwC4jnKG+RVHps=;
 b=SdNeHULVmHzWERgNT1wws/k2k1IQ/GeFDpBzt+FfcJme9so9vHPPo7N2
 Px/10AVfLCrg8NHLd2yJxY8nsATA8p8IwQ5sRHn+aJph6HsTu2NLS4FGg
 M8zDu/aLsHFBc6dno6SnvKLqVDXnBKBXRj9XYp3f5cWvYTiGPSLyluLyo
 3uV0t0gNDexomo4rz0R7OYPf8Psuci6b7xnq3LGPtZH4pS4y72ihf4Tw5
 XebTK0k3RCwBnxYI7xaN7yU8NYuiOaNuYG5iz3rkXd+Ihy8ZtMxdROh+S
 JQ550sF5mNvfrXDeZbCHWhL9KXQ2Prcu53fRWjc/iFS62uEmmMm9pEcCH A==;
X-CSE-ConnectionGUID: EFatgYK5QXOrCFJsd9Hnpw==
X-CSE-MsgGUID: ZW75OUrmRb+ahre2g+ymCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582274"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582274"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:13 -0800
X-CSE-ConnectionGUID: fVmf9sYzRlmbUNzfngp7KA==
X-CSE-MsgGUID: tmPar+8sRNO20gxNhVs/ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557520"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:13 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:12 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:12 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3PP1F2N1wIktD/3WDQSG0YqsuvkVknPe7WA9SZNgculcoA2KIeEQb85meIxxFIvDnJ3o2bCOcIuu18vrC/FUrKhW8CnNeHXVzqKRSwyLXgnpsnyGX5ZNlaIBK6nb8Xe+kIO/6Y3DyrNJtxwMeErdBh5KJvHW0O/Ve47ZKRMIxgs/rCSaktPyHrfpAAULjYbjjI2c+q5GMvZ8n4pPsRQSmGbLW9xYwmCMVlmHswdoJUXvxEoRgWkMN1rJeRICVXP2pTX7HTaWRaBh1ezlxiG56NUtwnZqw7LjIkZiXjtPhfkFg9jevpD1+nL8dEHxig6FGpTEcwrl4NHcpoB/fv4oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qAtcMqrzMjVGNiVUpP7ixoQWQCb82AwC4jnKG+RVHps=;
 b=euSmgrxDuLttPtdw0t0tp7Yq1MkZC9xA3bfYtsFyjAHpzfQSLrW1r8R2sjJ0L7zOWRgRcbjyJRd9Q5nzCMMLp1SBnOJYunBUVn4gRfyk1OIrb8Lq8h/wdwbUxOdZ32Fr5lwoePImPL2jvnZRB5SthJYG/vgx2IRWEGuBdT8eti8g9UAY60hgiM+9pRqBY4SldP/ia3MVx6SIEymOddVCyymEIC9AOsu0qEvmJ5e6qsI69OvudyI424c35Z4I9A3uTmlxU8G2jEzx7EL9cAW0rmo5zBbySszn16zp47v8/6I5e+l08iOgaL08ldhCKzZi/rMewdzjBrJUaglrXT4JpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:07 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:07 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 15/25] drm/i915/gt: Convert
 _wait_for_atomic()/wait_for*() to poll_timeout_us*()
Date: Tue,  8 Dec 2026 12:58:31 +0100
Message-ID: <da463c3b33d1d2dee6468bb1edd946ec5c65adab.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: a5717497-7deb-47b1-54fc-08df5522a9ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|6133799003|10067099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: KPGneM8DO9brMgRzkNZPxaIeOY/A85kmC7oJwdm0SMQmroMIhYWNuijpf3yomav33GBqvEGql8mSkE9cnqNz2d4mECBlmF6adUlgK8n0QmYzlt3QtViAm6JoiQN7wKuffGq59ewIKL10KJu9d3CyLm3j/tVFNPWEOLeAAkvnLqzqrOkEdZk/Myq4HVtlACYpp1/h4gV5okhqg0Y7JsZoq4N9BH3iJHhwrLRRMbJKLfEL9u1IDM+zFwPIpffGfeOLF8NdE3sOe4UyxQeCr3QjZMrZGSLU1st5246j0RoDRVe1skDcsbijvG5IkqRWLGV90yMj4f8J66rop+zWUB8nIat97cK4//9f6XQJfnpdpV0tKIZdtvlyiFBL2uxzLLR7cnIqTw8LWVejipGz9QRU9lvbFhOCGrMzwFP+urNbw4cJjS3HMRo9jy0VyQlU9BatUMTNdQLNNpBq3vyOMdQ09g0TcRmibpqI9mBL6qXiAaGtSvfzGz0gWcZmxZ98uFjXWtSIorqszI+TwjkiQ/QyWJVzQoS2wE1haLRFrMAY+PMbkAu1o9luQwoAE1Z0AK4xMHk0SmJ9klusZMhjj+r+8jmMlqKWRtUzmXcvYwJ4Ddj1trPgYBMM64sw0MjXYOqzAZF7qDQ11X+fXFqucxgScMhcNvAQVXsJ4Ux4sf5m6a8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(6133799003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2Z5NzJNd0trSjBnbC9OditMVTJidi9ScmM4eGpGSU9FQUt5Qng0WmhKbHNw?=
 =?utf-8?B?dk83cVQrZVNmcU1MS3ZEVndBYnJQbG1hbmtsb1pNMlNDLzFtUVUyYU44Q3FK?=
 =?utf-8?B?Rm1IWk1VcmVOc1kyOVZGbk1UNkhTckpUcDViNngwengrbExad3BhNWdKSEtj?=
 =?utf-8?B?QlV4ejZRUURGUE82V3AvbTlMWklPOVVtMHI4amFnTVZUQzdnTVdaNHRZd0Jx?=
 =?utf-8?B?amptSjRRbXp6bXltNWVHcW4wM0hWNStibG1OM2w5WXV2cUdaZGhscXpBVnc3?=
 =?utf-8?B?TGUzNVFoeC9tbWtHU0V4bmlaYU1IdFJhKy80NmlvWFdhdGFnUi9hL05DTndW?=
 =?utf-8?B?eC9Cem5rcHpKRWVTZXhoUGVad2hsVXhiUVZacWVDOUZPNHhrRXlKcHNMVG4w?=
 =?utf-8?B?ZlBkbEwreVlEZWdGUzV4Tm56NGxnaWlMNzdmeTBMdlZkaGUvRE1FRXgyVDFN?=
 =?utf-8?B?RmZIcWEzWnUzMzN4My9VOUxQd2t5WUg4d01iZWNyZkhNNkdEZGIzaFpId2Vp?=
 =?utf-8?B?TmJDUEU0K01KM0hBZGF6SkF1NWVpQlZ2UmxvRHBxKy8waWl0WDNZYmRtczk5?=
 =?utf-8?B?dUFBQW9UanBRZ3NpUEJ6c2M2UFpRVElWVEI1dnJ3ckhuRGtRcEZKczhacHRy?=
 =?utf-8?B?RFBLR0VLYmx4bkhUZ2Jsc2Nmd2o4TVlFYkJQWjRCQ09vRjEyYkFKYXZkKzNn?=
 =?utf-8?B?N043aDEzZHIyVERCc2FPaDZPNWFmdysvRmhRcnVlSkxPZytZWVZybGdwQUM5?=
 =?utf-8?B?OE9HclVKbFpRSWxwV0hYNWRkMDRMdkdPUXo4VGEyTWRMWURGZmtSZmZrK2xB?=
 =?utf-8?B?U1FON3p5R0JSbkR3UXJ1UEJnMkV3QVVoOFBmRmJPTjhOWTBjTTZOK3IzbHFB?=
 =?utf-8?B?S3hnbjY1R0t4RG9TN0RhVnEzTVhycUY0Ri9yL0FOeERVZHdJSWwzenAyR01T?=
 =?utf-8?B?S2ppQ3FzdExMQkJXeHBQelRNbXBWTldCd0NOY202Ynp1b1hLa2VBUTcxMFpR?=
 =?utf-8?B?cCtYUHNJbW9GY3R5ZExwSnY1SDFPUDRJcCtJYkNkNStTaFF2bFVBYUJ0aHFY?=
 =?utf-8?B?K0RUUHQxaGp4WkVQOTBhS0RYYzd3dERhdXVYeUtlRi91elYvb1phWFlObnU2?=
 =?utf-8?B?amlURUgvZVJqdWVjZTBzYVFleE1pelNlaThaTWJjbFBNcDVjUll5WFNJd3NF?=
 =?utf-8?B?MEFNMGxmR25XaHNrSTNnVnBOUnk4NVZjUHd2ekVZbFo4ZlRwK3NueGlFQlNO?=
 =?utf-8?B?ZWVqa0RYbzhuZHZRWU5tTHBwSW81VnBINTdiQWZLZkE5OXgrR1pLdGROWWdP?=
 =?utf-8?B?c3RHb3pYMDE4QUZPN2dHK3pUTm1LRkJ4aTM5VmJWYVJTNWVlQ1p3RVgzQ01G?=
 =?utf-8?B?M0NhcHo1bkhJL0JNVFlvS1NXUi91UW5kZmE2WUU5VWpaUVIyNlBOL2xiRjk4?=
 =?utf-8?B?N1NqcjBtNXBtWlBPc3picFQ5QnNNYlVZSjN6WDNWSSt5SVBTc3EySit2VGk4?=
 =?utf-8?B?L3FEbFRZamV5UDhPRHd1YS9ISjJWVTZFOXRiZ2syWkwvNDY2c2cwa3pNTWt3?=
 =?utf-8?B?MytkaFdnRkxEMjJMY0xzSkhiTFV4UEdFY3piL0pNVWxYWGVVWUJpcVBNSjlB?=
 =?utf-8?B?NVluSUsxTXFpTjFGck1hQmlvZDRWcGlHdlc1UnVVcUFXM2NhYk5zMndRbE1M?=
 =?utf-8?B?TWZmREtUL28zS0NBU29DZVhWOXdTSjhvUlZ2S1N5MC94T2VrVFY0cm0rODlE?=
 =?utf-8?B?NjRsZEovSkk3bzRJM3pvNXp1TFdMT0pEQSs5SVlaR09mdnhzNGc5L1YvWjM2?=
 =?utf-8?B?Ni84aDdMbWI1Tm50ZEdVeDhmaW55bHE0Snh4bVFuZXRLdlJ1dklMTXlYUW5r?=
 =?utf-8?B?YUppUTZNUUlER0RXQS9KbEdwRktCQWlrNWlVWFZuS0lmUVhJT24wdHJncmYr?=
 =?utf-8?B?QnF6ajRVamJRR1MvTlBZUHpiczg5MjA4WlVEVUY3OWdaK21LaklCaDN1aUU2?=
 =?utf-8?B?MUNtUjRXOHdqY1JHeGFDZUpoUlhPNk9JRURSM3M2SStRa2JPY28zT1k0UW1y?=
 =?utf-8?B?b1ZVMnl4ajlCUXlxb3EzcUlCUGlNRFEvUmhHYnZ6Y05sdGJEdGExTU1jZjFk?=
 =?utf-8?B?NTZTVGhKUFAzU1hkV0d5ZGxuRkcrQVp4QnpqdWFzeHZvMFVBUDdaaXo0VFBW?=
 =?utf-8?B?STVIaS9HQ2dHSXMwSWlLS2cvUi9ta003VmxGRHZOczhQKzhiTERiVjQ3dUFz?=
 =?utf-8?B?dzFON2xnbHd5VnBBc0M0OWxqb3VabnRKYnJtTWo5eG9LQnRMaFozdjdMQUhq?=
 =?utf-8?B?aER0S1Mwc09aMFA2eXIvUEc0UUVJVzREeS9iblE4RHV1RldNVlQvRzRWS0do?=
 =?utf-8?Q?EwlJWlylovCKmUoU=3D?=
X-Exchange-RoutingPolicyChecked: HcbLEamrDytRCGkP3LBzOLfjMzu2GUnUDYKQT7kwhjU7QwYKtsitRW0ruJNBUDBJFhQBliMXEKVDMdq65T2Z0mTLC8FkLvl6Xy96hBuakHkLwLYx1nVbK84nVVPjSOx/XGdXfVTZE80CWucZOoiRy7cTja7Kuxfbjxqg0eBr8dPHQn/QMo+mVxcvB2jSCfXXrhfv4j0VY0uucVVmc2M9c9oVD8BCXhO5GsvhmULna4KHh3n094fuAEpyCXWU8Hfzg4dRv3BRfeU5ebvZKsJGp07f6ByWR2pgxxZie63PDeXujkpBOj2nY1pXVFqu3Ro2+DswC8c4eqAINeG4NkuMzw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a5717497-7deb-47b1-54fc-08df5522a9ab
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:07.4999 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qHkobcsq7d0OGU1vBJrbb6M9V+dN/JsWWEsxGifmknHoVlEGWOy8iGalWciBm4lUqJ+2aH+3gWWblFzmZK6ncKHIguw5bKX8hrN4eWJ3+wg=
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
index e3d5d36a1f41..4636f641d933 100644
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
 #include "intel_clock_gating.h"
 #include "intel_engine_pm.h"
@@ -160,18 +160,21 @@ static int i915_do_reset(struct intel_gt *gt,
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
@@ -189,9 +192,11 @@ static int g33_do_reset(struct intel_gt *gt,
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
@@ -200,6 +205,7 @@ static int g4x_do_reset(struct intel_gt *gt,
 {
 	struct pci_dev *pdev = to_pci_dev(gt->i915->drm.dev);
 	struct intel_uncore *uncore = gt->uncore;
+	bool complete;
 	int ret;
 
 	/* WaVcpClkGateDisableForMediaReset:ctg,elk */
@@ -208,7 +214,8 @@ static int g4x_do_reset(struct intel_gt *gt,
 
 	pci_write_config_byte(pdev, I915_GDRST,
 			      GRDOM_MEDIA | GRDOM_RESET_ENABLE);
-	ret =  _wait_for_atomic(g4x_reset_complete(pdev), 50000, 0);
+	ret = poll_timeout_us_atomic(complete = g4x_reset_complete(pdev), complete,
+				     10, 50000, false);
 	if (ret) {
 		GT_TRACE(gt, "Wait for media reset failed\n");
 		goto out;
@@ -216,7 +223,8 @@ static int g4x_do_reset(struct intel_gt *gt,
 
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

