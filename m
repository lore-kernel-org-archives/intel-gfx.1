Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EE7606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JGMj6rUT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 744131122F3;
	Wed,  2 Dec 2026 15:42:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD1421122F3
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226126; x=1827762126;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=dYn686fcWjqtLcJ/6f1jUN2QA0H/hkI0PGYpVz8D5PA=;
 b=JGMj6rUTYs9WV37rSGFVGL1Ypw+R4lanx/NzoGSsa4FU9gk68bu7wL55
 H4jignSivFLIguQFL+WXSV105w2TVI3SsBy4F2RDEYiA+StpCiXQypIBs
 xPvCrT1Gv3ptt9S7T1vpQAtAXaHscHQJbfFHGHMwRQkBTF1LHY0ONyLbd
 5ZE4ovww1WanF0oqlwxlG2gy1lYDgX9d+zUhW1w2eEPmY64hHe685Zl3d
 8zGym4emo083MhL3LK+jjVWgZWkzAaABRuxZFr3AsMD7IGNr9gkQSTWHY
 FsELlnxWbp7x4eVJg4P3fGO7SHtw8U2u+4F9XRAuQFuGIS2sM39UgXaVz w==;
X-CSE-ConnectionGUID: H0sOkJvUQWqJKE/GPMneLw==
X-CSE-MsgGUID: Jx8lfPXGTfaWXeNwjBVJCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198753"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5198753"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:05 -0800
X-CSE-ConnectionGUID: UsKoN42+RZ2xBoXRmCzB7w==
X-CSE-MsgGUID: doBTe/93T4uWv7+35r8tAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15308257"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:04 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:04 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:04 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.40) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yyNiLxwprf17j7x/hr7utQ8WqAFby3b7tppHDCCNI0hMS9PhQkF25u+DMWo8kxikhUQRb8CElHPklsF5BQTE22/yN26oUCnqnEJkomjygt3KPBDU/E8OO4AIS7ryk2cQX37ciu2opdBfm65VV8Mx2qtc874qfqleLrkAr9CqVnMxWawBd4l8Vx2H+cAu98MIn/sZ33m8ocEl+t+/j+kz8qDeLpvAqj/PSAJfcWqmmIVEeQmisUddGPDx0Xv/zTCPDIL88L8GlvB+ubqlH6xJnCbrMFZ+xVhUlZo+BUnBd7qc/5rM0HasFLlpVX2SaNLF1NQIyMDQuubV//WOtvGlLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dYn686fcWjqtLcJ/6f1jUN2QA0H/hkI0PGYpVz8D5PA=;
 b=jZl3JclshbgNLa2qyP97ttoEtuWn8ESMZIZsPaASUo1B6bzOHnhtyKOBEE57rTs3HskPM6qc7kGts0EL45ZskmtXqVELeDLrkD6Nhup6CRYxGSjquMDgFSvp7qwJyN+xlXt1fJNQHHVSRoG5GpO2HEHjvnoTatWJVqTTXLmh6QiAgLFPmjtYDqWEkrw/Oyh3ElTitxo9W264f7803ScjvlCTm6PiM72r/rztAcnveursBuPl8ZSfnS0GLpXPBxlFBlmqT2eW+oBY+xmRlOGsCmyrBoFiZp+kbDTFms/FeYebVuOwyPNb5+XG+a4Fp+NEtvndQhKYO6lwS3uEUCOzxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH0PR11MB7711.namprd11.prod.outlook.com (2603:10b6:510:291::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:42:01 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:01 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 06/25] drm/i915/guc: Convert request alloc waits to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:48 +0100
Message-ID: <f7547046d5c4f9018e31dafbff7f56ec8e51b27e.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH0PR11MB7711:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c12cfbf-d4bf-46de-d12d-08df508acee4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|11063799006;
X-Microsoft-Antispam-Message-Info: UQlv2BlhhgVlEn3F8wDN+tImpdh15hqy7YYcm9UcMwEOczuIMHGJBtGrQ8Q8OSAeZxHs4bieiH2jU02sKUJJx1v6hq7ohDtSap2dnSM+rPxyeJ15Ifdg/JzpDo8aY6xyECNW5norlhvPRcr2DTYgLZRoX66XbHE4ZM2wlbeJSQo1ei1p3SdQP14T1ToLnmM7jga+eRNje/WJEoKB3JFRscXIr8xFvcGPHBFop+P8nO365YKnM4igFQvlb7RCVq9HkUSH9wVLYUtCO7+gXvpgGRuqy7sU9OxCMfm7xs657/1RALU331sng/iu5cSm/LoiRQvPWc7WT8vuY7Tguxd5mhuc9O1M7knJyjrRWH2hoiTt6cf1wZZV+ScBfR/r7Dg4EzFvMC2fHY1YNKE2FjZoYJQAmM7roeHUKbXaRpYRDJ/zRiwHyhCfB8kZKZDvBAekj/Dcy6k0uuYXctnH2QRbJm987kfX417X6rbI5/rYCHmUtaOWFA0EabnXaW/CxTdllUlAsliX3V5HeczHPSRKc/62fmOqaIREB3p4IgYN3qdezTkr3R6T4rwNMn5piMhERrsQcKDvaeIAb2dsJ9BHTR4q/rM1Rsb8vouSB2r30x2rKYFSipQkGW6wN9aOuyfxhyxlpFwPc1ZeW7jb3bYtkwiO9H9BvkHcePlYSAOv+uk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1Vy8GthuKm0Efa5KIsAVuIuJmugI5SrBEvgW+XAoyFRjT8i7J5UugL+SGdXg?=
 =?us-ascii?Q?rhXzh6fS+B7lLn2oKreHYQn94YSE/Y8gQWcwEO+AJZnu7eqkk8RZ8KgnyoLU?=
 =?us-ascii?Q?driJ0kuMCPhLt48pWRKZdH3qwGnpac6kgMGIOCJPy69TAZxLHXfA+3c3B+wc?=
 =?us-ascii?Q?OFjF8++jgsTyFARHrGfzeYzR+lrKgdTewilpTJlB9Wv/XIh+UdWX4/9lgh5Q?=
 =?us-ascii?Q?LUlFlHsAm+s6AuwHTcqEMIMIv5eG5AXJtjZb+1aSKZsmm61hcU0Kx9/RA2fl?=
 =?us-ascii?Q?U3TyaHq+bV8zjwsIDaeDiCUjAxot09DCRk73pQX0WZjsAkoRm8sn2LcJR+Ux?=
 =?us-ascii?Q?ubovh75/cha22do1YlZGmWojjb0QLfPARAn9UrppNQ4Pcu5K9iPPU+UZl/5d?=
 =?us-ascii?Q?tlxezchmoigVfYaYtuA6BUHJfbZYXwbTPUEsWOv0vGCInMOw27Djp0AeEkmw?=
 =?us-ascii?Q?tlw2uZMB767jJC8lg/dkIp0BG5bH7B1soa71lIv3VUlVNuDepDol3byd+k6G?=
 =?us-ascii?Q?KNi7g7EI5vuD9mPWCEl0FTKhZtWzGQulDM9XDo4ALqqvLCZlytPLzGU8VMVM?=
 =?us-ascii?Q?+bRn0n7Er6m60zLO6pvhEhzyFURCOxWILLEtzfx1aryJTeGse+vzvuiRAPO5?=
 =?us-ascii?Q?KXb2Bpliv0cOtJtgyzGlVOGee2SagyMk5bgvA7b+ai8DH5V9H13WYGX/K2lr?=
 =?us-ascii?Q?fWCP5jrK+ewIC4ZsCAjXMw3LIv8mnIEqiVN7cYo/cmEqfC5fXbZV6UKaIMAJ?=
 =?us-ascii?Q?XUfDUWxK7yxcHvm8rkcEiYo5Enwt3cFvuAqcWcLnl0Zk7SPXEvuZTfgUTJN+?=
 =?us-ascii?Q?uFlTX79GjBkss7RKnSQhj0zfk3LiTikVgYC16WDzI+25o01zwvTtv+R8aO5C?=
 =?us-ascii?Q?Igq1csQWxw9p6Q/dpxYebxAgEw6HCJjak9qpupbGsVIxmCZmexTLS0iq41AZ?=
 =?us-ascii?Q?CKscUB6WnhwQ482jsx9CFSRo3zHO4yP+SckL/vY6StTrjpatTV00T/Ds2bbW?=
 =?us-ascii?Q?PNdj2A71V6Ksg23VLjylSFv+iLGzKOWPa++vDccSNxyDWVxKbVHZvkqYzhL1?=
 =?us-ascii?Q?Bd9dUKDoR5A1PTmvZduJYT+zc4fWR5qtpuJK7xPmsLDevTYp83a2P7iqo+7d?=
 =?us-ascii?Q?ZV9K7EMB9lMvgaGILCQ/O2i9mKCjpNmlYHsta6GCHu9/96bgZhLcgXR1wry2?=
 =?us-ascii?Q?zvHjiv4LF1otSnm61cEUKNPhhStB2a6thynUdipzoD0dr0GlX5ymmpT+3JjJ?=
 =?us-ascii?Q?awEyunpQ+3/VaRO0T6sT7jdrr9/EWoGkB+vwaT8tHBTggsai12+6PLUwBNvX?=
 =?us-ascii?Q?QQYCs1/nCvSAeWyaKUiRktXpriS4EszpdhqV6RkQzzXr+Rqfznd8oOz23pNa?=
 =?us-ascii?Q?K8tfjMpuUZaaTJnGDhbihGn6tUTSZJ9sdQ2T10V47wuFtgDpG/YSIdEeY9FF?=
 =?us-ascii?Q?tUMh4zgu72MpXkX6hTlnwvfj0816JBR1FzN2QL8Sv/Hp2jrDiFCWHtAiY697?=
 =?us-ascii?Q?qqMmVa7OMHltY29Fsj402i5ruIotWcDJNYHQC58dU3Jey5gSo8jEmqlhAlSk?=
 =?us-ascii?Q?RQL+X/gdRiRuI7qsllYB2chdmjnPtgqLXm1UnqPc75e1ODGRZi59EPJlgBx/?=
 =?us-ascii?Q?n1iSjm/CqJEQnUe94lpb+E7iZea0itiYQqiSN4R9atrW444qGVFalH9ve3Lx?=
 =?us-ascii?Q?CVBmJ4T4fNdlVxT835pUXxDfxaYNK0NL08CC7/BjuBz98MkaSLRHZ031ESJo?=
 =?us-ascii?Q?tpJHZ7Ljvq14CyzA850/cWusALv1s5Q=3D?=
X-Exchange-RoutingPolicyChecked: n9RWvdWSs6WxMLhPo0ZBDZHTbUxKaoThqtyeW/fre03MYI//nI/OgUkerIhEeGBDkh2FFsn1FVsMft+Yw5/9YY7+Hsb8eTmQrRyW5wyOXti4Ld2dipl/QFAPMZUO3wC9IDCtS9BNYi4AW+9qkR4m8Qrm7MBAgEU7zorkFKYOj5ELfis0jk3N2q9iObdA14SxKbCeaoZsuLX9mGrZLp05xvDsLXk7SeVKCdH0uJ4dlvZ39tGm9BQDpmFZtMNBYB8f95Err2eXG1EtwJFwBVX6wzIye7XEyeu9N6Ns8J++36qYbwrzvSK74WwBi8wS75s2HW7Z+aSyELk4wk4ZYq3mUA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c12cfbf-d4bf-46de-d12d-08df508acee4
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:01.7941 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: djNd2QcW2ybuJVv1V2QPil3+KSGzGaDR/tgagE4JuLbdzbZmrxOqhuNYyZjCYFq1zyOZjRhy02nHlPsEYq2zFEUK32rUfFVnYisnu8itqcQ=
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the wait_for() calls in guc_request_alloc() and the
intel_guc_fast_request() selftest to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The waits are 1500 ms and 1000 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 4 ++--
 drivers/gpu/drm/i915/gt/uc/selftest_guc.c         | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 788e59cdfac9..92795cc19f48 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/circ_buf.h>
+#include <linux/iopoll.h>
 
 #include "gem/i915_gem_context.h"
 #include "gem/i915_gem_lmem.h"
@@ -29,7 +30,6 @@
 #include "i915_irq.h"
 #include "i915_reg.h"
 #include "i915_trace.h"
-#include "i915_wait_util.h"
 #include "intel_guc_ads.h"
 #include "intel_guc_capture.h"
 #include "intel_guc_print.h"
@@ -3925,7 +3925,7 @@ static int guc_request_alloc(struct i915_request *rq)
 	if (cancel_delayed_work_sync(&ce->guc_state.sched_disable_delay_work))
 		intel_context_sched_disable_unpin(ce);
 	else if (intel_context_is_closed(ce))
-		if (wait_for(context_close_done(ce), 1500))
+		if (poll_timeout_us(, context_close_done(ce), 1000, 1500 * 1000, false))
 			guc_warn(guc, "timed out waiting on context sched close before realloc\n");
 	/*
 	 * Call pin_guc_id here rather than in the pinning step as with
diff --git a/drivers/gpu/drm/i915/gt/uc/selftest_guc.c b/drivers/gpu/drm/i915/gt/uc/selftest_guc.c
index 63a75272924f..ee46e360a034 100644
--- a/drivers/gpu/drm/i915/gt/uc/selftest_guc.c
+++ b/drivers/gpu/drm/i915/gt/uc/selftest_guc.c
@@ -359,8 +359,9 @@ static int intel_guc_fast_request(void *arg)
 		goto err_rq;
 	}
 
-	ret = wait_for(gt->uc.guc.fast_response_selftest != 1 || i915_request_completed(rq),
-		       FAST_RESPONSE_TIMEOUT_MS);
+	ret = poll_timeout_us(,
+			      gt->uc.guc.fast_response_selftest != 1 || i915_request_completed(rq),
+			      1000, FAST_RESPONSE_TIMEOUT_MS * 1000, false);
 	if (ret) {
 		gt_err(gt, "Request wait failed: %pe\n", ERR_PTR(ret));
 		goto err_rq;
-- 
2.56.1

