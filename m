Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1104606A327
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eUqWe6jN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FC9C112322;
	Wed,  2 Dec 2026 15:42:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90B9E112323
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226139; x=1827762139;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=24n5h3/FpVgRLXMmuqUDJrdGgXzojuqNG3Jv7L0iHbs=;
 b=eUqWe6jNtb1uAoyeosrY0gLsVEmH+Y/1uNH3ZrhvQ14DVbh252D4sJHV
 g1yfVai+HcvC82dVzkFb2b3ENhe1CAPIobKFPJy4ohTu1C+wbwCSIdvXq
 H8MmENshOYG4wTXHHgUVfqEZdAW6rfInudZCUD5cXDY08utuikiakV24g
 fifcoArzzF1+x0TN2tUsRE8Xn8aLnQ9HFhvek/rBtoHKRl6PElEP1wiyl
 oP+4FbOLZabqdhcX0M52hxx6hdyAWkNIBeiq3Hxcki8KsVBGoa1CwLEd8
 wV2Hth+20fj24riswkhiZiJiT/Y2ZfpBzHwC7zJ6oZ8kfLRqrD+71HB5N Q==;
X-CSE-ConnectionGUID: 3ZaXjlkJTk6eCegbhmgCiA==
X-CSE-MsgGUID: /9qPmQsNQAyBoRclMgAk1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5071651"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5071651"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:15 -0800
X-CSE-ConnectionGUID: IFbfHVAcRTmgCz5866PqLg==
X-CSE-MsgGUID: f3lqbWL0Rn6s2uxVOACqqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13939676"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:12 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:11 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:42:11 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.16) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:42:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mzraa/peq0tjRTYf+Kx3FEl6uAglaLZrZB0GTlUsgVmWyZk3EBHjBxmOOzi6mB4uo6IqKnW77Zm1ieP+xOJifaAUnaJ9B2Dk4hNX5WWTAfYHs9aS0Wx2QwzJCmq5/JcFk6ckJwV1Woo8pPwxI5xQ36Uy86lXdegNcr2r6cPC5xSgg0CmMorNjZDLMkyZAwibsZLC8BdRHXAZKazDrHZOQuK0wwXg6nNssNND524XdqlbMZtGhGGPkwSTTsdPtta7KmCB3NpHEV3U9sza7rwTgyaaEzO/qJcVwTxDY0mgyTdN4JSNZcJvd5m2WMGGkQ4LA/pmPcPKDf/KwlKJf+neEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=24n5h3/FpVgRLXMmuqUDJrdGgXzojuqNG3Jv7L0iHbs=;
 b=ShCrC53bjyAhl+kouojFqssAiT0xM5mMbho2Ak7WrhzEGKQAeKNdFbuY7iYuucMyDHsHP4NqyO6zm41nN1n24Y/urS58PhUDWPipab3GGTU/o7VTFj0ADslYCblEHSLr/okRg2f69kgB3qX/AtNuYfTkmLrR9qkKDA2YuCADlb1OjoypjUyyz/JW/acMFvatoW+Oe++uYYPwGUX/DnouG30qJG+Csl5Db5KvR8ExsJPKLtioZpFzDRC0IJ7T15BBESQ/cR7wo19yONK4sKEUm/g6/487fBfa3f17ljHMG+1KijhfAMo+5KrZR2GLEhRyzxC7XpkKY6YBcj4Wsp42jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by IA3PR11MB546668.namprd11.prod.outlook.com (2603:10b6:208:620::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:42:10 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:42:10 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH 10/25] drm/i915/huc: Update stale wait_for() comment
 reference
Date: Wed,  2 Dec 2026 16:40:52 +0100
Message-ID: <dec0fc250ffd961ff35a805d0d89c0944cce9c5b.1796225423.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|IA3PR11MB546668:EE_
X-MS-Office365-Filtering-Correlation-Id: 18a84be9-753f-48f4-4683-08df508ad3ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: DvCwejp+XbBdAIC00Zhmrgi0KDpIx4LAGiW1HbYfCEALsOuXBJwW+zTSKmoO3w0DIUEEgdA5chVgrM+2xcXFcTJBtxQyfUkMtj+cYkVUNuO+6y9NzEynTpmQRERkTSQ0RupV2I6ZJZJg3z06yBWgUFxyROvo0Jz6poj+Je/yJUKlBZEbXsNvfzfu6WD2cT44Jy+gTYBT7F7pme5tm6doR305NlwV86XQURGJe2LTf/Wp9NdFVtGBhy+r/4Jg4zyXoGjpssrx+81cQP5fbl6LnuRuO1aog9Umip5ZYnqzP+jsWbWtfhvlaHTCCupdVaSksTnK08Uicod0oKxaZc75Dz/A4X1HDK6ulsSWK5VBK2hxqyuoCaFTwiKSqV00GYQuRq5HBTuWngq5F4dlzj07UT0Pb+cGYTv2lTn//qKi6w5W1/OHwGvX5T2VoG3ra8OHmIRzJygipskk67prSjqisPsULbdLGYzaxo4H4oCYdcApgmBpHtvTD6eIh2YwV06oZNFfBd2sOxBFtzgox7bWUCV6N7lsbri5hAmbJ018VEfaeZKrq8xBwknpolTFRB0HbzjF6nKJHKsIm8hV1RFdD9gb6LkLVd9gDSLYhXejyyVDCRuyjCBMhyHGiqYqXrvMEa2MKYxIVLWHFt1vkb239kbuecJn5VpF/5raPH62UPY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KceDUcgR7k/ExIBkVMwC8dwV6n3laHN4mruAC2OgAPO0AGNOuu2387DdzN0i?=
 =?us-ascii?Q?eB58Cx6S03Jh3vNGwGBx7W6y31wD9H/FwmQGytUqyufnZYJfUWRUN24CTz4E?=
 =?us-ascii?Q?kX8zTMHupzX8HCtCl+UU3rYhLOXUUWvU2RPDkaSh5jBtYf6j4kKoEAHUpnwE?=
 =?us-ascii?Q?S8098jIMShNaoHt3TXTGSvqoLGjsEQ2uiaJVHVmYvrUh4P0hIGm9Uw60oj7Z?=
 =?us-ascii?Q?wrI8nT0AXkeIuFleT4FeCmKHpbruRnsVAhZsB2HzgJ33fuOW8F/52j7/p9SP?=
 =?us-ascii?Q?FJa6Xb3iThyWiE4szfkPS0e1HLlETeRK1NNvl3Z51LSs5G1O753nYeqzQKr5?=
 =?us-ascii?Q?6GpJQXLaIVeBLdbjoYOjDXzTPp6WRNwQ8f74PprUzNyY+8CZV7gSLaGqU/Nk?=
 =?us-ascii?Q?b5eInWpM3Oiz542qjXXv6ffZpUsSCUhZpI0SQcn03Esr0vGsXEFPn6X6itsU?=
 =?us-ascii?Q?wk/rSix6PSFcl2wsnnkUz0gJR/NWMrvL4Oih2K6dPAS4cdKLzncuYh/neeAH?=
 =?us-ascii?Q?wd7iMZtloQd+fBF4gm7SHLrL4X8BHaH8+GZ/JX4E+L6KdfgoMKAhpjjEttjZ?=
 =?us-ascii?Q?iNXWOsv0QBGYAlCteoMnE2iIk9nSHxkOWCra/k6HeE5LndrcKL25y7CsYvF1?=
 =?us-ascii?Q?uJ2Qruq2sV2MKgzEyBY+zT9Wqd8T9f/R5AkiACMs3MUIr+ZZXxoAquY4MwyT?=
 =?us-ascii?Q?7cKGkK9dbHIZm3XUhDJnoMRoVH5NHFoOYAm54HFr7nzyKUYgXi2Z6HCwqbp1?=
 =?us-ascii?Q?6FlGoNRU6ymKyX+3lozrWhr7jjIQIsMSgFCNceMs4qmxhSM87z8QcQSP3w46?=
 =?us-ascii?Q?LgVlDiAD6drxzrFkrRQ06XU2jwT7Qui2tckQemZZwO/4CHpUWWGDfENJtD6C?=
 =?us-ascii?Q?qxi2IQzjHnrAGVv8RstU34fRwH4e6gQQqELr4YhJaZp91KSLrFk6anESadTh?=
 =?us-ascii?Q?NDuIiYnQBJYls+fCHRsx/UEP4kMKcpsuIkQ4mPxvIspyBoNPM9jPrln9IwcE?=
 =?us-ascii?Q?r1ypnsdt8LZARtZo1sY0WF3gp4Ah6CilqPhMGBy4xH3tfvvW5lAv4tPmIt1f?=
 =?us-ascii?Q?v/7AC0kDbNPCnuqqwQDrmASlSWrnc3kb3jxlhSjrJYabmQh1ye+xcBSogC2n?=
 =?us-ascii?Q?PNIqiEsmxvfzcapuHXIUtCrpG3gKQ+/E11N/rUbRvFUo5Y2Y0d8TDgM52zjW?=
 =?us-ascii?Q?zKwNxu8Y5b0oM5+paxK3+iWzgCrlGp4v772iEr7ZBn4G+YK7vbljKGyjDhRh?=
 =?us-ascii?Q?Y1D/O/ks0HRvJxIoqg3D/xWjqZsfDS0mrjbePaTMVxi8hJGVtXbROadg+mhp?=
 =?us-ascii?Q?nJSnsc/60pW/kR5fqI2v2RCGO8MgjiQ7H8zobqPiYCFAYlp20O9vd8yQkSrc?=
 =?us-ascii?Q?+ONA+z8gtZLLF/nfvJurciIbzv/e+ZWjIRZJbZx0cvT/I7EPDKtbU+85kM3b?=
 =?us-ascii?Q?6gaYUrNM3f3M3Hy4jmeJgbdgLYDjj+u/WvSnQvsB5fKmjoPDd7HG3+v4fLyz?=
 =?us-ascii?Q?NkQ3YuwEsa739jSai9Xcx+2VYdkTb19kQs4TzZcj/bMvAO5GAQUvjdz4o4gK?=
 =?us-ascii?Q?O0nhi3nfpIsvbrv6Dr17Ea2dF89ex8NSMbHE1I/PhPL0TwZ1Xz5V8vg31BKF?=
 =?us-ascii?Q?fkDffc2bipXuRnDv5sMh4WTsJgIlnHZP8Hhua58mxw1C26/Jqa4QBEQUePu7?=
 =?us-ascii?Q?RUSBZjLaukEOhtcAqJvcRYDXRlHKLoeA/L/2vb+8nTIiQ7HM8CP7IvGx2d49?=
 =?us-ascii?Q?JyUzej/v7DiLExTPmQIWKWu6FQdqlO0=3D?=
X-Exchange-RoutingPolicyChecked: OffvN/53h/IQ4t7sw8hekipQOUWIMV1ypKtPYtugoQvWR4RfF2PVgdjRcQEMp5OOXCfZwbcVMczBO5qYsWN58gSrDUWcZZtdcZImOJ4pejtZ0TWOKQUFSKDlmpOAH5iNybbZBEmZgdYYc4JGqvKJ0q9wnlsvFFFi9WJxzGmclIyPGWKgEASgQFBm4bwjshITg/P5yg5SFx67Tr/zGUKPt9WGUIqnPmE5Rm0wosovog3TTr4u3RdXBPd2Lys4mCOdlHfoZqpLx2Eh1Ztehe7SahgX/D9FkvQvKqCsWlLv/gTnwlMyNSt3KiCgwGJCDUDgtXjjqVb1avMELoqO8PCqBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 18a84be9-753f-48f4-4683-08df508ad3ff
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:42:10.4692 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rwPDOW+OqX3nvP4KscIWxLzQHNH1Ejg9RicnclKKlHl/gZF1MwJb/MfOtDEkJtRagegjR93NkSMaxqsmOb9ykOP4Q9BRCw1r9tuevwkVITk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB546668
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

intel_huc_wait_for_auth_complete() calls __intel_wait_for_register(), not
wait_for(), update the comment to name the function actually called. No
functional change.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/gt/uc/intel_huc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_huc.c b/drivers/gpu/drm/i915/gt/uc/intel_huc.c
index f3249b98c992..5f87ea398c4c 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_huc.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_huc.c
@@ -463,8 +463,8 @@ int intel_huc_wait_for_auth_complete(struct intel_huc *huc,
 	 * really should never get that hot in real life!). IFWI  issues have been
 	 * seen to cause sporadic failures to grant the higher frequency. And at
 	 * minimum frequency, the authentication time can be in the seconds range.
-	 * Note that there is a limit on how long an individual wait_for() can wait.
-	 * So wrap it in a loop.
+	 * Note that there is a limit on how long an individual
+	 * __intel_wait_for_register() can wait. So wrap it in a loop.
 	 */
 	before_freq = intel_rps_read_actual_frequency(&gt->rps);
 	before = ktime_get();
-- 
2.56.1

