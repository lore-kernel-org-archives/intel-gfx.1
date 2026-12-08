Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD3C606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dQukceRH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55A0E10FA1F;
	Tue,  8 Dec 2026 12:01:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8497210FA1B
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731275; x=1828267275;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=6FStSRLVe63iGEx61PAmCgcOJoT+LIzPrmvz3q7ReL4=;
 b=dQukceRHeG661QLEsvhtRWJRJB5sAW1BlfRiH2T6+qTlK1cpcqtiSSUe
 hoeXJ/p6GuPBQNwCezyzv4yoVbFExvvOahAQXI2UX9xGteHI89aJmifTk
 nRSYcXEo429gEJ2Zo3WEaCnQlxPmKsVj4C3yo/nsz4OSIELszkudBZSoU
 e5QJ2VHaiVlYhssLTwD5gwrFcalwJKVI6dW2lOW6T0f0snHmB6Fh5VxEE
 NW72rWXCoM2F+XQcRlfaAWjV3MRQ+G04XOg9J+laNDdlRQ01PgDr97Pke
 sbcl+clsBr3JGeZbsAJqbDNEiprKrfU+B7yQsGZQlAfr+2zSlbKCfYxmB w==;
X-CSE-ConnectionGUID: IRZ+/YUkQuCKxM6keCwQ3Q==
X-CSE-MsgGUID: gW4xEb5uR0Ggb/ggCnOIDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5537021"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5537021"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:17 -0800
X-CSE-ConnectionGUID: 2pSQNIt0Q8mtwbYxcG8NFA==
X-CSE-MsgGUID: eB2hcvtETCegr/tDOw0CfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14999361"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:17 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:16 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:16 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.23) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BthfJa5gmarHXuO9PtVkG1cLGFVbYm84sDcdJdX7Hqr5mydsz6c+/36eqrmKIMBREBv24KrdnYYZK2SvLi7Aj0ZNNwGDOMAbVBgrcqW1rjY+yVI+GIx39eKkKELytt8pAG25qWTFIwbHSgQUCe2sXfHE7Uwl1HZYuY/GPTxiiKTM+lO/2TNKWdweTs/3p1vSdbw5gr74nmcSz8K8VDsBABsjaDXYOz+sWjowwgMu3IIJoQ7iBSu+spYZaIJQDFuCRXP1TmMniHeoGwN8lcQ8V2bo8srQJ8q4wlO7UhBqI/EFplFMd4guEnV2JuU8GVagyeuc5h9CyF57YQZMDMzadw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6FStSRLVe63iGEx61PAmCgcOJoT+LIzPrmvz3q7ReL4=;
 b=d+AV1RxIY1yUvEKcUMcqWPsIJxWxMiIl+PwoQVZ+FZVeom/3JWfUY2HKT6de0lfFRXRlStFnUwsgKlcToOOjbCEr/g5P+ZjQtGbPDaJmYCKn4HsrST4x4Qqp6q0qa3yt4fMdUztp5OiDtrC4I4cghNqSVlkVIg8nXYl5rlfK9uH+j0Iqc46HHDjh98yZ+oCYXNXXKl9WUqKakug8fNdBYRrBOz4fqkDbiOzY0w/ftqdtcjIGn8PJ5N+vdsTj2f0B6PcP8/G315OnqEdJ3A4JnMWnfxVZliEA9aVITiuqwiSqJAH4sm9P6CsNEzxL6GjD+HrF28AvE9rsYtlx+XPepg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:13 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:13 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 18/25] drm/i915: Convert wait_for() to
 poll_timeout_us() in i915_debugfs.c
Date: Tue,  8 Dec 2026 12:58:34 +0100
Message-ID: <a25a64b616eab301f4696cb860b908da531cec64.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SJ5PPF8F93806F5:EE_
X-MS-Office365-Filtering-Correlation-Id: abb4fdbf-55ae-4cf0-dbe1-08df5522ad66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 1qxrjcks78EvAgQx2qDv7/c8/t/aVtB3iBI2g8on/jq//UqdFOgqaiOLlLIDemyAQVY/lqCkOUMZNAeNVhe/7oM/YrFLfWGGFPZQRujXnt7WUFcsj9lYuK7/JOjippTk3/4jAnOBK2s4VunxceiEtoEUMlrf++spV6TbM6lVk4O1Wvw8SUOgbzmh0ReGmLoBnYaizkg65OvU1Vz8Tyxr3O+Wi8BnGwBCZWX8pPgmjrGQwVidHkmF0kKWZ842Zeh/o97ymE72f+Jgq62IY2L8KlTRZwKeuJyYbTXUAGVG8yHXyvUhaeC9J8PaDN0pPJuuivBwOUBCHkG+1yb3LT0Uy0zheTt979J+wAJoiL2+rYeRjWhozx9SMNafNXT5Q4GmEBUy4Jc4Lpd0mH187YD9uqTxwNyaYa0o+NG4NwmftRsZz5VPdvT+b1R2dUzFtF5TJehwEldPj2FUNdClFzMiDaMX/N4mPPNOdqQm231zi9WucXKH5c8qyTgayaJYYJlnvHox4JvvbTLo+J1XOnLqUApgom0t1vSHXxZuoo6gyZEvjAvjRnkOdn0qCaZy+aIaBjyZ1K2VSWU1r6Ttxth779ehR0kKDRI6AgCTfye4T5PD97K49uMfAfr2XmH4MXuixOSQsC6ouGofpcVAo2wXiYSgJzvPfVtP+5hlx3yKz70=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LlhyS3C6vm4bwG8a0cm0oXf4lUG1KqjVV1P0T16lrzhDdQyHA77JdZAcNR/L?=
 =?us-ascii?Q?Zgi476Y8o9NzcJMyVuHZSGLQS/2SLBbpRJWxZQ4xIjTr69xhXVaqHm+SD1BT?=
 =?us-ascii?Q?nvj6KtaGVNiq5l6YdDrD3HrNlminkUQa49orvfBbGb+lZdTBKRwMgminXNtc?=
 =?us-ascii?Q?EfwohX5Z0D+azESFtSaPWhcO36jY1e4L/DBJFeZ4U+fPTHkTZEESFZwn0aNf?=
 =?us-ascii?Q?PJMeYei7ChNPo4gaodv7REfxs6t+38j0weZyhSHH46+wlHpW6XvXvTm74kYL?=
 =?us-ascii?Q?OEh0KghpEhUpAigD2iLz5fkAT7cycNYs8OYgL7kKTfapyeofDcxJ35gGubqf?=
 =?us-ascii?Q?UP2rd70jXSoBt1OzivXU+CFtDlcFVcJ53922Yze5kwARDDGMMwR414LerBOV?=
 =?us-ascii?Q?gertQeztZkzRwZXaJgnIrl+wFw6GoQRCjf7RDpUiZt2cSfWudY04QsyaxbaL?=
 =?us-ascii?Q?mEJ1qVydHdJCieiRrT9l/5O+oHU+z4Vrm5MmrVreZqU4koMc7Qx1WOQDo1Mh?=
 =?us-ascii?Q?hi+RxVu4TtSUR2PHFkMqYvdM0u3gqMZ1sO1Qjo9ZlAo1m9KYa6LaGKh2ZEw6?=
 =?us-ascii?Q?5f29Au8LF0foXy2o4gFm+p8GtoC8xffUh3V3kPjx19fvv8a6Yj6YEo9t1PUs?=
 =?us-ascii?Q?1vmE3aq4bY9AinD2A1vgdUoO5XhB4utQbBbRcIJ58ZMNPJ+8Vqsj2xP7D3QX?=
 =?us-ascii?Q?QfCqQzrLamdx6L2MNp/joUaLutliG9Ju+BqnI8MklO+EP17FHKtEY5tsvFWR?=
 =?us-ascii?Q?XJLaavisWZ95C/xjwzAT+YU1nfqmgQJYK5zkp6bp0OONiFiYz81QnZnSbPwE?=
 =?us-ascii?Q?BlcWqUPap768VB0TyF1XfGXkRhu84EIc+bx6Dl5o3LBiB3b3nc3I3XUUrfu1?=
 =?us-ascii?Q?709NcmrilUZXmXimnL1tmt6cUkfwNpIYXl+4hqNdDi6UfRUVhTVJgNnjB/Q8?=
 =?us-ascii?Q?Ki6PowojrK4WcFMp3Uix6qh9MlLxt11jDhZ1OkbI1cdGVnDLFZgiuHR2xEl3?=
 =?us-ascii?Q?LWwTQ8MQ+hnRuOzgytM+GiTdZ2oj+iJUO1ZCaLYaivpQSYkrlWyIC6NYvtyO?=
 =?us-ascii?Q?J9rMWayuGXrw+sT+SyZJ0RT31AK3Mc4xV4fXy06rbMmd+8gpxKtUZ9LH2HlV?=
 =?us-ascii?Q?ju3d8Hy0DNrovZyLOCTN++uyXUSTmON2Awj/ri0yJuUzkgY+5eN8ElhawkmL?=
 =?us-ascii?Q?nCQHRsYOtusxEeTw0BJ46EHzATuTfA9usfqd2jgorPnvNFh4Vt8Fp09TD5dR?=
 =?us-ascii?Q?2y/HMnZsQhS0GvRcLZ9FGE47aaqB8HBaQYkXX5xWi4xR4C0TcDV4mAwuSTjx?=
 =?us-ascii?Q?sITZQX088q0rPYPKQzB9EQtDPbwtyY0gt8RMh5PNVEMjcaPoPMbJn+bbqEbZ?=
 =?us-ascii?Q?h0XPJQZ5Op2EOXL6NK18NLHN7+OvR+3AlZ32x0VpU1Z+Al2fCOn0qYgN9+t/?=
 =?us-ascii?Q?bGLJU07BE0JBkMtE2XhaPHzZwJhtMF8QrgSW6nv1u2YhzXpYw09ftLIS2t0+?=
 =?us-ascii?Q?yQn1rHSc4LT4UvmeXPVEOFqpvBjg4latZJ1Q/yjjaQ9QMrIkfsZ8tQ+cNFUn?=
 =?us-ascii?Q?TNA0KnDfIcFVa6GELHUMec7MGTBV8XD4elp3wGhrg6tylhxPKl7GQoLfHUmi?=
 =?us-ascii?Q?Sqd8laCkooVqRfNef8HLKRqOyxI9anUAqguoCkQOqkOx20/jELTWS02I2CJo?=
 =?us-ascii?Q?C9UotmR+dxRyh7aIANpu13Zh3ualf7sp/d35vJvnAX7llu7/qWMiRb4yyceD?=
 =?us-ascii?Q?YZw2NghgWRfJCupnKoYVF1OeWkxSDGE=3D?=
X-Exchange-RoutingPolicyChecked: VI06UqJ0N+yCP3uu8NmCywYKIW/QWTYYs5zf4l0BXFASYsKcHzLRXpphnzi8nj8lSpbclnwnl/POh1hD02GkIY4XN5jaRQDW6Hy4B2ePRt7yQD3PBWP7ePVG4Lad8zQihX6Ic16BR7+rBNkC1cY03kpeb3b1Mrn1EKJKB0KuVQ6Tj4VU1ettwmvrMMEanKF39+1UDIV44cNLrmjKGVwKsM9Lm3OqQ5qRd7n4K63jd/uVvL482m6ur9gvaiL2AMzrUw1uMH9NrY1EiKD7rri1pg2icEvU4tGQNjPd6xEC/PEf6/W3hd+rgdbmoXxh8OeBzIEGvkcE9lw98kz+1hYRiw==
X-MS-Exchange-CrossTenant-Network-Message-Id: abb4fdbf-55ae-4cf0-dbe1-08df5522ad66
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:13.8774 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q166aGbME94QGvU4mERjKsqunytyb52Jg2KmHCMNSZw8tO7ZgtyPNqocJvudgWcn8xujcfjZzWAkwm4sq9yrd1RwC3HdlE2X6N3W0LmxU7Y=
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

Convert the wait_for() in gt_drop_caches() to poll_timeout_us().
poll_timeout_us() only takes a fixed interval, so poll every 1000us
instead of backing off from 10us. The wait is 200 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/i915_debugfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/i915_debugfs.c b/drivers/gpu/drm/i915/i915_debugfs.c
index 04bc3d27b836..0a629c007407 100644
--- a/drivers/gpu/drm/i915/i915_debugfs.c
+++ b/drivers/gpu/drm/i915/i915_debugfs.c
@@ -27,6 +27,7 @@
  */
 
 #include <linux/debugfs.h>
+#include <linux/iopoll.h>
 #include <linux/sched/mm.h>
 #include <linux/sort.h>
 #include <linux/string_helpers.h>
@@ -57,7 +58,6 @@
 #include "i915_irq.h"
 #include "i915_reg.h"
 #include "i915_scheduler.h"
-#include "i915_wait_util.h"
 
 static inline struct drm_i915_private *node_to_i915(struct drm_info_node *node)
 {
@@ -580,10 +580,12 @@ i915_drop_caches_get(void *data, u64 *val)
 static int
 gt_drop_caches(struct intel_gt *gt, u64 val)
 {
+	bool idle;
 	int ret;
 
 	if (val & DROP_RESET_ACTIVE &&
-	    wait_for(intel_engines_are_idle(gt), 200))
+	    poll_timeout_us(idle = intel_engines_are_idle(gt), idle,
+			    1000, 200 * 1000, false))
 		intel_gt_set_wedged(gt);
 
 	if (val & DROP_RETIRE)
-- 
2.56.1

