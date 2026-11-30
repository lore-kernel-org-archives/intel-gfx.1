Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD03B606A31A
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 22:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YAIPu7rX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 439E310F4E6;
	Mon, 30 Nov 2026 22:47:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 676EF10F52F
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 22:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796078872; x=1827614872;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Efs0Znk0sWA4sSVhlCYg3UAKH9xZ8uFt44Rfz/RHKKI=;
 b=YAIPu7rXckXF5bpOff3+Z8wpa8yhCNb78w8dFWQKmiK9WtRjYNhjZ49S
 ignpure7Q/WptnWItJXohadYrUBN6IYTencT8t+tUuVLk3SZu6rjP3cpY
 lRp++e94Sc99KLHHig4K3wcamFneZ53OFSvfMtfy40AVRCOcWGaY2gY5t
 nqWLYLTeQ61capBu7GqtJ2hzz/oCM9XUfTXY2/TboObhRhJx5TUxojMl3
 jZauiYEpDSDmAf7RooRxHMkYo5Zl14YU3WXCbvOvY7V0C1KWdwT/mKGy7
 JQwnMOE/vi7WnuPAdhs3pIGTCLWlA7jynGBx3NvUrhixTbXMbQgwryNlj g==;
X-CSE-ConnectionGUID: zNXgbm6fTO6r0YXZglXviw==
X-CSE-MsgGUID: 9awinmRMTnWZsMVVxoPPsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4932490"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4932490"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:47:51 -0800
X-CSE-ConnectionGUID: lXo8HJ+CTCG0DIQ28MFfWA==
X-CSE-MsgGUID: gMzwhEP+QxC/2yoRX9vePQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12888160"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:47:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:47:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:47:50 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:47:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HTj7aYDVowHqML4cIdMF/tJM9gHpDX3FL1qNmgdgWxROypVxla+Pl7nzAdyzrim4ygfP/w5jn9CbydLg6FgwgNf/xpC9ligsqUp2nJ2sHqh4HAbGOjdtT1e0TYJ8dQ4vDYMVq0iSc3UtW7Gbzug/bkgeH5ywTgMz88VRbqu0MGn7CDQpY62pTZqfLY9VDq5XssKmftcJm88Z6HlNMfqC3/IWMfqjnBJwio1x4ylWURcBbTmYM9cecgbaG/pbn2w7l0NY/wY+nDkzv5eSAxOtP2MF+XSvFAD40t0YRqMdQn8GF50Hyojq41QsbWKfPIVlEGamYxlRPu+N67j7dwuvUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Efs0Znk0sWA4sSVhlCYg3UAKH9xZ8uFt44Rfz/RHKKI=;
 b=HP0QeNk+KNU8rF3FqjIscXNCUO+beOwIgMzmtcOuOg7PVhqk87r30fbiztES73QQmgzPQLrY9xa38KgxO9yDmpxCsGWB1+myhDJLncxTP1ZO2TScoVBwCBDCbPj2bZl5aP6LkYmt8tcOs2TRbVOHTkXsrnCPsevU8yoaEE0zEDsjeV+ohtoyd7p+yZ3rCqLfspURvHVr3r7vR113nt5cel4x+llZbRxvABB8Eeu89Lu5afeE2lqHJ4GMlZX8N/FNJOEMi+SRYSLs+KNrKBfvnUgpUCp3Dw9SWiIW5h3hoEe745vAUAL4kvpiYCqKSjM4rRH1X2kBoymEoeirI5o+CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by SJ5PPF2FCF00E1F.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::81e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:47:33 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:47:32 +0000
Message-ID: <3d73ea51-f670-45d1-b6d5-97fe5298e830@intel.com>
Date: Mon, 30 Nov 2026 14:47:24 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/i915/pxp: access the component data under lock
 when sending IO messages
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, Martin Hodo <martin.hodo@intel.com>,
 Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
References: <20261130220020.278579-4-daniele.ceraolospurio@intel.com>
 <20261130220020.278579-5-daniele.ceraolospurio@intel.com>
 <aw37ijh3J42bxrmH@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <aw37ijh3J42bxrmH@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0041.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::16) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|SJ5PPF2FCF00E1F:EE_
X-MS-Office365-Filtering-Correlation-Id: 7dd9e2da-c8cc-4d66-d2e0-08df4f33eb96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 9Gc7Zic43AB53krUzLUGUkzhBJy6TMQyoLeu0MZfgPEEfFd0zgCDHo6tSwltdvYC60TCuT89DGh3vb21F0dZb+tOiAcjSxwD8rzC3Uf2dQXNAXcB7hO6lJTNggIsuy/t1gVdHPo6e8pI9O3BKxfVRrjqY9s/URpbZNfpmpHJ3FDlYT8V17oxp3vdeMDqPIOTVxM22tvvzHIApj3PJtk3IATkCmUfn97vz37aOX4lNb+jvHbwlXdvRcm7Du4jWAvx+wM5YNj5WusRfWMeczx922vqTZ/TK8OBx5HpKxh0ssbEtUIhaRMyXGRpTiiwL21lI/LFkE4dFAY2ODjRPLqxHShulEqyIZiN1EQPoHfY4bNwj+EIe8DWj3sHtAZFzVfcdELYdM3B4f+6rh2NhMeodxfmu9Ied4i0JOtINV9mRIF3Fh38qlPdx0/vYHzcBo+Ictz4NKUAT9SOrpk0P94m34uR/vhKBLfk8UPVYHwdYHV+ENv69O6d0WX1XDFOxAbKGVnWpRsEajiKYHg/J9eRBXX8PMlyXJkr7LvkZp+2u0bI+yILGv8RLWoJbq/VCY3x2PryB0YberABWZInWqxWFyKVrQuQ0hixQY1/BaB04x2lbfnsMBaSahPRRes175mWnVq9yGoTLlbAoBPtQe0fAFTBHVHy/1z0Aq/wBVEoB9c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K2o2UlNSU3pSWmZlZlFnV2QzcmpQTE1zN3RQRERwZFNzeFdtNVAzUHNQd2pN?=
 =?utf-8?B?SVByOEZHRUZoVXREODBMaGVpV2RvNXhzaVd4bmMwa2daVkJVSXVZSVdkVG5a?=
 =?utf-8?B?dkNjQW9pdVFHbjVrQm5UMEVnQXdRQko4Umo2MGpoMHlLaWk2dWxDYTVsbWVY?=
 =?utf-8?B?QTJCTWhaS3RVYU53YkNEajQzNTFwZVp1dEdyUzQ3T3psOW5pV29MOEhvWFVD?=
 =?utf-8?B?M1psNGNRTXdLYTA3alBLdnJKWXIxL3J1UTUrcExjNitIazVUT2lQMUIrdFMz?=
 =?utf-8?B?UmVZZlAzTEh1U1NTbGVLZU1jd1drZ0tqU2dCOUdjdUpBd2tVekJTRzhtaEh6?=
 =?utf-8?B?L0ZIVi9iWXJtM3NYM0podVBUMEVTS2dVQzFqZ2R2cjUvMzBsYnZLY0FUSnJ5?=
 =?utf-8?B?djd6S0FXQ0pJT3hXcVZvVWppQ094aTA0clFDVG5FUXArQzRpeGRyenlaMFJY?=
 =?utf-8?B?ZEp3ZFR0My9ZKzlUODVXYXkxMEU5UzIzQkN4bTlCMm5ZTm00Y3lqNit2ZmtN?=
 =?utf-8?B?c1FvVzNLbWRlR1RBMWV4bHRqYkhlb0NQdHRvOXY3ZG1lRkdNenA3TlR1eVpT?=
 =?utf-8?B?WktDWmNUTFd4YVRXYWVwMG9uOVl3SlpIbzV1TDVmQ2psR1YzcGhtUXZSNjJD?=
 =?utf-8?B?UjRkTmgzN2FtWURRaGhwR2NaNjcrMUFyL0JiMTFaUTNVUlA1YW1MMmpMMThl?=
 =?utf-8?B?OS9XU1BuRG9FdjFFV2VKcURlL1hvQXVGREpLeEVDOWJFMmhJVXNUdHZvbDlE?=
 =?utf-8?B?VWRzZWgySGZnNTdQUEFCb0tjejF1Q01SeDB2cDFEejdoK3cwTGFXL1BTVU5l?=
 =?utf-8?B?T2Y1d2V5TnNSUlpwNThxalc3TDRXZVU5UmFOZ0VQeTBJcm5TcDNER05ielBB?=
 =?utf-8?B?K3JDMjlUR0xuNnFFN1JlZE9MSG94UEFYYnBYZ05aUWNaMDdHTC9XOUFIWnBD?=
 =?utf-8?B?ZlczcEFuY0hNNWs3T0s5ZmVPS2FMN3ByM0NyRzJHSml1Zko0TWlEM3BxN1dj?=
 =?utf-8?B?NUJIUDYwUlAyRFkrZTVsd3FDOGVraVN3QU1RRTF4SnVHd2grZmNtV3JEYy9B?=
 =?utf-8?B?WHdsZkhMWFZYcTJjeExSVkJhWTNmZ3NSaHJJWXFsTDlKLzdxTHdFa2ZNT21D?=
 =?utf-8?B?TGx2ai8wd3RQOTlCb1ZYR3k4T0FXckVnVVNLaFMzV2E4R1F3NnJIQ09UZlpi?=
 =?utf-8?B?aDdOM0k1T0JkUUlTai84MjJDa2tlRTFhSEorZVFvZnJnZGlaa1FzQkFtNllx?=
 =?utf-8?B?dDVzN2tmYXdTUTkvWXhzNEdKVlVFMExUZWpxaGtKMW5IWEc1T1FUTTRJN1dq?=
 =?utf-8?B?MGs5djJhbC9Rc2hnYkx0dHpETTNmeUppVm9XSXBndGNCb1JrVVdkZGhZeTA1?=
 =?utf-8?B?QkthSm13d0xNUXlsazZpR0tDb3lydHo5WlVXQU1JL3hCcG4yMEx4WXdFSjdr?=
 =?utf-8?B?UkVkaTFPSEk2MnY3eVRDR0dwU2F1YUUzT29Wc2poRVBmeDJFc1YwS3dLbEpF?=
 =?utf-8?B?THJZQnRCS2VsWHNzZEtzQWpQUFFJdmZaK2hCaEs5eGdHZDdmYTduVTIzUjVs?=
 =?utf-8?B?cVhHVGpGczhYK1hhdFlORUhHOFN0VVJXcDA0cjJpUHJRVGxJQm1IbGl5QUNo?=
 =?utf-8?B?aEpuR08yU1RhT2ttTlAxV1AyaWR6M2F4c2JkaVdLL3F6bVNZd3JURjUrMkZT?=
 =?utf-8?B?dmFORVZjR3M4S2xBemJMQTFxYU1CZUVFU3NiZnRFVTBMUTRsL083dWdUU1NI?=
 =?utf-8?B?blB2eEY4Tm8rSTlDVVozVWVuVFVkaVEwakEyWUlSYTVkanE4UmhlV1VhTmQ4?=
 =?utf-8?B?QTIvR095aktMUkpnRTlZcytjN0FvRzEvUlhueHRwR2MvdVhOZGt0VzhuUHlh?=
 =?utf-8?B?Wk1HRm96S1ZOSFVxZTlBbTgzcnlNUkFjNUtJcWNkY0NwdXIxMHVaZVZ4Zkkz?=
 =?utf-8?B?SXh4SFh5VmZoR0k5eDNOUUgvaDdJSGk4ZDZRY044eWZmcHhmOHZLSmt5ZlBP?=
 =?utf-8?B?QlgwV3FYMkdjK0VNUEhKdjBXb3RrNDdhYUZwaWd2ZXJxWkdtMGpBcE5TWTF1?=
 =?utf-8?B?emZybVVtTlZHOGJOaE1zbEhjRTBaY2E2K1lOWG5paGJXYXByTTZjcmJCaFBM?=
 =?utf-8?B?RHg1Ryt2TVhKeG5aWVI3S3loNC9YMjJiaGZESVdobUUzb3V3KzdmZGd6U2da?=
 =?utf-8?B?aE0rVHR2Ym5pUXA3UWt1Qy94WEF5NlppZ1loYjdGdklJWXBtYWRmbjlRUEMx?=
 =?utf-8?B?T00ySEs0cW9INmx0SzdRWWU2Wm5ZWUsxT09TYjF1c2VVN1ZjU2RsOWlmeldC?=
 =?utf-8?B?SnQ5eEFvbEg4TFpwVGZRT0ZSWTZaNnJHVHFIRlk3d2xIWTRkMElrWFhFTmZJ?=
 =?utf-8?Q?H/PuxwDIdJ2EXX60=3D?=
X-Exchange-RoutingPolicyChecked: NPF/7Det/8Jpbh2tBjeEoHZylDALIN2ZB3GWHWFVY0oAI/WMDsqkV9Se9gu6hrY102XmXrTr+xb03vgDhkVbKwcOWuGuv2lAjwLc+q3oMco31KIR8D9NUhUseO5toRh7EtSqeSNX4w6I0unqlthT30ixh3prYmcaaALRfqI6p96UcUKRcU21wRdKuLgUzC5Es7RYiIiT0207vMpfV1wvcxoqZ0V+4ctZLpTWzOa1AA+6t1FsQQrjv5PWraE00JCW1wUVMqwIwJVJI80sNMxdsa5VeHzyPJ+Ii/T10SbeqLhQAKDQxlHn576RfPPsKUJKbtFYFJ34Q+bO2H/zKeVN6w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dd9e2da-c8cc-4d66-d2e0-08df4f33eb96
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:47:32.6041 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HMpRL6hMOsbIBLgmDoC3croPfpkT4nEoy44EBRdqkmGPIdi/okaDn37YEz0c6MwahiXONQfUL9YcWKKgJH4a1S4qtyQFuegj8K70SXDkaw0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF2FCF00E1F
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/2026 2:41 PM, Rodrigo Vivi wrote:
> On Mon, Nov 30, 2026 at 10:00:22PM +0000, Daniele Ceraolo Spurio wrote:
>> The memory accessed by the pointer can be cleared if the component
>> module is unloaded (which requires a privileged user to do). The
>> component unbind flow takes the lock before clearing the pointer, so
>> accessing the pointer under the lock is safe.
>>
>> Discovered using AI-assisted static analysis confirmed by Intel Product
>> Security.
>>
>> Reported-by: Martin Hodo <martin.hodo@intel.com>
>> Fixes: cbbd3764b239 ("drm/i915/pxp: Create the arbitrary session after boot")
>> Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
>> ---
>>   drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 4 +++-
>>   1 file changed, 3 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
>> index 1784153f0cf8..a42b786b5612 100644
>> --- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
>> +++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
>> @@ -61,11 +61,13 @@ static int intel_pxp_tee_io_message(struct intel_pxp *pxp,
>>   				    u32 *msg_out_rcv_size)
>>   {
>>   	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
>> -	struct i915_pxp_component *pxp_component = pxp->pxp_component;
>> +	struct i915_pxp_component *pxp_component;
> why the line above pxp->ctrl_gt->i915 is safe and this is not?

The pxp pointer is fine, the issue is with the pxp->pxp_component 
pointer itself, because the mei_pxp component unbind flow clears that 
pointer (under lock). The mei_pxp unbind flow normally doesn't run when 
the driver is active, but a user can trigger it explicitly with an rmmod 
of the component. I tried to explain this in the commit message, but I 
can reword it if it isn't clear.

Daniele

>
>>   	int ret = 0;
>>   
>>   	mutex_lock(&pxp->tee_mutex);
>>   
>> +	pxp_component = pxp->pxp_component;
>> +
>>   	/*
>>   	 * The binding of the component is asynchronous from i915 probe, so we
>>   	 * can't be sure it has happened.
>> -- 
>> 2.53.0
>>

