Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CA3606A322
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 18:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ihg650bF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 893F010E981;
	Thu,  3 Dec 2026 18:03:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E2D010EA58;
 Thu,  3 Dec 2026 18:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796320994; x=1827856994;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=6sHxN1D3PbjrXpItyc7ry3QaclvuRL50ir+JKOJgvZA=;
 b=ihg650bFeyK/eLZGmWVBCPcpwSgHimjRAwQQI+curbekmZ3d60HnJZXz
 5wNrAVH1MRqeL9+QmSKXWS80ma+XtdVThkKywRETohd9yPHCECKu70JxY
 SJ2/e3+K2SUAUdJGK15NEPe+R44aayLXkx6UeGo5q5h5zeoMVmk43NXR5
 rL/6HWPR+FabzPRaK73o/1aJad8b9cN0c/uilgoTD1rpgFf9LlFFjA/gr
 /iHBG/IAtdhn7RsN72DYUY4gsvVmG4MwD9gLKXrAcV5Uxq06FptWYcS+A
 hrui3j5989g21aRLGah0VA3G+tYnBk4ohALsMw+D5CSK3yFkb3WHrItsC g==;
X-CSE-ConnectionGUID: iKd7goeISCWJfwd5dI+TlA==
X-CSE-MsgGUID: NphlBkyBRnWG2AAxm3O2rQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5173083"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5173083"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:03:13 -0800
X-CSE-ConnectionGUID: jGErv5h2SnKgH5pvSv/3Ag==
X-CSE-MsgGUID: KVq/GK3ORr2L2LMO5y1pFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13999768"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:03:12 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:03:11 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:03:11 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.20) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:03:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MnY3Qfk4QXx7PTX2vDUKuqBsY7vvA5hkOpZepxZ8MwJuisE06T6wWD2ulY8xOO1nJlfJe2qTf/95bGNBzgtabpQLGT6ck4SL/aqJL1Uw55+byLyBOpHIHEGsvaCS5DTZH9r3Bprdgqlip4V/rYAPw6AaMT1TrWWtgjjTjXFxrtqnKXTCv49482PergG7HBdBc1IXWLkwZyMOLP73zATQ3qPRUpbiYJQbntTl7ygpZxyfWudICIDwbcs34I+rDLpGG37Ej377x18lt8FYiSHdiGUWeXcM7m2O78B/m17aj1uKAolJBkTFUSJbdguV9zOwCApI8AZP1HLaJ3LjC6K4rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6sHxN1D3PbjrXpItyc7ry3QaclvuRL50ir+JKOJgvZA=;
 b=VblKjzHUgMcoDTgOXBzg0Z4gIwU1A/4Gy0oss2ywI+29bw+pbyfY0PRiAEmP27oKNrn7zDRVbHF9Em6JjgnKzi2TaeFtkosrd/HtAFQMt0W06rpfw6TFPHY/OOXecdBleFJLCZbshRjVh8QkJ9k2rNHOEj7zRMzuzPH8tCtAQAlZC+UguatXz0IdoTA3mWv4aN+s5bqy7frw4tVtW3mA5u1p0fEUlkSg6KNQPf+XeWUDM9+Ut7VhMcoc9lbBatBtg5k/UUtNYlzmbOnpIdgF16W7QAM0NE12hOLf2VGe/vAw+KpbaLKLX6fJKVDmdITQbGf90e2AD5ncciJ/oq6PYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by IA1PR11MB6369.namprd11.prod.outlook.com (2603:10b6:208:3af::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 18:03:06 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 18:03:04 +0000
Message-ID: <bf185074-aa3a-4d27-8d75-01dcad531dc2@intel.com>
Date: Thu, 3 Dec 2026 23:32:57 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 i-g-t 2/2] tests/xe_gt_freq: Disable efficient freq
 using sysfs
To: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <igt-dev@lists.freedesktop.org>
References: <20261113021149.3941522-3-vinay.belgaumkar@intel.com>
 <20261113021149.3941522-4-vinay.belgaumkar@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261113021149.3941522-4-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0047.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d6::19) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|IA1PR11MB6369:EE_
X-MS-Office365-Filtering-Correlation-Id: d51f96d1-090b-48b5-e968-08df5167ace7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|4143699003|22082099003|18002099003|10067099003|56012099006|11063799006|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: MKLXOi7QTYODVCeoprdNxp4tgP+q34F7mqrgUBc8Cx2esJGOTDvQ2UYnjrxa4jt6ROrjnsH/yEdw1ulidebnf17ozL6Q2bYetPf7v7ul/CfYApFSI9ncPQeBNXE7hDTSVmZlunQvJd79E1Sy7PKdZHQRt7ngEqjc7jX2+vn2edUIpV+4xfDI8ZPPEp3vjv6mTwMGdfzjCHSX0X98orZ869Wi98fH7RCVoLqZuY2dSahRT9VX5Vu/YI5wvUFi40OFaKub8RGkGcsPPzup6rv6+rKLICs77WPKJE1biu4B/cwO9rmq5VdZ4Qa7Zm0/Pp5DI/t83MdgTKDj+OCTT+DsElR7ojnjD4sIdG+kFtpseciaVDWCjHBygGqhkQgnI4wK2Ge9eDasmg3Hv+q5qF9TrJ7tLgoVJhob2pPZo4Xnl5EvqKauZAVBbbAKBAo7CfrisLlaOck0KJCTZpFIut7rh8d3yxxcXLPSWiM3J5yQL1dXi5z1IGk5QVFiRMl5kVU06vcLErb8eOIjaLwp1h3pfRFow4Qu2zvoVL96nWjvg1PurCo/Whjrj8mM3BECSI4EyijS6AxO6Bl/FEFNFo0uo9w3ruVH86GhEf6R9y1/CN8SDG/jglNoyJhdZA5WgdxUtyWnq7Et8v11Vj72lq5UXZB6qHDKHj+fGuiZKeccbFg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dzFxOXZTandSaTVOUnpxM1lFLzdGWWxDcHFzY0pWbnBPSmZ3SWptVmFNRGFC?=
 =?utf-8?B?cVM0UERtYTUzSkQ1TlFvV3BFY0crNDl1VkJ6Mm9kODhlYVYxN0NXYnkwSS9J?=
 =?utf-8?B?aW94UXBoTTRQVklxY2pIZ0JMWkV2aEN5eFZ3VnZjOUpkNTVJUHZ1ZXpVME45?=
 =?utf-8?B?Yi9JRmthVGo4YU5GSWdoZktDQU9KRFVPMmtLbTdrVEI2TzdJZ2dKVFl2ZlNw?=
 =?utf-8?B?TUZKNnZlenkxS1Q3SzhNM3I3cjU1ODFjRjlHdTByNGViVmtKNlcxRzh3V0dV?=
 =?utf-8?B?N0RMNU9GOUZORGR3SHc5ZlhiQ3B0bHNVU0IyVENGL0diTTYwd1hidTFjQkYx?=
 =?utf-8?B?dFJ4ekFKK0h6SGhBdHA4MjV3alhZNzFKaVpOTlJaTXBxVWVRUEUxVUhvaXFQ?=
 =?utf-8?B?NlUvUVZJdnU5aS9KRGNhakc5TDVtYW9aOUFjL0FWTmpDMWJYQ3JMMTdrajla?=
 =?utf-8?B?aFIwZlgzZVdBRCtuOUxBZ0QvVlo0NnN5a0VwK1Rabnc0bFR1RDRxVSs4OEZl?=
 =?utf-8?B?ZFpzeFBYaGZ0TUJIaGhGSkgzTXpPWlk0NVVqekVkcXVtTzhFRGtRZUhuSlVh?=
 =?utf-8?B?RXBDSmtHSUYvUDFuRm9FbDZhV2ZPRkxhK3VtS1B3Vy9UV0JneWJobmp0Mmow?=
 =?utf-8?B?dlNIakRzblBlZ3c3eExFMDBCSEpRU0JQTmc3U09IS2dQVUJqVDJsaXdjYjF0?=
 =?utf-8?B?a2I1NGZHajV0ZjA3b09LZmZhKzU0U1BaVkgwR1k1R1hxZkpnbzkyZjZIdUlq?=
 =?utf-8?B?Z1hkMTVGSWNVQ2l1a1ZtWXFFN3ZoMDU1MkgyMlNKQkdSaEdwZ3pxSHRwR1lq?=
 =?utf-8?B?ZTIyMmhodEU5aVg3STFzeFFFRFM2WDB2WUtFbE5iTmJRYjNLRndPVFpXaHRS?=
 =?utf-8?B?MlJtTEx5bmtxRkFlUlloSWZqd04vUXJZdjJtV0RYNTBOdkErZHRJVkVVK0Ni?=
 =?utf-8?B?bmNLdHpKZm9IYUd4MWNHb1JnaFZzbnJTNXBKSmxFZUE2ejFuMVQwd2hlOWJV?=
 =?utf-8?B?Nkcvdzg2VSs2MGllNFF0OVBlUU1LSnlzUlo4V0dsZWZjRVVqeDNGa1cxZzlV?=
 =?utf-8?B?M2x3a2oydTRxYnQ0MmM5N0thRkJzYncrT3JiMlRSVzZkQTNlQW15TVNpSGg4?=
 =?utf-8?B?L1c5bnZLYkFMSVJEWUZKOGhBNHYyb3dyVzhIR1l4Wi90QWpaTnpadW9MQzli?=
 =?utf-8?B?MHFPN25lS0RUbXBLeGh6NmxGMi8zY3lZQk1rM3dlTTE2MzZ1OGRPanZIeURi?=
 =?utf-8?B?Qks5cDBseW15TnkvdEkzQ2x6bXc5N2dlekZ5ZUZ4d2ZFRUdDNFdzcHRhUWJB?=
 =?utf-8?B?N1Q0SWk4bEErYlZXNURzblZHRE5aQXhZVzhnVXBNcWdrbVNDMWZBbm1NdVpj?=
 =?utf-8?B?Q090M2tacGVaS0xrMVJsWGxVVElqTWlBVWlpSkZGNXlOQWlDYkJuWVV3OTRF?=
 =?utf-8?B?bzNGRU45dmVZcUo4aVd1YW50b3hXc2U0cmxCSFltTmRhSmhHeXBRc1JRY2Rm?=
 =?utf-8?B?Q3dwRzRzalh1blBrVzZzUlZ2RDBITUl4SG5YQnNXcHREQ09GTFdKcnlJb2Vu?=
 =?utf-8?B?d2orVSszR0VQL1ZyYzE0SE9MWWk3NStXSnQrbVczZldnUUc1bjFHL2hneU1Y?=
 =?utf-8?B?U0RVMTJVUkVVbTIwa2FNL3JsY1RWNmJKK2pnUlZhdjNkTzJMMUVHdlVKYVhT?=
 =?utf-8?B?UGFKS1lrYmpkN3RvdmhJK3hYZUxtRWlkUml0b3JydlJQdGc1aWVHNUtna3Np?=
 =?utf-8?B?WFpxanZIM21LTitETGpkTVQwa1BXdDY2NXlSTExvbDBLSStnRk5rMHJRQ2k2?=
 =?utf-8?B?cWpZLzNwV2NBc1Fvc0Z0ZXVsSjdESXIrQ1dOWjVGMlgvd0RjL3BtR2pGZTN3?=
 =?utf-8?B?NlFjdldISlBmNmZhMVlaMi9vekd0RlptOHQ3VmJQUk1mQ0ZDU2JqUFc2MEpU?=
 =?utf-8?B?Q2dlVTFQVHJaMXZrNGFrM3g2c0JtRHFubmpYS2MzQ0hxWmNsRml5TXhlL29Z?=
 =?utf-8?B?YTNZUS9pMHlMSnVYOE9Ca1JYTDZROHVqN3lHZkEzeW1wa05GUnNHemd3bkIv?=
 =?utf-8?B?NlY1UWlMNDNFM2Q3S05leU84SXdOVXN0VmNKcmdQYmdjRU9SZ0RwWlU3R0NV?=
 =?utf-8?B?cEFXTUdjai9KSEN3ZEZtK0NPcWpwQ2laaHc5SDlreGN1WExESkxUNjJJbjh5?=
 =?utf-8?B?bnBjcVltSXJ3R252bTJla2ZBaDRURDhzMUxmS0ZYQ1Q0amJZNG1GVU45akZh?=
 =?utf-8?B?ZG90U05VVThMSDNYOVFGSSt2Rzl2Yy9QS3ZqeXNkTXBkVHdncGhqK1ZtbUxi?=
 =?utf-8?B?eHlKSk1Nei9DS1Qzc0pGMzloUU1kYWZzTnVwU3NHL0Y4Z2pZaGE4Zz09?=
X-Exchange-RoutingPolicyChecked: Yqwz7SSdjrBes43iCfmig7nDyqiIz9g5IgT5TRNE4nUFE160vQHeGFYy3zc86mvaQtpyS8Ccw2Um66/Vpw/wPZmFV+ACu+TO+nHA8KQ86p3ESUx360hl6J55FUAbb803dF4rwN6a79RKpfRuXXvjXd27O03HelRhOYwse7BPeARsZNMPPcf/DXa+FrPEwB12PQKtoOz3Zr3ryRSEI78WWWVwafEJrLd7Oc500HP0nV+2BYSd8e2mJV4uokIVckpSHMWj1jt+Jl/HXmGd9SziEm2U6wTkpzS8JFd+Lc88mk7HFBPByX2KeVoTcxt3UvtBbo5oP1s+bqykYQvZis4TAw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d51f96d1-090b-48b5-e968-08df5167ace7
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:03:04.0332 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LAJIhPPziUL9Fzk/UMrBI8p+tbgqsq9NA944vyF6TZsmoIR9N8TcFYIrKCzmSSW55Usu2yZyoZ7q1HEIBhXWGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6369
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

Hi Vinay,

On 13-11-2026 07:41, Vinay Belgaumkar wrote:
> With a sysfs interface available to disable RPe now, we should disable RPe
> and then proceed with the test. Before this sysfs was added, reducing min
> freq below RPe would automatically disable RPe. Now that we have a dedicated
> sysfs interface, use it. Tests that reduce GT freq below RPe should now
> directly disable RPe instead.

Please use tests/intel in the subject line.

>
> v2: Init ptr to NULL (Anirban)
>
> Cc: Sk Anirban <sk.anirban@intel.com>
> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
> ---
>   tests/intel/xe_gt_freq.c | 12 ++++++++++++
>   1 file changed, 12 insertions(+)
>
> diff --git a/tests/intel/xe_gt_freq.c b/tests/intel/xe_gt_freq.c
> index ab1c30ea1..8a03f286d 100644
> --- a/tests/intel/xe_gt_freq.c
> +++ b/tests/intel/xe_gt_freq.c
> @@ -387,6 +387,7 @@ int igt_main()
>   	struct drm_xe_engine_class_instance *hwe;
>   	uint32_t *stash_min, *stash_max;
>   	int max_gt;
> +	u32 *stash_use_rpe = NULL;
>   
>   	igt_fixture() {
>   		fd = drm_open_driver(DRIVER_XE);
> @@ -397,10 +398,17 @@ int igt_main()
>   		/* The defaults are the same. Stashing the gt0 is enough */
>   		stash_min = (uint32_t *) malloc(sizeof(uint32_t) * (max_gt + 1));
>   		stash_max = (uint32_t *) malloc(sizeof(uint32_t) * (max_gt + 1));
> +		if (xe_sysfs_gt_has_node(fd, 0, "freq0/use_rpe"))
> +			stash_use_rpe = (uint32_t *) malloc(sizeof(uint32_t) * (max_gt + 1));
>   
>   		xe_for_each_gt(fd, gt) {
>   			stash_min[gt] = xe_gt_get_freq(fd, gt, "min");
>   			stash_max[gt] = xe_gt_get_freq(fd, gt, "max");
> +			/* Disable use of efficient freq */
> +			if (stash_use_rpe) {
> +				stash_use_rpe[gt] = xe_gt_get_use_rpe(fd, gt);
> +				xe_gt_set_use_rpe(fd, gt, 0);
> +			}
>   		}
>   		errno = 0;
>   	}
> @@ -481,9 +489,13 @@ int igt_main()
>   		xe_for_each_gt(fd, gt) {
>   			xe_gt_set_freq(fd, gt, "max", stash_max[gt]);
>   			xe_gt_set_freq(fd, gt, "min", stash_min[gt]);
> +			if (stash_use_rpe)
> +				xe_gt_set_use_rpe(fd, gt, stash_use_rpe[gt]);
>   		}
>   		free(stash_min);
>   		free(stash_max);
> +		if (stash_use_rpe)
> +			free(stash_use_rpe);
>   		drm_close_driver(fd);
>   	}
>   }
with that
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
