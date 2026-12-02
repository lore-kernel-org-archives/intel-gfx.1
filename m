Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64B6606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EIdUCFcp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BDAE10E61F;
	Wed,  2 Dec 2026 15:42:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78EA51122A4
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226115; x=1827762115;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=KrWQM8Cqb1alnvCo/StfRhSD73lfGPKm2Y6b2ax9hOU=;
 b=EIdUCFcp1eogniBPda9C/QIZM8qDAf3lAJ5UKv9AkYUEeYfU7b0YUw9z
 baNnbibLVDNsDk3+ZEnMZh8Hqm9PMQn81HhGpcV6CsGF6bxZpRAamOT8x
 DHuBBvw+opc1MHZUa2AP9Xn7XhR7PqDHbrLU/zGUlNhiuLR1cOZnMuBJN
 vx6XSFjLz7LwjBqdMIlx8zHAmS9mQlMpTlJ/BZ6ulptSh31ONpFFeiKZg
 dN0hgCCt/xJHT4eLybWIU02U/bfK2t7OW3oELZJkL25+kWUe1M36mXtFq
 yx3GLuiWBEe831CEigKGN6vOxc4oPLsbR9B6AqUbBra8IO8UisYaJwip9 A==;
X-CSE-ConnectionGUID: mbZNtjLQTAK8BU4HRGma3g==
X-CSE-MsgGUID: GgvIwik9T3KLp2P6Q5Azlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065055"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065055"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:41:54 -0800
X-CSE-ConnectionGUID: XLWL80yLQwG7tM0fnoPxIg==
X-CSE-MsgGUID: egVHn6AhTWWgjaTxF2wt2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772082"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:41:53 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:52 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:41:52 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.11) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o09bsIa+hT1NBX/M/3LwqyATWnig2BoJxLM6oM3dE17LhQEBLNywS9uQwqG6I47uCz3l6UuMLFFsaoJGD+oscFNsPyABnKJMZl/Oo8TGbVkyFLrNW0i87fEtmO6+xTgzzT1krs3CXR+0LcfCOS9kzDd5UMmgDUl22t/cpB2ZYOJU9EPgLFFxWzR+E5J0/FYZcsDTm/4WUcucjXQfwA+0/1sQBgq4Y3la0yHCx+7AdKra1OtJMWcm19cOqLagKStpDZZOuRnaOJXW1tTRgPTHJiYJwUoZzrfsQGZZNTGy6rYBG/fFzoDiwRKwz72OdgwXTbgCI4CiAz6zujlaI1HJfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KrWQM8Cqb1alnvCo/StfRhSD73lfGPKm2Y6b2ax9hOU=;
 b=ahZbCl8Mv9Fm5QpWpBmvkNglVqXLUMVJ+/AZ3aqxE6wZKOM3P+RArAjeM+eUUhLjkLbggpxbALG9oRHURS+Z+zbwqlR3Ktk2C+FNPcwctiNfWM5ScJamyZ9OThpnU1SqV7hCvGZODm9M3Q5vgX11q6mDcAQtbtJOWJOTczL6v9CdlWTSieNu+0ee2z2SCcMNr1fYHKKwSgRGalfF/k4IaydDwkZwThA4LBsbKs4laB4s8PdLT/ynLlQpbNz+D3zozgu+Lh3PQ+4oe3rUZSbZAXrNg8AgvA3mvmj6mvl0nkC+BNyXuN6AIruVk8diLhTh3VRSHbP9ak+lo9/q8jP8fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH0PR11MB7711.namprd11.prod.outlook.com (2603:10b6:510:291::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:41:49 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:41:49 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 00/25] drm/i915: Replace wait_for() helpers with
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:42 +0100
Message-ID: <cover.1796225423.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1P195CA0038.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:802:5a::27) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH0PR11MB7711:EE_
X-MS-Office365-Filtering-Correlation-Id: 95439d98-4629-4fc0-aa5c-08df508ac77e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: aRLcODv7nHDdpzqxvX3CpAT7XActtrTFUYyTVTMi6UELOypTK4TJaavjRj1q/f0xBd7tX9/nIBH5tBOjrGALyMuzNrPAN0zfnizn3y4HpGDaDlDMKIu6S8CwsRIxhdfvpR2VHS/UbQd99Iu0pxJgTzdtta7BoBB84eQXxcGb5Yw8/4gZ13DIp/x+HDA/TZh1TApUInJ6H5uFw8ZVT8aZwgGrvu55KS8uovrcxFXk7RY1p0l7ziRuVj+JyGSZK0vtJvARu3c5YQlsDdWMtwb0axN+Rf0aYnmvxpVVAjpB46z7wsQ/vupIFpGJBFuCMM3uU+CJ0I635V7KbfdwiZcgPX1/bxPg9vA/kgmFn0zvA1NmYlSYeYNmhW+XzBxvl6pT9ooax5oFuBZgu3Q1D51hc8cW4rYlADwYdxmmwEZspqHcrhBYRJtUsLbHV7qOGDl3B/zU2tNRBM7GaXx6dbK2pxFxqqxUbYXjmTjRYJzizK5yO15/tfzqLDFnoYS3HeqsRYtGbuUbrTFHRo1Esa6cCNJJE59AGxE4YLQUw4CcQmekfS3R4STbmuXSjkoYZyupIZ6/meXojtqDWKE+pSTxulfCpcm+rqd26RCgG3DfW907eybgETARj5gbrtchQGpz7ufGREx9+Ka1UeUGlXydwWgZuaEoayowKJDpOh9U2UY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UCf9U97JCUTo/wvbOX9Bv91yd8/wanFMQKthwlvlByeBESfO4dAPDY6egY0m?=
 =?us-ascii?Q?UNX1QP3U+fCcz319Pe5yjAienVeYz74ORIbplT9Htvm3XouqAt/ShU0DnBHN?=
 =?us-ascii?Q?HzcCGPr/CHcUvtX5X4CQVNyikixiR5t1c4LOmkXjjOCSDSRaqYK4LkE0KAz6?=
 =?us-ascii?Q?+isVWkVzbhzh7YXXg5+p4UsCmyViNYKK+8FyubadqXPbELTHcV73vmMSrzIM?=
 =?us-ascii?Q?swwsdLkv/mi1C62e7aWGknFMpuFKUEuv0F2fhLIpPSKBQ9TgIk/yzX95xrtg?=
 =?us-ascii?Q?OwDw77d9RX+nQ2u6Swk7Ldu4SLeI1OUJ6EBOc8XS36y19eaJFcet6cYS0xTO?=
 =?us-ascii?Q?uDccAbUyxEzlDbHCucAUVig3ewxmNsdQcLLPCUfeo053KTQtOPtnPSnoVQFw?=
 =?us-ascii?Q?Ykntv6ko6btozZi5Pmhp2yJwU3mizpZUsX1b6AmoHVzmrVPTvSOMcKNfwqMA?=
 =?us-ascii?Q?r6mKE2eW7Ry3dHtLQuWJHj05j3ipaPy/bL1QD/OAMp+8ct79JF5YvVsaKhmg?=
 =?us-ascii?Q?I9IdAAknQ9qCX106WCYJ+YRgKbqPW2qP8zvVYzivJqQL7Jyg1OkivjPu6wsC?=
 =?us-ascii?Q?DYdgx8vdBy0LpAuB7Wjm6bP6pltlpar9K81dJu4+IqxNpDyheNp7T9KOPjo+?=
 =?us-ascii?Q?0BAgLRld/B2mdRqaEi/Oj8AkFXVn8AuSrSKc/obgddLt9qHphGnorwpzQnJN?=
 =?us-ascii?Q?rZNr8JYaJ6Vy6DUXBzk+hWq8U9ZJVSViVWpf5ypUPOQJPdOJHLme5d7+0gAs?=
 =?us-ascii?Q?xCu9HTw0yNb0zsfSnukUvp8M+tixflfXC0LTsA+QelcTtrUPtafz+tIvoZH0?=
 =?us-ascii?Q?bZMtIPxvpMhqb4CGA8VxNviQYLSjabqRB/vQO5cMf65l+eJ+f5VwVSMOY2Fe?=
 =?us-ascii?Q?M5To8IuI3+m+DWKSGTmVCyTR/8mXwVKy9s2Qe934jNqdmmPWYpG/4TPTTvr5?=
 =?us-ascii?Q?Ceoa368oQJNCHGp7CljUEij2+6h9JzRx9dn17AvQG4b/gTmGhpbW8IzyNc69?=
 =?us-ascii?Q?MCiFloAtUjDdROcTV5PpqNcDo5QDwAXELSfKu1/MDIR/uCUbYhJnJHG76A1g?=
 =?us-ascii?Q?Dc/rDxMDzGRRk2p1gn3vnTHCAAmvgWtjIJsltAs+bq0L8ozg1gYPPsj21sqi?=
 =?us-ascii?Q?ccrQbN7rOMdW9EhkxAvPKOMy4nZtRgq+ukx2GjPrvu+cCuQ8tF7SrDyRnLvs?=
 =?us-ascii?Q?3CdehzoJ9LSh9fl5zw7Rm3bRW7XaPwXqAjo22qaZFwtA9+SkBwiAlEp+OI76?=
 =?us-ascii?Q?K2Y7CuQiWI/VXSYzhst4LezRYZN8wP9HIHYIooF8AXdeaR0J5JD8v+fjM7V2?=
 =?us-ascii?Q?4PTEX8b8M14xFtADXC3WbBlDW5oYMM/epPfhmQ7sXZNKlgqpUcTOIlC7SguA?=
 =?us-ascii?Q?Ciw4ISJcR+dISqA7DfqcmxeBv8AFPAY6bQvC0T3YHLiiruYQWzxj7xK9O9Wl?=
 =?us-ascii?Q?jhmX4UzHcyl/TeE2aoWWFfmH/diNDeZ4rOY2lvwQcHPK0bHXCf8IB45HHDUs?=
 =?us-ascii?Q?AlMwM+nnIi446hbWswvbn2D0Lq4+KRLSfRyl6+JLND9zlBiUpPes2s/PYNFx?=
 =?us-ascii?Q?7j1SBdMfOcwW5X2UgwFX9ZWi3ZV/bSQNxTh3rQMLmqsyufRLv1sR6lDjtyOr?=
 =?us-ascii?Q?KWOxr1yM+COXZpWW2rLmKx2hkrvr9ty7GzE+RVdH1VWD3MYhFHIqQEqCRGCM?=
 =?us-ascii?Q?oPaU6p4xxvhBDAXlLsGQhCkl7dr97Q/C48mxCcOWISlhIceYFMINW+DbhjIl?=
 =?us-ascii?Q?rVM5DojgU6p/UTTjXEukkBZ1h5/sFHk=3D?=
X-Exchange-RoutingPolicyChecked: KNKa3xhLaF94L3ko0ACQE728On80XYb3TprzL+mZ/qZVKZttySji++0tXXnATEYaCr0q87l0sM17pnJGrShoRlSgYsvQ6p2n/om3nB3E3tiRTY5jr3yJSupDZGqzWYc/2lYSNEdBelv0pxuAzS3g+zHjnsNs9UrxzIjORILmeAYBu9GqzG/ftKm47B45SA7tBdCch8Cy5l5AOEQy3GzZtIG+W8N6BQWto8iYKPQW1DkZ0dM/hultjzWdT40Rnng+tzhlQ8NNc8dIi+mCR0vyAO/S5xd9XZgtLHs38Wg23hxXQUqRydGc7JqqTYWKMqvlEsTW/3oGFP7+Ays3ULZRrQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 95439d98-4629-4fc0-aa5c-08df508ac77e
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:41:49.3925 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XRehlnTbhqqH5s88DQrEM74XtiF8mz9Tya/mAq6Ejbph66dwr1Gd8pZ64VU2xKhTlxFrRMDjo+Q4EIqOYXhLTXmQgwC2uhFX6V7coroJQy8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7711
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/i915/gt/intel_gt_mcr.c        |  14 ++-
 drivers/gpu/drm/i915/gt/intel_reset.c         |  12 +-
 .../gpu/drm/i915/gt/intel_ring_submission.c   |   7 +-
 drivers/gpu/drm/i915/gt/intel_rps.c           |   6 +-
 drivers/gpu/drm/i915/gt/selftest_execlists.c  |   3 +-
 drivers/gpu/drm/i915/gt/selftest_hangcheck.c  |  18 +--
 drivers/gpu/drm/i915/gt/selftest_rps.c        |  14 +--
 drivers/gpu/drm/i915/gt/selftest_tlb.c        |   6 +-
 drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c  |   7 +-
 .../i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c |   9 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc.c        |   5 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c     |   6 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c     |  10 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c   |   5 +-
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c |   4 +-
 drivers/gpu/drm/i915/gt/uc/intel_huc.c        |   4 +-
 drivers/gpu/drm/i915/gt/uc/selftest_guc.c     |   5 +-
 drivers/gpu/drm/i915/gvt/mmio_context.c       |   6 +-
 drivers/gpu/drm/i915/i915_debugfs.c           |   4 +-
 drivers/gpu/drm/i915/i915_request.c           |   1 +
 drivers/gpu/drm/i915/i915_wait_util.h         | 119 ------------------
 drivers/gpu/drm/i915/intel_pcode.c            |  17 ++-
 drivers/gpu/drm/i915/intel_uncore.c           |  37 +++---
 drivers/gpu/drm/i915/pxp/intel_pxp.c          |   6 +-
 drivers/gpu/drm/i915/selftests/i915_request.c |  15 ++-
 .../gpu/drm/i915/selftests/i915_selftest.c    |  10 +-
 drivers/gpu/drm/i915/selftests/igt_spinner.c  |  15 +--
 drivers/gpu/drm/i915/selftests/intel_uncore.c |   4 +-
 drivers/gpu/drm/i915/vlv_suspend.c            |   9 +-
 30 files changed, 154 insertions(+), 231 deletions(-)
 delete mode 100644 drivers/gpu/drm/i915/i915_wait_util.h

-- 
2.56.1

