Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F932606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYm7CwMM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 305451122D7;
	Wed,  2 Dec 2026 15:42:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A33721122B2
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226122; x=1827762122;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=lyRm38xg+ELmx2u7WgBHir++yAZxWSqInExO7vLwq4k=;
 b=QYm7CwMMS5g1yHBZJKOT2+pidaEjf4O+hW0CjDJ4dgStCwvkSGKaf6pH
 l9ILFFntb0IVE9GAor6auIYdqnuaInG2ftuK8v273lRazYC+ZlQoqR/x0
 Z+IZKGATC5bnUws/tR14q/X42JV/nBPMUks+re9YT12SHluLDXmOSN1R5
 qPQ+E4ynuq/KbHAbxXU71uKmn2ywaa1ncLuTjcj2vSsZO09BDHWBQ1jzQ
 cHbOffTxNqRdPH670hJX9dvtplRhLSnWwMjGYrR5IR2gp3v7NNnFJNh2K
 mYc3d3QRkCTYCk4eoCN+Go2FLKTFYeLIFJQcr3b5y6POeV4q80I4WSzlh Q==;
X-CSE-ConnectionGUID: Pu6BpfreRyK2ohGTgM7rYA==
X-CSE-MsgGUID: 15eM3v0BRNuKcR513/CU8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198747"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5198747"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:02 -0800
X-CSE-ConnectionGUID: hD6djRKVSNykpZEpV24VBA==
X-CSE-MsgGUID: S8IzBLClQgKY/6c8glTdCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15308249"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:01 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S7Y07apOXDJDtQFi7sjUubpDoyWkZ7Y6C5VFiQZxARtIDe3MgaDQK4YusJaNzFIANIrJoEggu3Ur2frG7vVQkzawBauG7S7pyY7T0EI37dc/V6YNZVRxhmJOr7DcMOSnYFIMZy1fq+X5amOERGghbKkD6K6kfU93vAraVL0jwJfn/JfX4Vd1fPvkJJAN8UdtQ3zd0NPffDY71C+WJYwWPkmYATJj/rTr0Mo/CvwFS1hH8HWMfT8YaywHg0w1QUl5dGUN//ACnEiNIXTENHS7Stu8apy+jXV3VISKtmXWBEqsYBat8571o/jlDcCJ65OproFSM/KtWlRqSYlPyljDzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lyRm38xg+ELmx2u7WgBHir++yAZxWSqInExO7vLwq4k=;
 b=mrsZID6DjEHqPvGmtW5zdHeX4DzCSTtKyV3zX08SLBWK1Pb83Z6VfNN42P8CK3CzmrqktevAttKnjpz6znSvQaAdEAsRhOkMnyV9cW9AhkNB86uKGEbE/TnLgWPrDDs6icUiLpuVysx0iRwcvspUvVcQh3JmkYeuD6LrZPW/RPVdJKhajXP+YpQxCGf8mI1V4K28n5DYlS3y6EGldci6mLflH0XVO5XxYFO6+drn+Y8eOCgXyrfDKJt61HbdEgdE32Wq9f4RDPlFV2chyHX0bfI+xlHCWNy/Cu7shzS7BzbBXRAOgBY/dorHfgIM0i15bKISQxLBtP4aitbpMHbcdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH0PR11MB7711.namprd11.prod.outlook.com (2603:10b6:510:291::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:41:59 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:41:59 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 05/25] drm/i915/gsc: Convert proxy waits to
 poll_timeout_us()
Date: Wed,  2 Dec 2026 16:40:47 +0100
Message-ID: <bd395bb96d69379ecc6dfe461ad32d0f829f305e.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2785ae9e-208a-42b6-474e-08df508acdb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: l44w2+NZM2+x+UPerDaaLUe677lkbRS3vOLY9lbPWmux5rHVirSmXdesrqZE9b3O/tS23Y/+SRnTTSNtqYD5AzBXhvahIvXvwqYjuYobkYPU5yitXYER3lcItbO6xBTgUKzWlaVP12U/+Z2kgORw7WXQTRxfZSlwBF7ES0ezQrNGS3tV7tpdQyEDIfP7B8md72ODRMRHBtdRcKYbKhmqhuZ8/dgDUJA+QFTSSILR13G3rzEjjLIcvNCZaPlES43gu08dYj3u76F1c7GO/pF3NY82N+NK+YOfnyutyO/U7MsC20AV7IlZZU0pzi95DNCr/n1bcA7kTM8iK6UvUkNKO6awr82MzctDLTUeY6hQX7y9GZku7nAD3ReFexoDg1SC/FsM3tSWjUwBjzpXAgfEomrMGJbhZDnQn1+7fQRhHKvFvmrxV0/BDmmj8CAMqgPdx0VEH8O+qmW2r5Te6nmWz6CF5n0CbDntpT7/ZEFjQNjW1R4Q9cokOgV9DbGfYs/HDXMND3RskokhwjSRC+p5ThVPW+yq+ay6/wQEirq8nsG8EbQUaAuBfC8jbYZISpHT1o74V7T81uuYDUSU1+ROzM2zAc7GXG1g34s+cWmbXs8LHw7kfVvm1aEalznZQjGsj4hSUS2ak8j5UCgEJwU9GMU8qqZKLO2b0iGfJqgf0JM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?c/2x+QMbG6W5F/HVzxd00JUfzUBB/3zZ3IVjoIZeZd86V3uvnCafQRPj9McN?=
 =?us-ascii?Q?d5BqasM6zcfQBwp12DW8E7XscEFXV4+q4hR7MikqNLkE2AY3YX3xOfBgpQmW?=
 =?us-ascii?Q?Rl1EV1SdWVNUId0tE2fppTOJ7k+83BJtkdZDMbGrilMpLQ8jZ7TOfhibzO4S?=
 =?us-ascii?Q?ni/xnfl3qeSdDDN7/nd84bE4lLnrWdSwL2U5QfVfg2BCFf86XksMsdZ5hC29?=
 =?us-ascii?Q?E9BELoiIaH9GCCegXrCZWuaJcpPzo9b9cHN0w3+QsvN25/7yuRr/ADmuiSaN?=
 =?us-ascii?Q?Krz9JEFtaTXQVhIfnn38Qs8HOPnY6fDpqAN3TAZlnTeNc152QPb3BnZasc3P?=
 =?us-ascii?Q?oUV+4/78oe9m+rOUCmc7koMfKFHreta9aFmIndS5QxARIkiVlEcEjvB9qkaI?=
 =?us-ascii?Q?1ulFkIYWeoVjsSntiuMkeLWPsT5dBkpZ/9zywkKZ+CT6k98Cxey1lpCMHOOE?=
 =?us-ascii?Q?tyMfUVrwuKXUXJw5qTIvmci6R+Hcf8ayNAUj7pXfw+H7IoZ9fN3JpNgwOKrt?=
 =?us-ascii?Q?E/nlUd/oAUdlT1y4BKfh2Pfk1bd0T3MXOgTJr9K7qRh15tavJnRAjgFNrA84?=
 =?us-ascii?Q?TAFwZRFWFxALsDL2EwQWYtVYTnciXb1Gv5gyYjb6i9CiDseok8Mbp+RWzZ7q?=
 =?us-ascii?Q?REhHCsZ8tRdvlHVS8EiuheCu2BixjQDEnC7fz6B+DmKcguLc1Uhn3QNUdoqn?=
 =?us-ascii?Q?eip/l0G+7KT+uqPZibN+qDxT6ZY+JnhFDAQQFHSINIxI6oqzTAqxIaiLoMaJ?=
 =?us-ascii?Q?ekAE6LOom1bUGDgq6wp9YWe2PEvxPXyoh44j64wPy+LmAU2mGZRN+uFlyERv?=
 =?us-ascii?Q?oobTGlZ0OwwRZTUGacN9xzK7omRPbQNh7j4s4bIL+DjazWEy9ULghrH3bHBx?=
 =?us-ascii?Q?oJdhFCnWYknQpf3FP9WW+EI48gw5q778cOtnfEQ8Hm75xUnNhLvRhpVGAmlV?=
 =?us-ascii?Q?yhbcA6wnMFhATyyfiKS0NiQrIKhdilGWJ3i0hyK4aQI4i+duc0RhIzEm4q4x?=
 =?us-ascii?Q?jWPLOxKYAwF7XxetCMvGCs9FHZV87MxeBdpD+B0QtbHOX0um7h8TiFuE2sjO?=
 =?us-ascii?Q?vR7N9aKOzJ52XL+4cZRyXdmOgFhfvyTCefaJK5kuSn3/Rey8X1Dd+LZ/tGhl?=
 =?us-ascii?Q?TKBgJ6APIVav287GUqZ2dAcq79nZE2IPIajQg4fCtOae7Xzrbk+45ctZz5E4?=
 =?us-ascii?Q?oODrmT0pRbp77pqpoYaJg7gvlKTiB7rjzK/dCiDoULjaHlZBbJsowoO0Q4QU?=
 =?us-ascii?Q?rs8i2nQIsbDZCOT/aqISi9XWeu8cEAUBIkHahf+aJHMFdb6DPeWSfNRMCsv9?=
 =?us-ascii?Q?mdBiGJzyw8w42LQu3oODUa5wZbAJaxXoE64c3/lTFuNSSliNoGvYv34jYaS+?=
 =?us-ascii?Q?UOj0mhpIMjKXpqyKd3AY2JvQVkAnNOc/t+V0UdsKipO/8OVQMBrJvSsMs4D7?=
 =?us-ascii?Q?VVsnX3O92B2m3BzCi8ibo8XRj4+641DgV5+rQmqfUTY7xVdBuleeFqxwmAfn?=
 =?us-ascii?Q?yoBfGeZKtnl5LjfKV+wiQWO5z+SsmkokCAYIxxbRXf9RujXrqN/fija3OAq6?=
 =?us-ascii?Q?qpH8Dl5jHoCWxr5qEiO5mhgRoveGbm7xdlUrB3PjCZfzyG6tAJGHSTOGnd+9?=
 =?us-ascii?Q?dh61F8IrJ+FZ2rKNEWXPRkhz4NPs7SpL0GAjrSS3qGtmlIX5nK2nLC50esgC?=
 =?us-ascii?Q?eevq3bwuXRaKV1NTW0jkvdd/TDeF75mMPY0xSn1X6gyVlzYdKDxlstlWU5fc?=
 =?us-ascii?Q?jHLc/0JZSpSKqSKRfEdrXavyCPxMOTE=3D?=
X-Exchange-RoutingPolicyChecked: V79Dk7Vd0o5MynBn4IRqB72Vy61zYTQPTrct4e8x1YEtabVkhJHAo4bZoSBN+ZAdRDTRCRLlm9ByhxVz5phLoBR0v3KdwsmDxLqvUC6w2yFd21ITmi4lZyE0rw6ICLDZ74GxZgntKJyedR9dGUOvaC/yjaQhFMlsbqgqz9137EYYSoPeevc4HCdS6/ielLafq3qFkgcI73U4PNlMq9XNw5nSbb/6t/T96Dz771xrnyphDQvbdH1Ojk9Hcq+BPFtQEnLEZZnxgIOLhWLLqesb9hROZsXF0l62XiBjXlNzoKoKuaOVWcpXAPpaXUJvNFr0XKIQ+Yv8B1SSWrSdZcZHOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2785ae9e-208a-42b6-474e-08df508acdb1
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:41:59.7853 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n9Qca9UrI5MEJ5WMkwG1fRj3umbpOJ5upB1oHTqzk80U8OpPl/fN0K22fC9C40H9hZLAdoyOo8+U6CDqjVgu4Pvw084wyKOANw3mGF4I4XY=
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

Convert the wait_for() calls in proxy_send_to_gsc() and
intel_gsc_proxy_request_handler() to poll_timeout_us(). poll_timeout_us()
only takes a fixed interval, so poll every 1000us instead of backing
off from 10us. The waits are 300 ms and 20 s.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
index e7444ebc373e..ffa30fbd3d56 100644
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
@@ -149,7 +149,7 @@ static int proxy_send_to_gsc(struct intel_gsc_uc *gsc)
 
 	if (!err) {
 		/* wait for the reply to show up */
-		err = wait_for(*marker != 0, 300);
+		err = poll_timeout_us(, *marker != 0, 1000, 300 * 1000, false);
 		if (err)
 			gt_err(gt, "Failed to get a proxy reply from gsc\n");
 	}
@@ -265,7 +265,8 @@ int intel_gsc_proxy_request_handler(struct intel_gsc_uc *gsc)
 	assert_rpm_wakelock_held(gt->uncore->rpm);
 
 	/* when GSC is loaded, we can queue this before the component is bound */
-	err = wait_for(gsc->proxy.component, GSC_PROXY_INIT_TIMEOUT_MS);
+	err = poll_timeout_us(, gsc->proxy.component, 1000,
+			      GSC_PROXY_INIT_TIMEOUT_MS * 1000, false);
 	if (err) {
 		gt_err(gt, "GSC proxy component didn't bind within the expected timeout\n");
 		return -EIO;
-- 
2.56.1

