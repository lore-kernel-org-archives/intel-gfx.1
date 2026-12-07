Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43725606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Iui7IQyj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA73B10E54E;
	Mon,  7 Dec 2026 12:33:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B68510E458
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646782; x=1828182782;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=v2gIfTC7grfTlXBBx+rjhkdxOn5jDQwGrUPluLShew0=;
 b=Iui7IQyjVEwnQ9gxOacc6IxdmxaAqB5Cc9PRknMMT7Pb+rBqus7rqxz8
 z6GQ37Ff0M5gtOt5qGRtUaEdM0hrBc0s/sr+ZKKMXzeMhXyHAo6EQOoO7
 P+TcMqiIs4PX9/yS5UTKjjfLXV9iG2VMCT0VEshMUodZOiVxuO85wv7bV
 4zCUQFudhyCIOfRYZYFJxQFHlTN0ulD6ioDuQVP51qAy81hqgVOxYC2YM
 xmZl7VHiN/BnEnYLR7zM3LSI3jGJD1QO3oSzHUY43wr3AErxheIryipY4
 DRmV0Lv2AUq+te5p5M8q26vBiMQ1o+tH/2425WeZt0EJaeXKv5xkn2ji9 g==;
X-CSE-ConnectionGUID: /BITPgLoT16PHRorBzOqBw==
X-CSE-MsgGUID: dpDSY98+RO6m+2GjV/T0ZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5630247"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5630247"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:01 -0800
X-CSE-ConnectionGUID: nwVu/MHiQU+CI2YNXjgdcA==
X-CSE-MsgGUID: lhj53o+PRdyNJXTeN2E37g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14936950"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:01 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.32) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EluIUF+kB+/wG71r6E8hLLGygU1wTQLfxmtVQs/VvS4bamkVLVvYg/Is9mIbK/49f9BQjyZSnZzN3VpKXxKUKHjWz0xKj4AbR1QP4alSNhXTZ+SECZXUeMKq6kL3wvMM2yxv91TIXUbHbGdfxMuKlxwvJmrYgdbUamQdmIJs6GO+L23vIY/3TMxW7/mhavqXBmq0p7rdNkOa01I+Hpqzcx8FImD8CW5lznhEiv6hJ6Ts9E3K6Ke4j2+Xh18URN1QBz1pisjMvaNhWLAOMAIk1ntLK4/Oy16mphmBJ9w8wwEKl6fGTw0u9Sz3tRkKM2ZhdPY/2L9llpwLP6s1pltr4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v2gIfTC7grfTlXBBx+rjhkdxOn5jDQwGrUPluLShew0=;
 b=XAuJq5xm/zrpFny2OBvhT+tY8eAJTxEshq+XoCQ9ToVoBZ23UYnzIGNTOP6vX9MbEkh9NeyftA2MQN1QEY61jOFZzg2gcinWiU/ZUwujAUJnWfaZOHSI4TF9IS4IT2ldCV/zobl2Ufr4n7jaAoM7FiFyj31KPOUj+jNvIGIWRqrKB9v/2Soysf6RGkmWfo/Z2dZIPg4xVc/8tHo61HKq/IeTX8fNwKDjlANvmY1iPwXgasZ7L+SSzVV86Re0OKuIkdZjcNoReCVSYWuoxQoEkntwLrgBkjF3Zz0Lbf3r5tjSZyqKI1GA+qHzxIYWa3AR08AdI9yXP7ZCBk5fJi8R7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:32:58 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:32:58 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 00/25] drm/i915: Replace wait_for() helpers with
 poll_timeout_us()
Date: Mon,  7 Dec 2026 13:32:28 +0100
Message-ID: <cover.1796632862.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1P189CA0002.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:802:2a::15) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|LV8PR11MB8608:EE_
X-MS-Office365-Filtering-Correlation-Id: ebae7fb5-c0e4-4d3b-f832-08df545e39bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|5023799004|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Bg+ZqXQuKYO5VyP+d82KSQVq/oanvGlHsTk46lwWTkQB7HNEoSTDgjwx/tK6AequP2EgtR8a+HAqvhuKQW6OhocWAz/7M4vuhnJnwyVowkfnG21hVw44aOd91K3+yZ/TmgDetipWZEiqXSW7/47knDU8i47qYdlkIdDb+xWPrt1L5wm6SibLaES25Wya7GT0nm/niWrmXtiOkEujv+J94o0EcFdFmSYg2Vw3K81ylBMtuzzaLkpg33amsEfXqcXIZZESXrE6Z5Qo51b1qgaxB7VBaYM46zqrheDbIoTZdblUwXklt/QGi14dHRa6gQwkaBIpWkcTMTCAmDbq1EGy+eSUfrx1hmH9rC3oxiXrq/jQNIGPCUaOHXHHK5J+l5ZzE4n7WiqyX7oePlJCjYEFtLQvx/63IKfmR691Zo2+Ju/XUdaxMl38N+dbr0iXPBAABtz7QfUu/3TpWjI6JXM68Aa1MI50d/+kfEcuvJt9NfmV4gyg+0LL8AgJaS9YkKESomk37kTGlSREYRWo4JzUJFuXs9o4A0fw6zr/WoPld27XgG+ifi9qJ20IxrhTemvCQJBAMAEnCQ2NsEsx0NH80NyPYCUyTGin4P7uClPADAw5CNqpegIQMvZs/hEqjFYoyz+q49BHuIch9wEq/BH5ZXPnmHuyXKmqj6i5HWqmpOI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(5023799004)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nPJ1tBOLTp0aQKc57cGAcAzsVDrisWVPMazb9eWB9Yi1QUd2ipnrnnRGZ6AJ?=
 =?us-ascii?Q?c7T2EZVUaSUxr5Lf48cyWo+1ZCGuPcVFm1HbURTUjihHQWDXDPs7NCNXIenu?=
 =?us-ascii?Q?kmgR6r6VpdjZ3de2vLNSndemmG8Ow4pcER2spCJFAopVaLTI7bcKYrVFGJoY?=
 =?us-ascii?Q?TdT1ZP1L8pIOxBtgKYjAg9oqT427OOkDJddXxeqPekzGWq2jX/NYTXj+oTC6?=
 =?us-ascii?Q?WL9S/wbonavJDMxQl0FmPuhbWdp14NkILaKDufuYFto5lWWywBoNAHAZMiVw?=
 =?us-ascii?Q?UgpVCVl4hyaQcvU3+19iLJpT3s6TD6TlFQIBxZvQHZsdXiH56qep0SgfkOfo?=
 =?us-ascii?Q?XkKiroI77kQHw9aN7Nrng8A3NgR5jsMatfLCJlwGw6bvjMcVY+ShDF5ek0G3?=
 =?us-ascii?Q?mFCJDInQAQmgRQmEJL2pI6IUX18B4UdGbwmfc8Nv0m5iE911O+kDAm0tDxTU?=
 =?us-ascii?Q?hLLpvrA4EpSxDhXzib2LrGf3ncd0zLQPosrny1srgqLr2RT4rXSWZ4eL8jr9?=
 =?us-ascii?Q?X6OAaNTvy7GwSvbOzvdL6iTqKEP5posUZwZbqX2wDH5DXA3ccCbAb+KUuHGu?=
 =?us-ascii?Q?bvDhdem5cBk6hdNPzfl5L4FK1z5t0zKsZ/nxyCzvRFx3Bxh78r20s3/WLzpj?=
 =?us-ascii?Q?Tj2OB2rh32xckeHmIcW1CgcgdxhqUP9eZm9vU5us24ceDZhrjKt+HVWUGsT8?=
 =?us-ascii?Q?fxiwoQd7WFkzKUYTVNNqvt8+W/Ehpun5TrP5nfOjOM0bI/K05bOq4M6cTi/q?=
 =?us-ascii?Q?3jRGe+VABGubWCVP//GNCmbnFhrdRQdeR5TF9NrmtbtYv++mFPgX9MAnhX2s?=
 =?us-ascii?Q?uYdASAYwlVHrWXeuLE56mvd77ud29xFphKOawfWGjIxjZxjNZnCSHM3K444B?=
 =?us-ascii?Q?NONfoetNqIq3WfStL1T+jCHfiOXX+3FKZhJbXj95wmLjC4VkEEHTdH+Fn4ZN?=
 =?us-ascii?Q?AsO7X2c5goqoIpEKq3xEl8auhRAvX7vtHe7b9u60e6BI860QIB3uemnKTSzu?=
 =?us-ascii?Q?KbSKXLnxB6e5GXP+X4qiNyYqVRpWVczC7rTrXJImWF0dvLphQM2dXFcqUAwf?=
 =?us-ascii?Q?IYY4XJjQHsrIJxiC9ef8HTmO7W9QGsWXqZfXis1gE4Kwd1JrrslFEf6G0gFm?=
 =?us-ascii?Q?wbWLnJNCOELK276KQbprOPgPzr6a/cUmJ0af6r56wc9D0oFntCeRHtw/Aiej?=
 =?us-ascii?Q?wlkiIe/f+Yo237vSEO0XlVU0RlSVZnNCS1L7xLPAlFFsEEiYuwUq8LauLVZN?=
 =?us-ascii?Q?OPBFXdza9rP86O6uV2FilukR4dPICanZcrj5xNPb0ncUoAMqf2RXZzb9PuSD?=
 =?us-ascii?Q?IwnkOCur3WvgAadbvoddJUTTwodsXRGCdKRVviUpHYu3dAqIg383CEn1pZAZ?=
 =?us-ascii?Q?pnMB3W+nK01BhVQHOJB7Txc/iTWkL+hJNbkFbm+1ftBXc+pTKwNde5hzab/b?=
 =?us-ascii?Q?Q6UqX3H/bGxBYtiI0Sx68rM7VK0CKMeqXlHUt2D3+iI0/s8NOWpSWTE8ykao?=
 =?us-ascii?Q?NRc4IqARXMKr2BcmN5KdXL6r+w2fJy3FIw2jhz8J8+bjIG8ySTz4L1GXJO7O?=
 =?us-ascii?Q?3w5U2IJq0GtxKOVjQo8GeMFG6M7gnIhRPPo2ynaNffyx+ChXn8xTky0PFav9?=
 =?us-ascii?Q?uLgytqKCmJ3iFr/hzH0vZD6qOKS04kfgrKMg6MBuBHT9huGA+oC83tZfQDej?=
 =?us-ascii?Q?/ZpwrbHoWVqRAGaAFPmf7f7RiRcq66oCAGk2nXjQ5AD5QEUq5y5ypG18fyFJ?=
 =?us-ascii?Q?P8hVwkO5adi98GvOYrZSlSYgovSzxlg=3D?=
X-Exchange-RoutingPolicyChecked: BBhid8FMUOMsviw9co7juTR2fkC8yYFoXKXKhI1cH+t236AuT6h/wSK2ctSRfMjt7IVQkZ+npX0ePIqsp2MfAOY+Rn9eaPX3N26U2Y1oeYE/55NeSN4utjiF4kGORYD8WeBaF7HBObMllwW6U5CaVybdQaAF3oim0ed14TPh1ZlEhghaXi4L4/JwIGWWbrKvY1xX7E8maVuXSxwMu4+7V5qQ8LRgbCLHNt0ZnEdGlufon8QN4A8TmdKSRb4e2kBkhOSSF52VdGepYTrBC+JMZdOQpCqxImp6lK9yW84PqD4BYOfmV8H8qtCJCYfobsHHjKRIl9evvbpS9pJ7aAgoMg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ebae7fb5-c0e4-4d3b-f832-08df545e39bb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:32:58.3661 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W0mI/B1lY/WU/yLVBxn6ZN4F7/8d4qjB9V2fyIBG+hkFhRWJvkGrcP9BJaUEhb7XIiuE+eUugXeqhBGEWphgY21DpYThmGvm7/PoGezBJvs=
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an attempt to get rid of the i915 wait_for() family of macros
(wait_for(), wait_for_us(), wait_for_atomic(), wait_for_atomic_us()
and their _wait_for*() variants in i915_wait_util.h) and use the
core poll_timeout_us() and poll_timeout_us_atomic() helpers from
<linux/iopoll.h> instead.

Jani Nikula suggested this direction when he split the macros out into
i915_wait_util.h, in commit 65805c2ed74e ("drm/i915: split out
i915_wait_util.h"), which says: "Many of the various wait macro usages
could likely be refactored to use poll_timeout_us()."

This is not a purely mechanical change. The core helpers behave
differently from the i915 macros in a few ways, and I tried to document
each one in the commit message of the patch where it matters.

This series was prepared with the help of an AI, mostly because of the
large number of small edits.

v1 -> v2:
 - Drop the intel_de_wait_for_register() paragraph
 - Don't use poll_timeout_us*() with an empty op.(Jani)
 - Use readl_poll_timeout() in the live_forcewake_ops() selftest (Jani)

Sebastian Brzezinka (25):
  drm/i915: Convert wait_for() wrappers to poll_timeout_us()
  drm/i915: Convert remaining intel_uncore.c wait_for() users to
    poll_timeout_us()
  drm/i915/guc: Convert intel_guc_send_mmio() to poll_timeout_us()
  drm/i915/guc: Convert CTB response wait_for()/wait_for_us() to
    poll_timeout_us()
  drm/i915/gsc: Convert proxy waits to poll_timeout_us()
  drm/i915/guc: Convert request alloc waits to poll_timeout_us()
  drm/i915/guc: Convert guc_wait_ucode() to poll_timeout_us()
  drm/i915/guc: Convert slpc_reset() to poll_timeout_us()
  drm/i915/gsc: Convert HECI packet submit waits to poll_timeout_us()
  drm/i915/huc: Update stale wait_for() comment reference
  drm/i915/rps: Convert wait_for()/wait_for_atomic() to
    poll_timeout_us()
  drm/i915/gt: Convert wait_for()/wait_for_atomic() to poll_timeout_us()
  drm/i915/gt: Convert wait_for_atomic() to poll_timeout_us_atomic()
  drm/i915/gt: Convert wait_for_atomic_us()/wait_for() to
    poll_timeout_us*()
  drm/i915/gt: Convert _wait_for_atomic()/wait_for*() to
    poll_timeout_us*()
  drm/i915/gt: Convert pte_tlbinv() selftest wait to poll_timeout_us()
  drm/i915/gvt: Convert wait_for_atomic() to poll_timeout_us_atomic()
  drm/i915: Convert wait_for() to poll_timeout_us() in i915_debugfs.c
  drm/i915: Convert _wait_for()/wait_for_atomic() to poll_timeout_us*()
  drm/i915/pxp: Convert wait_for() to poll_timeout_us()
  drm/i915: Convert wait_for() to poll_timeout_us() in vlv_suspend.c
  drm/i915: Convert wait_for() to poll_timeout_us() in i915_request.c
    selftests
  drm/i915: Convert wait_for() to poll_timeout_us() in i915_selftest.c
  drm/i915/selftests: Convert wait_for_us()/wait_for() to
    poll_timeout_us()
  drm/i915: Remove now-unused i915_wait_util.h

 .../drm/i915/gt/intel_execlists_submission.c  |   7 +-
 drivers/gpu/drm/i915/gt/intel_gt_mcr.c        |  20 ++-
 drivers/gpu/drm/i915/gt/intel_reset.c         |  20 ++-
 .../gpu/drm/i915/gt/intel_ring_submission.c   |  10 +-
 drivers/gpu/drm/i915/gt/intel_rps.c           |   9 +-
 drivers/gpu/drm/i915/gt/selftest_execlists.c  |   6 +-
 drivers/gpu/drm/i915/gt/selftest_hangcheck.c  |  24 ++--
 drivers/gpu/drm/i915/gt/selftest_rps.c        |  21 ++--
 drivers/gpu/drm/i915/gt/selftest_tlb.c        |   7 +-
 drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c  |  10 +-
 .../i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c |  11 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc.c        |  11 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_ct.c     |  10 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_fw.c     |  12 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_slpc.c   |   6 +-
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c |   6 +-
 drivers/gpu/drm/i915/gt/uc/intel_huc.c        |   4 +-
 drivers/gpu/drm/i915/gt/uc/selftest_guc.c     |   6 +-
 drivers/gpu/drm/i915/gvt/mmio_context.c       |   7 +-
 drivers/gpu/drm/i915/i915_debugfs.c           |   6 +-
 drivers/gpu/drm/i915/i915_request.c           |   1 +
 drivers/gpu/drm/i915/i915_wait_util.h         | 119 ------------------
 drivers/gpu/drm/i915/intel_pcode.c            |  18 ++-
 drivers/gpu/drm/i915/intel_uncore.c           |  46 ++++---
 drivers/gpu/drm/i915/pxp/intel_pxp.c          |   9 +-
 drivers/gpu/drm/i915/selftests/i915_request.c |  28 +++--
 .../gpu/drm/i915/selftests/i915_selftest.c    |  12 +-
 drivers/gpu/drm/i915/selftests/igt_spinner.c  |  17 +--
 drivers/gpu/drm/i915/selftests/intel_uncore.c |   4 +-
 drivers/gpu/drm/i915/vlv_suspend.c            |   9 +-
 30 files changed, 233 insertions(+), 243 deletions(-)
 delete mode 100644 drivers/gpu/drm/i915/i915_wait_util.h

-- 
2.56.1

