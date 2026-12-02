Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B308606A337
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k43gH+SZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC981112320;
	Wed,  2 Dec 2026 15:42:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B155112317
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226141; x=1827762141;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=V36pOuF0W6CnbrVucTgC2MMYJe9oHc2YaYkdCY4k2A8=;
 b=k43gH+SZ7kua7L53swZbPISkrfGWTX/AI+/ebHgWBYDi9E3tBKhmuX9C
 LoguBUoNPl1ODEgbRMsXwGlGkZji+EG3xtR5qNg+YfZvSfqt0yVc9MY5/
 RDRypMyDAkvCVHQMZhb85O+s/47py2/jJMWM/Vkf2nUlOCaW5BRXieqGq
 +s04zNP8bOGEr4hpW50qlEtLfUNGOeplI+j+LgqftkHVfMK1vgH0yGBsH
 HjgI90XEP+r/EsbjCGkQSCBwMVR+v+04YB849MSup3TwiV6Q4/IhzPk/Y
 SuSfwqw1219qc5w6lsLXoqWSDQXhzg5Cxq/hNH1CFSZ+2AjhT3O6/zoLy A==;
X-CSE-ConnectionGUID: oLl2AN3DSrOMj9dyjdYyRQ==
X-CSE-MsgGUID: ts5V5jGDTFmGTjovAlMZ2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5071653"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5071653"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:18 -0800
X-CSE-ConnectionGUID: yxaRVR64TJutaYaDLGkglQ==
X-CSE-MsgGUID: CODnSEP7TYul4YAQFrkd5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13939684"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:15 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:15 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.51) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e/5GP8g/22j0RQyBBZm92rA0dn5/dNhJrporoXmNuUA73tlyPWQBJrVDGi6ZdfdbT7ZypXQ4Zv8DECC+/+Bgn/HwHQxyxxs9F/Xxd1Yc0CrQ4kaiMTHwjXOSuqz2UEtlwL2ofCo3VVGdUzWSJAifY+AXf46Tz9RIXr+o4oywFakYr2/GH2Pyj1lCvl26mc+ZOcVFett0nZLEpJnEBDaiq+APftRU9eLY3swyhCOrL5KVspoeGKzWMCWq3xHYrFaFnC0YTEILYZt8bjnDf9eM1sonzL1FUEQng9nJqSeI09Smk2fp7NhChh8MAYRJd5igVfiT6LEg7krPl1iYRaxicA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V36pOuF0W6CnbrVucTgC2MMYJe9oHc2YaYkdCY4k2A8=;
 b=fVhDj9IzWL8TbBhd8SNhIrYpFV7VLobJvzcXKy7Wqjak3kbdNocaawac2MJcwGwopjsCUzko3+sayX3PkKwM+EL8uKMLDHRr3owSSmL3tFWgvoscKOC4ciWv8y+65YFDHRt+S7lARcQy2CiHyjRuqgI3Bqi+kMsfXQ9TtszcELAw0ewvRaiPpW78mvCj+P7Kq770emGED1XpexG25a2biUYvqKXZzUwN0V1q4MJGuhZ6ulDr3mKgUC4l2WEmfw8ERV8Be2Mms0hWcmE+TS4z43aAVm+96ai+evreH0diFvyJI7y30KTpSRc96OqDaWgCkERK1b2ue7gTZbhJwFUKmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:12 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:12 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 11/25] drm/i915/rps: Convert wait_for()/wait_for_atomic()
 to poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:53 +0100
Message-ID: <81a2ff51b155bc0ad46f6f654e93085472eca726.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: db7aa3cd-b0a7-48ba-c530-08df508ad563
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: I5N/1IBYO8GxxPSLBCznZmvph4fknvEZSWZCjL4hyOaNN38PdU2WOUj9n7ebmtGf4VQ+ENwPGa9hTEWZ3lew6eqmVPuvbu8OgK2hmSUZJ2t5KrcZDRk7vW0R1pdJViGUWpsXRUok3WNp6iMsBbi3C08vdAx2mplt+N9ia8eanK6f/RDiXXxSBt8YHdtkX/y1vFahp4xkk1L26W/CI0egPINC0Cbz4KkZw8+A4UHoHGNSAK0lHdNIbkTwg/0T9OyA7QNtHTZMCuA0F6psox+oRn1xlxI+oX5RWWcZ8F87hL8YCOvV8GbG4XVl0uRCF5Ue6p6s8FqkrEzxaTTe4Q6qDND/u3UjvSXjJe7F5LTn9xMl8A1H+woN0cKOfy2w7U1Ro9GouuC3UmriRCOo76ytyrv0ptyijXs225LSoXo1uAENJ7HWwPRBq/IP6L93HrPAn8LpEm2C1u+mFcsBfV/BcSneiAaqh12O+HgBWLAAd/hrpzUFj3VBJ+vP0+V1dfds3Wooeym6Okab62kk3lHJSGr66wkLV2K3YDKDTpRHtBLMzWrffWR+bRfxYI3V6dulGHflarX9vrwezqEwV5CIqfo+IirPmmXrppsCMPyvA2C7ban5xTZk/VIasuBeDiaR/nQwJDKXpkptjUUmzug3dhJpUPgcbpKn5ipj6UB+NsQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dUJaUDExbW5LWVNuUUo4bG45QjFzM2xwYTdoK0pBdkdwK29SOWltUEZsdENL?=
 =?utf-8?B?UjVWMTZtSHh6Y1ZGcW5kS0NDNk81YlBGN1N2bXlpMzBPcXhEaGo1aHo3eGdp?=
 =?utf-8?B?eFFnYWpzL0pDTHNxQ1lqcWFmaWtPMENJVUJZWEc1VzhiSy92WmU3OU5aSDAv?=
 =?utf-8?B?Y25RUWx0RmozMWxSK0ZLc1ZGMy9nN0pXd0hoMnZicUtzamtyMWcyb2didmJp?=
 =?utf-8?B?MmFhSEJycENqMDFsVUFUVnZqdEhYeGQ0M1ZTU21EaXVlTUhCQ25LNUFPeE9N?=
 =?utf-8?B?b2lKdHNuYklwTllHcHE3emdOR0dtWTFnUU1zbXJZd3JzWU1tTk5qcDg1dU1K?=
 =?utf-8?B?cUhZd3RidWlEN05ReGU4dWJhUGVHWlYyS3MwUmZHVEdHQ2cvL1JkMTlqNGQw?=
 =?utf-8?B?NnVBYWZtNCtlV2dFVjdua0kwbXU4bER0THpZY0U2RUpLcGVaVGZZYy9mSTJu?=
 =?utf-8?B?MHJaYms3SVIwWGh2TkRQcThXZ1BxQWgyeWJ3Tit2Y1NIbVdMTUNFZEZCV3dN?=
 =?utf-8?B?ZHp3YmFjK21oaWx4SjBRODFQMTIyWVRGK0pzUEwrallHS3RJTk0zUDhKcmd2?=
 =?utf-8?B?SGpsdytzQ3RoZEtEMU5kdHNlakhsNmNHRkV2ODhIaVBWL1VkRmhSZStQdTBp?=
 =?utf-8?B?MnljUEFNVG5kTnRtSFk4THU0bkpmUGRvUmw1NlJnUHJnTFBvTm1vVEYvc29W?=
 =?utf-8?B?eWdlelVLVlB1N3hucXhkZ1M3Y2dabi81eGVFUlRJNnQ2dWVKUWRiRnkzVW5u?=
 =?utf-8?B?a3JyM1U2N2k3NFlBNkdRYlhyeURlWmd0OFlLbG9TdVRwNWVScFlYZlE1RUkv?=
 =?utf-8?B?R2ZKbHpjaVBDRFhVazh4UlhaZ2QxOXU3NGI2RFdIWGVOcWhtUE96VlczZ1Mr?=
 =?utf-8?B?cWZtRGRyREFKSk80S3Qwa3FQZjMzUFVETmhGeG5BZkxVeTBnaVFoS2Yrai95?=
 =?utf-8?B?dnNQUXlpb3pHY0k2bEFVSFllbEFOVVZaMnJIWTAyTEJQYWVJTk9JQjkrR3BY?=
 =?utf-8?B?bUVweUtaOTVaOExKMnlYZ0ZzSjgxUXFIZ3FVdGVCU2E3Z2JuTjYrYi8wWGlz?=
 =?utf-8?B?RlcxRTYwVk0yeXZUMzR4VW1URlkzUG9EbGtUUEpPNUdYRjNCVDlNeDZJc1R1?=
 =?utf-8?B?eVFQVVZNTUlSQ3NZckZrQUV4bzR5ZWhpRFBPdnpVVjdyQVUwK3pGZG1HcFhN?=
 =?utf-8?B?VlN6R2EzdTNOc1I4aTdZdm03K1FDSnJKei85SHJORk5TbWUzQTJOa001ZU5t?=
 =?utf-8?B?NktLYzM2K3M1d3h6aXk3MHlkSXF0em1SZ3haQTNSRUsvZFhGeVQycExEMHFE?=
 =?utf-8?B?eFM3Y0d4V3l4NGRIOVo3bHVNN1RmUXREWFVvZjFRQ0NCUDBVQ3Z3Zk45Q3pN?=
 =?utf-8?B?ZW9jWUtjMGFVL0dVNWNmcndFWHlsOENJdXNkaHRDUVVXd1lZejFpcXpXTnBy?=
 =?utf-8?B?a3Jya0VRUm5zSDNHTEZZSHhFVGZYdVpRT3JSamE3QmZxdFZGcFhvZTZDL0tT?=
 =?utf-8?B?bnp0MGtPNXdZNmNKNFdhNFJlTWtBR3JwbDI1aFlSelZjMGtVcUZINjNPbGlG?=
 =?utf-8?B?Z1B6RU40QlJub3FPOXM4MW5MSFdMOVY3MDJpYlFvSGpMdHdteDBXMzBEbFVE?=
 =?utf-8?B?dVNJWDhEVXlWU1k3amNnVzVMZ0g5VituTXk3SkZwWjIwVUhsTnVpMnQrTFBi?=
 =?utf-8?B?L2JTK1Y5L012UEU4djZST2pmMHJ1TEFkRzFZeWNFdnB4MGd6Z2Y1eU1GNzJ3?=
 =?utf-8?B?eTBqYStwenFsYXBSemR6QjVsM1B1UFlxcExFQWJ1Uy9SNXVUWWJKanhibklu?=
 =?utf-8?B?TnlSRDdMOXRvdlhYSzIrMW9DdEdPN3JwWUs1ZXQxRTFwcS9zbjU1am5RNTBm?=
 =?utf-8?B?ZmlPcGJ4ZWk2VE9kSU95WnpLYnpBME5BRE8rVEhGeUVoR0lDR1hoczV1RDU4?=
 =?utf-8?B?WHhxUm5NVDFVbmxjWlJscHFzVGJNREFXekZ2S01XZmJGL3ZXKy9tU1VMT1dz?=
 =?utf-8?B?M29yYTJCQjgvRUs4ZStVQzUwQm5ERlo4bWhnejRZZEhxTDVTVEZreG1JTEpz?=
 =?utf-8?B?Y1lsTENGQUJzb0hsRjVyL0plRmZycUxzNTJabDRwSmR4VmZ1OTVpOWJFTG5B?=
 =?utf-8?B?Q3luNDNOYnpVNmNzUXJpbGI3SjBZOHRjN0w5WWRSTVJuMHBGcDNqVEg2V3pE?=
 =?utf-8?B?U2syVGl2cEtqSkdGTEpPVW90ajdDclR4SkEyYVpxOTZkK3F0dGRtYTAwL0lF?=
 =?utf-8?B?dlhwM3FNOHNqb2l2azVpL0pDU1doQ0g3M21tYzM4VTNPcXA4WVozV0cwdDFM?=
 =?utf-8?B?ZUVESXRKQ2xkeWlFdXZqUXVtY01LSklCZUl2SzVzdHhEejI5VFYyeERjVmx3?=
 =?utf-8?Q?/Q7u+LNx+RH4bISk=3D?=
X-Exchange-RoutingPolicyChecked: RAPfpj6LXcwQMEFbPGzBvW5sSS90ZRp2liUD8OMfnkiba6baAMyjl1YlB+BYaRszp1weHB5ij6m90aqe0hZ4j5wb/YiALooCxGdt4sgnTKlpOMdZGvz45FHC2tKjjXOrw251Nz8mSd1VNdUisE6ynYwS/iRmaAg/3XHCZ6ZKF3Bu8seyYe4LU6eBwkMc878HW9fyCyg97bTApGa/t8CH9tpLUStyaysFX7OIBBbIQctDPwSUkx0kMDW2dlXIWGHxVZQwmWz7Sr/05FA8M4Kzci1PCDIKM7b1gQXXsrBH5XSqBdYhGAewnXmTdWnKlmHPdcLxBFtzy5mg9BlphZq8fw==
X-MS-Exchange-CrossTenant-Network-Message-Id: db7aa3cd-b0a7-48ba-c530-08df508ad563
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:12.6865 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zMJoNVlNrnwJoJWXPcUuMVJv7gTAF2DmlpXrTgeG2sD+56sUqcdyXLsj8eBWMnKkyb+JhQ54SOeqGyvKeJxFqBWlIKFzV/d9aJ4jVAiCFD0=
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
 drivers/gpu/drm/i915/gt/intel_rps.c    |  6 +++---
 drivers/gpu/drm/i915/gt/selftest_rps.c | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_rps.c b/drivers/gpu/drm/i915/gt/intel_rps.c
index 0f9b4f1dd3cb..77b3109481cf 100644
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
@@ -601,8 +601,8 @@ static bool gen5_rps_enable(struct intel_rps *rps)
 	rgvmodectl |= MEMMODE_SWMODE_EN;
 	intel_uncore_write(uncore, MEMMODECTL, rgvmodectl);
 
-	if (wait_for_atomic((intel_uncore_read(uncore, MEMSWCTL) &
-			     MEMCTL_CMD_STS) == 0, 10))
+	if (poll_timeout_us_atomic(, (intel_uncore_read(uncore, MEMSWCTL) &
+				     MEMCTL_CMD_STS) == 0, 1, 10 * 1000, false))
 		drm_err(&uncore->i915->drm,
 			"stuck trying to change perf mode\n");
 	mdelay(1);
diff --git a/drivers/gpu/drm/i915/gt/selftest_rps.c b/drivers/gpu/drm/i915/gt/selftest_rps.c
index be77fba2ec49..cffc59c33e55 100644
--- a/drivers/gpu/drm/i915/gt/selftest_rps.c
+++ b/drivers/gpu/drm/i915/gt/selftest_rps.c
@@ -3,6 +3,7 @@
  * Copyright © 2020 Intel Corporation
  */
 
+#include <linux/iopoll.h>
 #include <linux/pm_qos.h>
 #include <linux/sort.h>
 
@@ -189,7 +190,7 @@ static u8 rps_set_check(struct intel_rps *rps, u8 freq)
 {
 	mutex_lock(&rps->lock);
 	GEM_BUG_ON(!intel_rps_is_active(rps));
-	if (wait_for(!intel_rps_set(rps, freq), 50)) {
+	if (poll_timeout_us(, !intel_rps_set(rps, freq), 500, 50 * 1000, false)) {
 		mutex_unlock(&rps->lock);
 		return 0;
 	}
@@ -286,9 +287,8 @@ int live_rps_clock_interval(void *arg)
 		intel_uncore_write_fw(gt->uncore, GEN6_RP_CONTROL,
 				      GEN6_RP_ENABLE | GEN6_RP_UP_BUSY_AVG);
 
-		if (wait_for(intel_uncore_read_fw(gt->uncore,
-						  GEN6_RP_CUR_UP_EI),
-			     10)) {
+		if (poll_timeout_us(, intel_uncore_read_fw(gt->uncore, GEN6_RP_CUR_UP_EI),
+				    100, 10 * 1000, false)) {
 			/* Just skip the test; assume lack of HW support */
 			pr_notice("%s: rps evaluation interval not ticking\n",
 				  engine->name);
@@ -667,8 +667,8 @@ int live_rps_frequency_cs(void *arg)
 		if (err)
 			goto err_vma;
 
-		if (wait_for(intel_uncore_read(engine->uncore, CS_GPR(0)),
-			     10)) {
+		if (poll_timeout_us(, intel_uncore_read(engine->uncore, CS_GPR(0)),
+				    100, 10 * 1000, false)) {
 			pr_err("%s: timed loop did not start\n",
 			       engine->name);
 			goto err_vma;
@@ -806,7 +806,7 @@ int live_rps_frequency_srm(void *arg)
 		if (err)
 			goto err_vma;
 
-		if (wait_for(READ_ONCE(*cntr), 10)) {
+		if (poll_timeout_us(, READ_ONCE(*cntr), 100, 10 * 1000, false)) {
 			pr_err("%s: timed loop did not start\n",
 			       engine->name);
 			goto err_vma;
-- 
2.56.1

