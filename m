Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914E4606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ns0Y9UNV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FD1E10E69C;
	Tue,  8 Dec 2026 11:58:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83E1510E69C
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731121; x=1828267121;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=qgTfi3LYnaiCAgvEeild5sRzo+bLLyjDddIMcmJCM0A=;
 b=ns0Y9UNVeU+glE1BOnY0Uk5TWVem3VAkG7eUdLlJD4tidJWfAkLYnQcG
 cr4yuI/gxX1QnSLs48LWBaPQOO0HezTCexuC2WOHTgjC0O7E29h3UAP7p
 Qx55pJfrjsxv3NbbUa+H/jB4W9gcHSd1d8anMPO2Rs1ZfPyGRpH+FBxGU
 4vbq/X2NeSl2ImW3ryLfPdxTs2heKVJ3TM2vzjZ9pBb6Of3n9XLmWlX58
 fLdpJaOGjUNXV6Ace9jJ1sXIc7nCMPodHIj8/nVBougzcnlEpquX6kgBj
 k6naRSij07Qt8faSpzhOK5TQui6WTO90TLP9kzDYYYzwWUlaNXTxRgarW g==;
X-CSE-ConnectionGUID: RxKTkVGfQByy4xHfc2eEjw==
X-CSE-MsgGUID: 6CfxJ92dTuu2SYF+JXFvjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5717217"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5717217"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:40 -0800
X-CSE-ConnectionGUID: KM/3xMn+ReqNaCq9EZdHUQ==
X-CSE-MsgGUID: lVQaI2HnT82jY9+XQdyMOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15503154"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:39 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:39 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.60) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HFkRxrmF3yhrq5F6OxYh41TV5JP0pHalI/zHGfcpACHgzZF+Sg2DF+HtKZXraIfFX+ZD3SLsn4lW2PrAIYCpCSfj2LTjvOGPZTbD0/wPrWC2QmUgHAt47BJDVvE/Ht1s6bsFYtVngL0oILvsf9vM0miYI5KineecxpdRz1gGa4voBSRzgiW+lqEuXl8CQgfVPmYOH2wZuimof4e3S7Btimo1GaRKdOZGj3Z1XtOOnzkCEL0GQxQw26tQsqLiWeC3sbHwdQubjz1lq2iVjE9cAeNZX/oneFid6MJdgzxrLS94lhLqGRkgRZxkmZcS329Fj8qVCKW9Zi/iGU+mrOLTFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qgTfi3LYnaiCAgvEeild5sRzo+bLLyjDddIMcmJCM0A=;
 b=HIhk3urCBcw39nKB4SARWuD/1NGANMREiLiAhhL6ezpRGEPI3lQV+5GOYQ8z7MYjyD1LKVs3MAbIerkS9FtonkDo40Oelju9MfioynbB6GVonj6PNbPi55ej71ugrxZIMRhLneEn4baoUzyX5JxXdSi4VrB6UNIx4cF5UWimyMwJMrKCfpoSxrs8lqLjtqvbCE4qv8US0kekNn0zQhW8kR7C+RhC2YKAqoTYi4zUVXioXRPX+2AsO0svl3Nc75cQrUGbhIRzThrf7Oy5SdKAwM1IVH28U/WDOFUT29TKcUZpQHxySAGqjsj3HmcnZX2fHmYfHHboe5xOh0Pzup9EEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:37 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:36 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 01/25] drm/i915: Convert wait_for() wrappers to
 poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:17 +0100
Message-ID: <16f250cefe45af311503104d80d7a17921359cf3.1796722009.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796722009.git.sebastian.brzezinka@intel.com>
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2P291CA0035.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::11) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|MW5PR11MB5812:EE_
X-MS-Office365-Filtering-Correlation-Id: 756f6a9b-5d8f-40a0-4c58-08df5522976b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 4r1xHympki3WFwfXRo3z0mm9cmibi93ys0U6F+R3GSj3r+6vDTPoqkmkTfVYa1DLw6EcBHo9nwySC2lErMBtuu+x/+/7xBIapdB+VLCFV9E+dxG3dQOpXffPp/j+xzOCDQSfMm5YHqhoxbyQBis9TIuzh4EXwNLd+kjz5ADF4FN6xFdFVM2yRvFJgRJxLjG74pOK/CSufTTsumcnzlxzCvob72u3eipU9Uz53k4Qd4KGtZSD11htBX+VC9cXt+2JkFteIMPXjBE9QKThxBsCISJuJnRw13NqSlsj+k/03ZZdRpL5e9qu2ViRUgHQoAiNvTMSwZoRTkbpdK6owNiiiEch6l1Gg2lJC18JtYeRBzct9l9OWmEI7M5Nj5hcXTfUJ/AtBC/7BzFSupF7RymSg2wLH3fm6WPwaAffdi8eEbXkGuRLyAMWFySTRtRDoqzx6gGlaaS08gtGjlAbgMcjQThgOW3gDm6iWWLBq6i1jrLF9Do4IKVYgLfyTv/bRS15ddSrR5Q0aw0nb6+DLGlhkXDi4pnrVRGZuFDCyCAHJkVqmr3rxSp7atoy6ZDjqqu2UWYFSeI5ZDmSzwLejV98zypu+MfqQeZzL9ZOPbSvTwF7zw0mAs2ArGr9diaJg6yApldyJOZZiFnVUdsHJ68nY2aw8NcFHbJmccAwr5zGbXI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aswUgO9FYn5Rsu0IO46Z3YpgZOCcTYaeTMeFsormTEtOGdzEcd94LHKkQHvZ?=
 =?us-ascii?Q?bfnKmxce3ZMVdPiNsBXTztF3XI/mKa7TBlsp8sAMYGuMldbaudOgThmjQEqk?=
 =?us-ascii?Q?4qjjxB0Pp2pfiNiBpQZX5kdfRtBEVjKBSG9v++mMbENn0V91p5heG+lyxkNZ?=
 =?us-ascii?Q?n9kDVUxTEzx+ogjzDpwM1pItHsA1xr4cHJrZXQaWuRMQjXdg0uupkPIUL24k?=
 =?us-ascii?Q?u6GZjTom/qV8B0J7s7A60wNZfSI042to/cAvJU/1TBlMw5y5+pQe2NnjcP1k?=
 =?us-ascii?Q?/Gw4ggZPIuJaMyKOfNOUHyvWbWJLb94PrhJ9GchxpWSTUSqDNHjAc0uM3Soz?=
 =?us-ascii?Q?kVkzW7C8+LcUOr+1fU9ktzQukXjsiYFQgLuPG4Xe9XMoICDcwPcejsAUlM5r?=
 =?us-ascii?Q?lPZBPEnKqJlhgZcfn5vBcFXuSy3L0ru+ro3U2DCM/yrb9CWzQcDTMUwuozi6?=
 =?us-ascii?Q?BHO05NgmQcw9cyznhTFM0ZpR16GctwMzlR+o3TdUaco4Qk/9k00aCNEk995j?=
 =?us-ascii?Q?RV9oOTP3udPXzqwMZGdfpkQ+9lj5wp1W4AF91OJYTVhAqrqjwWfzpVXhGAup?=
 =?us-ascii?Q?Rvssa0fmZwF1JRuMeymUwgWBMFkPy7+W1iiz1ww3lBQDBYgHYTlM91o8piNd?=
 =?us-ascii?Q?PUWmPzPU5c9a1l73T7QUNok9Iuh2g1hzNSUzFzWOBEpdoM3Z1VxCZjksJlGB?=
 =?us-ascii?Q?GgNDj0oynEcETozIinVXJzD2HR0WyZbXpJJg8pTDsEzrW6Au5SnKqyuYyPPm?=
 =?us-ascii?Q?iz2aTB26wAaoWKpF5h+/1+qigZQ1KTA9z91YqPWMKvP6wLgJDz3JuPsb9CvF?=
 =?us-ascii?Q?mmxAwsrccTMYLEoGSkE/4Cb9BosbefMDIhiiP6PRqOxgj20lJiWN+94gwxWu?=
 =?us-ascii?Q?ciR97h//8g/bjtMdBhbzMc8BiQAp3RiugOSCJSbEp0JmUx2ASkpjfSnUA31p?=
 =?us-ascii?Q?92eiPo/LDD+njBtIRVKSBixtmfTNygI5omVkYcjYQEI+PaRiSIHxvxo/iism?=
 =?us-ascii?Q?EodtBNtoASXo8YJpXkF8luB49nX4yqf0rFaOatnLQJZXca4/Jra+K0fs6bHm?=
 =?us-ascii?Q?UB1jwWhXfbHIPkBfU4wHNjv2O+LHjM/vzIYuQzD8lhtzK3ymbvM7i8BWH4fs?=
 =?us-ascii?Q?Oz4IWWUnUWmySV6xUjVkNyo6gi71ch79Q4K/Pvg3hptp9MA4bcxSvN1b8zIz?=
 =?us-ascii?Q?O1m0u4K3ZLwddrAh45bravL7b8dNAdFd3wTcmjn6d0KYMyexzBb5rDlKjnJD?=
 =?us-ascii?Q?2rgQR0s6vhfvAYUrEtYjF8hD30HTc0lhqVLXeSZroQmnQEsOroc159hQMELB?=
 =?us-ascii?Q?hezpuQzW8vCyPiIYZCeDf/CRpfFh2jIhOzkojRr3J/vsWp0lxJUm0KSJfrAs?=
 =?us-ascii?Q?sCWbyygYiOefFMF6/sy5R5bjuAuBuee5DuLYqs53t/E7KHxVhqWFhCd/717i?=
 =?us-ascii?Q?h2/Cq2eldYk3/pm54JwDA+bqEFRKdPKe3Sc9oSJF3bLMDxPBMwoe0GdtgIDE?=
 =?us-ascii?Q?+UHN28YRqG3Pj5Yj7Zmf/yuP6Ydo4jGha1FnQHv1pVfEw80L61e4Tv3qizXd?=
 =?us-ascii?Q?osjcCI2FuAZvCrDZFZ9hFCarwNhIEB1qF3KETkJNvbwX5W9h6zZ0DNGL8hs2?=
 =?us-ascii?Q?f/9Npg2sOgoxNZUseGNrd7wQziJkBXjPoqiJ71mRoqY+mc/X+Ms8HxA+nTDk?=
 =?us-ascii?Q?Jzfz+qP6BQLnHU8iRBeCqHj1KZXTo483amX7cnPkbWWcpzA+5uANyD6AtKyV?=
 =?us-ascii?Q?fagdeLBFZ7mqUlxcBBXGrdShxIgDsrs=3D?=
X-Exchange-RoutingPolicyChecked: VHU8W0it9QsdW4nd/6Ng7FrPtssuRWIuKhu4raVLJZzDAUid8ojMuOYVdF9/dRp5+C838RmzBawkRyBBRVuYLP3rC4jO7EIe3acjf9RNTMJeVr6w2mUjKjr6Y1sCZk9gSwHesxsEgS2xYeQUr3hL5tmOaX96Gqr9JhYlFhA1GyEN2Lc5VyPcj9JKNFiRdjluxjn6jw4AaSy7jITNByr8LT+54MbgPJfRyFd4g32eJqKj7aV5i9zO4cKbnKUwpBckrz0Io/ef4CneN9i9Q/EgD9TNet7n569kjmbURWkcofm9BcEBGTPwIqj7MWN6RUT77IAq0ibhuEEhyW5YuKGYHQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 756f6a9b-5d8f-40a0-4c58-08df5522976b
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:36.8794 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5mZqpDtDCOCxnw5I/IWZU1uGJBUxgdc/G9SQ+yunu7JmwaNGg9f9He0uK+gu8fMoYzMSwyecvmOL5iwoMEV4lM2FFJR48rdS+TS/ENw/ReY=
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/intel_uncore.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/intel_uncore.c b/drivers/gpu/drm/i915/intel_uncore.c
index cefcec468963..29cde8897302 100644
--- a/drivers/gpu/drm/i915/intel_uncore.c
+++ b/drivers/gpu/drm/i915/intel_uncore.c
@@ -22,6 +22,7 @@
  */
 
 #include <linux/error-injection.h>
+#include <linux/iopoll.h>
 #include <linux/pm_runtime.h>
 
 #include <drm/drm_managed.h>
@@ -2583,7 +2584,8 @@ int __intel_wait_for_register_fw(struct intel_uncore *uncore,
 				 u32 *out_value)
 {
 	u32 reg_value = 0;
-#define done (((reg_value = intel_uncore_read_fw(uncore, reg)) & mask) == value)
+#define read_reg (reg_value = intel_uncore_read_fw(uncore, reg))
+#define done ((reg_value & mask) == value)
 	int ret;
 
 	/* Catch any overuse of this function */
@@ -2593,15 +2595,18 @@ int __intel_wait_for_register_fw(struct intel_uncore *uncore,
 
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
@@ -2649,10 +2654,10 @@ int __intel_wait_for_register(struct intel_uncore *uncore,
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

