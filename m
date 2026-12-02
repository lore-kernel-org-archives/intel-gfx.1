Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F29C606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H1MaL6sf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BF911122EB;
	Wed,  2 Dec 2026 15:42:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DE911122B2
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226117; x=1827762117;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=aodTLQNBMMDOVW921KahrINFjDnwl4QPdp/0dpKTsrk=;
 b=H1MaL6sfJquAv/4XYDYtFXZFaK2HSiizE8oL31r+TdkRJZNYq8KVZbjN
 d9Eb328OBshhia/cGeuwPOd+Uk9+TbjlXdTGTqWlwwZKWGfwB0M7i0jLS
 fAY/rJko1XqdGNcHgKq//gbVQf3FhkNE5JK4n0JFbyIo7+CrktWiRBJpx
 Hapfq4dRGidp9dD/JsjGw84hvFht/1sHohR3H+7lwtLOewpWNA7xgFJ6w
 jnyWDwwLaae4PUMfDJvaVNRHhIPVWWP70OyD5k3bOvrtBgALKVPgMKdDJ
 tRrtH1+olTOdyDJbwQEcvA4vZQKZMn9Xj2RlkZioSrEWxrXyGrkyKpGeX Q==;
X-CSE-ConnectionGUID: KguLm7RhT1CdZLuNTE9jYg==
X-CSE-MsgGUID: HdSqsTexSQ6E/LUM1YIuZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065063"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065063"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:41:57 -0800
X-CSE-ConnectionGUID: Pv2yQd52TA2yePTR9AsHjQ==
X-CSE-MsgGUID: d497+c8JTi22O//WrFvkew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772093"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:41:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:56 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:41:56 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.44)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:41:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ke8XPRvEg3K8GS9wD9I+MKIGqvIdLFX9MX5SVxJisL3Lpv9KRGZvROwb+WpSz4QSztPeJ4Brf4/xZQqxU6453cr1S3Ir7oghCLfRUZxhUWlNq6VbmSjDCG4814z43Xqt31lu/iSgVtlAoxXmuGbXAxum7wgMu/vZuoaHKLO1frHld2AjCxBzEvhzRWyApFEQ68Jnl/lenztjvvKkO8/Qa+ywunvPIcIds/9FqTkhrRmcOsiGi88cd3zqyF7+PawJn9Q0OSbyRWuibIueeFJVtE1mHCF/2t7lFJ75lIaljyIiLzVNvgluMjLnYsfH2ovq89ACwVqnc4KZKsyYfqCQtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aodTLQNBMMDOVW921KahrINFjDnwl4QPdp/0dpKTsrk=;
 b=YR+Yl1rvlYPSGEM3ySOOAqxRfCU4C8o4t6GP28eyv4vKEo4bX58D39Kv9QoC8WuoiC9sCYeFPebKb/zc5V0uimjUgX0Y6rL04Nd0j4S7VQi2Y4/r0AdA497XcIm9OZxrgK6tl4E7tqKvZyGhFM9Yx29kLPyFMS/+xBa/Elx6kP0L2njpEKdgF9DLl6/WYhpUsFf3HNAqRvq9AlLrPy2rdFBquJlRKeOq2zx+BdquKP0boYuapzItAwW1kPH53x7vzlZ2encID2SzXBKRYYRRCe08jrtq/tLYoCGnsbsYcTIcgKuBVOHwzNRVrprQxPApYkOp0JrZJ+gmUjBZ/Aaz0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:41:52 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:41:51 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 01/25] drm/i915: Convert wait_for() wrappers to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:43 +0100
Message-ID: <08a2371d9c750c50f21dcd450cb3f2424556b52c.1796225423.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796225423.git.sebastian.brzezinka@intel.com>
References: <cover.1796225423.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1P195CA0038.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:802:5a::27) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|CO1PR11MB4898:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f0a5086-d4f8-403f-24bf-08df508ac8b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: qwDKbAEoHnYYOsZFxGs6XmAMNmygR9PQ97fOx4JYQfpUMhmcMlrUG4VVigTw9ad/21cL0NqkVwKTsNTeC9BgdSjLxveuPDlkFHdCQlXbHHODFQQNbSay8ehI9SKkQi4ZSeRV3lAZyG1GqUH99CcPMcLrHcMH3v/HyKg++DBtXTTk7+tu/vFuYhivXb+Es2hktpYxYORCdVE9fA/gcYIJsrTRhmxYF7piCViUwP4PWIxOjo4Ogv6IhrFB6kOj9qiUnoSYUoMSJv+OjT+ylbP1u6GO4CRaeeltPWYsOmVnZbvdFqaa1kfiNlLWUSP9olAIs9t8kA02/qD6JvyR9SwG1gtSZuWiHAWeP+5H5CG/6JUsPqybhQkVLft2l206DKQVROwGvUyoDFkEHQjk7Da17FMBx9I3H9bNA1Hbjby9gWXbWixogL5cTIQW4Nl+l/N8HDQZdekGtwQhJpHtxGxbvZPpnDcpO3JyJF38rfirMGR4FuLawcO1CiSqm/hDCwvfUc4fcpVxWBD640nM76yoeIRVxS5PSJiM1oFV7OgPOOxLiAdm2ASLDOE342S9/nrbsXJHK4rvB+uygb3j2yokwMb5CWMUCylrJYHMlEiuW9ud/zyPSuR5TSuaQYKuTAHn6C5Fw8YbApPH0w/l9+EFlEdHKLYzM7/bxBDMvBV/G30=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?28T7KFe7emC2y5pQzHCiSZ/hfQXUlFU+9pJhOzqRkQsRWGSQHx8gspZAIltF?=
 =?us-ascii?Q?aUnHvCJK194oHHlYADnR7whzyz3xpmLHeL8koy1aeu2cyN2fMkfhiPCvr5rM?=
 =?us-ascii?Q?YRrx7qrsnJIjAoel8m+j1mHMfK82lGXQX/915JCsSoVfb0bWzuN8Evx3aPqM?=
 =?us-ascii?Q?Vh72a2lOylOGURl1JR21owlhmIyFBZgZBFUM+QCAqiazVYYoENbO0S2WUGw/?=
 =?us-ascii?Q?pr+xKP4EF7F6R+ebvR6LltEI4STgu9OhSitC0OnDRXLeZ6Pzkn4FRYIFYuer?=
 =?us-ascii?Q?PdCSlRfB9cwv0DbBV1e2WT75+Ak9D0tESooHet9HD2jTGLk59NMqpspsFUOQ?=
 =?us-ascii?Q?gKFBmcEPA6ZCAHGRE94MI+Vzvr8+idIO+h0hFTwtY+KNbDzYOJz99xE5Usls?=
 =?us-ascii?Q?dk/meci7ctPO/2lFBEV8HQVA2/SaJ/qYSq82TT/YVoH2sihm4byqNR9MSSzO?=
 =?us-ascii?Q?N69gmpBG6TVeGiacbLuanb1FG+BsETNm6SB8g55ogjcUdPWAQzohcndllVB3?=
 =?us-ascii?Q?TegTFVSN2/66W9vOBFm23YPLkDEAP6su37JewdXwlqcGojaffu1CdWrdN3Jr?=
 =?us-ascii?Q?uVCWCn7aflLMORrTZee3PcJ8LtLbc3D3rkdBghfWzvd7+OqKkyewgxU/k09Z?=
 =?us-ascii?Q?l0DlMkHuegSHIWBbOcdLXeuO5UfyIs8UxJyDMivMwLj8qe8AuoQ1N8c1fr/B?=
 =?us-ascii?Q?ZILS/QZ2WGr2aBPC01c7PxcJ5xw8HaP9F8cf6lCFaYgla9IzPbPvUnlu5a4+?=
 =?us-ascii?Q?OtIzixcVgKj6mRN5QGQxcVjuacjK3IDYboyeyajr91QHjAlQ5Iz0iQiwS8Iz?=
 =?us-ascii?Q?PSgg1KLsm0d9QV861E7IqmRiFz1hQW9QvdXj5IjnLBQ+URiYgT5XtxPpXWpd?=
 =?us-ascii?Q?XO2c2MUgA2yT3vXsVbC5Haw5X3Q5tmyRZPSoE7j630im9Z0aoGLuhc2Nh6Tu?=
 =?us-ascii?Q?KM9TDHUtmKcu2MzTUtHq8T8CWcJjH7GdcBDmKiDs/x3Mcrl2a89/b0jtMlOC?=
 =?us-ascii?Q?dEktlCFNSddzX03N2LSjYdNQKOgwK9GZOJDOTvWNKzomvsAMCZ4jaif5rykQ?=
 =?us-ascii?Q?AdteZAMha9l1s+q3OznD0XuddrOzazzgcQjCmShI82osK0Bg2FkN04FowU9h?=
 =?us-ascii?Q?47GxKMpSQldXPe0hhwg2nbD2l/pbIKBmjHHIEAc8qjG8h38sCut/S1kAss2l?=
 =?us-ascii?Q?cOPm/qCxvQ418u031Jsdj09HHTAp0duQlFdmJCpbP/t0vTCVqQnhn+n+V7NQ?=
 =?us-ascii?Q?j+71RbmvFIjhk5oSSoiYJ8xolChfxFI5bqZ0j8zuuGdUjTJnNWyZ921NgjV8?=
 =?us-ascii?Q?HLPK9GyjPBsr2p8ZZpfzh/Qye8ayTs0LIryY3lXzLSSbzmhR36XB5qJsfQfv?=
 =?us-ascii?Q?VardQrYk/novZ7BvWzGXVQh4+I+QlIm3XiAARkoreow7fcxp5dphLgTMWMt5?=
 =?us-ascii?Q?XxpH3p0ascssOfAkxaSSiQFk/DiVwWFfejplZHyy0odbiaYL3qad7YeXeg/K?=
 =?us-ascii?Q?uperd/b/GobaKSMWb7Zisrl3izQF4AIKL1AL99mAaTrkUA80hgYEpzOORoIx?=
 =?us-ascii?Q?CLJaWmaHtRk0WqYbP+kno4M92kKh3yCCD+OV80sOD0TCVldgXUeFRcsXUfqQ?=
 =?us-ascii?Q?PYYONESXBqYwbmIuBPN8M3kHwkBL0EcYNTOw17Tw1wI2WuF9qQDdt6SFT8Xk?=
 =?us-ascii?Q?gMJbx9albo8NwU3cH3YM2jtptlQS0nF7vbceaGWGim9IxJbWgVfv/0R0DTwf?=
 =?us-ascii?Q?I/w02FkYMu0YKjLic5sn+JHWRiwGmCU=3D?=
X-Exchange-RoutingPolicyChecked: WRxC7pvD0MglsC+yD4VVorV5QiIznCEhD3hn8DlKEvh/jwL/NBW9AmLRcIsJXrcjkoj8jnRff7zgRrWlNI0IcEx+KSNCaSPYoTv/kogVrDZVQabr8QZdPzELJ+af1caDvXzFOHlDjrAbV+aQ+SGfD/5jT21/+HUk1RCJnn2v3jkrVDPHLV1ohB/OS8z7q8tj+X5/t2tKZtHheBP0T3a0HcV0QOl6Z37ymzkmBDmUt75uRKhzzTPhu+uj81cf4IX41DXPzSGSm8fe/3d5aZZkB5Lc+ZzM0PXjS4sZ89faWCAJxZ/mXHS9nu8YlIoMz4Kk9JmZy1Xab5xvFnQrlLahlw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f0a5086-d4f8-403f-24bf-08df508ac8b4
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:41:51.4056 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SmKv7olytm7rOkTuoR/f4jSqMeV55v9LuHa9NEWDZFVRJ7t9FqelQeLp6ilBQ7tPHzgPmQg7nJBPDFNnDbXBSoNLY0e1x6rRp19g3X8Oa6E=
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

Convert __intel_wait_for_register_fw() and __intel_wait_for_register()
to poll_timeout_us() and poll_timeout_us_atomic().

The atomic fast path used to busy-loop and measure time with
local_clock(). poll_timeout_us_atomic() has no clock and only charges
its udelay() against the timeout, so use a 1us delay. The register
read time is not counted, so a wait that times out can last longer than
fast_timeout_us, and a wait that succeeds can be noticed up to 1us later.

The sleeping paths backed off from 10us to 1000us, but poll_timeout_us()
only takes a fixed interval. Poll every 1% of the timeout, capped at
1000us. A register that settles shortly after the fast phase is now
noticed up to that interval later, instead of after about 10us.

intel_de_wait_for_register() keeps its backoff: it runs with atomic
timeouts from a few us to several ms, and a fixed interval short enough
for the small waits would busy loop on the long ones.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/intel_uncore.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/intel_uncore.c
index 170e83a8c9fc..77dd1bc435ba 100644
--- a/drivers/gpu/drm/i915/intel_uncore.c
+++ b/drivers/gpu/drm/i915/intel_uncore.c
@@ -21,6 +21,7 @@
  * IN THE SOFTWARE.
  */
 
+#include <linux/iopoll.h>
 #include <linux/pm_runtime.h>
 
 #include <drm/drm_managed.h>
@@ -2761,7 +2762,8 @@ int __intel_wait_for_register_fw(struct intel_uncore *uncore,
 				 u32 *out_value)
 {
 	u32 reg_value = 0;
-#define done (((reg_value = intel_uncore_read_fw(uncore, reg)) & mask) == value)
+#define read_reg (reg_value = intel_uncore_read_fw(uncore, reg))
+#define done ((reg_value & mask) == value)
 	int ret;
 
 	/* Catch any overuse of this function */
@@ -2771,15 +2773,18 @@ int __intel_wait_for_register_fw(struct intel_uncore *uncore,
 
 	ret = -ETIMEDOUT;
 	if (fast_timeout_us && fast_timeout_us <= 20000)
-		ret = _wait_for_atomic(done, fast_timeout_us, 0);
+		ret = poll_timeout_us_atomic(read_reg, done, 1, fast_timeout_us, false);
 	if (ret && slow_timeout_ms)
-		ret = wait_for(done, slow_timeout_ms);
+		ret = poll_timeout_us(read_reg, done,
+				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
+				      slow_timeout_ms * 1000, false);
 
 	if (out_value)
 		*out_value = reg_value;
 
 	return ret;
 #undef done
+#undef read_reg
 }
 
 /**
@@ -2827,10 +2832,10 @@ int __intel_wait_for_register(struct intel_uncore *uncore,
 	spin_unlock_irq(&uncore->lock);
 
 	if (ret && slow_timeout_ms)
-		ret = __wait_for(reg_value = intel_uncore_read_notrace(uncore,
-								       reg),
-				 (reg_value & mask) == value,
-				 slow_timeout_ms * 1000, 10, 1000);
+		ret = poll_timeout_us(reg_value = intel_uncore_read_notrace(uncore, reg),
+				      (reg_value & mask) == value,
+				      min_t(unsigned int, slow_timeout_ms * 10, 1000),
+				      slow_timeout_ms * 1000, false);
 
 	/* just trace the final value */
 	trace_i915_reg_rw(false, reg, reg_value, sizeof(reg_value), true);
-- 
2.56.1

