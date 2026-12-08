Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4138606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGJI3sqZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5264510FA05;
	Tue,  8 Dec 2026 11:59:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 271B710F9F0
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 11:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731133; x=1828267133;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=B599X1iozBmunl5brRO2bBlklBOU6nJYLsvR1ApxEek=;
 b=UGJI3sqZPs/BIUJ/bAH6Mf0f/b7a2qGfJRtVb/l+TNbDRlxRYZDNDRaD
 hQ7bbJD8+xk+u1Ha4MYNFVAgNG8wIt92RR2dibjI/0RUKZzoWhF6C7Ht3
 RGICGDUNONB7d0PN3YbzfhlQ5QgNwFCcOHCXz4WxfrVPvW8voL6X50OuJ
 AUCjIyA2hsHRI+VjhXfOaHND1Na57oJuBuywUcthVBs7E2FksTy+1hBtG
 5spyBBMNIK4RpcabI9PWxqEbaDg9zr+cangiPZZBYc8QtJFzkgasSYlvj
 lnavwJBECaupOt2HxEQCspC93aVM9+Ir/ZQ2AoDQ3rC277ywvOLvKr+da g==;
X-CSE-ConnectionGUID: 6SwxiIWHTrqUHXU8qnstnA==
X-CSE-MsgGUID: o5HvPw2ASqe9SjqFcfWsNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5780362"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5780362"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:53 -0800
X-CSE-ConnectionGUID: v1HPyQbmSa+Y8CH4mbo9GQ==
X-CSE-MsgGUID: macSyFxKRuCGFK59IoEnzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14745741"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:58:53 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:52 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:58:52 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:58:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nB5lXTYyn25TkBK3ngNffgmDnqDBfTkj8r4fm74uVf2qn6h3xpySGF4PQUKdyBcXxnDjuAbuwSKJsUWAgJMOfFtgBgDxM97sAA4tk4fT2SMYcN2S6mZO7PXVqfbkI42OQ6H8uY9+l6/k5bsx/O7dv53y7qjRT9mWLlQeyHS87RvfDdfhVtOXsZPgt9kKmo0rphcmVuXjB05me1rPz6hxouqOu8uVsI2c8JDxxDlFIVgueY0F9uo7UyCr3g5UFKTjcNhhqv+5TljxK8sU+cX2xHISUM9WdCPPncTgSPBFMn8aYoatCOImoAyn+F2LTVNX+2+IIgsONOWjavoFGbWUTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B599X1iozBmunl5brRO2bBlklBOU6nJYLsvR1ApxEek=;
 b=ASXrtUzPM63T+jRnumlofechh088ipIayO0Und2TYmmBPjCRH18k1oq4n2NdnBNCzlEEU5bp/MAsa8F3IqVK76U5pEbLMV1Wx66Y0kwqpNWJUQfz6r4Vcc8/P75aEjMw7D13rUSPk+kwEZc/2F/pi7t9YcAH0G4LE4+0e52qNWfwtxXrR5JcbqJhJ0C/tuNoyWaSjsNyuzA463XcV2GxmSiLJ3Dnp5CaRMLWzwmK9U4Vhxfj9yzweRbEkkYdzLzh9cKhE05ONhbgIwtjurthi5a3b2PKM11lJ0ZYiuDjCLmeJdPNVdZ50NHSCKc0VO/JQEyrx1nK2NpjXLldlkhK+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:58:49 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:58:49 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v3 05/25] drm/i915/gsc: Convert proxy waits to
 poll_timeout_us()
Date: Tue,  8 Dec 2026 12:58:21 +0100
Message-ID: <d2de91179e217e5b1b854f9b83e949c1a600da2d.1796722009.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: c0f3472b-5bd4-4cd1-7e0b-08df55229c2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261028144727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: DBtYxslAYN19ph+nqwE+5mFY8uMWUkT1vzV4ltSVZFJNAX0KOXrCOf9zS9r+o+s8TDSAdln/iBmF2kJVHy0yGToiLNpmUhT+81f5Uei2ZQgcvVOIpbnqq5OFn4m9np29K3zJZFggvvEfyI2R1gB934DAtz2OVkIlPBPpz0jcDl6lQdR/FrovcGDR8654+offi9UPWt0lOfLfD6oGN11/1pA5PYE4ANufJb9eIMAjnMxEzrr4uJkAIlVwCo9kOwbjTtLu8KGOnv3AUFt7ZJCOczp94AHVapBflSvxks65D4uXfSrWxEzuF8z/nSoXjrHnCnLHL4zYlKd/GzVJfp84yKdhzAX4hD70fKapAhx7C0uTPpewQKVsf2hII8V5ATSQVPj+L4Z6iJczAsbnpDRnWL5/bPP0pqnT/0+BLE4Cy5XTP0UbWPXMX2I+5Ms1k/F8JWTcYdqq61k2abeXNt2xfAGOr5UvLIuLHeikUXaJyOPhUkgZvW/9Gf9+gQm6TjzB1PzzdV525Hr0ubjVeH/TxuG1EGmkF/3t+XIjRuPsT+6etD1uQ8fYuU23kDQTfsEwMiCQY5Qiz6XhcV+xgng8cip29luSDQwaxnkgV10y+tX1IM5wY4kSFuIWLMspWrP6Mnku9LxMtA7dRVnjSUd1RwNdu7zmyULUvp9Mra70u4A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vC/hDXh+C2TbdzG9h7QZD0jqKYeLLqR7btFyHTMXZLVO0dsHpHGPFUuZQfji?=
 =?us-ascii?Q?o6+qGTMDfJBPWH2Y592m7mN1svIzyOjoDegYoaiRRP+3/LkZc3Deyo777ejH?=
 =?us-ascii?Q?VwgocEKAxWx5Q0waK5/pp/pGKuT4z+sh2TZhhoO3QFzdYvrbHeQvmwyvrqcu?=
 =?us-ascii?Q?gVBr5AvEsNIOZXkj6jjTGfACQpO2Kp83FuAgpW+4/PelFTPD3t7K+XcHgRD+?=
 =?us-ascii?Q?CYH2o4mQSxR3UZtRE+ft2hyMaTZiFvgqb2HEM1b3tXdhvhDvLzbY8kiB75dA?=
 =?us-ascii?Q?kqX6OHOOJj/zaZz287eGw0yq2eKz93KqPRcdWm7KW33J777/5o3y0nJiKZLp?=
 =?us-ascii?Q?gqfi6FPbegdS4xU/zQ7GPVcMzJI82zc23rvONkHqvgQ3f/8ACRCWnpRlXtVD?=
 =?us-ascii?Q?sFgTgk6mfwvOFOehr5MNPaGMGv0ZkEP+U+4TjF0CWGlfKeDYDJYypAaafayH?=
 =?us-ascii?Q?bjc6KaAxmrZ7r37AtHz2p1bJG5Tt//qzQ7zu5ws9lX0/yMInzgHkPT4WXmzH?=
 =?us-ascii?Q?KE1v1OseBcBV9fX0Pm0J1GTlaCkcf821tBulUNWAjFVY6MR9q6W2R8fv0pRx?=
 =?us-ascii?Q?JvlrY4Pb551/kodnX4YMJ4hCeYb0oWntZshBR0+rCYs410RgHi4uFySqqH7R?=
 =?us-ascii?Q?RFVbKJz+kZIWXs3+m9UBSs0MB6+OmQFzyX7zPieA695ZWo3HWOZC26vzWoZk?=
 =?us-ascii?Q?ep7jHVrchWH9Yc6fZViRs3yZBjSZ5OS9oVKl3nm2zoEu2Vr37QB7qu9ZYuU4?=
 =?us-ascii?Q?YuGwt6jwAabuLtPslxgXXm6CjGK1RF+hBy6wmF5NZ5VyN5UI5lOBkBLVtQwc?=
 =?us-ascii?Q?SJKqnUa7dmKQYJ8kAyiQ5c2KUGFC14xjSEMmeRf740powAkV5AvYqUMh/8hf?=
 =?us-ascii?Q?QtgxJDJXqWr4FS9MlpjQJgSNpieBqHfONlZbYiVvoJjY7efH3CJ/cKSyyafk?=
 =?us-ascii?Q?5j23FfCdw+G+xVnNhlPJR4V6VAGFpuA2rf+Ldbt+1dW+4AUsepEnMJHYtgC4?=
 =?us-ascii?Q?Wk+EmqFzh/hsPbwG9E/KZn6XwBJQUXugsfXtxM6yUEoTz063p5sN0E/dEQlx?=
 =?us-ascii?Q?P3DAgiiOpCNTOeuilNxD5H0irrJZkn8eY1YwT4xO1KAKHD49jamal9WN8Xv0?=
 =?us-ascii?Q?1RZFdAFqJVPct0taAPbh0lPSQ0oKk7YeOI4k8S6NHyLdNXaQhI9JKOGIPr5R?=
 =?us-ascii?Q?8oVJHHcM/cnV/gAqNn9qDr4ElGpFOGZ7vPmw9yVEXPkKAFbTknS5MRVCjo4N?=
 =?us-ascii?Q?irmTbPzYiEw+yNlS7IYBilLTOKtTA6Pylup00xrKTrKvUx5bBfhV2iWxf5Jr?=
 =?us-ascii?Q?76LvR5z4gJiLN5GNSYZBJutSeWzvm6LDUo7BEbJBXeeZM7476+kNQHQMf3el?=
 =?us-ascii?Q?7gSilLE/IuF3lIwKWEX1ETJ0INumCRE7GLOaQDm0Z1AYZD90PxdR5VzQvEKc?=
 =?us-ascii?Q?Jxuw9Xw4u1hx3gOqqA4W5k5vsbsjWkKxHvcujRU1duFv38F8XqSyFolsn5OW?=
 =?us-ascii?Q?RerYIiTPvVDpjY6aRdj7gB1J4kvF7lOMM9XG00k3WTaiwWZLYyL3Wrao1eAi?=
 =?us-ascii?Q?2ioL6H9MDWn7FVJlrX1O3rceu2DK87OS+7/N82IV/gpYtxDM26FlknUoW2Q+?=
 =?us-ascii?Q?9cTtDsJvLb3WNd0wIRoaYef0qer2vAnZHOUNSJa/S9IDE61NV6KPpEBmAtE7?=
 =?us-ascii?Q?9UJVho/EQE13934Qnp5jp6sXSK6D3pn5do07wH5+4ktweVzvPiaRJn/Iv2lo?=
 =?us-ascii?Q?wbDxzkaogKvhu42ZOdKNcn9ZPT4jkVQ=3D?=
X-Exchange-RoutingPolicyChecked: NB/0mI36J2F2f8U9EmrVUELGq6rIh+51wtll14oWlOq/ccIyY+dwErW9AsK9x1nfF8zFCCZzkLH0vpbTUwirZwkExuqALmPyI6bVMwMH5U6AVp/ZTaA3sHHCxk05ArYS36D4pdHsH0avKDVMrhSKQvEerbf/s8MtOJJIALS2FJ4J4Oydfg8E30XsaVSdhGqND/bUyNS4i70T7mgSp9X9nS8j+02t093UBrCyelhfpYqXBZu3j5XGe8a8leGMutEOcB8rwEqGLQJJ9kQchYJNEzKnSu99y63a+WNQ2PJCBX2wYhyLNXVVoo0xDqOr1NxPD/EbrQrha2Xhv8hUdFamKw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c0f3472b-5bd4-4cd1-7e0b-08df55229c2d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:58:45.2361 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yJBteTKd+ghjdNlJIiQq9wLSIW1co97lW7yX12aYiqS4yMCx+QLUdSYMhQHRKGSKe8eWQDmkXyy6AJ6p2N2rcuOv4UhMkfKW/o6NEmiUbIE=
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

Convert the wait_for() calls in proxy_send_to_gsc() and
intel_gsc_proxy_request_handler() to poll_timeout_us(). poll_timeout_us()
only takes a fixed interval, so poll every 1000us instead of backing
off from 10us. The waits are 300 ms and 20 s.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
index e7444ebc373e..077a31bceb8c 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/component.h>
+#include <linux/iopoll.h>
 
 #include <drm/intel/i915_component.h>
 #include <drm/intel/i915_gsc_proxy_mei_interface.h>
@@ -13,7 +14,6 @@
 
 #include "i915_drv.h"
 #include "i915_reg.h"
-#include "i915_wait_util.h"
 #include "intel_gsc_proxy.h"
 #include "intel_gsc_uc.h"
 #include "intel_gsc_uc_heci_cmd_submit.h"
@@ -129,6 +129,7 @@ static int proxy_send_to_gsc(struct intel_gsc_uc *gsc)
 	u64 addr_in = i915_ggtt_offset(gsc->proxy.vma);
 	u64 addr_out = addr_in + GSC_PROXY_BUFFER_SIZE;
 	u32 size = ((struct gsc_proxy_msg *)gsc->proxy.to_gsc)->header.message_size;
+	u32 reply;
 	int err;
 
 	/* the message must contain at least the gsc and proxy headers */
@@ -149,7 +150,8 @@ static int proxy_send_to_gsc(struct intel_gsc_uc *gsc)
 
 	if (!err) {
 		/* wait for the reply to show up */
-		err = wait_for(*marker != 0, 300);
+		err = poll_timeout_us(reply = READ_ONCE(*marker), reply != 0,
+				      1000, 300 * 1000, false);
 		if (err)
 			gt_err(gt, "Failed to get a proxy reply from gsc\n");
 	}
@@ -257,6 +259,7 @@ static int proxy_query(struct intel_gsc_uc *gsc)
 int intel_gsc_proxy_request_handler(struct intel_gsc_uc *gsc)
 {
 	struct intel_gt *gt = gsc_uc_to_gt(gsc);
+	bool bound;
 	int err;
 
 	if (!gsc->proxy.component_added)
@@ -265,7 +268,8 @@ int intel_gsc_proxy_request_handler(struct intel_gsc_uc *gsc)
 	assert_rpm_wakelock_held(gt->uncore->rpm);
 
 	/* when GSC is loaded, we can queue this before the component is bound */
-	err = wait_for(gsc->proxy.component, GSC_PROXY_INIT_TIMEOUT_MS);
+	err = poll_timeout_us(bound = gsc->proxy.component, bound, 1000,
+			      GSC_PROXY_INIT_TIMEOUT_MS * 1000, false);
 	if (err) {
 		gt_err(gt, "GSC proxy component didn't bind within the expected timeout\n");
 		return -EIO;
-- 
2.56.1

