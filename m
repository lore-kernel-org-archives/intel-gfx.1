Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1DD606A336
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GkB+C/4r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDF5E11232A;
	Wed,  2 Dec 2026 15:42:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D58C611231F
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226142; x=1827762142;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=KwLVlbNuxH/WiOgCx26e9GE+SJP5A3mr+a25J2xbxHk=;
 b=GkB+C/4ro3yG1yi8Lo3COWXv6rO4ZIokHS6hSBM5S5p48jBB8uBi+qFh
 DJh9mGPIIz8GuqMh1J/XpnxhyjYfX+k4ZCSazrewLTtFLfIDACKgnJz3q
 GnpyvUnc+2USRYAAzBqwZoFY0887FVTfw17nN1KnsH5Nr6XSB48jCH/lu
 ILeT1GTFmKrzH9W2VA2HUC55pa9qSJjCBIRagjDuL0WPz/5T4tRdBZy95
 R+WobrVV7jJE1dSjA6XbDDHdfBOIx6g9wswOI5iEOQdZGVsO8O4EGMeHf
 3Fvyx/oEjnIu7jOmZkL4F790z3BBMYUy87ApnKF0MIH8bQFiSCQxtGKRH w==;
X-CSE-ConnectionGUID: mmNIBiz3S/SR8Q8LbEw1vw==
X-CSE-MsgGUID: wlKlN0BgSvqqKH0VijsJ1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5157993"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5157993"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:21 -0800
X-CSE-ConnectionGUID: 4bcRdVhFRxSyASBQMjXfdg==
X-CSE-MsgGUID: q2M4rsTRRXGHuHXWNNm8Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13510104"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:22 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:21 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.6) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vFVanfD2ci2JsFe6bR0AIM3KleL2AiPKnYcrKqfvw3I4ByTVFuOP9UXpLidsw9R1hLq3MhNtOc0DXYEtpiqnxDyxfuGJXmEp7fl4QdycQR2hpVsaMGQ1WUaPsNrY8+20uV46mEr/4ByX3U+WfG2TeiQoO5gYv08ZFUqQw3O65XlktAXgv89Y9Fv1pZdYvyJFrmid9FSn1OrMq77cw7im8GOZqudmLQuMGe3UI6QXu2fhDBb9j6K2aAWiL2FKGEitlu860TRq/e/81bQ7XFGgwSKzTwIRHk05W+DNxAlJdbVpeAdDbr65nxuWD0HjjmTIBNiN2/r+vlOoprzdqUEglg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KwLVlbNuxH/WiOgCx26e9GE+SJP5A3mr+a25J2xbxHk=;
 b=SfJbpAsxyZSy4CfODHwnHDmzyLMrvguR0FoTDt1J7woLSsnFH/eC6uu9Gi9L81UU1eF5YiQP8fdRx6MSE9k2FU2qwnS56zdiJV7Ft765WHiY27WOVVRXsVP+xIHyIpMVZDYbs0oGZ9PBujpVDrnBmIlb46/1M+LwdZq2jyN56n8Sgh+h5eb5R+stSTYtGb2eLEpfIAToJpxuhCDqvdc5ub+HNXLqifn/mDNJrULKkxwQG2LM57Hini7ASJeTWnIRWgz2yi7AF2mxp1IbN8OBriQrzEo5Pxaq2UqDFQLM4gfHaVemoZ2oExQlHzzpY9SU/KwtS/8/sHlSXxcPYplHhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:18 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:18 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 14/25] drm/i915/gt: Convert
 wait_for_atomic_us()/wait_for() to poll_timeout_us*()
Date: Wed,  2 Dec 2026 16:40:56 +0100
Message-ID: <b89a75f9aca878db7f34ad59ee53b99160ab84a2.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 36862654-8d96-4863-9188-08df508ad8fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 2Kls6hLXUtRpanCobdYqejwJ0bkxseeCDRb9cv4ONFia+SM6BToanixMX3ap8OkDY/02d4gJ8sg5jA/jhDWLgN8jGPQsCWeuQ6tDavHtXNtwvF3kSSTClj+wxS2Ra1cnAfBoWFHEqdaaXT3h+sGTS+93WgejUrwIk2x7yr8QFJQ0aYWPpPy6Irc11SE9ZCwCcldUaLIEvJG+zVkqIOsabfzSMi8m+9lcV6Q0BYJigHDCUzs/UKIXpfsDAcwc8Ev4GQ3042re7fmhGsSDbigPRqDEI08e6LRdo0WkT+hbrOzdFmLSPRoPl+Dr8IwQoZ7iYICcB2sMy1E7LVsEiht4CK8WhnIu44cf4PjjmyT9KodspbRf99rdTVfdy0L+CNqB/erKVEW3QFm2Kg/6DUHlqmwjWTgFhdPXtSWu+/9l5enNSj7KL3aoEa5QRQ5gtgp2LtGJpmA0CyaSN1P0H626WYxGrEweXAKpt98Rm9ZyUK1IBaUfSNOGPJJGpo0mOFQWBp1IJB2y0NERGpjFaUFliZyn/dgRBBNvedfZHPk8T3i1HSZU19l0EhPTWsyMYPghYItDDsIcoySSZiRupDGgJghMMOovDOCEPgij7RpCFoIP9Ry1wp512+HM+tW8ozViq4/XfKimkT75uRf3XVNYVflMIWN9Q8wnlcsBpluZwAE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aWJqU1doK29PWTZOR0lucnZxOFBJVnovRHFKTFlzeUI5dmhiUTRVT2w0RFJW?=
 =?utf-8?B?cFlSY2ZJZm1vNFdCQ3N4R1JMbGM5cWhBa2RsZkYvTFhCRGdneXQvOVRTck93?=
 =?utf-8?B?U0hDZGlBc1RZVFFST05LU0JxWVhBZVRjcUdRNmRCa1FDQ1l4OFNTVHlVdDM0?=
 =?utf-8?B?dkhOcHp1U3pqc0VIQzRrSHE3WnNON25ta2czUCt1YmFZc04vYlZrOU5ZTW1G?=
 =?utf-8?B?SXdmdWxGcWVhOHlqVU1yd09TbCthaUZCUWxJTzFPWG0zeThIMDFEeXdWTjFU?=
 =?utf-8?B?Y0pKQXV1OFk5Q2J1cjNiRXBrM2dLZ2MrZWJ6K3c0TWdCbm1YclZ4azRqTnFR?=
 =?utf-8?B?M1lhYjJXWkJYTmV1eHUzVDJUczdZbG5uUGswUDZSbFZSSC9IN0tnVEhZUjBG?=
 =?utf-8?B?TFpnTVBLdENNOVN3OW1SbktaaktMTmNSdTBjMzVlUjZ5bHFBcm9BNENzbmw1?=
 =?utf-8?B?cFlxRnhJNk4va0dhUVZLWTVnZXhjd3JRUktKV3dMOS91T2tEOFNFaml4ejhJ?=
 =?utf-8?B?akwwVDJFZjFMU3UvcTB5cTI4bmdaTFo4TE1lVmw3U2hMNGFQK0ZGMzV6RnBV?=
 =?utf-8?B?RDZZRUlqeGhFTFVrU3dwTmQyM1FyU0tYSWpxNWFWTVNDbWZVWUd2RXlFdjQ5?=
 =?utf-8?B?NGJkM0JWVUN6bVhhK21DNTN2S3RJbGkrRmVEVmQzWTNJSUNTYm5vcHBDRU9T?=
 =?utf-8?B?eXI2RmRTdmZ1ZmV6RWloVUxKOTRuSm45eEFQeDBlU25oejVhLzB5SkJVdzRU?=
 =?utf-8?B?V2FUTTJvd1JIVEJ3eU56VHQ3NEpzNEJROElxYzRJMHF1Vm5RMFRlM0RRdnRj?=
 =?utf-8?B?ZXNtTjBqbkpMdktyZnFoNUxWeHI3TjhWQXlLaEM3akhqZEQ3L3NHcDJ1WktR?=
 =?utf-8?B?VjRqV0J0TXV3TUhhZEdDblk0c0RoaG9TWVgrdlVwV09NMG5yT3JrNEdLeVFp?=
 =?utf-8?B?bFR3c1RNQnZEVTVRYXRxTkNmL3ZJRjNoWmVjL2dsK0NDMmowNmVsbU05ajV5?=
 =?utf-8?B?cVRkMjlPYlhvMTRFNktHTHlDTnBGZ2o1VXRnNHZBd2NxcWY3YjFvaDUrcGV3?=
 =?utf-8?B?bXZtWHdZQWVYWlpGL0dyVnkyOE9nUDFTUTlENElGWk55VldSMHl1aFlVck55?=
 =?utf-8?B?aU1wS05DTUg3blcvS3JXSk4rT2RKdHpLZkxvNDJBSTZXTVdNb3RWYmFSNTho?=
 =?utf-8?B?a05HTTZZZktjREoxL0Y0Vm9Oc25KVzFONEpvQXYyMUFQam9UWXVNajJ2TVpa?=
 =?utf-8?B?WlBTalp5cDJWN1E4bDhZU2RPOEVnZ2w3bFAvcTVFRWtDU1RtTTV2YUptek5F?=
 =?utf-8?B?ZjE3dnFISmlvZlFGdVQvbzU1OTdGdmZUN2tTam4vSHltSFFyOFIvbGFGckIv?=
 =?utf-8?B?Z0hSM1IwaHVlNUo1TkM3OWcwNTc1R3l6eEV2NXVQa2tsUWxCTE5oRFZTVE5C?=
 =?utf-8?B?b3FTNGxWT3Q1d1ZhcmdCOE9KRnczZnlPY2lDVnkwaTVyejdSVUp2WC9Wc1Bo?=
 =?utf-8?B?SklLV1hRRmlSa0tmdlF0RGtmWEZPL0luZTdBbU1zNFMreDlmL3Z6S3ZkQ24y?=
 =?utf-8?B?Wjk5aUxrc1pEVllBN2FXQWN2YzRUcG5TQ1l3LzVWaWR3YjhzNlFVZE5VUHU4?=
 =?utf-8?B?L0hZb2JFUDFZeGRnT1VhbENjTEZUM0FOd1NXTEwzRXdLbXd3MjlROXh0YndW?=
 =?utf-8?B?U3M3cGtaSnJFeTA3WSs5OVJxbXBrQjRIazVlVm5LemRENTljeDNCVFNzWnVC?=
 =?utf-8?B?TVZ0WGdVbEVWaGVZRDFqSktPb1E5QXBUOUVhb2VtSlVpL3RJcHNBb2ZqeVoy?=
 =?utf-8?B?L2ZsL3YyRWlNMWppNGczVUVIZ0RzWm1rYXhycVZyVU8zUCtMYUVNZUFWV2hx?=
 =?utf-8?B?S1h4LytYdkEzK2xhYUJsWVgvS3FPTEMxbHFRVk95ZkpYMjBKSlBscUJFWEZu?=
 =?utf-8?B?VEhvN1lvcXRtTmlMb0pBQ3lhditvNUVvaWxxZDBXR0ZqNU5FM2FXMEpkZDg1?=
 =?utf-8?B?dm1Mc1VpaDJtYmx5M2lKY21raHFndjIwNWV0QnhkSVFhbGtDTE5RdVJtcFIx?=
 =?utf-8?B?MG0vcjVhOThxaHlhMWhEMzBFc3drSWUxaThnbjI4bzlvN0xsS2ltd0RhbktS?=
 =?utf-8?B?TXo4VW50NjJDSVZFTEdTamVDWEhIeENkT2pzVmJvQkl5dkFMdGQvdE5HOU94?=
 =?utf-8?B?QjZXRWJGcWhyUkF1SzYxbkMwb1V3NkxwNzUyZlFVdy9uM2syR1dvY1ovZU5J?=
 =?utf-8?B?OFQxM0lJZWI0ODNJanlTQ3AzSHJ3WVpOanpsVkZHR1MxYThJZE5vWkppMjJY?=
 =?utf-8?B?NElLUU0rNEphOFFyUGJKUGJ5SitaZUM0dXlzZGkxeXloN2dsbDZWWlRhelZP?=
 =?utf-8?Q?pxaz7QW335lTKnQ0=3D?=
X-Exchange-RoutingPolicyChecked: asnOTL3oNjXh+b9lrjd6FPMZEM4Ct08VJXXrJPNgynA/V9H5nqv/PNp05GINpw/QGGaVweEpm6k8XUdK/77A43TnAtNrfRgtyZQ8bE/iedDn0xQ84ALfqSCT6Tx0eneNKp69mUTCUQN5ni7cIJjBHi2X4HLtSlyYWXD6BDFgNuiDdhlk5bABOyHB3gaOuAuGw8L/ozfLY6YUt8r9QouUuMmqRzfDkpxXuLNN52OYqj63sRMiYtGKj/cR9uAdvRwBl23xeL1eGJk5PsPUdH0GSH56eOPq3jRuaRh20Ewt0w/FfcPcWBGIP6hnOtPYs67kHvvgAZwGzao0xLSj9VaEww==
X-MS-Exchange-CrossTenant-Network-Message-Id: 36862654-8d96-4863-9188-08df508ad8fa
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:18.7154 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BFfSIhC+hJbYdxrL3m3cNVmt7jH5fKytCfI1wL1v2dN2fAwlcduCnXyp3MltQ9AQzXO00NJBFfPZij4hNV6fWDRXwFivJirJFLfBEQBDbEg=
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

Convert wait_for_atomic_us() in wa_csb_read() and wait_for() in the
live_busywait_preempt() selftest to poll_timeout_us*().

poll_timeout_us_atomic() has no clock and only charges its udelay()
against the timeout, so use a 1us delay in wa_csb_read(). The poll only
reads memory, so the 10us budget stays accurate, but a stale entry can
be noticed up to 1us later.

poll_timeout_us() only takes a fixed interval, so the selftest polls
every 100us (1% of its 10 ms timeout) instead of backing off from 10us.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_execlists_submission.c | 7 +++++--
 drivers/gpu/drm/i915/gt/selftest_execlists.c         | 3 ++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_execlists_submission.c b/drivers/gpu/drm/i915/gt/intel_execlists_submission.c
index 841f71932675..c97ca59225a7 100644
--- a/drivers/gpu/drm/i915/gt/intel_execlists_submission.c
+++ b/drivers/gpu/drm/i915/gt/intel_execlists_submission.c
@@ -108,6 +108,7 @@
  */
 
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
 #include <linux/string_helpers.h>
 
 #include <drm/drm_print.h>
@@ -119,7 +120,6 @@
 #include "i915_timer_util.h"
 #include "i915_trace.h"
 #include "i915_vgpu.h"
-#include "i915_wait_util.h"
 #include "intel_breadcrumbs.h"
 #include "intel_context.h"
 #include "intel_engine_heartbeat.h"
@@ -1742,6 +1742,7 @@ static noinline u64
 wa_csb_read(const struct intel_engine_cs *engine, u64 * const csb)
 {
 	u64 entry;
+	int ret;
 
 	/*
 	 * Reading from the HWSP has one particular advantage: we can detect
@@ -1753,7 +1754,9 @@ wa_csb_read(const struct intel_engine_cs *engine, u64 * const csb)
 	 * tgl,dg1:HSDES#22011327657
 	 */
 	preempt_disable();
-	if (wait_for_atomic_us((entry = READ_ONCE(*csb)) != -1, 10)) {
+	ret = poll_timeout_us_atomic(entry = READ_ONCE(*csb), entry != -1,
+				     1, 10, false);
+	if (ret) {
 		int idx = csb - engine->execlists.csb_status;
 		int status;
 
diff --git a/drivers/gpu/drm/i915/gt/selftest_execlists.c b/drivers/gpu/drm/i915/gt/selftest_execlists.c
index 21e5ed9f72a3..c693c4c2f169 100644
--- a/drivers/gpu/drm/i915/gt/selftest_execlists.c
+++ b/drivers/gpu/drm/i915/gt/selftest_execlists.c
@@ -3,6 +3,7 @@
  * Copyright © 2018 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/prime_numbers.h>
 
 #include <drm/drm_print.h>
@@ -1639,7 +1640,7 @@ static int live_busywait_preempt(void *arg)
 		i915_request_get(lo);
 		i915_request_add(lo);
 
-		if (wait_for(READ_ONCE(*map), 10)) {
+		if (poll_timeout_us(, READ_ONCE(*map), 100, 10 * 1000, false)) {
 			i915_request_put(lo);
 			err = -ETIMEDOUT;
 			goto err_vma;
-- 
2.56.1

