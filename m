Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D08606A338
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SiKDq7tJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB97011232C;
	Wed,  2 Dec 2026 15:42:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E1D41122F8
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226141; x=1827762141;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=muDgtbd9A8TXwOxdy0+K/sMsps76iqSNwphXSLIGFGQ=;
 b=SiKDq7tJtTm5JvjYJRFKV6GRy5lzS0ILtrqAe01+6uQCKlhGF3qaY2O0
 vrZy+E5AQD+4zKs+flo3NLK6I+qyfkDDbivM9UwaCJbxiZPaB8Av7WMYL
 ZROkuLpi4fdYLbWIwxjUYR/p3NqSFPL2MmOL+4LfvoMG0Ebw93e2pVZ+Q
 Q5OCRtY9Nks9VEsB/ERLh3RMcGL4YB+eEPnVY3rMcPsqtN613JYVeOh6/
 AeKp/DtXfcaJADP+rKSZjCPfQpT3svJDGq1k2LqWAT7KH2pxidw5+FEEw
 pMhJz6S+btUcnBOfmPtWTh6xdiCNV2j3VAtlqvXP30tO+RfhFK5HMAvkM A==;
X-CSE-ConnectionGUID: M9Qy6XJjTXiszGl94r3zYw==
X-CSE-MsgGUID: eW9X/miLTbWbEusPuMbfTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065090"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065090"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:21 -0800
X-CSE-ConnectionGUID: pK1pquZLSre9AryPN6riUg==
X-CSE-MsgGUID: DzaXysiaSdu6aMzuD2p3Hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772204"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:20 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:18 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.14)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w19IS+NYfTFDDK6lRvSjw+cMwWikGdpEJvj9Gu8stOM/VYCutFoBfSvyrxaL4s+vtGOhbymSrUhRkTaYZ/yF4jDcbgF/Tx5Zjli7qi25xvLRtdG1ScTTKvqkZgkrJjZiZ7AUqwIEYesCu32GIGNxxbKcU6s3EQNwVexcwN8ySTDtQ2TuGVau6RlgGG0NA5CrydYnkoQzHvSFAMjxBHvtFwzcygv/ZYM+f42oAvt6EcOhrLxlwEWqv4Wuf1B9Fvg1ioVxSyLu7ir4pW/SRcHdLmxOITiOkTluO//Q+p6C12uQRuXkJ4v5KO7CE1/uKUYp36lJ7XBIyv4a/XuPCfuGqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=muDgtbd9A8TXwOxdy0+K/sMsps76iqSNwphXSLIGFGQ=;
 b=Q08lJEo3I/A2FAt0S0oJmvitn3ZCy10UACbCJFKi5CZTB1wXjn1PaCxc40qyZYZwX0TPOCwGVHcTIlk3KeoovQo5MO1P7VpOrs5ZxGIsDa11h6l/bQnxUePc5ae8hyrU1gOf0vvm+0dQk65Y8/H1gbrHXZioNFwjkOYpBYyywfp2Q0o7iXbVu6wOa+mPGBa3exOdiGf90AhfMjMqeRStrIqvaYs/fdRq1MrGOtS9RFUl6ImkWSg4Vde/wTrbWJNts4VxiGYDyLCUcfn3MTK4LVa1844aZA6u5ErgUpsdO2K0998bGOKzCO93Baf85DEOYwQTqZsn/dCOiwvWquGTOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:16 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:16 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 13/25] drm/i915/gt: Convert wait_for_atomic() to
 poll_timeout_us_atomic()
Date: Wed,  2 Dec 2026 16:40:55 +0100
Message-ID: <543c059f6489c6f05817095af426af0b23dd0c28.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2554e64e-02f0-4520-b9ef-08df508ad7c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: TjqR3CNxpfKdpb9VK1I/v/pM+sDC7joh2cWYkLAL9gI4PNnzwthvMeE5q0KDW5XOKcMQWOiRACpPLtgoglLiWAdUbdfNDbHVm08WhO+uO+V0Dd0fs7rRCpZleonmA9vZZXFw7nOghHbi8cpe6KNwQKinpBji0TbkC5yitsNHaVPsiUoRoVT3tcBaYc0qGTz1ETtBew/Es+/EqYbaB6dFcY+hols4axxFYhnGl+lF2aR62heD1YtQ498CSddcWpQePoGJIpzdTyWQGvQDzkb16iXWDZyZAUkfSx1nAbZUj7WwpIR2XSFu1NMmuuNwteSTyYZrXsezXwCODFxNs0/OIiQWRaJ596C82NqdUpdarQ1oD+30gXvWtcnUBoTQFQBfaoyZdk4s3ZXZCsTik1FBnGiECq63lKJMKKzgYm3HykT3nBLmGn/o0Xxfu29Xlc6FQeSRRiuXzLsNeEhBOPihJfPuUJWoInMOlmTgKFf9ZnL9gZ/8V+8bBqoeC3DRnuWbPSanN7Pzx+G4jf90LQnAQt+VXWfur7Fz4qch8Vc4fXjk4F66EslMCH+LD/x8mDsHe0S4CYY38nMQejNwDwnuLxxSd2idWBL48O1V8ADnVQ4tm3U5SdQLG39WsULlfl0UXj55j8SE5/tXTlgTRt3+6QCoVg+icD54TMCAmPStSHU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OXMyL1JQblFwRmdNVlprRHhoM1M3eWVDMnZVOERqOU5wajZ5aC9Sdi81N2p6?=
 =?utf-8?B?SzVLZFZrdUhlV1BMWXRLaUFhRG9DSFJIYnpPNUNEYnB1TkowYlpXd2xSaHhQ?=
 =?utf-8?B?WjdrT0lZN0w3RWJMZE9TZm10aWJzN2JhcXlidkhkYmlVTytlR2hQeFlCWnZ4?=
 =?utf-8?B?NVpnbjlIRDE4dWlXVzZjT0V3RWh2YldFMktMTU1lTEVhMG5aQVBSUDZMRGdG?=
 =?utf-8?B?TjZ3elFmbHpUTlZ4eUlILy85eGd3Z2ZpUHJRZG43VXJUQUVnU01hUjhERWV5?=
 =?utf-8?B?aDZ1ZWtoOVhZMndQb0Y2Ky9iUzlHdWpFaE1wT0VuNmQrUHArYjFkeTdRaGZL?=
 =?utf-8?B?dnFMSFJ2b2hHeFArMUUvejZlUWxUd2ZobWJKZVFmRWo3VFF2aW96UDNuOXV4?=
 =?utf-8?B?bXZnbzhRUGIzY3AzcjJnRkc0UE1CYi9IeWxRSW5WVUpKTjBGZVNIL2RzeVZY?=
 =?utf-8?B?Ym9zZzMzSjh0bS9YNlJVaVU1MUdGVm9SdWUvVU9nL3JxcUNBZHBOdmZKU0c1?=
 =?utf-8?B?MXlFRHNtWktRQmc3QVV4WFVtclZHREVHaXArQ2gwOGpvdXBaYnBnekM2QXM3?=
 =?utf-8?B?ei95SDVDUkthbktIT2toQmNXNDR4MFp5NzVTOUU3QTV2VzRJVVF2dnkzZXc4?=
 =?utf-8?B?UDJIVzYvbnNRcDBzU0Z0Z3dhTHpXa1BRUjQxbXJqTEpkRzcwK2FxVkgxM3BU?=
 =?utf-8?B?SkVGdFhqSkFRQkJuSkovS0xSZVlaQk1ySFFRZzBEMDVLZk8rSDR4c2RHZlNO?=
 =?utf-8?B?QnJKVUlsWHRBZEJPRlhnZHpkajExdTdnYldTQWpLQk4rN2M2SmlsVFNMYlM4?=
 =?utf-8?B?MktsUHQvS2VvWFZ3UVpZb2pTMElLQkFHMTYyZDYzd1prUC9rMG1EeFFjMzlM?=
 =?utf-8?B?cFU0WmptUUNCVjNZc2xaaUhxWWpZYVF4QTd1eTM4WFhZQWthMXRQNmJsTEZC?=
 =?utf-8?B?eURIa2RWUExvOXg4R1FsZDh0SFdJb2p3V0JORWw3Zm93U0FkSno0eVVzSDRy?=
 =?utf-8?B?cTJzSlVHcUlyUUpPSFNjS21xLzJoekNqVCtyNVZaOTU3MnovLzg3K2xnQzRk?=
 =?utf-8?B?eEg0ZEw0L1UxQmlvOFpoUURNeHExT1RGeU9PMjZ5TlZDaVQwMXphWFZvbWlF?=
 =?utf-8?B?aHBFbEdvVWxYWFNhMlJ2UXY4N0ZDNEhKZ3V0cXV6YWgycCt0YUU4RlQ1N3NX?=
 =?utf-8?B?aitiUUZjT2hsck1LaDZhbFN2ekh3cmhZYktXZ0NibW10SDZqTk1NTGcyVVcv?=
 =?utf-8?B?S2RMcEFnMElhNUZIZVdGWmMxMkZnVWR2R0RVYm1FeE05dWdYKzgybjM0elhL?=
 =?utf-8?B?OXNocWtQNkFreXBRalhFd29CZG1NOHg4TEVpWlB5cjE2NUpHWGo1WjY2SDhB?=
 =?utf-8?B?VVJYRHErK3FUZDFEd0VzSFVwQ1NIUjRYT05UczZlMnF0L2Y4WUVYbzhJelRx?=
 =?utf-8?B?ZVFMbDNpc0pYUFhTc1pLRXJ1eHgrdTJyMjQwUks3ZWhjaDZCMG90Mm1WNTdJ?=
 =?utf-8?B?cnBXNURudVRwbDhYU1ZNMDBCVGttdjFWSXNjcVZVZjVrR2Nibmt0UllkZWh3?=
 =?utf-8?B?RlhXeHFIbTdmaHBxcGlXZnltT2t5MlovZzA0dTJmYW0yZVRCVUZ1aWMwenp1?=
 =?utf-8?B?M0FIWXoyU0lSWHJOcEpMNG9MRUl2QWFuUzNJN0ZKajdlK0J3eWhBcU9lRlFr?=
 =?utf-8?B?dlN6T2lUc21raE8yTWZPWHpPNjd2YTFZTUhBWWxsMmVwWWNBRmN2VWNsdGJC?=
 =?utf-8?B?RzJ0T1RpWkhtOXhVSWtWS3dPeUhVK2NaSmJ5bU9pa0IzTHZGNTVWYm9FVFN4?=
 =?utf-8?B?MVd3cGFpcGk0U2lvdVhzWi9yV2tUa2pPSHJrMi9IbUJzMUlKSkRaUXV6QmYz?=
 =?utf-8?B?UnRvMTYwaGtaQWQ2QmRNdk83OXROTVdQRWc1RTVKNW84cjJqTVRxU3BIeUJM?=
 =?utf-8?B?QjVzT0lBV1J6TXpFWmZjMEdhbFoxcGltcGZqbVJpTWRtV3hZN00wZENjb0Jv?=
 =?utf-8?B?T0I5UlI4TDNhN3QzOUdoU0MvUlhndEVFUTg4WmtybXJOV2ZnOWo2NmxyQjRP?=
 =?utf-8?B?TmJnTXlsZm02VWY4RVB0SFRDNEVpbENLUDNoUVNLUTRnTFBMWXBtUy9MVEJO?=
 =?utf-8?B?SnpLdi8vSDQ0WHFWRUxiNUFNMTUzU3YvV0todXMyZWI5L3h4WU9abGY1ckdw?=
 =?utf-8?B?SHRyQWcxY0tLcS9BZEN2NDB0TmtIdHBub0dEVDBEemNhd2FZUGtkWEZhTENM?=
 =?utf-8?B?WSs0NEdLcEx6WUlWT2FLbVhkWFZWNDhMNUNzc1ZLUFZoV0M0TXBIQzc0bnFS?=
 =?utf-8?B?b3pFcTIxLzFubTIva2xESGxpRFF0akQrSGVKRno5TjdTUmZLb1czekpHR093?=
 =?utf-8?Q?sNfVQTD0mlj/0dyQ=3D?=
X-Exchange-RoutingPolicyChecked: KzHfJBwlegeLhDG1Bt9zLk4j1OkRBAyYOervwTNe6JoS8acLJvKi/StCEK3ZPW60NypiPDYkGUacBNWMTXOL3YrlM3MkOSlF1vrdVZiiw0s09yuUdpLgN30ci1bVGvYxy7mzfjYuH9ZUL9dQuJTCeyo1tbBrSyw+aC4mCiFwCa96bQ3qgbCToIB2dy+qulCjF+pNQYqPZbYF9lqQ9eFRQfOtRtuBvAeDuHzVlfRVj8hq6oC91Y7o8krRrSFwmWZtV2h+KjM18XMg0JgYgY3zKl7eifZNIrue8TeNdRcYak5+pNpUsQkKShGZ6srWhhYK0ZJIIpWcC8pvxAT7e3ONXQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2554e64e-02f0-4520-b9ef-08df508ad7c8
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:16.7119 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TeucVVVyNwVbD85+nDDICxzzkRpcr879FRytLp/TClS2VNOPBS708fonmprPf5aPzZ+ArJ8DznJJBkHVOOB1xO173XUEUuky2V2U1WW0m9E=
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

Convert the wait_for_atomic() in reset_prepare() to
poll_timeout_us_atomic() and update the adjacent comment.

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout. Each poll runs stop_ring(), which does several
MMIO accesses that are not counted, so use a 10us delay to keep the 20
ms budget close to wall-clock time.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_ring_submission.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_ring_submission.c b/drivers/gpu/drm/i915/gt/intel_ring_submission.c
index 064e7cce412f..f8487c962733 100644
--- a/drivers/gpu/drm/i915/gt/intel_ring_submission.c
+++ b/drivers/gpu/drm/i915/gt/intel_ring_submission.c
@@ -3,6 +3,8 @@
  * Copyright © 2008-2021 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_cache.h>
 #include <drm/intel/intel_gmd_interrupt_regs.h>
 #include <drm/intel/intel_gmd_misc_regs.h>
@@ -17,7 +19,6 @@
 #include "i915_irq.h"
 #include "i915_mitigations.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_context.h"
 #include "intel_engine_heartbeat.h"
@@ -369,11 +370,11 @@ static void reset_prepare(struct intel_engine_cs *engine)
 			     ENGINE_READ_FW(engine, RING_START));
 		/*
 		 * Sometimes engine head failed to set to zero even after writing into it.
-		 * Use wait_for_atomic() with 20ms delay to let engine resumes from
+		 * Use poll_timeout_us_atomic() with 20ms timeout to let engine resumes from
 		 * correct RING_HEAD. Experimented different values and determined
 		 * that 20ms works best based on testing.
 		 */
-		if (wait_for_atomic((!stop_ring(engine) == 0), 20)) {
+		if (poll_timeout_us_atomic(, (!stop_ring(engine) == 0), 10, 20 * 1000, false)) {
 			drm_err(&engine->i915->drm,
 				"failed to set %s head to zero "
 				"ctl %08x head %08x tail %08x start %08x\n",
-- 
2.56.1

