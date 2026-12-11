Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3E2606A31D
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 19:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oBdoWlSz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E87110E1A0;
	Fri, 11 Dec 2026 19:18:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEE8E10E1A0
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 19:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797016694; x=1828552694;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=r7Thmw6TJm3hGb33mM1ofb0Tw4uLX8Jy9C8jasptVYM=;
 b=oBdoWlSztyX6RpUSViU2QAdit5HfH/q7ESC3EhDQAss4awKv6OBkdJlk
 Hk6sT1q17I22D7ZSD6fZUssJSraevj9Q1yHsm6h73b4sPgth6LlFXBxFW
 nSOuUYkC7+F2gy2rM4KS4gJLDgcTbG0AeWMHp1fvNCEoGXUNOAcxiO8pm
 BVetv6jAgOFQ5/rIWbqjEx+PzqeS5R6eD3w2wYIE7wYmauvQ+/JAHHBY5
 YttQTe0enUvYlHSVm7ecrTmhmtP8wkoIeC8/uuf2mGx42xElkmZk60vGW
 WNcNO9zEKctPeQhO5Hm2uSnaB8GlZJFBZ97P9gzQX2lbFvRYM/8qghYfk A==;
X-CSE-ConnectionGUID: fJ4FgHxjTwKV3raJCUunNg==
X-CSE-MsgGUID: gO++TiWNTmuOefsk9fbtdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6043589"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6043589"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:18:13 -0800
X-CSE-ConnectionGUID: aFhFrO0CSlCoMWeAtlm/aQ==
X-CSE-MsgGUID: Gf2Px1j2S1a4Vkg59YtSkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15945880"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:18:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:18:12 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:18:12 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.14) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:18:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YFky2UwDVkdxNHcfk8gI9lSuasjgr2klpDDlCQt99vXbI/4Sh2Ncinmox8N1eY2DvaYeF9FdOxe21AhkMQqLMlZCuMd4yBtwnIGI25SBn6ldOekvOCpnBj0XFF3kHwGNYV0j1sWUKEwmjduD9zG0P6qJkaknGvq59PBKaXWhxI03AAs3sl1kvyqxbq+WtlL70Anja3NJfQbCH6eoYR9IEaBv4XlWOpZWpOZdW5Ro1IdLTZb7RTWjqtwnD3ZxAyXuUU/wXGDEoCa0ITUvgZquaLb5TIkfE7SlH2c9iN5gh28shNK7k2uzEWtBgTuLocdRx41AF6T1ofICS4QJkLc/lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r7Thmw6TJm3hGb33mM1ofb0Tw4uLX8Jy9C8jasptVYM=;
 b=UgKUrzOrFu85wsVih5T3xqUHKA2riLwISKW4E1zhA7F3zpLK7pJuKNxWw7vXzVSSopZ1UkYIezBGS6PQ/f6eiBDr+V4WKXEEY6t6d6odGaHVA2WD4BvhyOtkqTj9DTS74IYWzoOjcCIW2mLOb9UrZxzupqY68WhVuowdBeOFZSVDYJOD61AtopMhKt5eu30Ron69oMPJwXbmT1wwTHU7ElpcXeM7rDF04PaHPNJaQvHGnphMbhw0BWe6vpExbvega2mY5rteqArmTaUq+2EvPNlTVnOKV1XJd6VbYbsAulfYqPowiAzBlDmpUXScmHaOIU89udhEAkIHU7biQKte2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by CH3PR11MB733910.namprd11.prod.outlook.com (2603:10b6:610:363::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 19:18:09 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:18:07 +0000
Message-ID: <cc5fefec-5f42-42be-91e8-3998fc40bb04@intel.com>
Date: Fri, 11 Dec 2026 11:18:05 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
To: Javier MV <javiermv@gmail.com>, <intel-gfx@lists.freedesktop.org>
CC: Javier MV <javiermv@duck.com>, <jani.nikula@linux.intel.com>,
 <joonas.lahtinen@linux.intel.com>, <rodrigo.vivi@intel.com>,
 <tursulin@ursulin.net>, <matthew.brost@intel.com>,
 <umesh.nerlige.ramappa@intel.com>
References: <20261119145709.6735-1-javiermv@gmail.com>
 <20261119145709.6735-2-javiermv@gmail.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261119145709.6735-2-javiermv@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR07CA0002.namprd07.prod.outlook.com
 (2603:10b6:a03:414::11) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|CH3PR11MB733910:EE_
X-MS-Office365-Filtering-Correlation-Id: 5075992b-3b04-4502-03ea-08df57bb7cda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|261009221227099003|261009220027099003|261009223327099003|261009221727099003|10067099003|261022105027099003|261022075727099003|56012099006|4143699003|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 9WL72c7Ndwcw/CIykhvze/BJrKsGbQOf7EHiw/9vvqO3lfy+qD/8ihG2todIyclUOIQQVRwrTiityZmnrr+QSc1wEtXXWEC5BW0s71jS8W0R3r0AWMQyHp8tqXKgUEc2yiwtvUk/pDfocEsocyJ48UrPs7k8KWuTe1gwsf4ZcDwVIr7Sq9c/eEYzdBGrKpAC/BMkEziTP2qvaSD/2GL7yun7XK07PvcEvVxo0KJMPlJ8nPEYpfcdESNnWtGlD7Z0J+A9gplv0a8cpOopqq+Taq4Vw/OKaANickQwQWLNAFFthmlhAIFHSxywiRKQ5REjA4Db4KjBcscDZyuZyB6fKmgd8jT9rx8+eJQ3/+/cLBomtponWpKgs8QVzVzZFC62SC+S1O03mdYoX15zIdem5+NjBh2sZDxj58Lv7soxH8mR01e7tBrYcFaJglldM6+Rv3MRyIRcvGV8pazOmAd7Tg36o0iRayitniGNCmezBp02WE1A44eddWOmNHWCWuRBl1hGXSy+ncwe8blI2kg0N1HOD+ksno/eYNfm/eXHsG8tgI5wowTDs5l/bg1sD/EZFt4gdYcrIZOlgD22XpFj9LTp7WHOs0xRzfFKEpwBu48tHiQ0XTiawS5+oyHrQRXe
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261009221227099003)(261009220027099003)(261009223327099003)(261009221727099003)(10067099003)(261022105027099003)(261022075727099003)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q2ErL2lQWXRMVzN3ak9rdEsyQTNXV1VISGlDVzMyV3lhL3RlZUs0VWttWjZW?=
 =?utf-8?B?cDNlTXg0TlJxTmltYWgvY1JJaFlWZlF6UDl1YmJkRzJ1RXF1UTZLdmt2N05N?=
 =?utf-8?B?TFJ0MFE4bnk5eWJXa3dFNHJpM2hrKzd3R1MyTEtyWVp0QTNoekNtZmNqc0N6?=
 =?utf-8?B?aWRoZ3k1VE92WmFwSlQzMzNkdS9TejVvNXAzdmhjSG9jU0IyRURQOXJRSEM3?=
 =?utf-8?B?aTAyTnFXUXpiM29tUjZoV2pMN2dsRjNOMFBHYThiRXNXeG1KRTdGTmE4d3lx?=
 =?utf-8?B?cnpKVFRyRXRzWkM1aE1nWnRzR1hoM2pRUjQ5R0xvQXVpV2lhMlI2MEgwSFRL?=
 =?utf-8?B?OHZsNVAvNVlvclhkamVGNEVpc09OMDM2OGMwRkdWWjZvWTJnNXgvV2VuaktJ?=
 =?utf-8?B?dXdjMFdCOURyTXd3Zm9RZnNNbGhsWnlQRlpxNjEyWDFtSzRZWHk4WTdueDdW?=
 =?utf-8?B?di9wSktZRXFDenIxYjJZK09Qc3ZPYWRDNTNPY043OGdiZkU3M0lXeXRYbG1Z?=
 =?utf-8?B?NWI5cllCRXlBc3NFcTBYODRzaHRiK3ZydlRtMmFkclFNSEZBcUdzN1FBWHJq?=
 =?utf-8?B?eGg1U3BrVmVwai92eEhQM2hiZE95VEJGTWJFRTZ2RDc0QXdBY2FSZkZ3YW9K?=
 =?utf-8?B?WmVqZXh1S1lVVVE2MXlZSE5SY2JXSlBSLytxNm1BWXlyNzNhMEk5bytEblZa?=
 =?utf-8?B?MWVxUEN6UDlXRVF6WUhBQm94U3d3RnVqVVl0VWdFR2pHSUlWb0RJbTFUUjBZ?=
 =?utf-8?B?UXc5Z2NHY05VNnIyd2U2WWlpNWp5ck1SdjkwUDBEREdLVDlNYXFiS1NaVUtS?=
 =?utf-8?B?UzlLcWxGUS80Z3dxWG9pTUI0b1lqakRjYW0yaHNyenhNUDN0SE1TK1ZGaUk2?=
 =?utf-8?B?Ui9ZR1Z6QVpUTkdhbHpORXBqbFNmdGlXY0FlWU9panhLcWV0ZE52dmlKSmc2?=
 =?utf-8?B?dFdyeFI5am9aV3N2RFkvK211aEI5NTFNS05nREhKeHFnYXFCTzU3NnJPT1NX?=
 =?utf-8?B?MFV5SkdWcTdsTndxdEdqS1MxUjdYTTd3OXdjbDB5RGFQMWovazhZc1RPQTV4?=
 =?utf-8?B?VmFpR3p1c0FPU1IwdkFIak1hNDdoK1lCSVhhYStlbGlLSmVhZDVvMFd5OTVT?=
 =?utf-8?B?dTByZFpaR1p5amdOa240bDhvRVhxeDVrT294VjFXQnpJdC9SUEp4emNzdFN6?=
 =?utf-8?B?cHNvcWZFeTA3TFVRR29jZXZlaUE0YVJjdDNzNTlIY2lQRTJQNWl0MzlnMVBn?=
 =?utf-8?B?VjF6WG5nQjB3bXFuMmJZemFKZVlHV1hGMnF2eGg5V0VEa04wMTlJaTdQWWJ6?=
 =?utf-8?B?dXFjQjkvQmcyL0RyYnUwdkNQeU04SmdDS2ljTU8zRVBwZm1UdTZoMWprUVI1?=
 =?utf-8?B?WUlMQXFyZHpxQmZ0Uk9ZNXNFOEt1Y1RBaUZFWklkWUpabGp5NmV0UnJ6VTBv?=
 =?utf-8?B?M3JqbnlxWE9uK1cyajRrWXh2a0x2MWkzU1VJd2hBbzRMZ2pCRWw0RTQrZEN1?=
 =?utf-8?B?bUYxZmlJdEprd3I1L3JvWGF1YXRoSW9RY04wZFRJc3Z1YnVNOWdHOHpkK0xy?=
 =?utf-8?B?YVgvMm1ydUpFKzBHdlI2a2RLU24rciszUzVWSFhwMEFuTEhKTnozUVlEZ1g2?=
 =?utf-8?B?WEEvODFJWVFsKzVBRmlIQmdQUUJIYnhUbUg5M1V2U2FKRzV1bnlhaWZ6STVj?=
 =?utf-8?B?aUF4STAzNllYYWVCTFBzY0pjclVZOVRqMzczS3E3QzVHdVBSNGdWSnlIQUZ6?=
 =?utf-8?B?M0tmUmozOEdEYmYxcWorSnhlUGFML3NPM2NneHUrRmxySUtZNG4ydzcwV2Yz?=
 =?utf-8?B?WHBxdERYSVBleE1SMC9qc01QdEpnc05wck9hYk5raHE2eDc1RlJ2TzR4VHNq?=
 =?utf-8?B?TnFPbk5xRmpWOTdDQTJBcUNrc1k0cW5meTRkYWkrV0E0NDk0dEdmU0l6MGkv?=
 =?utf-8?B?aWZJVk9rcTZHby9CTmJMY016bENBR2lITURHN2c3RGpnSzdIbFRmNGRic0xi?=
 =?utf-8?B?UzRhRDdMei85S1RjUjVzSUNjVzhmT0YwNWp2cnlzSnkrYStUTTRpZ1hZSGl5?=
 =?utf-8?B?YnZQbXArTUsxNVBBNkRzNjA2ZldtVkYzRmdlM1M1MEdMMXZTNTAxbzFVQTcv?=
 =?utf-8?B?b0loaDFpSE1IVG1IKzl1U2pkN0F4NDdmU0lDdERjMVNRaDJEWjFPYjd6UUZB?=
 =?utf-8?B?VkhYRnYyTUFoMFdEbUVZLzZSd2xoS1ZoNWRqWWhYMFdnTmtIQ2E1T0o1MDBa?=
 =?utf-8?B?b0VJNXhMSlNRMVlNRHdWU29peWptODdPcnJCbjF0ZDdobGJmNmljbU1obDZ0?=
 =?utf-8?B?Sko1ajhiY0tPem9YcTJEaDlqSDJhOVhLRWdKYXkydmx2bFpWSVJybHpFVWJh?=
 =?utf-8?Q?MGvlFpf7Hpq0CWpQ=3D?=
X-Exchange-RoutingPolicyChecked: CnADEs6IGwg1pRPLRicbZKJhIqLh3Sovp6N39PpbO+iioGFiR3h8U0rb9DNA398nOZc7PgkRoP8Y6DaGdC+WnStq8BoqBedzFtCpEzEjGf9fxEtQqr/mAIMrAdm1WDoDhDgGFdAUqonsXbI2gTWyCwQC/JfesfVP4qaKwngPpPUiXcDnCNtAv4yV87b57VLfkwUI9V17LnkYOgePRuzKYtb4lmUvlJAWT3zzLcHzng3/pmdWka13lyEHkHkYFtaIrVyBj1bugCVBJ8SZrM37RZUo9Q7srIpMslfOig9RlJbLjdgzGUq77r1SQ4aADGBlO564kDWw9xRS6rQ7gFSrrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5075992b-3b04-4502-03ea-08df57bb7cda
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:18:07.7366 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lwJiV2kLSP282N7q/uv6zD0WS4JGYTcU00XLPQkXCwrenvzHIscm9OVyjODlLNQVYJcg09gcpDlezXlg6jniqlodaAWiCkEKwSNs6JOa83Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB733910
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/19/2026 6:56 AM, Javier MV wrote:
> From: Javier MV <javiermv@duck.com>
>
> guc_dequeue_one_context() merges the queued requests of a context and
> passes only the last one to __guc_add_request(), which marks only that
> one complete when the context is banned or exiting. The earlier ones
> are on ce->guc_state.requests and need the context to run to signal
> their breadcrumbs. After a full GT reset the context is unregistered and
> never runs again, so they never complete and their objects stay pinned.
> Seen on ADL-P after a GuC context reset of a Vulkan compute job: the
> client waited on its fences forever, and 7.5 GB stayed pinned after it
> was killed.
>
> Complete every request on the list once the context is off the HW, with
> the same test as guc_context_revoke(). Otherwise leave them to the
> schedule disable done handler, which cancels the whole list in order.
>
> Found with the help of Claude Code.
>
> Fixes: ae8ac10dfd2a ("drm/i915/guc: Implement banned contexts for GuC submission")
> Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
> Signed-off-by: Javier MV <javiermv@duck.com>
> ---
> v4:
> - Same off-HW test as guc_context_revoke(), and no else branch:
>    completing rq alone was out of order, and a pending enable left by a
>    reset kept the earlier requests from completing (Sashiko).
>
> v3:
> - Shorter commit message and comment (Rodrigo).
>
> v2:
> - Complete rq on its own only when the loop doesn't run, under the
>    lock. v1 completed it again after the unlock, when the loop had
>    already completed it and it could have been retired and freed
>    (Sashiko).
>
>   drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 14 +++++++++++++-
>   1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 788e59cdfac9..111cd4c89ad3 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -709,7 +709,19 @@ static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
>   	 * request resubmitted after the context was banned.
>   	 */
>   	if (unlikely(!intel_context_is_schedulable(ce))) {
> -		i915_request_put(i915_request_mark_eio(rq));
> +		struct i915_request *pos;
> +
> +		/*
> +		 * rq and the requests merged before it are on
> +		 * ce->guc_state.requests. If the context is off the HW, complete
> +		 * them all here; otherwise the schedule disable done handler will.
> +		 */
> +		spin_lock(&ce->guc_state.lock);
> +		if (!context_enabled(ce) && !context_pending_disable(ce))
> +			list_for_each_entry(pos, &ce->guc_state.requests, sched.link)
> +				i915_request_put(i915_request_mark_eio(pos));
> +		spin_unlock(&ce->guc_state.lock);
> +

In other cases where we signal requests from the list we also take the 
sched_engine->lock, like in guc_cancel_context_requests. BTW, any reason 
not to call guc_cancel_context_requests like we don in guc_context_revoke?
I also don't really like that the requests are still on the list after 
being signaled; I think there might be a possible race with 
guc_context_revoke, but that was true beforehand as well for the single 
request we were signalling, so not a change introduced by this patch.

Daniele

>   		intel_engine_signal_breadcrumbs(ce->engine);
>   		return 0;
>   	}

