Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEF8606A32F
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sq1oQaDI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CD7810F313;
	Mon,  7 Dec 2026 12:33:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 359E910F2F4
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646817; x=1828182817;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UjB9XtPzXxofyUtTS+dMUFKFvLq9+y+uPGgYNVKxeN4=;
 b=Sq1oQaDIZw8MfaD4qYUvlEni1OZrdT86jO9XunitXb7gp1G3sVbIoSj9
 CdqF5LHx+7cbkw+lyMqzSP01M3oOAXvO/N5oOxYuxEyeFRd5Jc9EDzlkl
 6YlsqB1ydMM2+YRJxCh/1sQGhcOIffv25jk3btlIfs0G2BZ8BNGE4+M9g
 9nuR5KMWsxShT/OkMNxNJpZKGj/nakNdf18H5P8DtItLO4MwLRQWCZH1h
 HzwrsrnLHTcEJJhF5LqVyl/OIwTyJV8DVkVJ2JxP2c9G8DxZqKyI4CMoD
 Ze5ExeGTmyiqLhW+GR3qP6/MJKzllCSaLxFrz3ByPUUg39oJI7lvMyYqw g==;
X-CSE-ConnectionGUID: u7aLOLTjSGugT//auuRhUg==
X-CSE-MsgGUID: oC3mgOTZTQCFk3zaPv2KLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630286"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630286"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:36 -0800
X-CSE-ConnectionGUID: 410H5zEtRtKPB2rgHwETug==
X-CSE-MsgGUID: dJYIn/N5Tx6YCNYGAhsqVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937086"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:36 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ONCWy3rxl4qEZxI+9FrZhS5fUlDKqJWidZCm+sZGNGwA9wAqn2PgGn2oqoD8qFqTBi8oraYCRKgLepuTxa850OJCO1i2zVFmZk6lgphv1yBau4YhxrF4w2TkqqmVh9XNaXFV8M5j3RYdwALREjDUwRR5+nIFWPhD4tkNQfql9vxuI07pWYMckUCP0HjHw692l7SVXKaZ7NFsQJNduEcdwFqvLPV6ovxK3XBMJlEJsitywtxJlcmiWjk8gUVA6LSJAYSYkLITZ7wN9ThtM5Tc2mXFEVilH6GwxEWmpQBoR1NkjFYEP8G9pu5koxfvcben2tIsQOvHM2fPY1cqsAwh9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UjB9XtPzXxofyUtTS+dMUFKFvLq9+y+uPGgYNVKxeN4=;
 b=HGyHYHmdJRwIZwEW+htWPyCTMycWqV5t7fP9om3qIb3ugo1wKZSxJqrlp22FizO4QGKlr2y1dBW45XoWcp+TxpMY5EfWHP9sfYI599lm9vNerFTecSFziYfQ4OS7L+7rzX2eEQtR8+4gvmfVgxjEXpdWFm7zYn+ddaXp1OAtosoirVcpDJ7QRNiCmRjg6xNVeGy1XBkRuDkfjN23GqxxYCDMQXbV1yuILfbEV2Yhkdl6k97dgeOuL5UHQiLwMugalZCG3O/YuJLZbMMkjvsHCaCgcJlXLGdk5/rgeElf+LIt9dNqZKrH12TXxLQNYIv5bcHc0rF+v9mf3o7T5CeEDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:26 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:26 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 14/25] drm/i915/gt: Convert
 wait_for_atomic_us()/wait_for() to poll_timeout_us*()
Date: Mon,  7 Dec 2026 13:32:42 +0100
Message-ID: <d969f16ac28f1abe528364f2827d5cb276ce617d.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: fe10cbc2-b7c2-46ee-9948-08df545e4a8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: u8cCgi4mgYE7PZtkvKC89W9pvdZzXS7BBpARY1pF/bfBJKlmcj25cZ4rneCAIyA7Rbj4VusHEwpxG+wd8hHdrl9o9tnwc+ek5xBPGOpOPLFCvt0S3gxlGNLy94jU3+sfZ7yHpujmE6DQNUaVGaQ5Aol38+DUt+vVBD41sIHupuzMH2zdm1Zpy+AEhSgrSBVfjPoRTBuIA6g59ZuAiBMWl1oIxazg4yzqexYXXA+Je4Xf/QGlZq8LmWhP/3PWZDuSyFjT9DLJXrVYYYZcJlrclmc7tyIRhaGhHEnJG2N0xNaYzyfMeFZ+YLs5QL5/RjroCd43TywgY/LSzv4BwXCD9fFRnm9mFfEpgY0gRCnbPB5EVyZ0jfmI4bjb1iImWDnfb41FqUNbS6FxKde1f3yecwwZyA7sdRPMWf1+y3tWMjAop58Znkn9A0qOjhfcyPZJyE4jHdKDReLBRCAU5F6n3ElZLydKM17NaEVz37SxeKEogytG6KgG0NZ/0QnGkzKnz0HpPgbcUq+cYTFBA1veqAViZ9Zp4rbNqkDsN3IWS6M9v1lo947d4K/UAWsFJ6k2c5Na0MDr+W+i42m5rCbmjkktLNPIQ0a8NE3a2vIln2WhQK01A0lTQTaCrmpJIk5rYIjvah6pNcWxTE04LHWPIsWjTtYWCYoqMZXfoU28EBk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cE9YQmRXZ01WYjd0Ym9BMHJwY0M0ekhaTzljcU9kK0pzT2ZKMS9QdFlFaW1G?=
 =?utf-8?B?OVNTdFhBR3VQT2F4WWt0YWFqcERDNjdMTEpuVGdva3FRQ1llTXRjcU5NQTRi?=
 =?utf-8?B?c2xjaGJnK2ZCTjkrWjc5cG54THdQZjl6LzR1MWozZlVhZ1pKUngrVHQ1YStT?=
 =?utf-8?B?aEs0QU10UXlOaTVLS0lXYjM3Y0hmempHclVLWGVnb3MzTCtKQlhoN0xyWUY4?=
 =?utf-8?B?Sm5qbkpMSjRQM0EyeDZpMytacGJyaEQzZE1IV2dnNjBvWkdPOTFiMVdOVjJ0?=
 =?utf-8?B?dVNMaE9DVmRPb1VHb1J3NHY2Qk80b2l2R0lpMWhzSTFuNlp5UkZrb1l6ZkVj?=
 =?utf-8?B?TTRsRHRqc3U0MXRGLzVacmd3WWs4WTRuSjJuTHFEc1pDa3RwR3ZOYWprYk9Q?=
 =?utf-8?B?OE5LMi9YRWJ6R3JlOS9KbENXcVJ4S3FFK1FJUzhmZHI5N0NHOW5nb2dCWW1G?=
 =?utf-8?B?aXorSm1CMWNPbkdteEgyWWNBRlhONWRlcC9rdmZ1VDNyWWVYSVRLdnl1TCtn?=
 =?utf-8?B?am5HQVUzSnYrV01iUjU1NWFRS0UzeGR2NVhUQitpS291M2h0UlVOS1VyMXlU?=
 =?utf-8?B?cGZGTG5wRFBWZk95RVk5ZUIrQWxGS1R5MFVVSmxFejVBVWVJcDhaYm5TbkZN?=
 =?utf-8?B?amlObFVKV29JYU5uZG9XMDlVaCtqYnd5M1pGWmxYUHBnV09yVHB6V2hIN29Z?=
 =?utf-8?B?NVpCaGJEL0pGTU1nK094aiswdUhaNDZMVEJSOFYvYXBHUXhwNFM0bWIzTHlT?=
 =?utf-8?B?cFRGRFo3ZGU1WnZYbCtrRDJYYWlZOTdsb2o1bnlrQ1EyMXZPYTg4YUFYeElo?=
 =?utf-8?B?RllKbXB6THpLbDNXRkdxOHlHSWJhOHFtWWZINWVMNUh6RjBnZ0FXZ2gyS3dC?=
 =?utf-8?B?RGNTd0VWOWVObWdvZ3lSb1AwWnNvRUdITnIzTXJVcGw5UmZFZjFmU3R0N09v?=
 =?utf-8?B?bnlrcmdaRGMrK0dFYU5BaWVnNURSa3BQMmZ2a1lZd2p0Yk9oODQvRGpPWkE0?=
 =?utf-8?B?RzNnNzJndno3eldDLyswNmYzNnFBeENwRUhUVWNHSTBqY3dDWmVhMWxVaHN0?=
 =?utf-8?B?aVRXRENzYml1UXBpampVOVJaQ0JCbUpwZThVQ1B0Q1V5Rkw0ZG8wVFN4Mmc0?=
 =?utf-8?B?Y2lMV0c1Zkg2THRKbnpKT3E1djFYenYyazcyTFgxMnR0RTdhait2cVY0T3J2?=
 =?utf-8?B?OXZPc1RJdFBCblBEaVNLSnY1TlREbTZ5bVd4RVpHUlFVOVBDRDJTbXBNaERJ?=
 =?utf-8?B?UmVqMVo0RWp2S2E0WjIwUEdsNFJmUkxzN3B0Skk4NW5ZT3hSSEZEVWYya1Bv?=
 =?utf-8?B?MDVSUjJBZHZkczJSVzBGaVJFTmhiWlBuSUJRd3FCTzdmZHRWMVZOZk5NOHAx?=
 =?utf-8?B?MEJGTlJWL20wdTJjSW0yZUhRbzNSY1FSaE1NOFRBaXBIMlh4Vk1OUVBlS0Rm?=
 =?utf-8?B?U0ZwNVo1WklYc3czc09YbzllWUQ2eG5iRTMyZWdvZFgrR1AyNnJGc0w2ZE9W?=
 =?utf-8?B?WXF2ZXJGb3BEazBWdW9SVTZENkZWTVNyQ244UHFXSlhWTytMejlUeFpUa2g2?=
 =?utf-8?B?RDdzWmtDMnhpN3djbzRwM3JBOFdmaHVNR0F3T2FmVFhqS3Mzb1dmR2RqQVdv?=
 =?utf-8?B?eURmT1Z3aGZJaTkwS3RMOGR0Tms3Rlg3OGJWdGgwclRxd3ZhMmtRRUd6VkFu?=
 =?utf-8?B?bTFaOGMzeFIzSitvSmd1WHV3b2IrMzM0N0ZvTGczbDkyclkxQTdNVXQyTzU0?=
 =?utf-8?B?cXNPVlJlbTdGRGttNVo0L1NnQzFTSmUzeW1ROHFxaEsyRGcydG1CSzB4bGNO?=
 =?utf-8?B?MXRwcWhJeGREWU9FVHo3Nm9kOTVmcXU3eFIxOUhGaXNiRjJNemNoa2huTXNq?=
 =?utf-8?B?aFJWUFUyT0g4TFA2VG5ZdWFVSTJNdmJwclFUaXV2dUtiQmFFTkdtYWl2cjZt?=
 =?utf-8?B?MUlZdjZFM2owempud1R5Z21XVnk4TzUvZjFyL0tCeDhKZjVGWnV5a1AwS0hB?=
 =?utf-8?B?Z3lBUEQ1YWZOaWM1K0E3LzQ5QnNpQ1N6NEpKcXZEMmxEQml2NGViWWI2SzUr?=
 =?utf-8?B?VjdyL01JdUNzaHJyQUI0ZjlBb1FBdUFSRk5SYTVocSswOHF1V0JpMGxYVHgx?=
 =?utf-8?B?Q1R6S2QyTDVreS9SSHBrK3ZhYWxyL3dxS09hYnNVaXo1K0RTcWZzd25aamlS?=
 =?utf-8?B?TTZ2RGhQWlNWd1BFcXBITmhNRkFYVkwrWjJwUWIvbEo1NHAxdUlSMFVUVHds?=
 =?utf-8?B?VC9mbGlTRFVJeGJhTUREVCtDeDRWb1pxUmRtb3RobCsydThjNmZ0T2hsRXNy?=
 =?utf-8?B?WFhlMmhhRVF3V2wxOG1rditPdFZOcXVTc0phcEdLSExkSnZsbUZwNjU1eHRk?=
 =?utf-8?Q?dk5HtZPIc2i6q3Tk=3D?=
X-Exchange-RoutingPolicyChecked: XibIj6fVZR37WQb2lbg7fLL/LvvA2qg+CHGy3gdtAYtyaW0xP7IfGV6n+ai+lrRSMglLgqiN3Ma/5MqJ5MSUv/sA/z0/IZN0ghHXB6QvdX/BNtJ9MNHRBUxupkEY0xmtruvmj9P/e+fbUFQ80EZsF2vM914CtmGCuaBITYDULTZiVC55k00CxIEywS3+6do/lJY17+Q1O2861tJizX2Qza2Bcty3oGUtXGkjkuedsvY3hq+141D+8Ie34WmrE/v3DlVLw16pdr6LxU+8Z/2BQH4htsgIJ0pYRFtxbfVSpQb7XTyiNY+lGQp5Mo7ld3WV+UTgPxwJFBBClzqhysusXg==
X-MS-Exchange-CrossTenant-Network-Message-Id: fe10cbc2-b7c2-46ee-9948-08df545e4a8b
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:26.5448 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3mtShTx5YhpByewiCYLMAdoeL1x1Q9grKMRFq3jglziEGOsPnRNnkUTcHhRA/DUGPfl5pNabFxdituwOra0H53IElV+I6bJjbFPgtlFGG8A=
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
 drivers/gpu/drm/i915/gt/selftest_execlists.c         | 6 ++++--
 2 files changed, 9 insertions(+), 4 deletions(-)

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
index 21e5ed9f72a3..99e58ec390e4 100644
--- a/drivers/gpu/drm/i915/gt/selftest_execlists.c
+++ b/drivers/gpu/drm/i915/gt/selftest_execlists.c
@@ -3,6 +3,7 @@
  * Copyright © 2018 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/prime_numbers.h>
 
 #include <drm/drm_print.h>
@@ -1533,7 +1534,7 @@ static int live_busywait_preempt(void *arg)
 	struct drm_i915_gem_object *obj;
 	struct i915_vma *vma;
 	enum intel_engine_id id;
-	u32 *map;
+	u32 *map, val;
 	int err;
 
 	/*
@@ -1639,7 +1640,8 @@ static int live_busywait_preempt(void *arg)
 		i915_request_get(lo);
 		i915_request_add(lo);
 
-		if (wait_for(READ_ONCE(*map), 10)) {
+		if (poll_timeout_us(val = READ_ONCE(*map), val,
+				    100, 10 * 1000, false)) {
 			i915_request_put(lo);
 			err = -ETIMEDOUT;
 			goto err_vma;
-- 
2.56.1

