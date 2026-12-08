Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1543A606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nPHCDoG4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F28210FA0C;
	Tue,  8 Dec 2026 11:59:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5198210F9FE
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731172; x=1828267172;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=GEMTnzz5xxj0BCS3+J2th41PWalLtWZ4PB5QKNiNw9o=;
 b=nPHCDoG4fv50dVRjQFxGThl4+Nu27O73rmhHM+w3tv4pupw6JZQEPMQy
 +cYMTvFskNFmDU9GF0FrmeYkr1FxUg5ETGyZl3FFl3+P8Oahvz/7z6iSB
 bFa10EXhN74HCG204vVZ9t2dOnhYf9ujlz2KnCv2RkNJEkn4cyn788eFe
 teN9gsbXODTaO0ijum/Xu4rIKpWPQt6E0GjHrd0XWlNdBBa0cWAYYX1Wa
 1ep+N+7ZJK2ZBAjedZN97Z0N94cfp6uAB2m0knGtXiICmC3V8rwwefQCd
 29vpQw2hXvlTYoTO8OQedHvQKYd1s2oNO3eHToQP7OFSgGTBHWjK1IdSn g==;
X-CSE-ConnectionGUID: ANVEEbCFT0WQM0MPcsgNrw==
X-CSE-MsgGUID: LiwqiBXyQku784IBd2VCiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582315"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582315"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:32 -0800
X-CSE-ConnectionGUID: Yo/6sAX4RA+ZhvbbVnZ/rw==
X-CSE-MsgGUID: i6A+0vwnTr+nN3wJW5EXoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15557567"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:30 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:30 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.2) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GCmLRZ5k8YSVpkJ6CfKlqyY+aIpzQbcXXIZ4+hpbnwwa+TPf2ZOAhuhC5hysHCstXu3mu0TxY8CjXJM5+aqsQ4GWOpGs1QF21VR6yT13QWEr/9Ovxg/0tSQMbAjOMtc4NZbTs8yRa5zJ5cbI7Kes+zKgxEWg/ZJpnzvdJv/AJ61GrULeBrtsVIF+dvCcmaKau7rdvAJzdsoikOCTYPfOzFfp8KgMxG3VamRZc/XGWspKAW3f4S3awEl6wZoeY9tAWU1XoZyhM81PQ3hIxDW7fTKclrjClwW/8t3JNRFkCDUpO6VkDKmE+KObftrxBpl0nqkBb7DMY4AANaXOzog5dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GEMTnzz5xxj0BCS3+J2th41PWalLtWZ4PB5QKNiNw9o=;
 b=i9UxUmo7HztonpaSL5JjR+4qVGIvnFXYwFh7BAtmVSI+gLX8LtlGPQ2lIXrf8iMK6M50GzfzSnZJ63Jaskg5+ZnlM33FB02PLc1DLXuqJVC5G70jFvyN1si5LY9d4bcgLRS2LYZhftCAGsPpz2GSyeDXDEgsOSqiVfshXc5R71jIvpQT3VPjoOTigI8sgP35cfyjTmvd0YIGBZ4jIgNUxQFqW/s3hVTklQxF+4E9BNHadErt2Xf/byniY6QLWg57o3O9gaP4Dbcf/rAxd8Fvv3U4KmKWAXUsQMlV8fUV1cpHX+sYkJD0yru3PYfINss0r1I+IZqpte2qIUwF7T5oNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:28 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:28 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 25/25] drm/i915: Remove now-unused i915_wait_util.h
Date: Tue,  8 Dec 2026 12:58:41 +0100
Message-ID: <c3eb95671e3f25b1692129752101530f46849311.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 36dfc34f-ab9d-4b1a-8714-08df5522b608
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: HNBOdtQXuTbL1wEOZOehhAHADSpwN9rGdx9SdrRB/XOwR2zEbuQ7+l8bv4qN1XqzH+BWSVnukYUOFHmZnyCb7Ho6YhkmBhEaPUgWtydjPRqXgxxe33THaJLtHLI+/LDkOD8TS3HCIjPVp2r7srH+Rr4o7uOMasqZPJIAb0+Afy5fZo3M1ikUu2RikaavbYszYFliSxkpnU7OKiUVMWBU2G0oPZvLvvL86tUiEkWo7Z6JBpjvSlp/S07b0hvsfmdXoV6wP78PIuiq/cU5xOb4OlLwJFmUbG3p6U5UGZlm5PL7qRjR/AnYrz+mR/1chG8lJOw7ijYiGD76JWimGVAq+zFceYpYS0ByVkktto6ZsvZtdDKNQvzfw1xqU8EsxKPuWKjJWmOWBW4xzba2hVKqGCzWxsAJDiNgRSOFbLKYqRE/HQ3iNHyaRFDiy1Ll7LY/OA5JrQ/s79/2FWUJhcng9Pir9MNWnYajmd5R3I0OLPLw6LKZcEGP4hq2VphKThH0Kod44QrumHF9LdZRCHW8Kl1pTSAzDmhC0UrPpUic3yH5CtLMAF8NbvEm/CVnBlJOpUZR1pPHwY4Vm3rDahLbyEyvzY2MqEMaUwyJon1jEVnR/NkFASN32NyJX3eGB5r62z+fKr9Lc8YmO42V+YPfDHcXSciCK7THi+XH8rtlMRk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UUNNWUw3NmwyN3VlWVN5VFN0S3pxMWNYRi9aTU9qNE5laDBaaEtSV3BxYzBw?=
 =?utf-8?B?WHFjdkMwRFk1cURkZWJCRUF3U1IwSlVsVXZyVXhCNWoxQjNLV3FGV2dmV2ZR?=
 =?utf-8?B?VG9LT0p2YWpnZHVBS3F4TWRaeWVhRWtMUk9zUDI5TENYeEZyZkpkRG5XbUVl?=
 =?utf-8?B?elU5UXFxcVhMQmdDMjZod3ZhYTgxaW1aS0hRV3hXY3hLYmpBdEwreE1VUTZL?=
 =?utf-8?B?R09ZaUxiVmk4RVoxelZFT2ZJZVdRYmNMeW4rb1kxcG5XMWtJNk5HTWZCMUtu?=
 =?utf-8?B?NW8waEJ6b0JiTTlaay93ZDZDOFE2VVF1enJLTFhMM09YcnNmZWEyeHhSSGVh?=
 =?utf-8?B?Vis4TjQzZnQwNTczSkoxa29YMUJRTXIyVld2ME9uTjJrQnRYMzlpSEhEUkF6?=
 =?utf-8?B?QWhJTC9uQ0dGanZuMlZhelkwZVRVMG1POFhEY3Y0ZnlhY1lQZm9iQk03dFd5?=
 =?utf-8?B?YVdidHZKRjJSS1RSVE1UVC9VTCtZNUZGWGwvc2RaODNaWHFva0pOT21RbVNw?=
 =?utf-8?B?b3hMUUVUdFJaUUQrRHJobzlXOEpGdUZxMXZxNHMxeDlSZXhWZnlQL2ZCcWdB?=
 =?utf-8?B?V3g4cWdIUHlHeUpYL2lMeVNLWG5MdlpiVERQUTZSbzkzMmoxdW56VmlwK2Fj?=
 =?utf-8?B?bUZLSnM4ampBdVBvMzBIL2VVMHFLZzJOaVBpMmgzQjZwYUNGRTlLajJ5Z0c4?=
 =?utf-8?B?SzBqUHFVZ1VzbTM2ck9RbWIrVWpyYWRxVUw4UlBHMFJnQXdwbGgxVHd6cDBK?=
 =?utf-8?B?V0FiTlJydmxhc1ZkVnBCdTFDODY0RHg1WjFRU0EwaGxQNTVnVnFsaEJUNFQy?=
 =?utf-8?B?QlZLRWcrU09CSzhrRExQNTFwTWZ1NWw1dC82dEpTRlE1eG1NWVl3QzBIRmVh?=
 =?utf-8?B?bEwrNDJ3ekRPa0s2NERpZER0b0x1cHBIaW02R2FPSG5IMTJPOWFCWXh4aHNs?=
 =?utf-8?B?ejlqazZIb21jTFlHOHB5cGRPd3ZnejM3K0s4Ui9uTE52V0QvYlJpUWxzSFR1?=
 =?utf-8?B?WVlZVTVJaU9UR0hVdFpiaC85cDBQQ3VnQUpRYVhkVzZGaUNjNndRWWdwczRk?=
 =?utf-8?B?SkkzVjhScExyR1NjbzNyWHdQYnRDNWdUby9wRnVLMG51U2RxWjRlQ1VuTFRO?=
 =?utf-8?B?WERseFVRbzNQRW5rUmtPMXFFMnFPZUNCUDJ2Z0VsMnJqdmFrUk9JZGsxY09Q?=
 =?utf-8?B?WkxsVHdsSTRSWVQxbkp4Yi9hL1h3d0Y0M0JUQnJqMzYrc2FYbi8wZjlpdWJF?=
 =?utf-8?B?MHRaRkZmT2UvQ1Q4cytXeHhNd3IzamlzL1h6UEJySzFTcE9TVDJRemJuOExZ?=
 =?utf-8?B?YkVmT0drTDJGSTJadmJwZjA0U1VXU1cyYlVLVFNmcWI3S0I4K2tPaUdmQzBQ?=
 =?utf-8?B?MDZXeG13YnpLU3RRWG13SzFFZlNsaGpSL2o3QzVRUXk0MDg1UEtnd29uMG5k?=
 =?utf-8?B?TnhXWDNFdmpONVdLYlYyNE9WQTBSaWJ5RzVRS25WQTN0aDZuMDRaYXRvZ0VC?=
 =?utf-8?B?NEwrZFZQa0xmMGgrWC83WGFBS0JnOFBtQStBTDlPYXAvZURZc3RxWTNOQmNx?=
 =?utf-8?B?ZEZzUUMxYjRDMGF5dDZBQTNtUEFpbFRoVU5GZTVjOEJZTzBTRlFRSE95NTVR?=
 =?utf-8?B?bFpnTXJqcnlmdFdRN0hieGVYMUd4T01kR2pnZS9ibTUrd2NQMmlLL3ZCSnlQ?=
 =?utf-8?B?djJhaVVRelVnNUJBOEFVRGhXd0lGbmVsaFpBZ0NuKy9xSWdvVXZCZzdDSDBG?=
 =?utf-8?B?VWhBQUpIeTJyczVXZW1uNHNjQUs0RWErUGdEbmg3RytaNHp6N3JMRHhIdDBi?=
 =?utf-8?B?YUhaTUJKYXFvS015dFlZYkdzSFZtdmFlSjJrd3Nab2FZOXN1SlQzWnlkdEVE?=
 =?utf-8?B?RHVTZlpzQjlhaml3ZGpRQXVoZ3hVbFBQQkcyVEFyanNqVXpFZ2Q5TGhsTnFo?=
 =?utf-8?B?b2d4VnJzaFlKWDVWZTlBaGY2MmQ1YXl5RFJPaFdhUFRYTzgyWGV6ZHJoaU1j?=
 =?utf-8?B?TEZHYnBUQWRSaThkTUxMODNRQXZhN3FZRmVIOXRxUkx4WFZacVBsdm9DYjVL?=
 =?utf-8?B?VklBMWpRWXFWdDRvWm9vTk5OU1ZFWmRIUEhGTnNodFkzcEdxSjZiYmxNTngv?=
 =?utf-8?B?UjBONnFYYmU1VEdzRTU4Z2pkdkl6ako1SlcrZTBsTE1nM1AyN3A3RVI4dXFs?=
 =?utf-8?B?enNvNHF0VFBWUDRBeDhxZHNBbE5RUldvdGwveWIrVEN1aktyMWxTSk9SR3NF?=
 =?utf-8?B?aEorRDJPQS95VHZtL3BtSk9nOHYwL1VXSkFGbDdIK0hsS2poT210aWNEbXdX?=
 =?utf-8?B?RUhhbFZmM0dFU1NWd1AwN3p4aEJpZHJXa3lPMFBZSlBIRllBUnlRRFJEd09k?=
 =?utf-8?Q?07oEBhY2tgboCBG4=3D?=
X-Exchange-RoutingPolicyChecked: g8fy5OxY5MLc4/kRQJ9IQFob6QY9M19yBtn6gftekef8s3CFtoH21nBANxH7dX2/B4pu5BSA0XJezW1HHc2/KlDfN5I03BP41oM3COuV6akK+rID0SjRcnGzRbPuja7lzKBPqYScWmVTrbduK9mioFmRz6dCCbXcN3BIm8AWF529XEh5NZr/F5Q6ntHSVUtOohl/7nHfJeNhCNDjDKPknlmdWeaWa9HZhHsOOIwhv7YqqpYY4OmRkFF+fs4IU2X7+Mb28dk4at7MIqmqw+t60jOKvj9aVpUSctyyu7D4+W6yHvJ8WfJcDUcqHEQoN5maGvAZtsy+vXSkv3hvADbwRg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 36dfc34f-ab9d-4b1a-8714-08df5522b608
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:28.2364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kCgjRKONCqJjRvqU0XrSRDKf3u839KweNWZDYLZt9hMhj0ADUnyQYzuq8U6GHyi8jaz+LoDcCEa7aIH7nbh8sYlJoOdkCx+q6VhINRE5cPk=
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

