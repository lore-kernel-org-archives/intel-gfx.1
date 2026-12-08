Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8521606A32F
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sd9iiYfE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0460310F9F9;
	Tue,  8 Dec 2026 11:59:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A31310F9F6
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731138; x=1828267138;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Ptb2UpWSdy3oYssmVjTSiiWZr99AYw5SIOZGW0YCmfk=;
 b=Sd9iiYfEcWHMT0iQxPFQMDUIvprvscDrCUO4luFadP2g2YXJY/oZW19Q
 5sYADlORZorxjD+qHY8PNFwTFdCcVMLj1VBspNSCD12U1zwWaRkoOM+Ee
 1yAlFNcHCUk1KWylpCouLiuWbw0CYXUXMJG7K/lcgDmrsgXBusQO8MIhF
 I/yg150F25x+dVkEFmTSL9GkzWa9yWp4hueb1iFzGlG2OSAfXJ2zEkKzM
 nHk7s9fYlgo/5CNlnACufdCWooGt/WyPqRZXdQa6fXWlSsY/yqGpdiJwC
 Tb8UpSfaXp+YTJwxnuDT1MOf70ioVnjtobFmPDklo/wDzaRzgDZyOdzNS Q==;
X-CSE-ConnectionGUID: zat3M158TGaFJBOfLl4b0g==
X-CSE-MsgGUID: HHRxylLzT7WF815TvThfTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5780378"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5780378"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:57 -0800
X-CSE-ConnectionGUID: VHu4X1MWR5qBNrIzZKocoA==
X-CSE-MsgGUID: WFfj8TPpSfOcRiPHhfi/5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14745745"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:58 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:57 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.59) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SsvnbNrXxMyNxM2xKn5QFZ61c6J9KVxYno69Jz5nrTUaI0WahlHTbNoE6Jojakzq+gZsJo7NptSmFTq1NtKHEXByHt/0UyGNWY+wdkfaoqEshNiDuYQDbJJBfmWWeTxXgPMeGzlReFHMpAcCNZFTQqDT6BvRf5AVtziVrhExHI6qAJJktyJBbPfbgf05N8SWJZBV7arNT/2D85lRt3+AAVqDWg1oCidh4WK5C2UuTgx8xaggZYbd6HwtAgjQJfldavfbnSrrBr1A1kws3pKNqUDo3td8sWRGv1e0SfuxulSjXDCE8MnC5YRK2pncDeLTSaGowCnFk9GUUDhKIG+Mrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ptb2UpWSdy3oYssmVjTSiiWZr99AYw5SIOZGW0YCmfk=;
 b=lm4j6ED+68jtN75b8WUM3EqiDA4/Ft6WHwwPgef5iuBmIPDYoT7onMApkSlnvDXVpTeQKDQ+7hTERCaO47ap+a3CZiJkXlpywwA67Y0bzSKA8hTWoywQfxZKImHwFqM3EXULgJyUcswSUQ4lS2mE+HQbmEB8b0BV/Yv28zn3b46Svz7hH+0+ylevu3Xpx3e6XoOMV6lrSnElDcBzjvQeBHxXrmWtv+iHaGS6ezau/s1PsP0Rfq4psxHRF2szmTXoNCy3mxqV1eapxd8n1Bm1oLsXy6+KYYDYG8m/I2Fz/2W4O4iBWxZ9M+fSX+tL0odgGpR/xgV1B0daxOXNpteLzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:54 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:53 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 09/25] drm/i915/gsc: Convert HECI packet submit waits
 to poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:25 +0100
Message-ID: <c4ff1bceba7b90bc604566b481a3e19455747de1.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: fcadbd39-6e9b-483c-5d1f-08df5522a18c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: UHjob7Pt+z3FLNVF6xiFBeCffolN6IU49ouwQLmhHKQSACjhEAD7Kk/grU44uQ+loro8ejGsd6MqoyIdBWlnLSc2rbM5JvDd+/DpKN89r/YyfAa4FcKOivsW40dE/0c+2esse3t1Swl7LjlLZ0qnHk5Y3zDDBzh8cWcZbU8YSEfVTUOj5wZKdLrd+luZmzoac8L2XMEa6GnEa3K8gr1KPNtbdx35+76uCCUeds7xdvR5URPWuaywmfpQPcyBeecv3Dzr8cK3HMy+3GCgMvH7Fx5pKHABme0oCJuZpoq2DaTirtp9fH/Yx8/OpsJztYYL2DKrF5D4wWP8JdMubvueBxLKP6MaF5JWDPGsVMd7+bEU9IXgGVD040HNsohnntgPX32VSVrRqNAhKRqp3/JRuHJ0RGLYgXWuR9CQ+IVtxTM4p8RpUGWehNakWywGc8vbxaHOfanotK4H4ziK4BZifmk6Tc+5I8/sO8vpzd0FxdoNPbczzo/7UMp+6LblRCXn8AHsucB8r35ejn3qyumQ8pPxgDKlSCa21hxguf9MRaICu3HDIBXJCYZXhT5W01zK0mCZWkO0stK4wPJWmSRSYtqXi63Czwlq3Nm354EVv+HoI8rzPjXZ7z8lMkwgMS39uChY4IX38lkWNQI48rEXoA+lpqvOhp+69/OJGIcTy2c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2NCTzVmN2NrU3VJVFMwMjhwSnZ0dE9BQ1VOZit5VmZhWGVMaEVVWW5PN3lI?=
 =?utf-8?B?N1Z0bjRheUtOcUJRdmZTZ3JRWnQvWWdzSkl3TXVObXhheEdHbllsdVp3NmRO?=
 =?utf-8?B?aEs1TE5oRDJBUENnYVQ1K0ZWU1dZRjJ1MmkxUFozQmphRlh3OUo1UFNDRjhp?=
 =?utf-8?B?ZFBrYW9UeXpLZ09vaU1NQ0VEcmFRNXU1aDFxbXNBQmorUE45Mm9pK0c2cGdG?=
 =?utf-8?B?VW9veWJHRGplZzlmc2Z1SDhtS1VoNzdOSTlIREJXMFovMjk2UERqWEUvTjV5?=
 =?utf-8?B?N3RPd1JzZHRPc2RZcTQ1M1JpaGt0NE4zMnZHQVYvL0tuU3VtR2lvT2hmTWRp?=
 =?utf-8?B?L2pnSDZtbjRBT1NFeGVlN1NGMWFMN1g2ZVQyVHJzdkRSWkVzV2lZTTBhNWdN?=
 =?utf-8?B?NlZma2lJUmxKV25ZTFZ6Z3ZHQ3dJaGxJYjh3UlVLSzFEUkZUeVdpcTQ3MlFF?=
 =?utf-8?B?N3FDUWlTTVNiTG80SWVnZ1NGM1NoWG9PSUlHYVlQRlFhUzF0ZVBEM2Q5SDBr?=
 =?utf-8?B?b1Bva2ZCRmlDQzV0Z0tPRVB0bEt0VUR0Z3lvTVBSRzByN3NQUncwWU5MZFlp?=
 =?utf-8?B?TXdBR2p0MmFaU04zcTBQK2xJS3B6UlpReEVzWTZyNXprVEFRWmRDZDgwSXJ2?=
 =?utf-8?B?MG9naytsYnF2TU9nMlpYcFM1L1hSUmw2aVp2ckE1TDVpcHdlL0RnejlJVGRS?=
 =?utf-8?B?dVRZM2lsUXZZVG1UcksvTi9hY0ZwYWdxSm9hUHZYdkt6c3Q1dlV0elEyUGtG?=
 =?utf-8?B?ZURDWGVWUXhPZHFibnRZdGNScnczSWc0bmNNZkZlUWpuWmRJVlA1c3drUm1u?=
 =?utf-8?B?bXNhenBIelhvM2JHSzhUR3VxZEZybGc3SWZnWitHNGlSUjI4c0NVbXBrZU41?=
 =?utf-8?B?dFRoNjNpb2g1Z0Job05VQTh6NmJpOUo3c0drQklzZkNpbkFCcXYyLzY3WDdQ?=
 =?utf-8?B?c08yNUJNakdYckZzelY0bUQxQWhmc0Mwa2dtMHFseG9zaDhrdUloSjZsVDJ3?=
 =?utf-8?B?MERoeFJHZDhPWU44bzMvNkJaYzNXL1QzOENaSGErbEVBeHhsYk5HSTRrRGtr?=
 =?utf-8?B?TGFPQUptenpaM2VkTnM2V3lZbyt6dmk5cEhIYVhZM0pwRDRJVEgxdGVVWXVm?=
 =?utf-8?B?T3N1VmhEMUxEdlRHQ0JsTDJxZTZQamNGVDgzNFVPWmJLRG0yQ213Vk53Ykxa?=
 =?utf-8?B?QS9wYStLWGV4YXRqbk1KNENuQjdYWjgwTGVGSnV5akwwNDJITzBqVGRzWEVL?=
 =?utf-8?B?ZjRRbjFQanVEOG0reCt4RW9EOHNxZmJQQjdtVWxLbFZvTGpjT0tWMERZcGJN?=
 =?utf-8?B?bmhKY29jcXRZejdneDlTMVRlbW5Ja0kwcFphQjBtbkhFUnBreEYyTGphMXk3?=
 =?utf-8?B?KzJRdlZ2QTI4RldvTVlkOTRVbm5rVHcxVEQ3UEJiSHVWUldrNy9KMjVRZXhR?=
 =?utf-8?B?dEgzTDZGUXh1WGRaZGNNOG1NUHhjd1djWktzTDBWeTU1ZklSRzhLUlhZbG9Y?=
 =?utf-8?B?Q0diSG1HTnJwK0lHTFB0TkVNRm9FMTJqcjJEMGR6SEtwUUdMOFBlZXBQOTNM?=
 =?utf-8?B?WGdpWEJYeXVlUENkYnQzcDBGYnNOUUh5ZHFNOEFzTE5ac1VPZGlTOGYrOGNK?=
 =?utf-8?B?K0dPLzYrVFNWTXNNbjNKM2EyOGxJUy9FdW1aUnNBTHp1aERtYitqZUVjTEFU?=
 =?utf-8?B?T0ZpQlNtdUtnWE43dlkyUTBURmJUVlA4VVpib0hpSm5relRhM1BCOFFNc0NN?=
 =?utf-8?B?ZXZodVZNSlc4cHQ1L01PVXJqSkpoaTE2SWFIMlMyUE1waFR5amovWmVZOFox?=
 =?utf-8?B?TFZzZnBMT2NaR0MzUE9aM2pKTWx4YXhYSnBXaVEycmg5czNsT2hqNTJTRlVQ?=
 =?utf-8?B?bHBnZWw0UFlHK1pJVTVFckJLdXJCV3UrNzBUWGFRb1IxRGFtUUl0bHNqeVVD?=
 =?utf-8?B?ZElHbGFsNW5xYzBXVWEwcDdUUWRlZFpvNitOU01wN0VrOEFRWk02ZTd0dnhS?=
 =?utf-8?B?OW02SENSckJXZHRqMzhPcVFLV3gzVVFZajRYaHIrYlUzbkFrUjFpakZRRy9C?=
 =?utf-8?B?eFpHNzBicjRsZW52aDFPbWFlNVlmcXJybDNGSDExT0Fxa2NnRnZSaFBjMHJ1?=
 =?utf-8?B?a2NYQU8yZEwxcmt6UW9xR1duNk1JZ2FFR3orcGRPZkNKL0lrYm9Xa2wwRWcr?=
 =?utf-8?B?T2ZBZFdvbGRtTHgzL3pJNmxEV0NUSFV4YmpTZWFnRGlZWXFjVEhzTUZ3QlBk?=
 =?utf-8?B?WEk0UEh2OHNNODlTTlN5eWZhL1ZjTWw4WEpHUnhNNEJkZmZrc2lQNTRta3Fo?=
 =?utf-8?B?OURiQVhGMXArcjZXZVIrNEJ4aGdEazBhSytZMW9tMXB0Yy9aVEZNT1VoclVX?=
 =?utf-8?Q?jOr6wdL/hVNCRmUI=3D?=
X-Exchange-RoutingPolicyChecked: YAPJcxoaW0v9udKcvh/XJRFymvde9DZCC7+UF46EDAig1oeRoqGAjmf+cWZ0TVOkS4C6FowLyR0lFn0fdeUpvQ6c2PwDL2qCbCkiSLL+Jbt6IkCqIzBNyxwEqlwL1QEgn16m9heQFyNv08BjtOVmc12ovBSa+pjvHjWtmbrJHu+xgqNghftgDwZnflBxpKHVp63vYhjin+A7MaWtMVTbWhBBG44nlAEKyGXnCmhaOUNy7D6zMY6xweGVQNcXngxCMR/LHI+8pk1FD/VN8ERp8VGVwpijfSUS+Avvj7bTEfjoH7yZBiEVGsPDVYjrpdofSlnPTOGLgNiM5YgFVN1KEw==
X-MS-Exchange-CrossTenant-Network-Message-Id: fcadbd39-6e9b-483c-5d1f-08df5522a18c
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:53.8823 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +PijnHB1QOSa6PcvIyssbTJK4pHJMar8e2DwBLcwxTDGA32ZVkIGvO3xxU7nPcA5LHqaJK8QLf6NTRW2CRIYij1VYLD0fCZSboZoNq/rtz0=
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

Convert the wait_for() calls in intel_gsc_uc_heci_cmd_submit_packet()
and intel_gsc_uc_heci_cmd_submit_nonpriv() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The waits are 500 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 .../gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
index dabb870dcdb1..3877bbdf9405 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
@@ -3,6 +3,8 @@
  * Copyright © 2023 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include <drm/drm_print.h>
 
 #include "gt/intel_context.h"
@@ -11,7 +13,6 @@
 #include "gt/intel_gt.h"
 #include "gt/intel_ring.h"
 
-#include "i915_wait_util.h"
 #include "intel_gsc_uc_heci_cmd_submit.h"
 
 struct gsc_heci_pkt {
@@ -55,6 +56,7 @@ int intel_gsc_uc_heci_cmd_submit_packet(struct intel_gsc_uc *gsc, u64 addr_in,
 	.addr_out = addr_out,
 	.size_out = size_out
 	};
+	bool started;
 	int err;
 
 	if (!ce)
@@ -90,7 +92,8 @@ int intel_gsc_uc_heci_cmd_submit_packet(struct intel_gsc_uc *gsc, u64 addr_in,
 		 * Start timeout for i915_request_wait only after considering one possible
 		 * pending GSC-HECI submission cycle on the other (non-privileged) path.
 		 */
-		if (wait_for(i915_request_started(rq), GSC_HECI_REPLY_LATENCY_MS))
+		if (poll_timeout_us(started = i915_request_started(rq), started, 1000,
+				    GSC_HECI_REPLY_LATENCY_MS * 1000, false))
 			drm_dbg(&gsc_uc_to_gt(gsc)->i915->drm,
 				"Delay in gsc-heci-priv submission to gsccs-hw");
 		if (i915_request_wait(rq, 0, msecs_to_jiffies(GSC_HECI_REPLY_LATENCY_MS)) < 0)
@@ -145,6 +148,7 @@ intel_gsc_uc_heci_cmd_submit_nonpriv(struct intel_gsc_uc *gsc,
 	struct intel_engine_cs *engine;
 	struct i915_gem_ww_ctx ww;
 	struct i915_request *rq;
+	bool started;
 	int err, trials = 0;
 
 	i915_gem_ww_ctx_init(&ww, false);
@@ -203,7 +207,8 @@ intel_gsc_uc_heci_cmd_submit_nonpriv(struct intel_gsc_uc *gsc,
 		 * Start timeout for i915_request_wait only after considering one possible
 		 * pending GSC-HECI submission cycle on the other (privileged) path.
 		 */
-		if (wait_for(i915_request_started(rq), GSC_HECI_REPLY_LATENCY_MS))
+		if (poll_timeout_us(started = i915_request_started(rq), started, 1000,
+				    GSC_HECI_REPLY_LATENCY_MS * 1000, false))
 			drm_dbg(&gsc_uc_to_gt(gsc)->i915->drm,
 				"Delay in gsc-heci-non-priv submission to gsccs-hw");
 		if (i915_request_wait(rq, I915_WAIT_INTERRUPTIBLE,
-- 
2.56.1

