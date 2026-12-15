Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453F1606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T7I+VfJd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6BCA10FFA9;
	Tue, 15 Dec 2026 14:56:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EA1A10FFA9
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346569; x=1828882569;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Qx91wUgUivpEaYPNp2koiiR9ZqHtartcjyXQuRIaLZE=;
 b=T7I+VfJdWiSx/0bWJyuABnWHe7yqDm6u6uYOz7Ci82YY/uwEeMuohLWs
 IzeHVh4JepLOtiBwGp2eI183nJIHiJZm/FNaHC3QxCPwZtugpMWKdraUB
 2sOuux0loxeoIsxAieAwtkVpm2sNk3K9H8/I3q3zKytp+v7BjyhtYPsDx
 u2B7sBdKl41DPTBSP6udvwBvuCwWZ8U1PFdp6KGfuMojaq2/R2KWbwLmL
 x4jlmLcCtD3F+zsJfrGUgcqU4rj54o64kcIXTAsHE9Gp5IF2OpxJn9z0q
 7Q6K8SziEB7MQIK+LhPVOIWGw5p1XkiW4LpvABq2exVUzvqWNqU7wUP5X w==;
X-CSE-ConnectionGUID: wxxjee39RYS3ajHLHef9yA==
X-CSE-MsgGUID: eEKX04L7Qdag60PNDGUNNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6320838"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6320838"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:56:09 -0800
X-CSE-ConnectionGUID: CemOqBeUSlqJ/QltYbus4w==
X-CSE-MsgGUID: CIzI/sUESFS5hF/zgzreGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17131059"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:56:08 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:56:07 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 06:56:07 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.60)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:56:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n0lbhVgjjstHjQsHMW9mB9WDGCfRav+kfABQvh4sOtDdMbFSwPhM3MtOQAIVT/F6h9H4yt1kppQ80vcKRbyfIA6oWNakP5huJ8vE+r9HBY26oAg/g6QCR2aqR2sIJKJ8BihOuu2ZZCjU21vUVFXjtoly+5AZvv5gZZQPJYUA6T3FxYTOD5KfbUVwHFFZxHQbrwsaMSn/DRxcewsKviZx50dpo/ml4ctN4+AT3tf0YP1Mo7QcKlJJgBtNkttTczWMvrrYjf77DatiNpjzwq0MiRoynTpV3bDFBoMTV7vupAIf9YBiG4cYEpa1hJvivro6YAhVN1pc4kDjhcSW8RCV0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qx91wUgUivpEaYPNp2koiiR9ZqHtartcjyXQuRIaLZE=;
 b=GE0RlHo0huoKL+t06aCHzczPfiToSdub7sTEl6JvLOq4ft3gtdvLTvMpQpQ9UGnPOcY454Vu4sQ/UtZpYG0g+iyLBmYQiBYwnRBgRanNJcVK3lPTRG+WW/pDC3elzAXFe0Cnp+5SEUHyfM2XySkbR1gzZhbfs09t84NmQJqrQBdzbwJyy82B/JWopeO43WiQ0hLuOU4FvX0szYOj7HK7XEnUQkhRiwr8ChAoFHpDnSJueMxSvLuvJgzfzUC61BWQlpHHZeVx+y7CRxP9SP1UQltDrEykWX8yqdTPtVqU1rnk66TUjQgh1zKKqWbFaIqYQtq76KhL02s87vyBRoGi9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB6000.namprd11.prod.outlook.com (2603:10b6:408:17c::12)
 by CYXPR11MB8662.namprd11.prod.outlook.com (2603:10b6:930:de::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 14:56:02 +0000
Received: from LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390]) by LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 14:56:02 +0000
Date: Tue, 15 Dec 2026 09:55:58 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Javier MV <javiermv@gmail.com>
CC: <intel-gfx@lists.freedesktop.org>, Javier MV <javiermv@duck.com>,
 <jani.nikula@linux.intel.com>, <joonas.lahtinen@linux.intel.com>,
 <tursulin@ursulin.net>, <matthew.brost@intel.com>,
 <daniele.ceraolospurio@intel.com>, <umesh.nerlige.ramappa@intel.com>,
 <jesus.narvaez@intel.com>, <vinay.belgaumkar@intel.com>
Subject: Re: [PATCH v7 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
Message-ID: <ayFU_oMmM_Y2K3o4@intel.com>
References: <20261214233921.100738-1-javiermv@gmail.com>
 <20261214233921.100738-2-javiermv@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214233921.100738-2-javiermv@gmail.com>
X-ClientProxiedBy: BY3PR04CA0005.namprd04.prod.outlook.com
 (2603:10b6:a03:217::10) To LV2PR11MB6000.namprd11.prod.outlook.com
 (2603:10b6:408:17c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB6000:EE_|CYXPR11MB8662:EE_
X-MS-Office365-Filtering-Correlation-Id: 654f2585-c064-4fae-6d7e-08df5abb8999
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|261102123227099003|10067099003|261021123027099003|261021121427099003|261009221227099003|261022105027099003|261026140227099003|261022075727099003|261009220027099003|261026121527099003|261009223327099003|261009221727099003|261028144727099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: LBQIfLBBA0RNZNZhjyLyHJrdDTV7yKw/EHx9dOQ41MAP+u4VhIzeWEl+bND5TEvXrAVUkbi7QTpd3a0uh8WLU/tERhqvo1l3jzHg0Wcp42jcQ8tFtHlLGgmt2yguEwF1Uavj5QLJsHvf6DiJHJS+xOdBO9q+oVQcm8SEgCPszOvZ5nxLCr7wlHhSxTPmgSshcZ+9zawIcINSXm9rAFqYsTrWnLp6AKkV7BpdPR0qRtmv09Ya//B2COLNWLP2emrF3lqr/OTa8RHczTSUJ3FZYgJ/rTOyaOMKvT7+PRpscOhhBWRLPBlg/Zr35Amd+PUT88et0Zuqf2syzywbOdNzuzahUwkezKDhtr47TlVTdZkYeZWnpD5Ty4862XJMA7K65osxodOklhaoi1B59v2DvEkeSXcFlkGPrxF14Of9n0btts4v8657HwVLGQzv5IH05gSvqkJjLYSpVk+aFVM8SmEfH9XU2LPB2aMAWGOmGXh4FKW6SQZhqq8psftbbYz/pEMXgGgrgtT4Zj4IXSdcl0JXouCXX8nV6dqx3Au4bHRbf3CVEiROxMEzelPc/XHcRwiR5lekOzhgwGObfkLvhA7LKZVorq6KXpSnSkC+lYwjWqH75HYjxwISNXPg39ES
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6000.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021123027099003)(261021121427099003)(261009221227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009220027099003)(261026121527099003)(261009223327099003)(261009221727099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WfeWpeiGPdc5FJI2AXgp6rkTmK6r0yTjyvS0cjkL0ODmfMAhG3Euyz5vZNIG?=
 =?us-ascii?Q?iyTHZyUWeJ++E+Xzrl9+mCt6ednn0Aiw75UwGGomrLFyh1KkjqX/9S3lHIDp?=
 =?us-ascii?Q?4qKaszIrXLfxacSvU8gOd271GAmNirnE+cZ6Ob/j+BMSF9SvDNSD907wINje?=
 =?us-ascii?Q?ORkj7kOJQ756r4koVXh0xGQvcyXAuHm9lcJ584Zfzpm2jJ1vpUhM17kpUswm?=
 =?us-ascii?Q?sg2O3OriYpBMpeiqmwWZ3dCArDArQ8DGyXfA40BGqgBCXZ0A8y4vh43D28EX?=
 =?us-ascii?Q?GNWTna1GDZIAzFbKEnGxasxB5K/RvArqZI9obhwGYXePErE6XKSUozpUp/3A?=
 =?us-ascii?Q?pQk5E/msxvKFmLz98kT3/B94xokvEmnwOz2OjcIcECwg026Lonc6R6ivJIHM?=
 =?us-ascii?Q?cTx1axTDLhwJb8POx1pWw+Xwus+osJhWvq+hXTepoLiF1Ne/iFRcM4GAvxDr?=
 =?us-ascii?Q?dgMZFlWaBn3CsHxk9NfD2YxktJOP/6oaQReiHJ603LToT9G0bOlMw8qoL+ji?=
 =?us-ascii?Q?9SYKUrSgPqU3GquiaOvrZP6UJoe9malIEwUUfx6I38rWZj/GGtHLgXk2rM0/?=
 =?us-ascii?Q?U0a07ILJ/J2daIg1ijCuoAHX16WbNcKu1JEuJ7bjqQ5eWTKhk0OOU3cWzMgB?=
 =?us-ascii?Q?p+9qHaPxmT/0O7pqA0uJPe0GTZhpFLerm7gxNFYm1rfwh/4rRFheiM/WE+F1?=
 =?us-ascii?Q?9HmWDoeW+J78UOhnh6kPi+pcMXNSWQkqFgH31Lr92nSTsYkuUwjbD9Xy3H27?=
 =?us-ascii?Q?L30Kkev/Rx6C8JLN91afwOKoXn+uf2jWcPzzq5wzqrgthOP3HsUgvV1AekUY?=
 =?us-ascii?Q?/z22183KpvDrbwc1Kyejbpu9rPdaYrAAeG4CsfX1LiSPNO8ieKG+MZIjSEUy?=
 =?us-ascii?Q?BsP4ud2VOyJ8fAFl65F300qJ9zbHGs39Za+8TVlmWw+Q463XJ/vqOKOmeDGB?=
 =?us-ascii?Q?QVxScuTr9okbAQeLHEmiiM1x+CHrYPgIR/BvxomK1HVLZyGxRmGUjOlU7klo?=
 =?us-ascii?Q?AwJlMEWUy00HD4E0npBtBMkCt71inIFBA1rXO01YY07iI5gkxLJEX5Cjgmrl?=
 =?us-ascii?Q?YfpHLrRnNQoYMj22dB2IhHUjkyGsA2P49rG1yTP657DWJFr72WYQC3M5dymH?=
 =?us-ascii?Q?YRsF7q+pxBYE221MMX0afygbtLWGOhiq2kHKnL1PpXMzvn9WHCD7+LE9yLbo?=
 =?us-ascii?Q?AKxWwytQyDPP/OyfDXg23mYfusIm6Cgkea7kqhMfFMBCvc8Qv3pETcDKW91v?=
 =?us-ascii?Q?IPX9F0NL9cqGJR43GQzu4Nv0ZJD9jvvNfR7n0ghCfbFXvVoolxoHwOpbSqXE?=
 =?us-ascii?Q?BCiBU/+/ZFoE3YDY3di7BVJ8VUSOPIaIavuKfDUUaD2xWe6t1yF/Y+sRWJNV?=
 =?us-ascii?Q?xVOdyEtb2i2wHlN6cyxwAr0j/Qhi01g1vMDGjLXIxFrl8OQNPQiVo4PaI2ND?=
 =?us-ascii?Q?DFk64n6jpSTKsOSirZg70qa0LIgyNjRJhiNN/FNo8lSNRNykeKEZ4EVvAa7E?=
 =?us-ascii?Q?N6H63V7NLsVHUq0uX0TNwj6HI853Y/ZwoLMlggWMc7dIkjcZJiqClZhNyycD?=
 =?us-ascii?Q?R0KlEwpil8IAX+o0KTRZqFEadPHqMe02ZeUcU39JRq2WixmMHkfOpBKuQ5A6?=
 =?us-ascii?Q?IVqN1Yt2fYj8+pExk2deFn3CJJVemMmvm4I+n+Ph+2+sz5eZ2ibkzlk94yJd?=
 =?us-ascii?Q?2DaJnCPCKL81S+YS60bS5Gu5rMrNTWhGrTQmpAi0Nj1f2BSwnsbQCkjzrsvY?=
 =?us-ascii?Q?1Q4h/QQ8cA=3D=3D?=
X-Exchange-RoutingPolicyChecked: MTmlD94nBB9vml0MesaJ7igVdq6t8tdehhW28iffouaar6xnZd5B4JstwkiVSrGHG/VgxFTXdU9qDTvDbH+I2YpEufntiyoMkICgywjTnRV1aPcYgSA0We27pdMf7CeQj4y+/N//ge4fKgBxW1odbATcLEA9oPKdQiz7sFkW91i+blC8OZ8IX471L6FP+SrWxnCiY2qit958I/mL5s0xDFGefj70uTJOjcGaqfiTpoV8v/sLqjJSdsWe8uR6KyRU895u7ms7bw53b/fr+bXtbw8EPGVVHl1wVwugsdpiObZy01F8RNqab2O9Rv4xF+s1MQ1RA6lP4pV9WTSeKgQoMQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 654f2585-c064-4fae-6d7e-08df5abb8999
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6000.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:56:02.7655 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VIQG+ykpdQxZb038OgijMdYqOuxbdKgZnyivbw6/8MeM9OoVzy+/R5TFYp9j6DM1MzIMlcXN1u6yQrOFkbgPzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR11MB8662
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:38:55PM -0300, Javier MV wrote:
> From: Javier MV <javiermv@duck.com>
> 
> guc_dequeue_one_context() merges the queued requests of a context and
> passes only the last one to __guc_add_request(), which marks only that
> one complete when the context is banned or exiting. The earlier ones
> are on ce->guc_state.requests and need the context to run to signal
> their breadcrumbs. After a full GT reset the context is unregistered and
> never runs again, so they never complete and their objects stay pinned.
> Seen on ADL-P after a GuC context reset of a Vulkan compute job: the
> client waited on its fences forever, and 7.5 GB stayed pinned after it
> was killed.
> 
> Complete the requests on the list once the context is off the HW, with
> the same test as guc_context_revoke(), in order, with the loop of
> guc_cancel_context_requests(), split out so both use it. Requests that
> arrive after the context was banned find the earlier ones cancelled but
> still on the list until retired, so a full walk for each would cost
> O(N^2). If the first request is complete, complete only those after the
> last complete one, found from the tail: the revoke, or the unwind of a
> reset, left no incomplete request before it. Parallel contexts keep the
> full walk, as their list mixes the timelines of the parent and children.
> If the context is still on the HW, leave the requests to the schedule
> disable done handler, which cancels the whole list in order.
> 
> Found with the help of Claude Code.
> 
> Fixes: ae8ac10dfd2a ("drm/i915/guc: Implement banned contexts for GuC submission")
> Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301
> Signed-off-by: Javier MV <javiermv@duck.com>
> ---
>  .../gpu/drm/i915/gt/uc/intel_guc_submission.c | 51 +++++++++++++++++--
>  1 file changed, 47 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 788e59cdfac9..f968d68aa21e 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -693,6 +693,42 @@ int intel_guc_wait_for_idle(struct intel_guc *guc, long timeout)
>  static int guc_context_policy_init_v70(struct intel_context *ce, bool loop);
>  static int try_context_registration(struct intel_context *ce, bool loop);
>  
> +static void __guc_cancel_context_requests(struct intel_context *ce)
> +{
> +	struct i915_request *rq;
> +
> +	lockdep_assert_held(&ce_to_guc(ce)->sched_engine->lock);
> +	lockdep_assert_held(&ce->guc_state.lock);
> +
> +	list_for_each_entry(rq, &ce->guc_state.requests, sched.link)
> +		i915_request_put(i915_request_mark_eio(rq));
> +}
> +
> +/*
> + * Like __guc_cancel_context_requests(), for a context that may have had its
> + * requests cancelled already. On a single-LRC context the revoke or a reset
> + * unwind leaves no incomplete request before a complete one, so if the first
> + * is complete, complete only those after the last complete one, in order.
> + */
> +static void guc_cancel_new_context_requests(struct intel_context *ce)
> +{
> +	struct list_head *requests = &ce->guc_state.requests;
> +	struct i915_request *rq;
> +
> +	rq = list_first_entry(requests, typeof(*rq), sched.link);
> +	if (intel_context_is_parallel(ce) || !__i915_request_is_complete(rq)) {
> +		__guc_cancel_context_requests(ce);
> +		return;
> +	}

is getting complex on the hunt to please sashiko...

what about starting from rq instead of the list head?
if rq wasn't complete at submit it is on the list, so no
empty list. and walk back only to the last complete request of ce,
then forward to rq:

static void guc_cancel_new_requests(struct intel_context *ce,
                                    struct i915_request *rq)
{
        struct i915_request *pos = rq;

        lockdep_assert_held(&ce->guc_state.lock);

        /* Not on the list if it was already complete at submit */
        if (__i915_request_is_complete(rq))
                return;

        list_for_each_entry_continue_reverse(pos, &ce->guc_state.requests, sched.link)
                if (pos->context == ce && __i915_request_is_complete(pos))
                        break;

        list_for_each_entry_continue(pos, &ce->guc_state.requests, sched.link) {
                i915_request_put(i915_request_mark_eio(pos));
                if (pos == rq)
                        break;
        }
}




> +
> +	list_for_each_entry_reverse(rq, requests, sched.link)
> +		if (__i915_request_is_complete(rq))
> +			break;
> +
> +	list_for_each_entry_continue(rq, requests, sched.link)
> +		i915_request_put(i915_request_mark_eio(rq));
> +}
> +
>  static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
>  {
>  	int err = 0;
> @@ -709,7 +745,16 @@ static int __guc_add_request(struct intel_guc *guc, struct i915_request *rq)
>  	 * request resubmitted after the context was banned.
>  	 */
>  	if (unlikely(!intel_context_is_schedulable(ce))) {
> -		i915_request_put(i915_request_mark_eio(rq));
> +		/*
> +		 * rq and the requests merged before it are at the tail of
> +		 * ce->guc_state.requests. If the context is off the HW, complete
> +		 * them here; otherwise the schedule disable done handler will.
> +		 */
> +		spin_lock(&ce->guc_state.lock);
> +		if (!context_enabled(ce) && !context_pending_disable(ce))
> +			guc_cancel_new_context_requests(ce);
> +		spin_unlock(&ce->guc_state.lock);

then here just:

                if (!context_enabled(ce) && !context_pending_disable(ce))
                        guc_cancel_new_requests(ce, rq);

checked under guc_state.lock, so retire can't unlink rq in between.

it builds on top of your v5 I believe...

> +
>  		intel_engine_signal_breadcrumbs(ce->engine);
>  		return 0;
>  	}
> @@ -1959,14 +2004,12 @@ void intel_guc_submission_reset(struct intel_guc *guc, intel_engine_mask_t stall
>  static void guc_cancel_context_requests(struct intel_context *ce)
>  {
>  	struct i915_sched_engine *sched_engine = ce_to_guc(ce)->sched_engine;
> -	struct i915_request *rq;
>  	unsigned long flags;
>  
>  	/* Mark all executing requests as skipped. */
>  	spin_lock_irqsave(&sched_engine->lock, flags);
>  	spin_lock(&ce->guc_state.lock);
> -	list_for_each_entry(rq, &ce->guc_state.requests, sched.link)
> -		i915_request_put(i915_request_mark_eio(rq));
> +	__guc_cancel_context_requests(ce);
>  	spin_unlock(&ce->guc_state.lock);
>  	spin_unlock_irqrestore(&sched_engine->lock, flags);
>  }
> -- 
> 2.56.1
> 
