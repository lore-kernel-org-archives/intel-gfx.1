Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FC4606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+YLoeF1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5150A10F2F4;
	Mon,  7 Dec 2026 12:34:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C77AC10F2F4
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646835; x=1828182835;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=eOEgKoUOPRF1woBUL4iC0pO/XA4ngIPBQbSuuLTxx5k=;
 b=U+YLoeF1rzsGiSDwsIjJP3dyOeFNNyRnB2rmrUvZsIb8oc8fay9Oqi32
 o8gjndEHIm/rBmSRsP20J80TaHrDO1xfXGuX/9tGSq86CyPFVlbEjbewq
 9uiN+pidscT1F627mdK94P/87SKUv/Pu61elIlEcG2HoBiIubUSiu7TeD
 9y9WSGV66w9BCvIBcrsoEo3lY+ZIo8tXZ3Mu6Y73EIYwmqYzpQzp7qGue
 Ag0HMnr3bpi9BGgK+NJS99ZtldJ6jzRUcrwEZHKFQOC8PsxrmS4n11e8u
 ighljlehiwXe9vcVofhZbfTAcYJqoyA6wvB8vghNffVHvOo9ExKV2d2rK g==;
X-CSE-ConnectionGUID: rnAkrGnrRPuQUvmzkvl/Uw==
X-CSE-MsgGUID: o20PuVZvRWaUjqgKvOr6aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630318"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630318"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:54 -0800
X-CSE-ConnectionGUID: TE7rnK6SQseFNqXsB+Z8CA==
X-CSE-MsgGUID: L+rYu5orQoGRFY4DU53j4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14937237"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:55 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:54 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gG+31XLSOQW+1nHYJFicn49b/nMS1SqeUESpJp/1YrZYNHYoNqtUoeC8G2+g/3sZFM7YipuBUf/iX9GWXipi5w/FPrp4TBZo5Kzx0SjKJ/av2TU9bql/TkOOudUT2HwSTqvNrKpp+ujBrqJcTsW6g5KGMs5QqF9iETqdoy8CEfUNXBisZKrPK8E7TFGRpHm6y9zPHj34qGhFao05CaH9TSwN9dnHz7ogsc52VKssdTtnWHx+cFzimMbN9mEFTMOjq9YrFSpUXyHH5y/IFYjllEn2UZQ1vhd5q78Oi/8M7hQpXdCNiWutOpaRAHOyY8tUIcEpol9erWPeY3b72cXWow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eOEgKoUOPRF1woBUL4iC0pO/XA4ngIPBQbSuuLTxx5k=;
 b=Siyg58To+jA42OJk3IcQZTLtQ/xRy+KU2IMIAY00dn5ixYachnCDE0W+zHg570ntx5zFtLj+dxY4ZLRTOTHpswKDzvLlUUUi4F6+cWPWG6LNwfFfym9OfXABJchA8cN9dxRGDKPp6QwfJbbVeskk3ryxO0flZFV0UsZbD+cSqsXa2pjJMFVP6s5w2uEZZLBxP0ySS1Ffl37tij1/wsq9wLrd0HsnCYhLeYG1RazAt46fJyDQaDvBZIdL+ZBAXB+SxbfB5wJfLsFBAR284j5g4/nwWD7gL/fJnPKGAFI1/0ovTKR+S7DFgGGmbtxKsvl3FSgHwHUu7IQ9eUY4COAV1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:46 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:42 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 22/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in i915_request.c selftests
Date: Mon,  7 Dec 2026 13:32:50 +0100
Message-ID: <c2a13f176492db5223382fee5cbc49a3343ef21d.1796632862.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796632862.git.sebastian.brzezinka@intel.com>
References: <cover.1796632862.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1P189CA0002.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:802:2a::15) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH7PR11MB6427:EE_
X-MS-Office365-Filtering-Correlation-Id: 10483cdb-acd1-43ab-74f1-08df545e5440
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 6y662s771W2HPQaTpkp/fVyI142PiR5q9E79WdSUxffvZoEtlGl+d9F8NGWWRibahiFqWsu3IBnmdYthzQZoLQgpExD8NgoOlee1Eh2LOzA2OX1mKJg+zVy316shbyO6b/6mdei8IqYEfjMDx0mT+uZdYEZNDQvwwkmmnlORGng2Lokiiwa1GNHI3azYMVjmjteNMm+cxYP38lxak8zevAf7qMJMkS0D2l0D5eAxHE1O7l2QEzHlpbr0V+kvJm/W0w1bwegJRUINjlAtihdroHmRSd65yNde/n0izz/NevyLsYMrFcYs2Ce+2dbZap+SBO46EUVoFtAtj08CtUug87wUs71Hxqt2RCuG8/8DZvwSEc1+JC5WPPOlDO8Q47tHqk+CwZksAtbYvJWAE19rRtpKev+oJQkO+3HHQGJUgARGUso4Rkg/V04T5eR/skqgdb8ybnhVzn2U6lNjGENrJ5yFUutA5dvZlCw2qDzWG4RyVZYDgr6WPaQhtgDrThMpRtNKYUr6iDvVphyVdlkPwdYa4qzyKJuoZ83FAu3Iv2zCfBRUwt1hqmrlyv+RfYNWqthBw9lGpO6EA35w4vMLkR68j+hGRXM73ViRQokU9b7A7+rZIAn2AM7BFFiZRpiDfwTY66ApAYgUE8Lk6T0rSciK0P/XzMANG7wtvvxFTdA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2/ncyx0JTiXsUA32g3Pn3mKJ5lZbnYfYpXlcTc6GZXp3sp3P8wtapcu+noYx?=
 =?us-ascii?Q?DSmMhxOfyE/6w5EEY/4mHOxYs2hGguel7WiprZJwBw4QBV0RJoq4hInK0WK3?=
 =?us-ascii?Q?vAc15f4qUF5D+tzwzNUEadFG+Pa1oARHRwChhhY5/OnWQsGYeJ2+tgzd63lR?=
 =?us-ascii?Q?jvhDO2hJSMjTM7rCodlNpnfVW3sLmk5sg8sAvXKOgRDF34LZS/5qnLv1Fxyj?=
 =?us-ascii?Q?0ZjF3nzAgQNU5mY78ljvp6D2xs6ZjSwr/PEUdLS/Sc/zHFJw9rszg8iZiKBx?=
 =?us-ascii?Q?WAx1V7DQCsKSDS7cdFa6xJtMsdCratoeGUd8eUJp+f79akWctekQIqcuRcv2?=
 =?us-ascii?Q?17qe8uFqalEwImH+VXhosvPICZociZngj8pcQtovXCortFhPwgokaAkjCgGZ?=
 =?us-ascii?Q?mWHrjoYvVlAdw6ivdWxdsdRAsem5yVU4rvfzMSljxesWOvOm3RzwPvQihsKU?=
 =?us-ascii?Q?wsXmPZwRM/84+3H6LxX+4upUh6Xk3fEOWUXr52FiOmufnFCcwV0R04LTblAn?=
 =?us-ascii?Q?wPxOZqUWTjxII91kdgEy7cuGgNqAWBvj+g/muJ4Gv6t1INLHG3wUNongw1FY?=
 =?us-ascii?Q?lSTRfjMAxJ+Me4L50LN2ZYBnvXUarQjnS7vVlYLqXjOiWx1YE21ElvAQyyku?=
 =?us-ascii?Q?QnhZMN8qGUK2C5IbEj8TGn4a3DqAowJPtmsb1ZwJ3cBpVCFQDS0QIs57temE?=
 =?us-ascii?Q?wjK2l7arCgnhO1z+gI2x0m80Cv+zG3QkrfwVxWVYpW9xDMho2VZ/J5OWoRi8?=
 =?us-ascii?Q?I7dTu9ai2skWSFIpxxTVc6KInwy5SpMY8IyLwNGSjSnCFieEW3GaSWasf3l7?=
 =?us-ascii?Q?hGdUBPtnyMMa3wdvukFDxJ4rRJNnI9uaLd1TXpYTn/j8lcjoC271jiaBow14?=
 =?us-ascii?Q?anNmPP1BCZ0Cd57+fxJO3EeXTheC4/y4ImEqcIeSEXdxKTJ9MRbxfGxfYsre?=
 =?us-ascii?Q?VRBLXMmy7qjELAjy9JsVGBMo92Ys5LYFejd5lyWDKJW+qSutfdQgFvdgQOQZ?=
 =?us-ascii?Q?vDj3k9UO+jz3sUyQ7F2MtHO4oYqHXzEsp56+s5X4vmgQFbwcqiebaGOCQ8VN?=
 =?us-ascii?Q?VRkTVS6MyMnh/JS9qq0PHrD9hl9Ut1CXuettFxmZjO6vaWGwlSNQSXewiamF?=
 =?us-ascii?Q?GHd22ROjj+/kmMIp6x/5jbKG5ibn81nDeRRMUo/8CkWTuPCVbS+KEG9+rF9A?=
 =?us-ascii?Q?cQEBMR9cmqEwuLj3wWd3IIAsoYzqogrOyeu/Hpz54X4E8ErJfdnGcQdTuwyx?=
 =?us-ascii?Q?Jlw1LixrMMg79GZy8kQWaxsDrFyl62T7D48KXEaDY8m2I/eegu6Ft0tNRw6X?=
 =?us-ascii?Q?/U5XgsCHloz3JvN6NhA8WQE6nUXxMO/dV/Hhm1PWT9ENm2+X8+XaNfBYneRj?=
 =?us-ascii?Q?IA90CBXry/iWoNL6rfHcu/NG1ocB92RRAEO39/1zzSQ6DAx0Y3UM6P3/fWbn?=
 =?us-ascii?Q?S+6wYCtT6BYpe9BLDiCoo5h6zq1q/78gWCQN+fRr3o1PJKZ/yDgLTyNVexuo?=
 =?us-ascii?Q?22j/MEq+AEhmOjnMBw7WMFH16YROyrW+rw5GyfQM0B7arn9iIZTZOz5rMdL1?=
 =?us-ascii?Q?P3Qy15GbqxacBufVjztmvUCwu32swyZ4Hm1cIjcutYcHgLiHVvOnmYfukGE6?=
 =?us-ascii?Q?WmkZxn3Jgg3OTUS3Q4ONXlYSeIcnXHWuYS2n3YR7qSum7hnRjUzb9uYmEhjj?=
 =?us-ascii?Q?8ghtS7W8GVEb+qot23wxrOAV6D+P/7ualc28kAz2EF7SJNQUUm+jaKaxEKTJ?=
 =?us-ascii?Q?y+N+wdAglt6wVPBxTPJXgezBuUMVUuE=3D?=
X-Exchange-RoutingPolicyChecked: FuDDomPCZG35YuLYZ5JYeD3dwZi0LNL0+fOGlYeLFmF8ZHhIZ7Hb9G8E3k+QfOcOKc1B1qyx/1hFom1lkq+Qq50s9Ao+0LCmLv+EJ2z/+Q1HR5hSH3QAytZypxlFv8IhTYkQDdYcrWwTO7eDieHTNfI6fEKw9A+u+QvcnO7lFzcMO+iM4Bcf9wlle6/DJ3tleXW1lcx5a4fMdbZw5207pzRaLLN5c4HPU2QKmuPsF/Vp5A1oebRyayZ1HBF0jRZfYFvsxGSYkMICVxzD07s0zsjw0FuZuIm1YBYpQgV/hCukWS0CaWGC+5MCjD0rF46uL9Znhf/ayVK81Ugp4MK4/A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 10483cdb-acd1-43ab-74f1-08df545e5440
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:42.8481 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5be14jTtDXRjY4sNgmIWBtNZAExE6RijkJkGsmlXQtLrRg45bN9hturup9i/yHyEyk7i91ATOGLdd6Kwh+/R9dCa4x6FTzxhiavH5gGhpfM=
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

Convert the 7 wait_for() calls in measure_semaphore_response(),
measure_busy_dispatch(), measure_preemption() and measure_completion()
to poll_timeout_us(). poll_timeout_us() only takes a fixed interval,
so poll every 1% of the timeout (500us for 50 ms, 1000us for 500 ms)

The selftest is included by i915_request.c, so add the iopoll.h include
there.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/i915_request.c           |  1 +
 drivers/gpu/drm/i915/selftests/i915_request.c | 28 +++++++++++--------
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/i915_request.c b/drivers/gpu/drm/i915/i915_request.c
index f66f8efc7062..a8ac2070e135 100644
--- a/drivers/gpu/drm/i915/i915_request.c
+++ b/drivers/gpu/drm/i915/i915_request.c
@@ -24,6 +24,7 @@
 
 #include <linux/dma-fence-array.h>
 #include <linux/dma-fence-chain.h>
+#include <linux/iopoll.h>
 #include <linux/irq_work.h>
 #include <linux/prefetch.h>
 #include <linux/sched.h>
diff --git a/drivers/gpu/drm/i915/selftests/i915_request.c b/drivers/gpu/drm/i915/selftests/i915_request.c
index e1a7c454a0a9..1eed33f26ff6 100644
--- a/drivers/gpu/drm/i915/selftests/i915_request.c
+++ b/drivers/gpu/drm/i915/selftests/i915_request.c
@@ -41,7 +41,6 @@
 
 #include "i915_random.h"
 #include "i915_selftest.h"
-#include "i915_wait_util.h"
 #include "igt_flush_test.h"
 #include "igt_live_test.h"
 #include "igt_spinner.h"
@@ -2018,6 +2017,7 @@ static int measure_semaphore_response(struct intel_context *ce)
 	u32 elapsed[TF_COUNT], cycles;
 	struct i915_request *rq;
 	u32 *cs;
+	u32 val;
 	int err;
 	int i;
 
@@ -2055,7 +2055,8 @@ static int measure_semaphore_response(struct intel_context *ce)
 	intel_ring_advance(rq, cs);
 	i915_request_add(rq);
 
-	if (wait_for(READ_ONCE(*sema) == 0, 50)) {
+	if (poll_timeout_us(val = READ_ONCE(*sema), val == 0,
+			    500, 50 * 1000, false)) {
 		err = -EIO;
 		goto err;
 	}
@@ -2066,7 +2067,8 @@ static int measure_semaphore_response(struct intel_context *ce)
 		semaphore_set(sema, i);
 		preempt_enable();
 
-		if (wait_for(READ_ONCE(*sema) == 0, 50)) {
+		if (poll_timeout_us(val = READ_ONCE(*sema), val == 0,
+				    500, 50 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2162,7 +2164,7 @@ static int measure_busy_dispatch(struct intel_context *ce)
 	u32 *sema = hwsp_scratch(ce);
 	const u32 offset = hwsp_offset(ce, sema);
 	u32 elapsed[TF_COUNT + 1], cycles;
-	u32 *cs;
+	u32 *cs, val;
 	int err;
 	int i;
 
@@ -2200,7 +2202,8 @@ static int measure_busy_dispatch(struct intel_context *ce)
 
 		intel_ring_advance(rq, cs);
 
-		if (i > 1 && wait_for(READ_ONCE(sema[i - 1]), 500)) {
+		if (i > 1 && poll_timeout_us(val = READ_ONCE(sema[i - 1]), val,
+					     1000, 500 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2214,7 +2217,7 @@ static int measure_busy_dispatch(struct intel_context *ce)
 		preempt_enable();
 	}
 
-	wait_for(READ_ONCE(sema[i - 1]), 500);
+	poll_timeout_us(val = READ_ONCE(sema[i - 1]), val, 1000, 500 * 1000, false);
 	semaphore_set(sema, i - 1);
 
 	for (i = 1; i <= TF_COUNT; i++) {
@@ -2450,7 +2453,7 @@ static int measure_preemption(struct intel_context *ce)
 	u32 *sema = hwsp_scratch(ce);
 	const u32 offset = hwsp_offset(ce, sema);
 	u32 elapsed[TF_COUNT], cycles;
-	u32 *cs;
+	u32 *cs, val;
 	int err;
 	int i;
 
@@ -2497,7 +2500,8 @@ static int measure_preemption(struct intel_context *ce)
 		intel_ring_advance(rq, cs);
 		i915_request_add(rq);
 
-		if (wait_for(READ_ONCE(sema[2 * i]) == -1, 500)) {
+		if (poll_timeout_us(val = READ_ONCE(sema[2 * i]), val == -1,
+				    1000, 500 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
@@ -2525,7 +2529,8 @@ static int measure_preemption(struct intel_context *ce)
 		i915_request_add(rq);
 	}
 
-	if (wait_for(READ_ONCE(sema[2 * i - 2]) != -1, 500)) {
+	if (poll_timeout_us(val = READ_ONCE(sema[2 * i - 2]), val != -1,
+			    1000, 500 * 1000, false)) {
 		err = -EIO;
 		goto err;
 	}
@@ -2570,7 +2575,7 @@ static int measure_completion(struct intel_context *ce)
 	u32 *sema = hwsp_scratch(ce);
 	const u32 offset = hwsp_offset(ce, sema);
 	u32 elapsed[TF_COUNT], cycles;
-	u32 *cs;
+	u32 *cs, val;
 	int err;
 	int i;
 
@@ -2612,7 +2617,8 @@ static int measure_completion(struct intel_context *ce)
 		i915_request_add(rq);
 
 		intel_engine_flush_submission(ce->engine);
-		if (wait_for(READ_ONCE(sema[i]) == -1, 50)) {
+		if (poll_timeout_us(val = READ_ONCE(sema[i]), val == -1,
+				    500, 50 * 1000, false)) {
 			err = -EIO;
 			goto err;
 		}
-- 
2.56.1

