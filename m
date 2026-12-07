Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB433606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PtHbFrXR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B28210F2F3;
	Mon,  7 Dec 2026 12:33:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBB4310F2DF
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646789; x=1828182789;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=PzliDHzz43c2HehyDKP8J29FguoUIW+s623MogDYjgM=;
 b=PtHbFrXRazPtzwW2+ShDyuiSKGYEX1s6ogSLv5LaMDayMi47b1pd6K+r
 zPoCvcthaqg/J6x8RHaNkrSAwFtkvVO9UduJQZeY/Pp7UHRJ3xwd/CT3s
 DXslBVSzAHGWs5vsGVs5DgsaJuiDvvTBrJL6RgCEqcnKRTln9YqJsaYeQ
 U/CRCmS46JdoEbsrkmTNvJG+bWLgX1dGxafkkg3LpHxnP0e9VsAsDMgAz
 bYTKc1KA3u0436zLHa6ffLLs1Y55Y8wGESPSOXDT8+KFmOhdqPmKlOLwk
 6wLA30WEf9IqtmlxN7zVix9fI7PdXuL/mplFbYPIeFlEzPw9VGKMeNgEL A==;
X-CSE-ConnectionGUID: Vf6s/Tn0Q8ez46XKbLjXQg==
X-CSE-MsgGUID: GmGmVBxjRdWib7/Awklo2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5567645"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5567645"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:09 -0800
X-CSE-ConnectionGUID: HcXywMI0SKOnuezVMcpmWQ==
X-CSE-MsgGUID: AgEnSpzfTjWzpNFrBWwDJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="6154583"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:09 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:09 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:09 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.51) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hV+VyBzpnvkoCxbCrBjrXTUI8Y+2GwRduEF4f7H3cnMr5/ynuYN+seQG7IXgddNNsKzlAF+XqFjd+Gj06BKmtcMlrIjaWnDtPiV16Tsq49ndrj/QHK7s/EiVhYnNq40jkLvnuro0nXxiv9HMc6n1rHey1mlSb0CwIL0EWmB+FCrED/R/OyikOeBWvBtbvNPHetulglkFhHxy0a6rC/yCDykBMecW1fd3jqVBTMi77sfyS6HKju0Dwq56TEXXnucEqGup4U5fs9tCcE8BtsjdKcXv0DlLDZc8q3NeEILQB/q/wQME5RVLG0bUxkAUhUfbYoF+3HDGWxmZiQCRoRMZCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PzliDHzz43c2HehyDKP8J29FguoUIW+s623MogDYjgM=;
 b=WpeJFQ3uiv2ASqzLMfAKUeUrgQd16r23TpzACbB6o3oLbTPTNnpQBURGdkB9K7B+wn22ttavY+L10hPcSDYRMDjVsVgJvq/rW86fpVwEZWPCUdJZ3Wy/toqkpnx4u1WSg0SkYIQlkgp1MiBvNhhtFazNevQhRk2Sy/eGMFRDlm/rkSGK3X/H37iMmxL0ay6FD7QKKLJZx9+hm9Lo/bo9Mk4/Q58GeEGs1FL0r5DWFEMQMDoAWul2XeiDIM59hx8kQeikYuwSuCdZOpVczfUCrXAZgbeZSb14/NpvKpHkTXbowkP4986Lg7kQuQD0sTSHOJ2tLiChIcErEbG1z1hkmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:06 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:06 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 04/25] drm/i915/guc: Convert CTB response
 wait_for()/wait_for_us() to poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:32 +0100
Message-ID: <49ee2be662206fc0f9d3dcb6e05846d3b4c8940b.1796632862.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|LV8PR11MB8608:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a337304-6d9b-4fca-626c-08df545e3e91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: lLez/HoMycxDcFUB4rvgovIREfIisc+LU0hdPTPXwUJLG6rqGfLlnPpl6s27Ohx01LIe7NYRq55hXTbTd0gCGCAM7HXiEHpls0sTCEgq6QGm1TIVgD09Y3c16Yzz7rn9o0cr/K9kwADbTpYAS+lcK8L5U/FjR5kkBYXbINleCcz+2NzN+8ddVzbNW3tn6rECLj0bWCCrXccVikxL/19+f1K3bFm9urbFHf+wRW5LQxtWnmFJu/AheZ96d1KVOTyUWK/OPMlRHJl8ntdHv0kzvFAMwZp9QEBQ5cdH+wgDV5oUxuus6EoGY6X8xx1BXXVRJaxCD8M+K3d/3pulEtBwbmaamf6jp8JuHjKsuoY1+e5zU5s/bPnw/CbUHhLvLZonlIscl2WjZAG8FbPXFPfIKmz3BRNWkjQLVQEmJnj18usm7B1Y9rd0WYZR+8SU4eyVxWnI+8zKZij90FmaJTxcb11Dxb8dwwxR1H7Dd+Z1ra62e75Bvx6rMq18yLsA8whvQTfQ8gPoiizNkBqaVFS9Vuyo1buTP7Mh6t1WfVMBgHiNLxibHvMcRy/IaQSnfZNT40ks11LVfVxenWwfEi3EhwoTMy7bY+jLf89G16b6PELPo5Z2VU79VbapjWBPRYReWYca1c9gubmW/LwEQeqrOKdUWSp0mQv3aM6UFcZrPd4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Z6xrffz9xfL9yCFTmn2Bra5o6QBdujMz8cXQlKXyqMsvvOFv/yHj5TRH9scO?=
 =?us-ascii?Q?fDyyjN9H5tURMcgiELcKNbinUC87aUrLZ0xRJ/3zDHksVAwu5ahPGIDlM/lM?=
 =?us-ascii?Q?uIAoytDtlJxtrYpbrUiFiAbgYiQbMyhtoAzpOuim7AKGrgMBfp1GZvAhE5Vh?=
 =?us-ascii?Q?eti+6uyJaxguFCt3d0bRRQ6bCcSQ3rndCl/ijDLCwbPdpURO88UC0kQNfYOk?=
 =?us-ascii?Q?ZWLtuDLHt0A/TXmqzFiI85A4hLcYs4pL9bMOODmW297f9IAZn5poMUKGa0vb?=
 =?us-ascii?Q?pLTMWOHiiWBTUDyauRP3BUbsfFGBVVsiRSHwc6vHLJR5gAuNNGTMN3H22yGh?=
 =?us-ascii?Q?PCderyjDTngDzF9/tDY60TLKSqIlvPh1Vk5FqQG7YgzVOpSaWQLOQ4HdDtKj?=
 =?us-ascii?Q?50LOdvbsJxzTWBrfxZBFIOwE5Lj3k3JzhpsaxYLzFZt2rO22YL5lrttik0tp?=
 =?us-ascii?Q?+fxzO0d5kWlMpw/ybhD+GM+IKhgKTPlmeffU2tE9cUHHsRXD5ghsMjGfaipw?=
 =?us-ascii?Q?5qnV/Me66SmvY1vjK00HC4dNXCA9VmzmgWvJ8Q2UdPruoAM2ze/pqTEVodYs?=
 =?us-ascii?Q?dtqOUik9892bJZDTos/6Y0HcAmjNCpkWS331ioiBXYeDH7La/wjXmyxAzskQ?=
 =?us-ascii?Q?J+tEuA8TJTSYCIz0Zp2Cm5IOfvlEETyVDzXZ9JQmxUYLeWElk4zSMV/z5ImH?=
 =?us-ascii?Q?Wf9hMvqSz738XkM5X6qVJ5f5PB/QlZd2q0vG9r7BiPgoIId1nmWzXQ4Kzq6H?=
 =?us-ascii?Q?AwZstKWigr6HiyDZ/pG6qHlkHoUBVeNedfC73e4ysZ8ZcD77TfMpSFEOmezo?=
 =?us-ascii?Q?oeICt+DO+099egW9TE3kR7x9HFP9KNXRTWwmCk3qUXG1XOI5SpkmJGj9yZl4?=
 =?us-ascii?Q?iDcaxYuzeywW45qQGdNEaeGDSY1h1FTUFlMNGaMmsEE7RcmHM2nDuf8sODv6?=
 =?us-ascii?Q?6ruEy3OUTTNC2o2xJpot9ynP7QgGeCTnxbkZr5UcNpG34UYe/if2AwpeOC4+?=
 =?us-ascii?Q?SprQKxza74rk5uqhmG5beDiL+zMLABWo8sKqObSxVxC7sZHG9xmrIIfMUalL?=
 =?us-ascii?Q?G4pT3m6Ca7eAhxj/6WvrGEYAapnQc6RvCjWUIPR6KoRsJCBkVNEvFQ0FUQGE?=
 =?us-ascii?Q?q2eArIIaV6Wm6KeTKk4eQaWunGNekxArnTbXHLfghmJBoXiGB12M+sWaC8D/?=
 =?us-ascii?Q?uk1OdzDJJMJUNNtCRZb7E4sthY8zK9Ei9rz31AbPzKn0XJDXP4PXPwjhwJTu?=
 =?us-ascii?Q?0P7tTBr9g0blokcsQMYw9NJFu7RuYDcOe+1tU4+YBuOfiLD65kScD/3rt8hp?=
 =?us-ascii?Q?wRTEAy9/N47jcnSi7AOAYMQBosyr/rViOnRnsCJtuSjxwMHHnWE+f8muJ5kM?=
 =?us-ascii?Q?TAt5SRfGDMnsmH8/cKCFHW5bJlxF0Q3BqRKwZHObVkOsA8s7dq9rwomn/wRP?=
 =?us-ascii?Q?j1fBPzCPGG+ecSBxRP5SiCMHR5sawQ3rZ/hp8Ydl4s2g62o4V0mMLwCAKdPG?=
 =?us-ascii?Q?YG/YcbrsoU1XvE3f2FmpXKRfjSEn1nfpaXvNxIBV9Uue7yqTmJO/7iP22R32?=
 =?us-ascii?Q?KL2LPwV9gygLnIxokws2e6q+guFOpQxvgDTRL+uGrkQjnD3grWmoabtJTYc4?=
 =?us-ascii?Q?7jQ2rHfLp21PTUR7qsaDzwDlH6+uy4K3bek3eL/EDWCf+tDfEQ8waQHbCyG6?=
 =?us-ascii?Q?7XhutDGiMyBqCukACQ0g/U1KrGUzp6gTykToRjcHWv0wsoJx1mSz7jAEuqxd?=
 =?us-ascii?Q?HOaXlULj4R3DrWSoisGpjy0eB2tERNU=3D?=
X-Exchange-RoutingPolicyChecked: j7v86olui26Ueaxpt1KHtX1PIQN/OHT3a9Pca1pujiYP0azDmkKmva3FQndIQjrG8t5MPlU+9DFypK1VpkUeK0XdKSyADSIQF+IoUgbi6QDR+n+6dKAVOhwqevyDIaG0cb2L0+frSpEgsJslbAzr+s+VHO9sDlhjWncuqs0bPtOT/lCDzN8sVaM7d5Xs4+Lhz6AkkzXubw45a4agKxTaKYaEJwf4Yh/f9/wiFRR6MDauxKbCQJSBdho+9GKgVD1ouUijqJxJT6p7L+OYbsEhDGimhdbAnl/FbUwHDiFQAl0V7lQpjyc+rMHM+zxqbDk+DFc9Pm5o/lq5VGLiaWCsEg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a337304-6d9b-4fca-626c-08df545e3e91
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:06.4842 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SBKroyxXRpiFunqFmDH4dlbREQXrOyoh/8oXmgsAt6UrxqZOeMnnA/an6M7GdxSbObJ2UZeAC5Y0rj69ervQvqjz0puZDVUpAoW97jKrC60=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8608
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

Convert the wait_for_us()/wait_for() calls in wait_for_ct_request_update()
to poll_timeout_us_atomic()/poll_timeout_us().

GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS is misnamed: its value is 10 and it
was passed to wait_for_us(), so it is in microseconds. Keep the value
and the name to keep this change minimal.

poll_timeout_us_atomic() only charges its udelay() against the timeout,
so use a 1us delay. poll_timeout_us() takes a fixed interval instead of
backing off from 10us, so poll every 1000us. The long wait stays 1000 ms.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
index 1c455d84bf9d..362124d4f864 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c
@@ -4,13 +4,13 @@
  */
 
 #include <linux/circ_buf.h>
+#include <linux/iopoll.h>
 #include <linux/ktime.h>
 #include <linux/string_helpers.h>
 #include <linux/time64.h>
 #include <linux/timekeeping.h>
 
 #include "i915_drv.h"
-#include "i915_wait_util.h"
 #include "intel_guc_ct.h"
 #include "intel_guc_print.h"
 
@@ -549,12 +549,14 @@ static int wait_for_ct_request_update(struct intel_guc_ct *ct, struct ct_request
 #define GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS 10
 #define GUC_CTB_RESPONSE_TIMEOUT_LONG_MS 1000
 #define done \
-	(!(ct_enabled = intel_guc_ct_enabled(ct)) || \
+	(!ct_enabled || \
 	 FIELD_GET(GUC_HXG_MSG_0_ORIGIN, READ_ONCE(req->status)) == \
 	 GUC_HXG_ORIGIN_GUC)
-	err = wait_for_us(done, GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS);
+	err = poll_timeout_us_atomic(ct_enabled = intel_guc_ct_enabled(ct), done,
+				     1, GUC_CTB_RESPONSE_TIMEOUT_SHORT_MS, false);
 	if (err)
-		err = wait_for(done, GUC_CTB_RESPONSE_TIMEOUT_LONG_MS);
+		err = poll_timeout_us(ct_enabled = intel_guc_ct_enabled(ct), done,
+				      1000, GUC_CTB_RESPONSE_TIMEOUT_LONG_MS * 1000, false);
 #undef done
 	if (!ct_enabled)
 		err = -ENODEV;
-- 
2.56.1

