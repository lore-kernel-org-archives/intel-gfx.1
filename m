Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2C6606A33A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fP9l1Hr+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3039A1122F8;
	Wed,  2 Dec 2026 15:43:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BBF911233E
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226182; x=1827762182;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=GEMTnzz5xxj0BCS3+J2th41PWalLtWZ4PB5QKNiNw9o=;
 b=fP9l1Hr+YoKcr/0rZwaTpKBJcGNr38u8CGb9QXFridLRxenHDd/BfrAi
 Ajkn/Sd4QSmfPc0Pmtt6BzEv3N0oLDC1DKYCFiMgo7RFM3XevVEuRfzDg
 76z+DnYm7naoKfkpOofDgMPe4x7oyE48ZI8tlsr56oSi6FXvE0+jGLgqs
 pIlcp4DlGOkysH7RHMBp1+Camhc4ZEJI+mT9UOZwH5B4mdjvr1C7awhLR
 c15XUsfe+jlw2aVuuXWLW6bJ1qCaYbWVPOO6gN3MWfLEKmoZbkAtr9lDd
 /vYkmmHuMvbcGQRpArCEFWQaFEhb6u5YKxW7L1hWCXmYl12pD/ScGvRwm Q==;
X-CSE-ConnectionGUID: Fnryj66CRb+W8XcyhvZV+w==
X-CSE-MsgGUID: EoJomNp3TBWXw7Pbit+LrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065159"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065159"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:43:01 -0800
X-CSE-ConnectionGUID: Tm9Ulm3WTUKew4WUxnqVdA==
X-CSE-MsgGUID: bLdGfstTT+qPVAzct+jo8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772327"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:43:01 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:43:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:43:00 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.41) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vFKlwTTYjS1+AMxEM7LWVq6MZUbvQq3Ebzl0fAFDG/648z2Aa4zp7khFauE0TAhbszFIctVnE2yTzqv7kZijZDC8Z0lu1H8PUuazjTS9lusyDSw8DrdIxVgZqXXgIdQ0Vj/Ul+WhCSf3+QrgujCUVhV7KE8IY+hakaKNB9+o8SFNEUdXwQ9+b3dKjAg9AQadPLakQCfIQ3BfLlKgp4ZmqqNpz33wYr1WYZorIKKIlWrsI5k8KcsVxfenx4qc6hjT0BV2KvzxMEMw2qUKBS9FE1/3NrMCy+8XB6q+JHb74jV6dJGl3TTbrWo084loSh72UzMw90sgXz4QCyo5tRE2MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GEMTnzz5xxj0BCS3+J2th41PWalLtWZ4PB5QKNiNw9o=;
 b=C/Stt44tcPWf6eq2/l/OKZ0+7uRJw8Pqchw+FO2fORyV/uHDWVnuReyyYQyIk2Td97ovvt/bzIDbZsGJUpGa3sd08EgG2hfaOVkfetokfeWzi3kr38GWIOsvBr83lpvePasSSmyEhjPIQwbdeLXoxNky73HB/cQkOO/TS8ZHTUoTuiC6ngkyLQuEUDF3Z6CYe2Ci4gUhCgAETMisehh+FDc6GwzOGe1Rg1F7kfiBbp4hWt5hNG+Ssrk8F9oHaf90UeqVwYBAlns+AdzlX1xbzGNTVF+WeEQEdeVFNYD9SdnXBcI43fo0QWnJBCJR41ZnixkIAxmVYaHKHJ8cgPMCLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CY8PR11MB7244.namprd11.prod.outlook.com (2603:10b6:930:97::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:41 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:41 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 25/25] drm/i915: Remove now-unused i915_wait_util.h
Date: Wed,  2 Dec 2026 16:41:07 +0100
Message-ID: <f6d315e0a895f24f97093df5abc6b651a4574ecf.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 59d1f500-96be-4d6d-1e7a-08df508ae687
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261022115727099003|261022075727099003|261022113327099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: zQ78U1vIxMGET9qXXj940MUJpYvXpm730RL2m96SKEh+svYkOWv9WGoH+sh96m9h5OcsQQQ4kIXhe8MzdsG32+7j3gUJOI88PLKZulymVQtqzd1gmspTzVqBiAXDVQe3Mjk+wXMiJSOVbxXSxlnnTyQEfMX64/b7viBsCJ1zujND7Y5aSE78SIvBUZ+MAwuIYd8Vmso7iDPY8sTQ4RaavrSpbCgaJ/gRlh6iOZptAqp1SZh0ivDmxFRlZnCpYkYW+DdtAjQKD/WK45R6N5ll0v4oib7fYdSlo+9gdLRCDHzNRFam411vzfyCFJKiw03VBMLW/hlWfCDGAUAQOV/tScTHWdvV++/y9cutheWvrguEk0ZlNAGhAT3whF4+4EG5MkK5XalgouhC+NNRghrqRmV6ArvLNR+PsNjtGSgJ1MhBLbTGVKdZgACaHBkjOikp5nAAw2NNjS2PK69tuZq/hS0pOrKcREtwJ8GktEbRKFf2Dbbe1yehOZAVtdIrgmDUfSJ7alWAZQWoF9zP1NZrI+xX5Wrrj2nVgIlM8mF68e1lQbzLvJqUEhsnKq3rxbDt3sTrE53aio22QAULeK90q0zCxWfv13NfNuXtOT8Z+JLC0XDMZj83/KMhbRGe/cXPtwaBiEVZajYX+xn1F4wyIqvihVBWhE5FrRyQN5d3efE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261022115727099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YmJEUHR5L1dGT1A3MlMwRXZVSlp6RUF0QkpmOTZKZW5Bb1hoZkpCamNZZ0VM?=
 =?utf-8?B?OUhzT1RGckdaYjVyT21HTTVYb0tLd0UrTWpNeW5MUTNnSktHM3FQcjFZZ3V4?=
 =?utf-8?B?RXBRVklhTnI2NVprQlRiY0doSWx2a3F2ODVLNWFoMHppQlFWdUZoM2ljVnBD?=
 =?utf-8?B?U3JHTi9jTzE5SEg1WmpvazJHanNOTHZsR3VLQytGYTdFRFlRS3VmbXJadmp3?=
 =?utf-8?B?MTh3VUJJd3czU3BURU9yYlg5SGt0ZjNYK0xkU2l0RWRvcW4weUNyRXhUNVdy?=
 =?utf-8?B?cjlidTkyblVFdy9FOEp5dGlNK3UvL0RiTUYvOTRUUE9hbDhsd3pMSXZLSFhV?=
 =?utf-8?B?aTM2R3RKVW9lQzREMmd4ZGNmY3ViRS9pYStDeGNHVmR2VWN6VEp5VCtFeEVN?=
 =?utf-8?B?UXdYNjNKWG9Ua3g4VFZxQ2tGcHlWZnp6OGNsdlFZWGNJcWcvTFA4N1E1dkxI?=
 =?utf-8?B?eldIcy93WS9CTS9Kdm1GWlMwOFBaZ29iRDdwWU1hQW5HTHRUV3JPSGVKR3ly?=
 =?utf-8?B?dU5GNzNqakd5VExBVENEWlhsYWNEeTlwOXNDcXBYSW4zUFZkMXlVZVJ0ZU9Q?=
 =?utf-8?B?dUtmQkpCUG4ybS9wWVpZZktDWHV6bmY1YlZKTE5iSnlSb1BsYno3UG5hejNs?=
 =?utf-8?B?WUhjSUVxMlNaS3RRYUR0bVpPWE5INEJJbDJtSFFzNHoyd2JBazFpMmVpVFdT?=
 =?utf-8?B?dGgyZFlNcXg3UFBMbFNpQW90NDg3Tmd2YXNIdXc4eE9HTVVjWVV4OXgzNksw?=
 =?utf-8?B?RVp0THd6dVhmTzNRaWlrYTlCTXE3QjVIeG9EaWtxT1M3YkF4aVZ1MXA2eU85?=
 =?utf-8?B?cFcyV2RwUHB0dEZaNHFKWUlBaElWWTV6alV2a0thYzN6SmhnSnd5YmMvdElG?=
 =?utf-8?B?VHhXcllURG4xekI1Y1RHbnc2dFl3SGpGWGZETDIzLzVGZ0V2QjJwbkRuem9p?=
 =?utf-8?B?V1ZxVGxFTUpqcjljMmkzTHBnNk9KZFhuekJlQXcrSlc2Nm5saXJ5YlpTSVgz?=
 =?utf-8?B?ZFpRUVhTV2JEb3JZOTlUd3owaTBvTy9IOGo3aEJOS2hDRTFtbGtMMFlRcGsv?=
 =?utf-8?B?dHIzWk5QcjU5Q29Hcm8reHRjVFdLcXdJNllXT1R0YkxyV1hUS1dkald6OHZa?=
 =?utf-8?B?SlJxYkZmeHVhdSt1RER3UGdMVmh2U1VHc3BTTW5VT2VjRHB4ZWZodktoaFg0?=
 =?utf-8?B?QjM0K1hQeWoxeEFCK0ZiRVptREFXUUFEbHQzaElGcStSRGxlYTZIZVFid3hq?=
 =?utf-8?B?cGZwQWpGc1ZOT05wVms5N3VXZDBQWWppMEMySnBCL0Y1dXVWM2NtdFMvYlRa?=
 =?utf-8?B?a3pqU25GbGlXdm94YzBzSko3dHU1Z0hlTnI1YjJqOGpmdWVNT3ZOb3JwSno0?=
 =?utf-8?B?OWJGVVozd3JCazVsd2haZzZTblA5YVB4eXFtTC9aOXJkT2k1QzEwMHdYZmM3?=
 =?utf-8?B?UFFFTjRtbkd6OVFKZEZDOEx5NFVLWlgxZ2ZRL3QyKzJTalRlUmJHa2tHNnRS?=
 =?utf-8?B?M0cvWEF0ODhXM3RRU2xHTkdRRWJtVW5hUW9RbklvbWJSMHpWNCtNd1pWKy9V?=
 =?utf-8?B?TXU3ZldNaHd0QVNQZms3QXZ6UmovUlM3RWs2b2xmazJidGhnK1M5V1BDMWFr?=
 =?utf-8?B?TG8wVm5JTTNVaE9wSTJZNk1XMkZZRVg4b005UWdnRk1qN000RjZzRnpheVJ6?=
 =?utf-8?B?b0xvNDdRdHF6bkhFTjFSazBHRlpReWpsQzYzdzFFd1JBcU12QndTbmZqQ1N1?=
 =?utf-8?B?Ny9EakdNa0s0Q2ZYY3ZIMkZMZnkvdE8zMkZpazB4bm5iRXhkOGdId1FzNm12?=
 =?utf-8?B?WGlMb2ZFTzRvUWpKZTNzSVNrcmxXVVBkZEtvSDNyK3l6L2lCWFhQRC95eEVT?=
 =?utf-8?B?MlAzSGtOVzBwdGxEdDUvZ2p3Y2puWjB5TzBwRVBJMmkram1lOHBEY1Y2QWlm?=
 =?utf-8?B?eXR6NzVkSEdFQlJKK1FaeW5yb29abFlBSFlLZFZSckpocmhtbXNLV3JJeVQ5?=
 =?utf-8?B?b3ZSOVc2ZFJjVlpJMXdFVDNuSjkwTXZyR1BjUkVoMnRlV05lbXhKWmZlcFZ2?=
 =?utf-8?B?bUkxTW9lQ0dxb3k5WHZPc3d3Y040ZzY1ZDBvSjk5dW51RU9QY25oanpWQndC?=
 =?utf-8?B?MVhsUWZyeUpZSTBOVnZoUGxJcGw1a0hjcWpPd0ZWMUZSSDEvUXp3dVhaUk5B?=
 =?utf-8?B?c3BPazZwSGtSSnF5eExPdVNBZktHOTV0WHN4VFdxZ1NPUXBRN0VhY3M5d1JG?=
 =?utf-8?B?VHI1NUlZVTBpT2FHRHlBbzExeEdDM01OeHJUeWtaTHBrY1QxV3U3NS80NFhk?=
 =?utf-8?B?dFk5QUNTZzllbTV6WENsNEV5TWVRczY2bnhaTDlaTjhDUm11VnhKa05oMmxR?=
 =?utf-8?Q?uK6oeAoCdh52vvHg=3D?=
X-Exchange-RoutingPolicyChecked: kHsgJmMEau7yzLM5h0Q9q6hXU+o3dvo/svBhPTjsiODirxIfTHqSYgyuBejEwJLTCooIudaA08/BSadpNd2JI+wiHxQ5bTR+1fnV9nmFowAWPfSFLrNbA1QLsu+XReU1zwnQbgjDaFhUNrmJu9ZV2qwmmRpquEDikZJ7+6PVP3KqAVj1ymru7tTWu2r5frrFT2SupzyLZD107f2wHBHg0nlbBNA8Qw940x5s/OCQISmQDHmSjCelZgfjFQlzc7WgygPTF5MkHHAnf0P6rMQu5uMO4+LXN9Hmi7nm3+8H8B5nUo7O5Xa3zhHdHvq58vnNGGqqrkK7+HZxpFBF0I5vhw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 59d1f500-96be-4d6d-1e7a-08df508ae687
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:41.4375 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MRsGlsLbPd0puI7XpCFFryGgyAZtLUDAI99vIcHtA0gmnkwOJ8W54tYLFT3ZjdkFj44kTCaRa2oI7NIl2KSXGpxywOV47JNoWRKyriIWIjg=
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

All wait_for()/wait_for_us()/wait_for_atomic()/wait_for_atomic_us()
call sites across the driver have been converted to the core
poll_timeout_us()/poll_timeout_us_atomic() macros from <linux/iopoll.h>.
There are no remaining includers of i915_wait_util.h, so remove it.

The checks from the old macros are not carried over:
_WAIT_FOR_ATOMIC_CHECK(), the CONFIG_DRM_I915_DEBUG warning
that a wait_for_atomic() caller really is in atomic context,
and the BUILD_BUG_ON()s requiring a constant timeout in
wait_for_us()/wait_for_atomic_us() and at most 50 ms in the latter.
poll_timeout_us() still has might_sleep_if(), which covers the sleeping
side.

This completes the refactor suggested in commit 65805c2ed74e ("drm/i915:
split out i915_wait_util.h").

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/i915_wait_util.h | 119 --------------------------
 1 file changed, 119 deletions(-)
 delete mode 100644 drivers/gpu/drm/i915/i915_wait_util.h

diff --git a/drivers/gpu/drm/i915/i915_wait_util.h b/drivers/gpu/drm/i915/i915_wait_util.h
deleted file mode 100644
index e1ed7921ec70..000000000000
--- a/drivers/gpu/drm/i915/i915_wait_util.h
+++ /dev/null
@@ -1,119 +0,0 @@
-/* SPDX-License-Identifier: MIT */
-/* Copyright © 2025 Intel Corporation */
-
-#ifndef __I915_WAIT_UTIL_H__
-#define __I915_WAIT_UTIL_H__
-
-#include <linux/compiler.h>
-#include <linux/delay.h>
-#include <linux/ktime.h>
-#include <linux/sched/clock.h>
-#include <linux/smp.h>
-
-/*
- * __wait_for - magic wait macro
- *
- * Macro to help avoid open coding check/wait/timeout patterns. Note that it's
- * important that we check the condition again after having timed out, since the
- * timeout could be due to preemption or similar and we've never had a chance to
- * check the condition before the timeout.
- */
-#define __wait_for(OP, COND, US, Wmin, Wmax) ({ \
-	const ktime_t end__ = ktime_add_ns(ktime_get_raw(), 1000ll * (US)); \
-	long wait__ = (Wmin); /* recommended min for usleep is 10 us */	\
-	int ret__;							\
-	might_sleep();							\
-	for (;;) {							\
-		const bool expired__ = ktime_after(ktime_get_raw(), end__); \
-		/* Guarantee COND check prior to timeout */		\
-		barrier();						\
-		OP;							\
-		if (COND) {						\
-			ret__ = 0;					\
-			break;						\
-		}							\
-		if (expired__) {					\
-			ret__ = -ETIMEDOUT;				\
-			break;						\
-		}							\
-		usleep_range(wait__, wait__ * 2);			\
-		if (wait__ < (Wmax))					\
-			wait__ <<= 1;					\
-	}								\
-	ret__;								\
-})
-
-#define _wait_for(COND, US, Wmin, Wmax)	__wait_for(, (COND), (US), (Wmin), \
-						   (Wmax))
-#define wait_for(COND, MS)		_wait_for((COND), (MS) * 1000, 10, 1000)
-
-/*
- * If CONFIG_PREEMPT_COUNT is disabled, in_atomic() always reports false.
- * On PREEMPT_RT the context isn't becoming atomic because it is used in an
- * interrupt handler or because a spinlock_t is acquired. This leads to
- * warnings which don't occur otherwise and therefore the check is disabled.
- */
-#if IS_ENABLED(CONFIG_DRM_I915_DEBUG) && IS_ENABLED(CONFIG_PREEMPT_COUNT) && !defined(CONFIG_PREEMPT_RT)
-# define _WAIT_FOR_ATOMIC_CHECK(ATOMIC) WARN_ON_ONCE((ATOMIC) && !in_atomic())
-#else
-# define _WAIT_FOR_ATOMIC_CHECK(ATOMIC) do { } while (0)
-#endif
-
-#define _wait_for_atomic(COND, US, ATOMIC) \
-({ \
-	int cpu, ret, timeout = (US) * 1000; \
-	u64 base; \
-	_WAIT_FOR_ATOMIC_CHECK(ATOMIC); \
-	if (!(ATOMIC)) { \
-		preempt_disable(); \
-		cpu = smp_processor_id(); \
-	} \
-	base = local_clock(); \
-	for (;;) { \
-		u64 now = local_clock(); \
-		if (!(ATOMIC)) \
-			preempt_enable(); \
-		/* Guarantee COND check prior to timeout */ \
-		barrier(); \
-		if (COND) { \
-			ret = 0; \
-			break; \
-		} \
-		if (now - base >= timeout) { \
-			ret = -ETIMEDOUT; \
-			break; \
-		} \
-		cpu_relax(); \
-		if (!(ATOMIC)) { \
-			preempt_disable(); \
-			if (unlikely(cpu != smp_processor_id())) { \
-				timeout -= now - base; \
-				cpu = smp_processor_id(); \
-				base = local_clock(); \
-			} \
-		} \
-	} \
-	ret; \
-})
-
-#define wait_for_us(COND, US) \
-({ \
-	int ret__; \
-	BUILD_BUG_ON(!__builtin_constant_p(US)); \
-	if ((US) > 10) \
-		ret__ = _wait_for((COND), (US), 10, 10); \
-	else \
-		ret__ = _wait_for_atomic((COND), (US), 0); \
-	ret__; \
-})
-
-#define wait_for_atomic_us(COND, US) \
-({ \
-	BUILD_BUG_ON(!__builtin_constant_p(US)); \
-	BUILD_BUG_ON((US) > 50000); \
-	_wait_for_atomic((COND), (US), 1); \
-})
-
-#define wait_for_atomic(COND, MS) wait_for_atomic_us((COND), (MS) * 1000)
-
-#endif /* __I915_WAIT_UTIL_H__ */
-- 
2.56.1

