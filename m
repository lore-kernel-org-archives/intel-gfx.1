Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EC7606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PI2JYkGU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39FEE11230D;
	Wed,  2 Dec 2026 15:42:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C94411230D
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226128; x=1827762128;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=CuhbJ83LN5qvZU0qRQXu7n5HouJKyrLBTq39SW/tpPs=;
 b=PI2JYkGUxcGLzIQt7oBvWsSHrjehHu1bEl82bJzy8iv85nzkzE3sL8Cj
 Ve3sgq98tBV2BZBtQLkrKtgwBdoNk+rS6t2yBASbZ1PWtr1bsZ//bkDO/
 QMcpSPs7covtYDW0u9/LzVN/TcnS5TPgqihBSGz9oOk1fRGdIR8ySgZec
 SqpyclH04cxq+fFOR27MimtCysztJFY7mczzSdsVZhpQ1wArH8kwY2vpG
 uSy2QnJfAU0YPF5K4mISGdQCgqdcwAiSPHkYVmk+0YKA5rHAQX4wlMHTJ
 tkCT0RrC89HPQ/J4qq3DaAkjcb4cjmAk0K43EoXtTSx9o6rAfvfPCFR6t w==;
X-CSE-ConnectionGUID: JHIuys1GTVKffJIc80d1dA==
X-CSE-MsgGUID: 2Tb2gAlfQLCvB8SbTR0CWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065080"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065080"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:08 -0800
X-CSE-ConnectionGUID: XAwbV9w2TsSdK67Fc0E8gw==
X-CSE-MsgGUID: ijy58nOSQ9yEPrOVxlK+yA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13772165"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:07 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:06 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:06 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.18) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FVqvsGbt7EwrS2TLqbx/MPRt6DlGTISr6UtUhTXbYxsSSsHVIlNo9x+iJxWN+vk5XIFHUFYrQKFWXyPEQBCW/v6o//J+Hp3+7jI0NMwXRTVjz3sQ0kQ/k8mHOSF2j4eMUYuGVU4Jp1Vq5b0l0ZuxXax0pWHFLeBQOBSjxduxtISXZvfOK1o32MSQmx3aXBjuX8/Q4dWvP1XB/fj7Csq6/WkhZ/d9VNZ1XyNqFqr4BFydAfDZ8PHWWX/lqJY9Kbb2pwftL/CEsgwNm9LDKams52kLZvuKMJH5/aEZ4s7Kk+zQGAViXQwgFnYnYRl4Yk5L5fd4DAiU3fAsp3mZXsViAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CuhbJ83LN5qvZU0qRQXu7n5HouJKyrLBTq39SW/tpPs=;
 b=Srn61NdloqnZIr82N/D3uPqrGSZjiQ+Ek2k4edIhx3ShF9oCTmDearMx0bSv83H+H9IW9H6Kr2xxB0xxiYZhMUGbPxgItyGsktw+KVVAWSGNTjEHWDFhAjT9uNwT61ZJ61jennUSmBVH10YYuKPJ4qSfe0yQY0rrQZ+8MijTmtklhoq8qEEyCc3YDdKmOxPYm03hWGYTNOGj9Ul+7iD3GRba7+FcUxS0nrQFyDVQSd9V6kyx3xsSdhkg0127H0IXillRx6s/gXbUaKuCAQZP2UkovhMGzfeD7p0PwQs9C6vUxY0Hz+cgwZ3u1KDovbANurM2u/RMX4VAsSY5sZXGGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CO1PR11MB4898.namprd11.prod.outlook.com (2603:10b6:303:92::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:04 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:04 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 07/25] drm/i915/guc: Convert guc_wait_ucode() to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:49 +0100
Message-ID: <d8394ec23f2b2cb84b50722a7f5c5e3e97e2494a.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: d7809c07-0168-4b38-1db5-08df508ad023
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Vgomn2z2YJQ9rQISv3+AHutJ69ZxveHEWDmOnyOlOLBlIuu1ZFoXv6kJUpgkadS8Rif7qWdN2SNpJjwbDPL3IGBQ7gvy9XFTJ1P6oWf0vBpeIv+IFI13TDFrA7YqzOguwqG29jWLGn/TKqGhqeTSjdBYJyjPgDVtm2xiJscTYCnlujtYxEhIel3NkZ4DoCIbrvWvdI3Q29PTjB+eo1r4gsNAT41kouOfdbii/EWFDg3h1Q87czNKL/R+JlaUwbZCqvnfBF5086tZVAUPaDn+UHmPhCdGArjg/U/yE0Fxf/LtXkFcG2cgsJ1Shvkvk4mnn7IZ0QbgY/is3S/9vAqvL1bvB06f1FRrPFutjc3oxur1ZuV3/NBKmQ9Zxwg2iw0SpejCznj/ZECqEeSjkaDtKxMwLSL6ngsfTvO+OKB2ZH5Smy10wwccT7wNzTJfUCdoxoT3+07xGsLf0DmsqDBByQJS2V8mWJEMrByyqwt/kPjrmcH+TT84eNsC+NIpp3ABeIp/et+P3jnLC//YlH+ujHeOlMWM8PDm2jHFt5s99hB47B1B0q+gLpRFdUi2XlPK7sQLmk275XjBZ/dRSVmDLtZRguvTQzn07slxprXL8eWuqVo9+RbssjMUo75Ea2f9TuZ0njGttVmRVTJsyg5LiHgOVeAZQC7/oiKLu+IGmgE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Rq21XhHbdqcjilfjSvfC826PxG+4+76/2GmC2txW0bc4maV0gRMvEkeNtJ6v?=
 =?us-ascii?Q?cX7R2nk+S/dzjKHmSv9J6DLn9xiA9h1wDP7QfR9pVCa+Pv/H5H7+e8cS3k5Z?=
 =?us-ascii?Q?rNNgaw02e3UKmZJDz7xTJfvA5uV4TNvFUlmG6z/IR/aC7rD3rHTQ5ojPQV0A?=
 =?us-ascii?Q?FF2dyHUBfP63vGVjnjqYb5OvLoie2R48e7L+jTJEZT5M6U0z4pnUIB4020Ji?=
 =?us-ascii?Q?aKT++6ud8XG7cipuH3uq8PPMAv+23vp+0mY4JPZ1uwyxSTbxm1/lPc9q6eCW?=
 =?us-ascii?Q?YenaB/dVtcL9ftakM4z0T2seDVo515OK+MsrIPENYjK3jVtjuDCdOck1Ketu?=
 =?us-ascii?Q?mjnHMw1w/PaFS/vqcDiogQ1gmpiCDKLUJYnK94HA/b3Eyso+RpeqS5AE9e8A?=
 =?us-ascii?Q?AYYzp3UIDUCku2MDz4DTQxKMRnIU2Cf6u9OMtKnuqvqqgKCKGWGr/tapG5YN?=
 =?us-ascii?Q?kf1BW84Um0Wvk/ZCOJoZLZRt6Rw9W13z7h2Njcz1MumdzMuUCrfjz5071gLX?=
 =?us-ascii?Q?NGeXSdXPFL00lSiZ+g9wVaPZlHhJ0IXn2XlFg/Y5Awpba618Hf1yThDmO/zy?=
 =?us-ascii?Q?4/1GNp6nL9AGgdYDeIJ/e36L5kQyPKMnI1zkAiQB0+9s03GqQrr+/ZDuDma/?=
 =?us-ascii?Q?dOmKQaeKXxUxKGlcSkbhxhvrS2FeBW+0ovsiF0dY+kyAnNeacKBfPZKM1R2P?=
 =?us-ascii?Q?VA34jVVfab6XVoKhjENclghnnNyW3BzisqIhNyUqR2mJjk2VeRO5zyariRZP?=
 =?us-ascii?Q?nsBBKeyBfbDeFtBYv5nZL/sHKMV3NrTRmCWoCdFHYL15oimw/uCsi1U5L3W1?=
 =?us-ascii?Q?SAl/eIadsYq7GheXAXopWLmnFZ8gsdKTFd1NH03Tk+J0wOq9l3rdiYf89UbZ?=
 =?us-ascii?Q?4nqOXCvrEcgu0H9aXLWu2nppLMgmxIUEOz7USY8T5199u6r243mzdcbNwn/L?=
 =?us-ascii?Q?WDuXKzPQjlAvdTMHfI15CDSNHcMqWBwGjhzxxBfCtFVtIkNCjT0eBcmF1tmq?=
 =?us-ascii?Q?xtWU9mvUKorjfMlfjlRw4IuC1tfXiRrRX8NcZBFnHBejpgwPgj+4a6DdNDJH?=
 =?us-ascii?Q?eG6mwV8OCbCbsImvH4AiruL7Aq2QNdbr+Lf7YkiWfw+PMEY2T3c/aVRFxJ3R?=
 =?us-ascii?Q?qKiqpvE+7fuBYb+dhAhDISpmFnBvgkh4HilR4trw9pnNlUgltG2ga2xXaQQy?=
 =?us-ascii?Q?vNz3xAq/TsM2k9EQ9Fs0WdQIUNAcBp2uCNY5Z5e2KBaCxTC53wCXYy5x2KSM?=
 =?us-ascii?Q?F8pRHvXQX1tlpIM3m2eUPlvxCf453+1ZutL0acOiFLjKAVSCpwInXtqW0wOz?=
 =?us-ascii?Q?LwQWZSPGp9ViIYOLIRYrDnZv6A1+25FkiLK+cPE5lZdxNcauEXivcCNq9PDM?=
 =?us-ascii?Q?7bt2PCmN/xvgmR50kx6MpWZOVx/7P1qreR+hBLyryApi1NBQWBEf9wrqhyq1?=
 =?us-ascii?Q?2CUAKCHMOtJpbXxmollKI+8kBa3sN3R5UhLHLRg0jY1dmGwl45NdFxm+aLul?=
 =?us-ascii?Q?UiO5/9ZMl6pkRLiKbCVxW/hPjFs50jya0//0YwCDeko8ML3duUPRv5rRFEA/?=
 =?us-ascii?Q?QeuZUV9NJ1nNY+yWjzFYG4OjpjUiwlsfS33Pmn966uWWNhLQS2bjLSdvZc2d?=
 =?us-ascii?Q?VF3ueEZ7ZJs6TbsmUAAf9Pz3xbLnA+L2HLBtlCLGBbUs7rRvyTI66ZkLsYyX?=
 =?us-ascii?Q?9NcENNVeh36viNVsNyjgCRi5czvRUoXgsPzxiDxfGSS7aV44jTAFnkkLnRnP?=
 =?us-ascii?Q?Wa/OXP4/voifdFBke1VozUmw2h/fLc4=3D?=
X-Exchange-RoutingPolicyChecked: QAckbkPgItVxuVFlpXI133vKbv2jwaD2IBTSXgWFzdOePzGWnNS17c8Nr5ivmMR5y08Z5zcO0OMwCCuVR9piQoIHjUVxHveoKzBy0T+qWRzOZYZUKM9pP+6CibZhfDPOn6DfQFJRgBA5SZMFCqe3AhcWUNLB434DzPLUYtPqbfI5hxaFbiXayBYUuSBzVYVJi3ysRYImeTo8yutjhZVVOEa/b+Q3nJ/gNZDxlGzewc8Ic8+k+/Cj6LFDFD2WICSaN505f8vIkrrhYZXgENwMR8qGxFTlXSBU2l40n7qQdPhAJJD5qul7RiCL8KNn3L4YOvsfNG8SG+1463nncRA7fQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d7809c07-0168-4b38-1db5-08df508ad023
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:03.9177 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zTW6YKIpmnVWhySrVdCVOBRpHs8FVnnaRhuWLF/K2gWhP1rTDsdn7f9YoJT0BqbTCNgSStKOrKPgHrbCrNu9BowTbNqQ796KPpv0HiSzVXQ=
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

Convert the wait_for() in guc_wait_ucode() to poll_timeout_us() and
update the comments that name wait_for(). poll_timeout_us() only takes
a fixed interval, so poll every 1000us instead of backing off from
10us. The wait is 1000 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c
index b1bda1b84f0a..4c055e1a3619 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c
@@ -9,13 +9,14 @@
  *    Alex Dai <yu.dai@intel.com>
  */
 
+#include <linux/iopoll.h>
+
 #include "gt/intel_gt.h"
 #include "gt/intel_gt_mcr.h"
 #include "gt/intel_gt_regs.h"
 #include "gt/intel_rps.h"
 
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_guc_fw.h"
 #include "intel_guc_print.h"
 
@@ -101,7 +102,7 @@ static int guc_xfer_rsa(struct intel_uc_fw *guc_fw,
  * specified location; then return a boolean indicating whether
  * the value matches either completion or a known failure code.
  *
- * This is used for polling the GuC status in a wait_for()
+ * This is used for polling the GuC status in a poll_timeout_us()
  * loop below.
  */
 static inline bool guc_load_done(struct intel_uncore *uncore, u32 *status, bool *success)
@@ -193,12 +194,13 @@ static int guc_wait_ucode(struct intel_guc *guc)
 	 * the requested frequency not being granted and thus the firmware
 	 * load is attempted at minimum frequency. That can lead to load times
 	 * in the seconds range. However, there is a limit on how long an
-	 * individual wait_for() can wait. So wrap it in a loop.
+	 * individual poll_timeout_us() can wait. So wrap it in a loop.
 	 */
 	before_freq = intel_rps_read_actual_frequency(&gt->rps);
 	before = ktime_get();
 	for (count = 0; count < GUC_LOAD_RETRY_LIMIT; count++) {
-		ret = wait_for(guc_load_done(uncore, &status, &success), 1000);
+		ret = poll_timeout_us(, guc_load_done(uncore, &status, &success),
+				      1000, 1000 * 1000, false);
 		if (!ret || !success)
 			break;
 
-- 
2.56.1

