Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9471606A31A
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 22:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7v6xNYX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4083B10E420;
	Mon, 30 Nov 2026 22:41:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61C3910E420
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 22:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796078480; x=1827614480;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=TAaJvwODC+CrAjlSEVpTu08qzzWMdX/J78G2YKs4hPY=;
 b=X7v6xNYX6xdqmYPonwvrdsWaO58z8HKbBIUyFk0vXL27Tqw9kzMdULP0
 rQYGi+FnA+kVKWKQoYTTW1jmSBLf40WXInezaGAFlb509dFwb0sNz6jJ7
 w5WvSZMTudhTm/SN8cY504tqTa34ELGSf0kC+P9Ys7rSKEWr3vL4DxjkK
 DPGjtyrWO2fEn4Cy2uSili4qF2/CZAjH8/9GGazvrjHDU/t3Ir4isPlqh
 F77lDrbQW8TZyWBXu4wKYaPLFbe5QPnR68UmxqUZXGjpl5VFLxMzld4Zc
 3kVpS9LUNNaH/G5RdE08l6pOMHJpqrfLUACp3v8rZnC2D+0oBLjLW/aSU w==;
X-CSE-ConnectionGUID: RC3EPY0ORFqZEJm5k6tdJw==
X-CSE-MsgGUID: tOeOjliXSVGiXAlS1fv7tw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4835816"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4835816"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:41:20 -0800
X-CSE-ConnectionGUID: m5iBa99vR2O5GAgKbtUesw==
X-CSE-MsgGUID: xPJriMrrRoKC69lmxJ2V4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13294349"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:41:20 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:41:19 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:41:19 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.67) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:41:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aQ/WsGLXjtxvAGKmTyRHmheZJz3MkY+hyh9YfeZxUUpqwo5e1gnH1Ez3juDHn8RdRSOWcz2N2g6WI7+3GmXoNFnf4oE6MoHd4qbO31U5v0iCNZnj/Bd0z4WWnFGm2plUetnR/B0kQzqk6nbtUgSzMmBTWb9wY7pmBH8tOdmHgAbwDdsEDAs+VOEN4A7jB8KrmtPQyUUX+9sPUJBoH32T4L5OyvfR+7YYdmdgCy0qYLRximOH72IOMnmMra4//1hd8wXfcT7epZwFyYRxtm0rOEZfHPV9sQ36+mBcWGgq+RCC+K5Q9RP6WA85letKxwSgkEI5a4xhPQZC/p8bORQC3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TAaJvwODC+CrAjlSEVpTu08qzzWMdX/J78G2YKs4hPY=;
 b=Iqdx7WCF+IvW7vlSnTqYaw3MqjqzsfUYElftEmpJ72qIJfgDxxRKFHNY/yo5fHxULkdEGJKTZ0wK/Y9Gy8EmTtg0GOUVBKWrvKJny3P0LfKySDJZh+HYH+jJ/2jocEiUCdGuKijNmE/KKM8AmEkW7xK6oC29zd+XSb/Cx/wE3QUGMf9KU3e1aG6lAuUlJXUR40eDjcJgOYfdbDtEr+29BRIJqyQT8CKqS4Luu8KVpRqSpM3ysMtjWr4ZD3FaTJKDQbRJAu8ck3zYEUe9wNK1cUBjWVtUriwpNKqo8bq5ZxdiAYONJR+GC+i7AevLI7almdAzW0pKRswKA3FCu7ktPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DSWPR11MB9846.namprd11.prod.outlook.com (2603:10b6:8:4e2::12) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.10; Mon, 30 Nov 2026 22:41:18 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 22:41:18 +0000
Date: Mon, 30 Nov 2026 17:41:14 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, Martin Hodo <martin.hodo@intel.com>,
 Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
Subject: Re: [PATCH 1/2] drm/i915/pxp: access the component data under lock
 when sending IO messages
Message-ID: <aw37ijh3J42bxrmH@intel.com>
References: <20261130220020.278579-4-daniele.ceraolospurio@intel.com>
 <20261130220020.278579-5-daniele.ceraolospurio@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130220020.278579-5-daniele.ceraolospurio@intel.com>
X-ClientProxiedBy: BY3PR10CA0028.namprd10.prod.outlook.com
 (2603:10b6:a03:255::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DSWPR11MB9846:EE_
X-MS-Office365-Filtering-Correlation-Id: 64caad3e-5ff6-46c3-f79a-08df4f330c54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|261009223027099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 13kxDoeOlmVshPS1upWOsDRZ6zoBsVwSwc+8Y2iz2pqT5y5GdKbTdNTN7daye0OEI2mQOvhGWVaTj3KbUKoVNB23/GY6udXmmcL2lwvswGFn7OMwqrk58TEiZ5ZgIxix36y5eRbeMJONHWVyN3irQvi0nlNv1zXdHUNaDsoQJyEhbKu7Lff2d4c4/NhdCpD7CUFAJn1GKnnvt3BbYrOE4Nd/0hYXDCtjQRKgPh3yQ0mLR4URxT0IsIciH4wMjOoLVmkGIVrXjmgGj2CLfqC0+IfFEeebV5UDelg1AVwRLdpJ5QHZwj2Q/n2KTj/u7g8l40RQQG8YTgRbtMVRL58Q2j1Q4if+3YuRe7iU58OsgEuovI8bC1EKKGL90U5GzjhMhrW3VZKXR/k1w+p2OqcpClxdKgqqXms6TIQh+iT+CVncPypV4+LxZ3xivLkDc2SlsOfgyEtAC/IY7+R0u1lFtANWfhbaM9QQhrrhT3LPvI8o3wwcV2KbAVzmInH4WvdvE963InxGxyaqoEGRXz8C89nO4FBTzZMd+Xbr765Y3073bxRN7ZOsWT1rgTtK42lBwbFCAk2QQmXfpADCwe9x9xartYBpaF9HUvQDPKpWhBiyL/O1tUcW9GcWqKMSm/tjlhjZCDjDmNd9kzw78KscZx2sqAhAmOeVIG4KtGCbJrY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(261009223027099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fktOhjBbVpuBdQ5dLGjaE4gLm+x2smX2ziSsVe5+updnNq2l8rwrqPSjSIOT?=
 =?us-ascii?Q?w/xH6l2+kvYqbpFqFQLSBPvKk6TaYjy+ypxUKDx+5teFNrcJpOih/1x2Lnzv?=
 =?us-ascii?Q?iHXgCqna8bQnXhYCHwOPEkdhrpSJI+/3M+z23A8/FOt7cL8qS9a7Z0dNMBiy?=
 =?us-ascii?Q?8KsISySMqA+nBm17gtfl64/bAW+nRiXxpOyPQbjFl06C++4hHnN4TN0Pld+m?=
 =?us-ascii?Q?PTi68kJIly2srDcopUn8HZeWjnmVIia5egvTpYt+qCiW7bj7VTAdXAXz0/If?=
 =?us-ascii?Q?vGtKY7N392oFAQCYrC73Jx6JPwoiblv/6/FC0N3lqrrvfpK6wgiyRiB2w4m6?=
 =?us-ascii?Q?zjQDaTyBJtwkHzLv2Sk5SSN/ZZwK5B/9EDJsObgUpaY9CAJEnjESymAEDLpz?=
 =?us-ascii?Q?fLZI3q+aqDB0GLeqcKR5NGnDY9ftFURbuwRtw4fADmaFYc9P21EG+eZ9LINa?=
 =?us-ascii?Q?L+WHilDpvhGu75FQO+quFOhuRukfWnomxeJai1zn34JHzyLIruz6lMqnxlS6?=
 =?us-ascii?Q?WHWKg48Z3T4itXFl1aJOnIJk0p7oDdX48sI2wR0ph/MeWOC9MwEpf87+aD1W?=
 =?us-ascii?Q?motzuMDs6+CqI10Q5BEmRQ+cwHY0FIvgVkZSdcTJuaIQ9bY9x5XvnQEKkZ0x?=
 =?us-ascii?Q?KznTkv8qDecUsP5sH/ieUIPHZk4V19lfbYYd7mchk8MNyT7OROZHWDVnVXc4?=
 =?us-ascii?Q?QdKOR2AQPvxqBJTAQWtEzpShhQ/Pdhwq8ZndBoSYr85u5IlPssu9vJBYpAYU?=
 =?us-ascii?Q?vtjQggMQbSx456By8BAEuRUM3HYegVt+xd/hjEeoTnxKTOx1Pd6CdF3W9L36?=
 =?us-ascii?Q?SQtbhpTy/2nd+vpvKpS1rTl3K/BE34NvvXAeHw4fmGLeUd/MagOz7vNwEdlI?=
 =?us-ascii?Q?0XUtxSVIVNmNvZWNxKheoLffdLbPG3Zc2i0SviYGD7LZ4DsFkkDh4lCHKyrp?=
 =?us-ascii?Q?kvm4bFhkCCcwRuykemPtAwd9x79aQLiweruAJR8SPz0C0ax6b23/oQNCUguV?=
 =?us-ascii?Q?iJk3H2DxeeESMheqv1I2cxCjst9A5wVvLtzODt5+gFPnjW+rIvtbjsNwU3bt?=
 =?us-ascii?Q?YAEHVPxPa6zvJ2Xzn2gtNpc/SHrigcNwFexcIvWkK+3EUNeFrXMYQJaBlJHq?=
 =?us-ascii?Q?1Q0G+746t08uaxDGDsZhXzfOcy/kBy8+SZOXK89OdK46ThSJcUyqgFsyRZlN?=
 =?us-ascii?Q?/DcCKEv/gUOrh3+F/OR+wfIw6VGUj0FVQHli0jh4gC0DoMP7AST3HO5jWIig?=
 =?us-ascii?Q?CNIfTbpBlkbOO5QfLYniC3ovdtIHL3IdxX+sI9XoQeK+sbGib06eNpObRVKE?=
 =?us-ascii?Q?Cc1L611kcZrBo8rHcLPqsFMKLzhxrQuIqGJPYNhBDOqq66HV7KayUpVCNbmh?=
 =?us-ascii?Q?egtFssOABFDdy0nfalyzlLlczH59IWD2RRgNPawxCWY/4Wh1JkcwYhhJ9Cne?=
 =?us-ascii?Q?fhPCUQoCE+nMYkI0NxFjZiQVPqysdLLpAANc0sRJu+svlO4SwJ7XbfrymXgV?=
 =?us-ascii?Q?7uikwvkP3roo4owEeXs1OMCH5wfpyZoNpmd5eqNE2mYeGHohU5Eso1D2Ek4G?=
 =?us-ascii?Q?vKsJrVuD8lOmgwNUtA3cyzTbm/Sr7bFQxeG+sfmCZFenh/qhn7WJ+ztgUEIQ?=
 =?us-ascii?Q?S2w1UHHwMTNz7KZI6gRPI8cpW9xTpMOBY63v5s9omMINd/1sROM6Zr+7p/sz?=
 =?us-ascii?Q?32anF4aKNhgbzJzb/ouL/LGd3bUnsTg8cdkuzvR5KeNQcYJQhEKYH/1aheyo?=
 =?us-ascii?Q?sCsYMJSKRQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: kmrSfMxaWaF4i/scMCMW1riUNFvyEbJzCgUS4luFojdMtucPww2U+aK9MXPXqJlkDzISLxDcj4cGF31iwY8iWKrhCmXeR8n0CY65n7zBnA0BfFjrhZ2NZ/K6zIkBz7K+vyBppcyUAiMu0G4zZFZ/2x7YWJa5wrOO0jUP+0ZiCeEG5LS39JUZ6eBDHjoGpFFh7QYLNDwl3c24tfXtf5/9D14R42vt74YoiiqXXB3KZyztuaVa+vpXmEGfNeOwbilhlKvgpnFFFOjCSCVrIFcvfh+DYdnKU95ACstSORTdD/4K+gasxYern1+FglIqsaIp99ElavZHOMJQNPV2krOpIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 64caad3e-5ff6-46c3-f79a-08df4f330c54
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:41:18.0374 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l4g3vHyEhcMmQ8rySmMObF2+Fb9jBR5tUhIHwq6aDV/tewaApGP7Ro3hl7xq4HNHA2z/5yIocfIoG5p6ptOHGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9846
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:00:22PM +0000, Daniele Ceraolo Spurio wrote:
> The memory accessed by the pointer can be cleared if the component
> module is unloaded (which requires a privileged user to do). The
> component unbind flow takes the lock before clearing the pointer, so
> accessing the pointer under the lock is safe.
> 
> Discovered using AI-assisted static analysis confirmed by Intel Product
> Security.
> 
> Reported-by: Martin Hodo <martin.hodo@intel.com>
> Fixes: cbbd3764b239 ("drm/i915/pxp: Create the arbitrary session after boot")
> Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
> ---
>  drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
> index 1784153f0cf8..a42b786b5612 100644
> --- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
> +++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
> @@ -61,11 +61,13 @@ static int intel_pxp_tee_io_message(struct intel_pxp *pxp,
>  				    u32 *msg_out_rcv_size)
>  {
>  	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
> -	struct i915_pxp_component *pxp_component = pxp->pxp_component;
> +	struct i915_pxp_component *pxp_component;

why the line above pxp->ctrl_gt->i915 is safe and this is not?

>  	int ret = 0;
>  
>  	mutex_lock(&pxp->tee_mutex);
>  
> +	pxp_component = pxp->pxp_component;
> +
>  	/*
>  	 * The binding of the component is asynchronous from i915 probe, so we
>  	 * can't be sure it has happened.
> -- 
> 2.53.0
> 
