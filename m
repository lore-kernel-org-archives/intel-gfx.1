Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EBD606A31A
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 00:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FOe/J2UL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3564F10E438;
	Sat, 12 Dec 2026 00:23:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0184710E438
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 00:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797035008; x=1828571008;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=AFS+0i4K08973BcVNeoMZKvpRh1kYR0GYHTtoidS68w=;
 b=FOe/J2ULXBsZbrSnrlhtHwCXHPY3t/UNOgBykV3x/+tVB2m/dHMOkX46
 8fC9PT+beNYcFpzObTlxdyuVgkwIVGLbSXcGjIjTIpH1CJEjT5jayqfda
 lhjcBdexSRLSxgrdS57pCdP5K9mqz2gmUcWX+pwEBp+79EMVcZEs8jXKV
 WGmXtcMh87RuVvfD8U7diUFOJpIXttNU/nTNGN3DslknGh5Bd+aYEnViS
 mvRPP+q1NBBR2SRroZGYNrgWjudH1eZN/BZWTkZ67wsAqKDhDSAFAi2R9
 vrOi0hmWQAv5UC03Ka3rD4Z6b5FSTBCuKGMeLPvuWFS6wxcUU8Ramoqeb Q==;
X-CSE-ConnectionGUID: IQBOq4YkScy/Utc+GsfmAg==
X-CSE-MsgGUID: 8hlGBnRhTi6gkOsyZ0xZRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5986379"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5986379"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:23:27 -0800
X-CSE-ConnectionGUID: i3eyVdbVQd+WJEaoLZ5Y0g==
X-CSE-MsgGUID: 0Gpi6PrFTyGlF6Yvkhxoow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17964660"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:23:27 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:23:26 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 16:23:26 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.43) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:23:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E9Uvdd9Tg53OFm72RQ/MgW7CA5kXh4awJFplKEQp0b2Fvo1pW0wyVe6IbqcP1Q1l4ODmDs/6F8+hkkvP1fbcDxYh5xpcBA4x5Fu29Yz0HReC6huhPF5EaTbKRSPK6WC1f9AFyZlLGTOSR7jpMD90zaiV7WHK6L/Cnw6ZR8JCQsqEwYP+bNZZ1gLIgCeX47CyE8RPHjF8toYGtRRXk+P2nVWAg/ZPV+y/0N+ZinkGAGSttKPJ8JuehLozRfMyf75GUHlXukDeW7L8SJbpTpq9V9UPm1/6vfrI2ji2PLEWVhBV9qwF3sneRtntVVC+HcTlCbWlkW8OjOVVuKA3CY+UNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AFS+0i4K08973BcVNeoMZKvpRh1kYR0GYHTtoidS68w=;
 b=avGr4/fYv+QL8jfk3jspN6ya2MexfZbnqiKv9vLHbA353sGPnPrK0iOufz2FUds6LP+JuCpVQe9jME1QymBEjoGFaRpdo4HESlxC3N8sI6SqFYnu5bSSBCcJxziLKvoU/7VieuabDLYfoN8W1ZccSGAp2X9yvdXV35FRHcPpXkRPn52zJpk/HfiViZNQEnz2bPIv6tik448n6ndljp7RPG7M1+ZwPnutTF7691eyPfnfdBjaj93ojKoYIrrc4yA/BhTfnLG32NR91x9C8laDaITZzZ0kGYpyt/+fdaa0ozV80X+fiebwFWUAS6/H7YDUhWy7pyFpXKmdprMebvpY4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by SAWPR11MB9547.namprd11.prod.outlook.com (2603:10b6:806:4e3::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sat, 12 Dec
 2026 00:23:19 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 00:23:18 +0000
Message-ID: <47fbf9da-4f76-42d2-9f84-c67bde037e58@intel.com>
Date: Fri, 11 Dec 2026 16:23:17 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
To: Javier MV <javiermv@gmail.com>
CC: <intel-gfx@lists.freedesktop.org>, Javier MV <javiermv@duck.com>,
 <jani.nikula@linux.intel.com>, <joonas.lahtinen@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <tursulin@ursulin.net>, <matthew.brost@intel.com>,
 <umesh.nerlige.ramappa@intel.com>
References: <20261119145709.6735-1-javiermv@gmail.com>
 <20261119145709.6735-2-javiermv@gmail.com>
 <cc5fefec-5f42-42be-91e8-3998fc40bb04@intel.com>
 <CAG6q6aWNiZxFos_R+oDHZ2iVK_eQXBnp3Rde1uVfLDjJL=mkKQ@mail.gmail.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <CAG6q6aWNiZxFos_R+oDHZ2iVK_eQXBnp3Rde1uVfLDjJL=mkKQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR07CA0023.namprd07.prod.outlook.com
 (2603:10b6:a03:414::34) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|SAWPR11MB9547:EE_
X-MS-Office365-Filtering-Correlation-Id: 49432885-f16b-4b95-d623-08df57e61f13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261026121527099003|10067099003|261009223327099003|261102123227099003|261021121427099003|261009220027099003|261022075727099003|261009221727099003|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: YM1jWVTIXDSqKto0yhrerIVnRbyjOoXIo3Q0PBn8hw6bK8WtW7SIMC5SbIoSG8x8LYAoSgD7cUud+xuSDncr4f2zDB0GFIJxIz7lqeHduiXgm0ZnfeJ4ghioMKlF3bKUPwjNVMmuFy70V7fZhQwNZb7+x+Z9g/lPr/tsbOQJrDSdztSuJ9OfCYVlmMUsqd4yb6P6Yqy+Wl5fc2xioJ8+dDtgOMAfbU/e3i34V0QWVQb4aJyUZ1GH3N3djIBwBviO/Ftyz+XKlC4o5i3GWwVFrBxRTlvRvVMSRbwl/nNbdxc3EljpkGTpkVy8o1InYiWZ/4GVl30WG23v/UnEkB56HJO5WzfbMOF8gpIEy++FDB818MNcVfMyYbaO1pCKYxMCXmyy+REWqwPk5W6pWithN/zd0MTHgc+Y+1lB/c2ndQ/KGGGaPoC58sTIVmBezo2qGRupVM6LjnJ8RdNyaDOX656SUZVC6+kxpaPnnjIuKqrJeI6P3zLP/P5CebHpvsiKTkP+zdhn66R+U0j5CqkUkeg50qk3hGsf3kXmoZ5XknthA+lVNu0kHapPKaNEApzJqH9pe5EJ3QP2XrQE39lUKbO8a7BHcBRazsFTPnCbJuK2ICdSGuc+P4P8wHLoVixssVwGtAbSz1M9hrPQoLdd3ANcEiuLm7MjYiumnSf2i14=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261009223327099003)(261102123227099003)(261021121427099003)(261009220027099003)(261022075727099003)(261009221727099003)(261009223027099003)(261009221227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFRDWDhFR2s0cjVjMXkyOUNORWR5K0k1aHVjdjVRT09Kcllxa3Fxa0EyaWFi?=
 =?utf-8?B?QU9leUtGaU4yNGExSmNoTURxZU5pajR4M0Y3SUtFNmUvZFdhWDVtSHJ3UERt?=
 =?utf-8?B?WHUwa3lHK1dzcVRldjJ6M3QrdmdyT1g5ZmNzb09hN2hRMDU3L3F3YnBEUkdv?=
 =?utf-8?B?V1dYdWl0c0FPZVloQjJBWGZOekYvRDhzSlZtbE94Mi9jQS9iSU1Hd0YwYTRr?=
 =?utf-8?B?elBQdEZ6U1pyaDBoZEsrakJZZzgxT01DOHJ3QjR0Z2F3RExIS0J2OUNNb3Fi?=
 =?utf-8?B?TkJJTzdaZ24rYTV3QlJpSU8yNTFORjFwZ1RBdkJoVFVucVhBTDh4WjB5cXVK?=
 =?utf-8?B?OW9Gc3owdFR2OUN1alJCR29mcXNkeFRUWTRFaW94OVorbnlCT1hYL0p2QW94?=
 =?utf-8?B?bHJycVAweHphYUh1bGVERkFldDIrbmNVWktFMWwvdGE5TDZnaktoV3NEOXJT?=
 =?utf-8?B?QmVZNXNvRW9RZCt4VTU2azRuWEhkQ3Z6Q2tIZE5LQnVQMzVKYkFxRXdaelZG?=
 =?utf-8?B?dHhSVkZQVmNrOTRodm1wMkhFVisyNU8wbzkzeXlEaklENm4xbk5zQWxSekdE?=
 =?utf-8?B?V3N1OElrb3hYWUR1SlluZWxFdS9TdFcxbStpUmNiVEozbUxHQTYwYlIxUWVR?=
 =?utf-8?B?VkJDUXB2WUlnUmc0dEw2Rm9TNHA0SWlwNUpaUWNNVnNodG5iMURudnFYRURI?=
 =?utf-8?B?ZE9FdnVaRUN1RFZGd2dOdC9zNkh5ZnFKTmlhVEVtSUgyMGRLWEZsVktvMkMw?=
 =?utf-8?B?SDRLV3dmbGJOeGZuMXBaQUlZZENhZGdWVHJkNHNUMzhCcUdGT0pkM3ZKSlZN?=
 =?utf-8?B?MDB0MFd1bFU3UEdhSnlzc1FudlBscVdMelFLV1d3NkhvZ2VOMHFFY2VoN3pv?=
 =?utf-8?B?UUpVOHB1T3VxWGpDNzhXd0lPOUJTMFJUWEp3ZzJJeGJPVkZuR3MvdGR5QmRS?=
 =?utf-8?B?T3BiWUc3V1lxSzNuSjh1dkxoaW0xTWsxMkNyOWJrVFN5Rmh3R0h0dEgrSnkx?=
 =?utf-8?B?QUE2MDZpVWI0T0N1NUErK1RJK3JUd1k1SUw5OGNrK2laaVFENmFVVHAxaE5k?=
 =?utf-8?B?M2x4WGxEWUdPUS9jaFcwbDdpdWRKQVZnUnNodkpBR1UvQXg1RzFpRzJLb01Z?=
 =?utf-8?B?aGVwWUEwL2RwbHgzcUhNSlBjR0pmNTBya2p3ZkFsT2Z4Mzg1aTltOXBhTGxv?=
 =?utf-8?B?Ky9KWnJnVnVMdjFSdjM4eUEvYjNMQ25SemdiUkVuK0FObkxPVEZPTFFNQ2hJ?=
 =?utf-8?B?cUk1N1N6TmtKbGMzendtYVQ0VWxxWTVNTUo3YTFnUzl6dU80RmN2WVZHWFlV?=
 =?utf-8?B?bmVXbWI4RjZ1Y3NCWm44K2NqSEdjYktma29XcFlhUW9IUGJtQzJ5aS9rbnZl?=
 =?utf-8?B?M2g4T3RMSVZJNjJCTkVUMUhuUFNSVm44RGpxS2hCcVB4M0RtYXNIZ2ZNNGFq?=
 =?utf-8?B?Q2FWcVVjSWNlVEEzWU12SDdRVy9vb0JQZjV4VytOMGovVnlWeUJPRmcyR29L?=
 =?utf-8?B?eVdKcVI5UWlNR1BlSDR2Q1g1Z3FwODRIdFNaTTd3akpYQlE5dTUzdEFScElX?=
 =?utf-8?B?MFB0dW1uNFd6bkJKOS9kSkoxejJ3N2ZDZ1VlQlVxbDB6NzZhVkFFNlVoMW4x?=
 =?utf-8?B?R2k2Y1BtaTllZDRPSTZ2RFlhZ1UzVkVLMUV6cTF6TnRzeHJBQzhWdHQvREVP?=
 =?utf-8?B?dUVjdmY1ODl6Q0Jtei9nU0krekU2a3hqdXA5WGNBVjNjcU1GVXlVZXgrRGpi?=
 =?utf-8?B?NW96NjVJNEJ6NExkaFRzaUE0dWI1WXFsMm0zakFDMjVFVmgxcmV5UW5tVU1X?=
 =?utf-8?B?eklOWHc2SzU1UHBYdUJqTHNyZktYZlhvdVFvaXYxdVRuSk5MbW41QktsanVl?=
 =?utf-8?B?MEhWcnR0YnFDMFkwczdlZnAzcHE4azNwZ0F4cm5LS3czeVBjOGVLWkVZU1Rq?=
 =?utf-8?B?bEtocHEzZEk4WlY0cW9HSU85MXVzWGUySzhQaG0xbjNlZUpQOGpsbHZmT1Jn?=
 =?utf-8?B?MUdDM1VZbzEvRnBKN2tidDJKNFpCenlNRmxQOEtaZGFkZVhNOHQ2d0l3UkVD?=
 =?utf-8?B?RzhVOE1rZEcxdXhxM3ZoSFZmVmQvS1VMZldrSWptUnd5QTlXTVhQRzkyZWdo?=
 =?utf-8?B?VW1qNFFQaEF0dHFoWFk4QUg4OFR2MzRId2E5Z0pqWi9JMEduUUJodWdHcUpx?=
 =?utf-8?B?QWNHczNLRUVLSXRrcW5Vc1c1QmY5WDY2UFFFa2szQk50eHBGL3VROThOaDBa?=
 =?utf-8?B?TDR4b2Z3bEh0Uy9sQzFPRk5QYlFiVGN1TkcyUTUwOW9ZRUFrWkFoMi9odmFw?=
 =?utf-8?B?ZUdzOHc3L1VGc0EzdTFFa2RxOElQeHpOZElQanlzYzZwNzB2eldOTFc0NkU4?=
 =?utf-8?Q?iNcQe58SBAOzycZU=3D?=
X-Exchange-RoutingPolicyChecked: m7NmiLFocOizixQAZP+1KU1KQDWuxmd58xJspnk3Rj6dAlagwmAd8+T6FCMlTHBvBFE+VJHU8jHZf3ErVEp+MRFNADgvriecLgrxj3tuIJQmEuIYB2OtXM+muLFRzrpRY4GRMUk/NdhxXsv0y0n3uGXNQR1zAPDvME16VaXgpwADXrLiv4cAPtOKaRiD9h+C1h9gTJKjY9dLaOD6TfjlsEDRrF9O+DXLBZ9CiOANqmTPIPff3iLtum2R8STDdSX/pooGoYZTxleci8M7HJo7JWyHLMvSI7rBcpvUwNj6o9whLS9zzPDIoW69vpu3J/MRTIQswCU2JoilCQyEUTwyAw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 49432885-f16b-4b95-d623-08df57e61f13
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 00:23:18.8076 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tFI0P27lp6SBIHLQ+OL006wa44ezRSNm75vRrgc2o4u+RvhcqV+bWszMokS6pRlISt9fBA0IKOnCPx2xL2KFzjbTAMbm1779VYFvbJB1/dc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9547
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 4:12 PM, Javier MV wrote:
> On 12/11/2026 11:18 AM, Ceraolo Spurio, Daniele wrote:
>> In other cases where we signal requests from the list we also take the
>> sched_engine->lock, like in guc_cancel_context_requests.
> __guc_add_request() already runs under sched_engine->lock:
> guc_dequeue_one_context() asserts it, and guc_submit_request() holds it
> around guc_bypass_tasklet_submit().

missed that, thanks for pointing it out. It's been a while since I 
worked on i915 :)

>
>> BTW, any reason not to call guc_cancel_context_requests like we don in
>> guc_context_revoke?
> It takes sched_engine->lock itself, so here it would deadlock. I could
> split it:
>
> static void __guc_cancel_context_requests(struct intel_context *ce)
> {
> struct i915_request *rq;
>
> lockdep_assert_held(&ce_to_guc(ce)->sched_engine->lock);
> lockdep_assert_held(&ce->guc_state.lock);
>
> list_for_each_entry(rq, &ce->guc_state.requests, sched.link)
> i915_request_put(i915_request_mark_eio(rq));
> }
>
> guc_cancel_context_requests() would take both locks around it, and
> __guc_add_request() would call it under the same guc_state.lock hold as
> the off-HW check. Would you prefer that over the inline loop?

I think it'd be better to have a single place to do the looping, so if 
you don't mid adding __guc_cancel_context_requests would be my preferred 
approach.

Daniele

>
>> I also don't really like that the requests are still on the list after
>> being signaled; I think there might be a possible race with
>> guc_context_revoke, but that was true beforehand as well for the single
>> request we were signalling, so not a change introduced by this patch.
> Agreed. I'd leave that for a separate change.
>
> Thanks,
> Javier MV

