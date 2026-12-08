Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66722606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 12:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ljfPI+kI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1FAD10FA17;
	Tue,  8 Dec 2026 12:01:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2F9B10FA1A
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 12:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731281; x=1828267281;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Dofj99CjPFx0zj73kXY1/s5cFP3EF7mVKQBmlFtyumc=;
 b=ljfPI+kIUEMaChFlkDbxw2QLyOeskJ4PunOHLyHoZbPARccxteHx9lPV
 Nbcp+U+cldoXu5YJHnRtW0ck/dgMGznWBVfDch1xw8SuHgIL10alL3ivi
 vjagH/DiFsKyS4R2fhT2t3HxYfWdOzuStbwoeCJSxZ2aWSlDMSBnNnyW4
 rNRW+8tPs9i6zR3iZlDOJdUYqd95kmvz6vNHbWh/f73s212LQUCv+8Jjn
 DHZgxJYNCP//V8w4nWbd3dHB28FME6kpZrR6LPSqIWnc3E7yNyyT0SvZr
 4C18dQSG84hmRdV78S/9yBhP2IBKMfZcN8SXqUAlPrZV0Eice9rbd1gxv Q==;
X-CSE-ConnectionGUID: 2GRtKMduTpOvVPMqMUHjWQ==
X-CSE-MsgGUID: gJ4Bh1xxSiqpr47L0PTsjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5537024"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5537024"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:21 -0800
X-CSE-ConnectionGUID: 5a9XwOhZQLSxP1k6cHMpNw==
X-CSE-MsgGUID: RbVR1mZRSAmh0zJ5Fn6Zgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14999397"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:59:21 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:20 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:59:20 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.43) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:59:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=datrOujKkdnUJMAN6ep2Tc6oDdaz55bAJ157Zh5xq4LIn9dKE7JVRu2N/EnH0CPyNac3timYAPolNf9Wib3xzsx9kAcdzoK6O0IYRWIi1lmmq5Mcl6YysSc4vR9JAQlQnJV8eTYtj018IXwFDF5Wkol/BJRAWLfVSM40oFLVadtXOd9hnknBI56lgDpC0hygqadNVmwRuIIFtOxSd9y7I7R9fQeOvfCbJt7oqEWwi2vQuBDlCi+KkPdB1fH91rGQWz3GGHxEWCnQjrwvsWZNGia4mVR1Jx/AMxeG/Aes/Zt2jCh4apXIxk05yZtN5g/omJ6kEY3Gdmxmd5V9cLb6ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dofj99CjPFx0zj73kXY1/s5cFP3EF7mVKQBmlFtyumc=;
 b=jMDE5124KbQGYijC3g2sELDCT8Kk1NyraxBvLrMBLMaWZSeW3IO7FTv7aTeFfKVCcsAYyKsy321NqImziMnHqxwmOPigJiaaSauUANwnXsSehatWmFSxiqhAEm4Lsvu61JjH13WPSF/pPbqDE3vhLzdGI803evtMryFdJvhL/2zOPKRf7R87NzU3+tR28qbOeb/USOyndMQSGWah8DG2rqXy5pCTXmxdvFrDyuzqKDb2nDvWnELn2GhNOTVPdFgr9tFki2YZ/Gy9iT+bakwsaXSG8AtvGJ2TFoXqbWJKN9qNUhFCtGQu4vIpoWYCXiIbF1fVxsCMhxPYFEXDzH0vtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ5PPF8F93806F5.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::845) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:59:18 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:59:18 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 20/25] drm/i915/pxp: Convert wait_for() to
 poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:36 +0100
Message-ID: <33db48b2a202033730cee9bb74769a006d7d848c.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9b59ae01-a20d-4eb8-58d3-08df5522b01d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 5+tgmH1xUl5ErUpFWYITc9hd9FfoPRPAw+ZvIp48m5vu8FsWiEar7u55OgfH9SOB4P68qiU+vSF1c1AHFXrann7gZC4U0Rsgt1WSI7K5uulCfR3JKFtjTRRdFXh+VSbAUG4dIJ9JmZ4onjR7dACzknk1eqUD/bipjL5F8zx3IYUYkLZA5OWY1CIcqTjMf8k8gpYhfI7eRznrM7sDr/fC7yYbjx4GV5zRI8L6xnZ5q894HX2ZM4cAlE6oYaFgVORR6l63iWKOdqDolDDKGvpm/Enjuk5Lm2VdZ8HABDKlMrlpkwqYVitrsMZFmmxzakR6LBwbjoAK3lORjYyDLuqp2Hp/qJ2uXVZI8y7G6MnbUPXc0dvS+6aHyebgfgBiI5n9ippLzAcH6mEFUJouj/ZzPRvxJin9mPePmkrOK40DoKPDr8r/+YFebZ1NtfmpUnOg6eCJcaqJDnzc81ypzPwkE/KOrdGM5kBCKGyKPptrD3Y9UzEkR6kL9xT6d5LdI7vSfVi9YV3bGcMaOZq8EeVrgUS2jYn7Q0ERx1AHk/k4RSTZ5c4TVtGwNqI7hRToYsO9t2kdKn3Xf+3nrbevujFrBaUuDJxRnHodW0ydy6bfgoU2FTswJ40Mbsuglk3VQUcO9Ae7YK67jHfGXf2PCT/iFlsdvcDILH0czkK97l8uJhA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Jbx7uldaFA6yW4kKjH/XCeW9SQHPlqLQNEVwRFdE6b5o0XA0Su8jqOKTItKM?=
 =?us-ascii?Q?jzWzugfBLJpITG0fCKZFDZXEVaWvuzuSmH8cXaocSLs/JDfkJ9qES1ywCBOR?=
 =?us-ascii?Q?oZiYEI6d2m1MWDG3N2pFTQF1zGzrMqGUIZXAm1PdNjbVvOypESI5x9QZypeX?=
 =?us-ascii?Q?5ewA6B+unEnq69LmimspnYVNzSjOP8HKHajrD95eh+suuM5Rr4YBHIq+79bE?=
 =?us-ascii?Q?UNUKpwH/1MLPcikJtVnECoeYLFguL7ZYVVcSymKU9sWztkgBH7ua1KXTZq4t?=
 =?us-ascii?Q?CwEVv9H22WSYMqctE0F7+aI5EDcpDwDU+oY/y828E7TFh1bgN5o32opeqVJe?=
 =?us-ascii?Q?mb+GhfcYF2QVLS0RrO9vUeo03XHhWzjv7Ny5FHidedqKjsydqTHe141M6nwZ?=
 =?us-ascii?Q?komKhcdE4Fu2u388B6F2U8jJuCtSbLoj2Kx2h3bARwBKAYeQQXgzOGd0zYJc?=
 =?us-ascii?Q?v5E9ZACuh3b8Bi//fxN9cnHmuQ8jwKsd9jRZci/xxaUfyoHO57vLXO/p0GmY?=
 =?us-ascii?Q?0JuG2jd9oulbrHzyecvL+qjKxWnpPDzKLprcoi4hYnb5jxJYv1LLiqmI4F3E?=
 =?us-ascii?Q?ptKjMVJmZA/HFx6tJDmmzzyeM2l+uuw+BFGAL87njwieprVhEXyhMO7CApIZ?=
 =?us-ascii?Q?FSjlUriYvc/Htjd/o/XMKRGYi9p7qj9xh0G4WNhrrCTZWUGnCQ6aBPWhWdmQ?=
 =?us-ascii?Q?Ney6diyLIQ2ZKI/FsXZAocZDZC8pfN5nbQxmr0p+dQOJFq2A5Re9skUA6VPx?=
 =?us-ascii?Q?8GzfRdViEpKxkXhMY7g08cw/lBY+Lyw0HuzEELQEqWoWbe9sfKhsCnrEWDHJ?=
 =?us-ascii?Q?/cYnk9muxGIGdYwADAlZps87SKnmy7PkCaw52zg6MJhoRekfDC08Duj1zXlM?=
 =?us-ascii?Q?7lHWB4/sy+JmPYNVe/9WdI0sL5ju6A9yFutXoVaJsC6mEtX6eYGu/Dp7vnMx?=
 =?us-ascii?Q?IpTQ4tgsw0qLLJ2XZ6YQU3WRlgWTu98BEwAJdN5fCNPYtH4G8We4m31H91sx?=
 =?us-ascii?Q?yx1hdDEd8EE/qHx6yOLYRxtyGmnV2SPTywrptTIUvdEkAsVMw51ATb7XNuDj?=
 =?us-ascii?Q?cXFIlKoqxpw7lu3VreJuEa7FSRRYAf1nxp/4t5aQT5Z4yU0ALJ139y/Y/3mV?=
 =?us-ascii?Q?y0ybaQGN91NlFBa1v17pZzVEPhHV85+3Y5sEy3J/RffdplWDAHYpD99CuLWj?=
 =?us-ascii?Q?ckQj3mdp8+Kcb+g/VbgkqwkbdK9+AKxG5UYeKQzNxaF92IKn1wV8+GBVodO+?=
 =?us-ascii?Q?v8+YaxAyp4U7JxeRDYfk1x9rqIIMSy13Pqja1EeppIJJYZEiJ2Bx4F0dC2al?=
 =?us-ascii?Q?KhEkI1kh5JdRQA5ir0b4JhGr7qZ1LVxp1yy07v+8TUDSxQxTYKQGaEq1PE5C?=
 =?us-ascii?Q?QDdfEvNE43WbBUAllWnnI6oDTcweEq3bc6aKS5WdzrqItOUKx/ni2WAoFB+8?=
 =?us-ascii?Q?ZiPX7Y3Ev3PFCiwyfEbX9RYRWAESW9bzzfFjd1Dqc3E73XVMLoQbMwhmRFE4?=
 =?us-ascii?Q?VLhGhjqVRfDluQONDDD0DIoJLacsbjXk1UvnRChiQui73IhPQjWbkE2RlSAF?=
 =?us-ascii?Q?5lsTcLEQb+E2PNPX9DmgQ3/D7c3/sqilYdTGX6RQgsErbpLMYO3R9ipf14G7?=
 =?us-ascii?Q?YIFjDpuMY2JC7xXDtRNPgeKqVD2kR8VtiCmVEaF/xemgf+Hv8OzPg/T3WH31?=
 =?us-ascii?Q?fHu5iuGJ+IOSpJ3N892NQDdnCsE0e3jRSUw5NqSlK80QkOzWx0JOuDsO61ii?=
 =?us-ascii?Q?4m2U8y6lewC5fQvfnEcNirhjkNAjykI=3D?=
X-Exchange-RoutingPolicyChecked: SnmilulRqy3tyif3jtSvrk66rVXpMPB9iR71MyiE68BG7q7BR4mPo9g6avcisxwRFq+Gnei7xOZvNc/pJJ1pZYq8J/4GRtzz/WwG2AxjAdLHwUfMzwCtmQBz+awOmKyTv6cTcLu181dgQ7Vun2/003B79S4xkWl3tToh8No6PLtUmIFO4995XOXISL6d+91jSOyuie8xAOlfZwzaSux1/YUOOGxFz0eKMgAhiGNCHHqJ0K0HcFFOYtRA+FOtK8VXyCESD6kCnz06qy3iAnsiPqbTjul2g21azko3GSI95VTDRUBlOl3qJj78/zmfDFInItMPkn4zUqHL3xFIdr9Cfg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b59ae01-a20d-4eb8-58d3-08df5522b01d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:59:18.3065 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0+DV/2s2l+31dZLso+38EmqhchTlqgEW7qf2MXWdn50NQWUSmrFQSreBCPDsX4Ec8RZozZ8H/WrQ2QgcALYfJtL2ZjMhTM/IQtRNVB3bp8o=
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

Convert the wait_for() in intel_pxp_get_readiness_status() to
poll_timeout_us().

poll_timeout_us() only takes a fixed interval, so it can't back off like
wait_for() did. The timeout is caller supplied, so scale the interval with
it: poll every 1% of the timeout, so short timeouts still get several
polls, capped at 1000us, the largest interval the old backoff reached,
so a long timeout doesn't delay noticing completion.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/pxp/intel_pxp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp.c b/drivers/gpu/drm/i915/pxp/intel_pxp.c
index 3d7f045f662d..060e1a5647da 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp.c
@@ -3,6 +3,7 @@
  * Copyright(c) 2020 Intel Corporation.
  */
 
+#include <linux/iopoll.h>
 #include <linux/workqueue.h>
 
 #include <drm/drm_print.h>
@@ -12,7 +13,6 @@
 #include "gt/intel_gt.h"
 
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_pxp.h"
 #include "intel_pxp_gsccs.h"
 #include "intel_pxp_irq.h"
@@ -397,6 +397,8 @@ static bool pxp_fw_dependencies_completed(struct intel_pxp *pxp)
  */
 int intel_pxp_get_readiness_status(struct intel_pxp *pxp, int timeout_ms)
 {
+	bool completed;
+
 	if (!intel_pxp_is_enabled(pxp))
 		return -ENODEV;
 
@@ -407,7 +409,10 @@ int intel_pxp_get_readiness_status(struct intel_pxp *pxp, int timeout_ms)
 		return -ENODEV;
 
 	if (timeout_ms) {
-		if (wait_for(pxp_fw_dependencies_completed(pxp), timeout_ms))
+		if (poll_timeout_us(completed = pxp_fw_dependencies_completed(pxp),
+				    completed,
+				    min_t(unsigned int, timeout_ms * 10, 1000),
+				    timeout_ms * 1000, false))
 			return 2;
 	} else if (!pxp_fw_dependencies_completed(pxp)) {
 		return 2;
-- 
2.56.1

