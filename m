Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4AE606A32F
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LADQShcu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3757F10E449;
	Tue,  8 Dec 2026 11:58:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7526310E449
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731119; x=1828267119;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=QZU3humYGgp4fgcWhuInAeFDzBefi0lKf24CvN5mM2w=;
 b=LADQShcusj9a/B9xYL7SWFYhLopVw7zbdBkzkHkBoDC1v8S/UrWzHUTY
 Om6EvCGrpZJn/6hvQfyGUJw8wEnNaE2KT/kDhF5MnSDzEwnwMsglPFQGL
 6IUrfskxt8yqnsaXdLuxB6yvmksiGtdggrMhvpav0pdKPbdOD1dSficwQ
 LkQ2i868W+YoOs5BirjSe6Whl8iKh9H53p64G3dy+60pmQ81DQ5V0xNx3
 1G+BKk1mlc1Z61Oul063Dzxy3HGU4Zj2ezxi8TP4jZkDjNy4pU6RoA2GD
 smvcinFx7p/T5+iISn/ggN2+qFBKb2tnsyePSnCc3emnU6J8XchXIq3X0 g==;
X-CSE-ConnectionGUID: vPwaiUApSFup9pUUIy9a7w==
X-CSE-MsgGUID: b2wB26FbRja2jJdNBhSXpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5717216"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5717216"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:39 -0800
X-CSE-ConnectionGUID: XV4tLZ6wQIiK4rHusFKT6g==
X-CSE-MsgGUID: 716YVK3JTb+YvKCA6zNI7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15503153"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:39 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:38 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:38 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.41) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wMHHe8qHxBlK5JQLaj5IF3xcddBCf8rLXKOuX/UbuRz6VvLvRK/yZ9wYVZHiJA9o04coxB0fifmIpYs4GJ8ixvlf1lb2tNqPJ74AdaSkuuFrKGLzk6i5TCcolAz51GQArqlZOvemM5n+k+OkbnBhLWAW6HfkUjLJhRZ32p2fV/z/7gl7JbzjdlZGLIx1gtAvNXQLb4nZ4wYiLDsZjRkZMwULYGN56Lcmweh1/2iqgZklWHYQkqokIYalOHt9a84KvV5tGheqNt9bInk/bpUqV+gw/NI6z7HVu173/nVPrO7jrrJza1B2dCI9A9mRHdbUPeCc1MUKUJkT2gvoysR5gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QZU3humYGgp4fgcWhuInAeFDzBefi0lKf24CvN5mM2w=;
 b=GZCwSPnNl9VUuk1LbUO42M9bMLxvLChmA2x5puxQn/4mmDrkCVCMXcyXpyRr70n/dFINmn/mGVvy2/jQ1rl+GodP0UjrZp3beejndNRQr6MtU1hkKDkcUdDbKi7DTL3F9wUQuIufkMF5WooiArPEH3SBQgsw09imHb10/I5iYS8cWiKe+WC+9yAtvY+RzG2pBd8224rSMwf/o667uMGlOOkQGftiroohAuBAlf/Nydbu+Z48QFxMECI14xmVrL0Ym23bTKnjMM3izc2HNUZVERjCJNBIy6ca3g17rIC3yYf+hKc7eqqhGbuufQw3SkkGFC0rEYw/LPgaEa7AnBeLdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:35 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:35 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 00/25] drm/i915: Replace wait_for() helpers with
 poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:16 +0100
Message-ID: <cover.1796722009.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2P291CA0035.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::11) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|MW5PR11MB5812:EE_
X-MS-Office365-Filtering-Correlation-Id: c4586157-4370-4cd8-3370-08df55229632
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|18002099003|261021135927099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: CLL2itSbW/HbhZ5hiRqrVd77yRTKO0uaWMQC5Aod+ckRZxxIC8GLNDVZNtTdCq0bn64IAwIz4iqA/39bH7Wng6xhMd/lh7t4UKXPdkwi9+9tf2jyoL186t3D+oBL10UywRngPr8PjtT7zrsbC/lbySZpR+Duo0+8DsBO8aFUauVd+SqRr4gRmywdeqk3T16dPhWINamAtqeGMq4KlBWXcJIT1MDFUWKeViv7UPghmnRPWWD/ht2bPxoCVrqsu5jboRXxXVIRUJxbma6DZLkLuuPTiYACMOCFQI5SmVkNivRV2rLwkQy1iMg8fWqtMrDXL5aNH7SFoHBwSbqKVQS9YnO20gRZWAUFF+eDqkc+zCIYV8HhqgP3r37ksG/96H4xSr+pWQmH3fe5zZW7MPsUfddyCYT/44n98u9RN9Q2rFrkWJYwDMwFIxvi4q1oqpJDvAeznbwQzTbi/a5KVr4HsC+MXSPgMLpKWIJgHclGMV0z+Aq8qcfOsGriN54NDI+Vck/mLSChL15FmUoW6lkfGWKneDGEbAfvSTTrG4SSkFPwVjPbJ9jAjg37UhNuqYbsx8Tpu7Oxk37yFonPiKcyjj1pNMjKft8rHB+tuXsnE2/mJl7l0AgLIew9hfwVJc/ZCVOHBtt9UiTckS5YF1n8fDo0Zx0O0r2xIAbwvvNmLaY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(261021135927099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LVNFjGQ49aA0VyirFfYBD/mtYQCwHRWZtn1qjSbv2rCS6r9s2rilPDQflWoT?=
 =?us-ascii?Q?K41kBfjE2woGtIBqjYvP1Z9LK4lQbUrJE9lccx9fR2Aj0qCH1wRFuPpalCR3?=
 =?us-ascii?Q?ePbf/6tnxW+Y15jOcfrszu98/Lu900PhOXICD5/MzXyw/VoLSwnMM8/+krmo?=
 =?us-ascii?Q?h7LlYV+LlNUun/TeocCjt9wCKIkBicjR6Uy1ouIfEu6kyMB25chI94NWdPg7?=
 =?us-ascii?Q?Gi65u5t/wDjNm4lw5Qtc8Yk7FCXTve9ViKOhQ+68Slp49pEvCgJ3/C8evZui?=
 =?us-ascii?Q?mTmmMsYWprCTps4CihqMMwy+Kd+UWnEPjq5/bkaUvpxVXDK54Cu9Gc3VD6Se?=
 =?us-ascii?Q?KJ8qA/ZlCF8FjKjO+dHs8LmcHDZ60X5ZO7DUiDNyIA3cBGUZ716LTVsEO7i1?=
 =?us-ascii?Q?0oP2zYnVdCZ8MU4wn+h2pk0xYqpk+GJfhm7GaNYXmQi/IMrkuqnUd1unlZdC?=
 =?us-ascii?Q?BhrMFUFNJK//JtplzB7SVckZ6BBgV5Nn1HpPpEvtJRfxHiui0LbpfaB1xsUL?=
 =?us-ascii?Q?kpIntC/DSvx2Tubrs/fOvGwRLm2PQwZwLRfKKXv4rbjYtvphkXUdXLzcs7Pj?=
 =?us-ascii?Q?9KJNi8xOnMtepDw5PFpPMqKDpE4v67p5prMeym60k6ez64y76NJ2CplD+T11?=
 =?us-ascii?Q?HasgjMrJk0JfAxFzKwig3uJkfd1SHtk+l/q1lA07S+E4wW5t9pF08sAYWvwn?=
 =?us-ascii?Q?bkbjqyBNPC0hYQ9kYjB/6+rrXip9WRvaxmJQaNGppeODA2H/71H79SJcKWK1?=
 =?us-ascii?Q?pKBlfEaORuC03VmdU1Zecz5yCV63DSKPagRoYVBxk2EcXNIOYtYuBU8cSISd?=
 =?us-ascii?Q?LYub/aU4suJV/8AEs68QJWq2fgn8BpVBj0MsWtQyBAfoKnoeApZXNZPEjA3e?=
 =?us-ascii?Q?64Eb7py/amxsGOhnxiEKrN0fSBvs8Cge+5C7hRD1T0Fl9AVcl1ZFjhr3v9Oe?=
 =?us-ascii?Q?oASo/2ePcal7Fq9DMVFtdXV/t7ps18hIB+zljjuYCBmTsDzdoWxjSW+Hx51u?=
 =?us-ascii?Q?0IOjU5aYMRUtXsPiLOmUM3KMG1SNF4SJUefm2GsKZ2u80Huh5K3TK837YFcx?=
 =?us-ascii?Q?7FyNBpep+Wex94tIU6oH9LHRjL8yiFNEMKwqy3H6YaiAFLAZtbxbNc7qRUVM?=
 =?us-ascii?Q?CKD0ePOJG5fG81wO31kJ45ydwsFpLJ1A7z+RMO6wZospizxFi2MnO8TB3URm?=
 =?us-ascii?Q?kdxk/GSexSGAqcRHEkOkbb9Tv6Nv4YD4LYJeOO0fAUa6QTqGEWvOsyee1Ycs?=
 =?us-ascii?Q?lq4Huuo9zqSr5C9gt/ntHyCh2OI7s7MSJRcwrKVG5jWKDy8esPuOJMMQc+CC?=
 =?us-ascii?Q?kghkyxB6WyRk8b/59HlB7z5m9t5NzXeoYqY9mtHgXv3IbjaOxekPOnbGzH3H?=
 =?us-ascii?Q?KDpn0LBjjZFLZvYkgxhzeBXlda0vPmM1+975nHCs3AFRQuznsT7FbRz7AD8b?=
 =?us-ascii?Q?5Ot21fF1jOoVhAqlKCkU4pex3KQu507SRi3pNkNo7+qHToul20qfqHg6i5V6?=
 =?us-ascii?Q?912Cow9j+21dIKbvBPjscofnrpP4reZpQou3WuXJLIS8O6BxL5Bh/8T4BSMP?=
 =?us-ascii?Q?aiMcw05YvdnPf6JyKhrYh1nuCwojGygniSBB16tV6IgSje0sHddIm311m/6R?=
 =?us-ascii?Q?dgS5tqjTSHoSNE/pfG5X2Nire4mbhqQw5jXUgxBzpTMEPM1bZs5GoGqG3H7F?=
 =?us-ascii?Q?cdsabxZy45nrTDZedoOnYF3C7tzOLHLycC8XUfWocshrGuKlyXXGGGbsfRRN?=
 =?us-ascii?Q?m+tCewPA0J9HmBsoYWdZGkO4qLso+ko=3D?=
X-Exchange-RoutingPolicyChecked: BnLp1bAy3jq6K3c67Q2jTr4SQPFG8tsToztwpGrdEEPTO9C9O97X0nogIIZQOBDKar3tcXZelyBPNrqxOt3K4uXWuRVfb6FqUF/RCrpBmXwzeOiL9toPCSBrSQeDKX5Blwx/xYPHwOAXJh5MTreEWbMPuixOsY7gEFA6UNa+amBRCmzPENea9RN/SDJq00eXBq2D0K+iXyQykNKb+UcmGtJHXzm/sLbXHRGprOIYNe1V1zhlvk8p9f+SSEVLfMCB0tN7HJJAJ8UNt9xvNIn7pQMdize6g3GNSsY7nM3OilpKEuiaOHObPzfN05ThA1uw38o595UenhzVKLtEhpLLjg==
X-MS-Exchange-CrossTenant-Network-Message-Id: c4586157-4370-4cd8-3370-08df55229632
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:34.8433 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CmvEEELzLNifE9sIv25/FRMYl++z4myQnfSC70Aukyd96X/4summR/GIiJzjmJ+X8o5UcH55jwRnRMN/tgaYeVrsNi+7L3jpVAnZq8B8xxM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5812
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an attempt to get rid of the i915 wait_for() family of macros
(wait_for(), wait_for_us(), wait_for_atomic(), wait_for_atomic_us()
and their _wait_for*() variants in i915_wait_util.h) and use the
core poll_timeout_us() and poll_timeout_us_atomic() helpers from
<linux/iopoll.h> instead.

Jani Nikula suggested this direction when he split the macros out into
i915_wait_util.h, in commit 65805c2ed74e ("drm/i915: split out
i915_wait_util.h"), which says: "Many of the various wait macro usages
could likely be refactored to use poll_timeout_us()."

This is not a purely mechanical change. The core helpers behave
differently from the i915 macros in a few ways, and I tried to document
each one in the commit message of the patch where it matters.

This series was prepared with the help of an AI, mostly because of the
large number of small edits.

v2 -> v3:
 - rebase and resolve conflict
v1 -> v2:
 - Drop the intel_de_wait_for_register() paragraph
 - Don't use poll_timeout_us*() with an empty op.(Jani)
 - Use readl_poll_timeout() in the live_forcewake_ops() selftest (Jani)

Sebastian Brzezinka (25):
  drm/i915: Convert wait_for() wrappers to poll_timeout_us()
  drm/i915: Convert remaining intel_uncore.c wait_for() users to
    poll_timeout_us()
  drm/i915/guc: Convert intel_guc_send_mmio() to poll_timeout_us()
  drm/i915/guc: Convert CTB response wait_for()/wait_for_us() to
    poll_timeout_us()
  drm/i915/gsc: Convert proxy waits to poll_timeout_us()
  drm/i915/guc: Convert request alloc waits to poll_timeout_us()
  drm/i915/guc: Convert guc_wait_ucode() to poll_timeout_us()
  drm/i915/guc: Convert slpc_reset() to poll_timeout_us()
  drm/i915/gsc: Convert HECI packet submit waits to poll_timeout_us()
  drm/i915/huc: Update stale wait_for() comment reference
  drm/i915/rps: Convert wait_for()/wait_for_atomic() to
    poll_timeout_us()
  drm/i915/gt: Convert wait_for()/wait_for_atomic() to poll_timeout_us()
  drm/i915/gt: Convert wait_for_atomic() to poll_timeout_us_atomic()
  drm/i915/gt: Convert wait_for_atomic_us()/wait_for() to
    poll_timeout_us*()
  drm/i915/gt: Convert _wait_for_atomic()/wait_for*() to
    poll_timeout_us*()
  drm/i915/gt: Convert pte_tlbinv() selftest wait to poll_timeout_us()
  drm/i915/gvt: Convert wait_for_atomic() to poll_timeout_us_atomic()
  drm/i915: Convert wait_for() to poll_timeout_us() in i915_debugfs.c
  drm/i915: Convert _wait_for()/wait_for_atomic() to poll_timeout_us*()
  drm/i915/pxp: Convert wait_for() to poll_timeout_us()
  drm/i915: Convert wait_for() to poll_timeout_us() in vlv_suspend.c
  drm/i915: Convert wait_for() to poll_timeout_us() in i915_request.c
    selftests
  drm/i915: Convert wait_for() to poll_timeout_us() in i915_selftest.c
  drm/i915/selftests: Convert wait_for_us()/wait_for() to
    poll_timeout_us()
  drm/i915: Remove now-unused i915_wait_util.h

 .../drm/i915/gt/intel_execlists_submission.c  |   7 +-
 drivers/gpu/drm/i915/gt/intel_gt_mcr.c        |  20 ++-
 drivers/gpu/drm/i915/gt/intel_reset.c         |  20 ++-
 .../gpu/drm/i915/gt/intel_ring_submission.c   |  10 +-
 drivers/gpu/drm/i915/gt/intel_rps.c           |   9 +-
 drivers/gpu/drm/i915/gt/selftest_execlists.c  |   6 +-
 drivers/gpu/drm/i915/gt/selftest_hangcheck.c  |  24 ++--
 drivers/gpu/drm/i915/gt/selftest_rps.c        |  21 ++--
 drivers/gpu/drm/i915/gt/selftest_tlb.c        |   7 +-
 drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c  |  10 +-
 .../i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c |  11 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc.c        |  11 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c     |  10 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c     |  12 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c   |   6 +-
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c |   6 +-
 drivers/gpu/drm/i915/gt/uc/intel_huc.c        |   4 +-
 drivers/gpu/drm/i915/gt/uc/selftest_guc.c     |   6 +-
 drivers/gpu/drm/i915/gvt/mmio_context.c       |   7 +-
 drivers/gpu/drm/i915/i915_debugfs.c           |   6 +-
 drivers/gpu/drm/i915/i915_request.c           |   1 +
 drivers/gpu/drm/i915/i915_wait_util.h         | 119 ------------------
 drivers/gpu/drm/i915/intel_pcode.c            |  18 ++-
 drivers/gpu/drm/i915/intel_uncore.c           |  46 ++++---
 drivers/gpu/drm/i915/pxp/intel_pxp.c          |   9 +-
 drivers/gpu/drm/i915/selftests/i915_request.c |  28 +++--
 .../gpu/drm/i915/selftests/i915_selftest.c    |  12 +-
 drivers/gpu/drm/i915/selftests/igt_spinner.c  |  17 +--
 drivers/gpu/drm/i915/selftests/intel_uncore.c |   4 +-
 drivers/gpu/drm/i915/vlv_suspend.c            |   9 +-
 30 files changed, 233 insertions(+), 243 deletions(-)
 delete mode 100644 drivers/gpu/drm/i915/i915_wait_util.h

-- 
2.56.1

