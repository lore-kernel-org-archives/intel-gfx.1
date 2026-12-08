Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2676606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRhE5fHc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F12510FA0D;
	Tue,  8 Dec 2026 11:59:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B570C10F9F3
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731153; x=1828267153;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=GAJ1vz+7XmoL6/Y4Xs4srqP4TRS72qmxy0FHXeXR6uo=;
 b=NRhE5fHcBXc4Z5d7x+tNS+E/4ZlUjcI4xdvgLDLfQA813AujMrRvwQ+3
 +YDPEba6PiMwK/uifZTrFiETeK/JMVOkGkVZ7MgCsAmPKDCEzizctGq4c
 HRaEFUwPlzkZi1TPg2EXGvs6dgdnPKxnjUPGgDQ5aeakyNn2Omh5FjFKY
 lsepHMyghGEz92hDwoDmTggT4s2Cc+FOi0kP/etX9nTdXA0HTU52/Qgbf
 7P3ucN5TFeIDOY28taDMzPMhg8c9eZr30t8YLIBXDRJ6dcomzRBzDHd1h
 kzuaXNnkgwQkhDAB0JWW5y8MFrrIe4/Wopk1mcOIGHLf3LL4W5sxsYL5z A==;
X-CSE-ConnectionGUID: bpRmljYPTQ+hiK/d/5OKhQ==
X-CSE-MsgGUID: eUpBM0tlSgOKrVpLIpJa7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582273"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582273"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:13 -0800
X-CSE-ConnectionGUID: W1/mze4kSvu57Z4rBvfGYQ==
X-CSE-MsgGUID: gAAg6tadRlSYIzcwiYKRyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557518"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:12 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:11 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mDO15/b4Rl+Jj4FOiZkG80oBpSrAMt4joCx/NJHTOP8ehwYAL269luj8cPshgqs8fYfgl4mJarQY9BQUI9l6iFlrZhZMlQO4s/7QbHbN57htSlWB39J/vEmtrKAgJ976OdYDFrPjt6CDGUgvzg4IQ4DKvv4GuUT50O8tQ8R1UmdqwDgYBOUNNWmVKgH7eSNNmlHxHhItFYG8dpac8MVjj8TI6PMF8Dk2wwcjR9e/Ry5mIN8hPvKl3bmlljAlG/n6KE6yqzO1KJU1DVehGOVYH3S6ogqCmmkOV7AtFpPMKfNa9a2owzDGJlVejmSGm0PEiEA5aFZLskjfjcstaS+XQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GAJ1vz+7XmoL6/Y4Xs4srqP4TRS72qmxy0FHXeXR6uo=;
 b=rspzWKoDT6KsWgztCkW8ILUeRJCP1hV5NH3ieVVH7Y0WAncoJWhqnysYTWcN3y4SB0XDEG1jEbDEbOEnAfgpOmULkhINYDam3rCcag2p8OeSukzy6nmrFyAwTLFikLyjii6/Qi9vHLZvb8RMhDqWkMzl+uaDUoXg0WNPbCzWAswqnpUem8Np6Ix6NRR/PUOTKOqpH/A4iDRm3GNx73rXoLUYYZ1ydbFd5UlJDpBcUVu27aZUIRatIcsUiDWEpzp0dTFCdroQff82adKobSImHVA+cxj0Ji62hYxljjZCWxbix85tNRobBZoqbHoon5ZwXO5YDBQBUjVIUKtJii6qDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:09 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:09 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 16/25] drm/i915/gt: Convert pte_tlbinv() selftest wait
 to poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:32 +0100
Message-ID: <d04d942d535fb0d0fae7296820b9f1125166ec41.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 54cf38cf-3ea1-4dde-6825-08df5522aae3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|3023799007|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: waLNEP0nkqWWfrSAaON99fS0LahoAoAUwHGO+Gz3w4ys8xsS5PkzHyYn99HgQcSA944n9J0keflDzkkx5ygg0XaEOUsfTb3y8phqU55EFoyKSsBdKkI/HG8GxEoFWxamuk01IJZKEfHuJXwCiAj8y72VtycA7i9/TG41UXNcVXkFWIxQ3oUdETuNdYZ26lNy52twvBGcxqVxB8jBWeF/g6PkZsIeZRZVe+20sjHFAr0mREIqEKpHET0NLGUHfRs0/kbj0OCPSOAmzMWobYkHfotTRLddroWSb6xFaoqkzOwhl+1vZWRdsgG3rU5jq5scWVSt6UyKsWJb/I1tZDQtlTsSNdlNJ3DjtB8SWLDO0LCV2RyJdaUESGnYppyX43v+79TPxGdpgi8otxX89+bfGoLhlu4Dq51xkgz0K28ldqUlleb8ntC6CwLPnsv30JM4WyYGklBzWoo4Y8+D4WlMK7CD0g7O+nkIxiVRzSA8yypo4MAly54TBVXd/yN8PuKE+kQzuKKfsh6TKmgR/eHT2CKldJKNWGzri7NBCeHItBBgTVOYzDk3Mdtf5Ji59HHaaZaMCJYUFI+yd5rG744HcMPV56Z9HHhbruPejR02mo+fg0Rp5WcNduDBsu0ZnAW38wyVewv+N0UFL459I/RG0g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(3023799007)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0ZCYktCMStVWUhtblcyRXJDMmxVRlByWXFEY3VUdmNkUGppQUloeXNUZzdr?=
 =?utf-8?B?WFYycHJ1RnJaZ3d5Nll2bnphRDgvWTV4eTQ3WmJhc0ZFb1ZoS1owMDE4Z0Yw?=
 =?utf-8?B?UldrdFRsU1VncDF3cUh4QkRJbnlGS3NrUlIvODJoSW9MZm50SGF5dmtHeHIy?=
 =?utf-8?B?NXlwR0FVQzBIdE5VRnhkYVdabVNhZnJkK2hFdy9wWDZ3M1VmZHpZNjljNFdS?=
 =?utf-8?B?NjA3bzU0cmFBTmZYc1JQb2lVNUpJcG03aCtsbEpvaEpBOFFaWEZ2YlF3MVJm?=
 =?utf-8?B?ZGEzdnZueFlUeG5JSGh6RWtxQkhIcGZGcHFCYWo3OE9maEFHN2hiU0JTbnVz?=
 =?utf-8?B?ZlF4UHl4S295N1ptUDJDWXNrbU5iTjRwMXRXU2VqOThaWG50TGs1NURZWFB5?=
 =?utf-8?B?aHJPS2VXNHZDU043cVVEeHdySm16eUpaRC8wL3R4QnQyN0RMOFRBZjN2T3Ro?=
 =?utf-8?B?TGZ3MG9SanVLdkVwT0VFZml5VE9GYnFmU0xzTGh5L0hrUlh4NGVROEhDM1d2?=
 =?utf-8?B?WW9MVHFmbzBFdVVXOVJpZXoyQmprend0Z2lEa25JNGw1bytDTHpBbzJ3Q2xv?=
 =?utf-8?B?Vzh5QUFheXhWYTJFRERvLzhOSlRVeDFjVk5HQ2NBRjdwalM0Z3BMd290L2Zr?=
 =?utf-8?B?U0RUYXpXdjZQZG1xVFRqY2JFRDdqTzlsWHA0WUVqbHN4eUtsZ1pXNUVJb0RB?=
 =?utf-8?B?VHpBMEVrUXhJc1ViNld1M0kvbWs2RHZyWVEybi9TMFdqRFc2R1E1SEZwYWFk?=
 =?utf-8?B?WkxKdXVITzlLYnZXUXA2VVQvWllzUU5EQVFWOXk2eWhCSGZhcmRBR0xxVXpP?=
 =?utf-8?B?RFJJZkNBNjREcXc0cXc4SWY0ZzU5S3MwOTlNWkRoaGtiUXRnbDFBSTBtbWV0?=
 =?utf-8?B?em1EcW16WWpZbjNTci9kMC8rUzU3LzdJWlpzNjhyNDNIWUpETjdwdlVSaUxM?=
 =?utf-8?B?YTFwdFZSNDFWQ1ZXTzBacmx5NU5BMUc2RlhJalFsSEpuTHF6YThNc0g1QjVC?=
 =?utf-8?B?ZllTSXRSSFY0Y2taMzduSlpJbnRib2dIQ09RK2JUaGgyT0JyWTFkN1BxNUhT?=
 =?utf-8?B?QklYcXhERXFUQ3pQU21WajhDeC9MNW9UZTc4TUl1WVFzcEMxOVk0UStBT3U0?=
 =?utf-8?B?QWJLOURtdnU2STZNd1FKS3BvR1lRWVUyekZFUHdKUmxCR29vTmZVV3hFc3RT?=
 =?utf-8?B?aWhPRFZXWXh4L05HVWRERVppYTg1TTEycGJuaUN3T0dKbHA4NVI3MmRJbTJl?=
 =?utf-8?B?NytVUzFrYmo4bjNIU3ZFdlduMFdmQnRrOWc2L1pZYzhkTGhDV1ROTDFERCtw?=
 =?utf-8?B?UGNWR3dnczF6Q3BwQnhIcU1XaGpwOEt5NTM2cnBmTFYyaW1ta1VlM1ZIcldh?=
 =?utf-8?B?bHlrZEFsaklFUk5vN083VmJjV0xGVjVhejBicFJrUHlWa0FGcE5BakRuaGYw?=
 =?utf-8?B?cDZPbm4yRnZrVU9WZjcrcFVybTErakNwcXBhc3R2V2RpMU9scjNBNXJHWE15?=
 =?utf-8?B?ZmVVYkdteXBWMzFxQ01raWdXVWhSQmw5YTNWVDBKaDBMcTU1TzhBVUFZQ0ht?=
 =?utf-8?B?U3FuQ0NtenZEbzFtMXd3NzZXbEpBVndidXRGb3ByTWZQdHRHbTdrUElOZFlz?=
 =?utf-8?B?M2M3cDhPYjFOVDk2NVkyMUZSZVJsNUNCMFhqUkpYN2xIV1Jza3JFbDk4RUxj?=
 =?utf-8?B?UXlVTmVURy9Tb0loUVVTNFZ3OW9xdFc4amZEekZoMDF6eWVzWHhNL2ZNZ3cz?=
 =?utf-8?B?SlpXRU9vYVVyWW44RWVKd00rdHF6OEk2TmJESUFSOUtld1A5S0Nwa3V0ckxw?=
 =?utf-8?B?SjVpTVBoMFIrUGFRRGIyR3g4eFRtWktuRFJha3FENllrdEs4d1pqdzJzK2l4?=
 =?utf-8?B?S2dnSDNxeEtGUnBjTWN0aXV5bGFDbS96RlJXQnZqV1ZUZ25LVWM4dEhWS0t1?=
 =?utf-8?B?OXV0TDkvVW1INlhXU0l1Rm9xWnF6ODY4a0UvU3pKdmk5UUl3cmJGbE9HZTdp?=
 =?utf-8?B?YWgyeUpFRDZtSjBuR3JNQm1YZmZhWXR6ZC91QmlDWHIxdk1WWmJVY3hYcnRi?=
 =?utf-8?B?aENndU12QnZLem13blc1UkMvSEJDODJLTEsxeS8zazhaNG01TWNoY05HRmk3?=
 =?utf-8?B?bnp1blU5UDkxbmtDdU9mbVVWMlFPYWRmNTZvRnd3Z2oxOFl5YjBERG5naDNJ?=
 =?utf-8?B?SWxBbWxDaGpPVmg1NGNTdVRCb0lta2J4SmFDRE04b1V1RllkTTNEbFlaUmVB?=
 =?utf-8?B?OG13Z3kwQ2NJYVhCSncvNURXQ253SXpJZGJVSTlCTXdXYTNBNnBwR1FrY2pr?=
 =?utf-8?B?RWtVdE52M3BTVERHUXA0MElCWCtTMFJMdWhJVDRMZ3kyRncvbmZGZGtuUVRH?=
 =?utf-8?Q?02xcHOPamHw1FDAA=3D?=
X-Exchange-RoutingPolicyChecked: UbSttjXvdfsC+L+n9bhfAUAOAVsYLJj5JkNbYlS2fR9jtTIWwx3ym1OotUUUH2seB6nJ6TCmtys0LBBEcdbtAHg40bl2lk4W5OMmZji+07OMSW/WEmMsgOHwa2E2RTPztqHTWXwN3Os1KqZxf/t9YrkkXu0kpGe3n4hakRhybkA98b44byHlKak+3Nk3EJDoj3893G+KuQKLHtwZbxY7wfEEv519oeWYUZgfImpmrehA0qzB9g2l23wo4WoO9+goODVL0YUMfPPfxvoxWSiSmplOwTm6C/lSdxspnp8Z0bMQvZHg6Gse7a/OFWW+rnkRCjthjVZPpealt4U/eRpHjw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 54cf38cf-3ea1-4dde-6825-08df5522aae3
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:09.5429 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Nha1ACTrwX5HQUAMPUCOiUK+2j+0Kqs210L9YikQRnYZOheHsnKeeRKJroqJ3h4Rt7uBMW5vUTnLw2DXGebsC8XVnkL0OBRjooyN1+GeqzY=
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

Convert the wait_for() in the pte_tlbinv() selftest to
poll_timeout_us(). poll_timeout_us() only takes a fixed interval, so
poll every 1000us instead of backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/selftest_tlb.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/selftest_tlb.c b/drivers/gpu/drm/i915/gt/selftest_tlb.c
index a5184f09d1de..e8db689201ec 100644
--- a/drivers/gpu/drm/i915/gt/selftest_tlb.c
+++ b/drivers/gpu/drm/i915/gt/selftest_tlb.c
@@ -3,6 +3,8 @@
  * Copyright © 2022 Intel Corporation
  */
 
+#include <linux/iopoll.h>
+
 #include "gem/i915_gem_internal.h"
 #include "gem/i915_gem_lmem.h"
 #include "gem/i915_gem_region.h"
@@ -10,7 +12,6 @@
 #include "gen8_engine_cs.h"
 #include "i915_gem_ww.h"
 #include "i915_selftest.h"
-#include "i915_wait_util.h"
 #include "intel_context.h"
 #include "intel_engine_regs.h"
 #include "intel_gpu_commands.h"
@@ -43,6 +44,7 @@ pte_tlbinv(struct intel_context *ce,
 	struct drm_mm_node vb_node;
 	struct i915_request *rq;
 	struct i915_vma *vma;
+	bool completed;
 	u64 addr;
 	int err;
 	u32 *cs;
@@ -170,7 +172,8 @@ pte_tlbinv(struct intel_context *ce,
 		/* Flush the PTE update to concurrent HW */
 		tlbinv(ce->vm, addr & -length, length);
 
-		if (wait_for(i915_request_completed(rq), HZ / 2)) {
+		if (poll_timeout_us(completed = i915_request_completed(rq), completed,
+				    1000, (HZ / 2) * 1000, false)) {
 			pr_err("%s: Request did not complete; the COND_BBE did not read the updated PTE\n",
 			       ce->engine->name);
 			err = -EINVAL;
-- 
2.56.1

