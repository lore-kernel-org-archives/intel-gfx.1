Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CBF606A320
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 22:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DE3z03xS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B49910E0D2;
	Mon, 30 Nov 2026 22:55:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A07A510E0D2
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 22:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796079353; x=1827615353;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=A//rmUeg6hEocXrQaJPktbK8V6//VlidG4rnCxmNaF0=;
 b=DE3z03xSzFnAH//ANmfusbRq3VvnD71pjb9ROQNz6gnLYOvJaSa1NlaF
 dYfD68lSNurkK9kNTlNPhanYPLIxbWKO1TFTeJcUTVvx+qQq6EH8BJCNc
 LOqlcEGVggBxFmA6nd5BDiBJAS5QZOJ6mYOFdt3hQJIIJCmHuDhOn7ERH
 8Kspq9AXnyYGfJZhMQrlQKJ64hodfgr11q6LbXmIFMGpY90Kf2vpvY3tE
 1Ys1apyvLmsDWsQZ1t8y++Wl1ZkpqVyg7GoZpJQLIorVo7SRpskYH/mTR
 Emmu9Tn9SCNtNp6Yk0Uv95BxXM2zkaanb+Q/e3km5CBEBPDn3uajYomWs g==;
X-CSE-ConnectionGUID: dzZYZpkwRciEEjHLAOyX0A==
X-CSE-MsgGUID: Mj0Xwcg5SMiRhXGNGzXyaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839564"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4839564"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:55:53 -0800
X-CSE-ConnectionGUID: iYNju+BNT0i4Y7NyZoyjxg==
X-CSE-MsgGUID: iwFOvImBSO61qfABK0xTXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13195481"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:55:52 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:55:51 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:55:51 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.23) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:55:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J1DxngBOjUQmbUaPFC8E3ywVK1n3OccLz67UB0JyvEjIxEpVfdPhVsu9LkKSFevF0GiUfAkUyv04JIfLaLaepk1R79sycKSDLyL2+u2ebFwnC23L7nCrT90nzFJZV2QzIIwoHLieafpr6fA7QTwyHKNdkrZ0ijM3uq7ZLbbrUq9o2MK65YceMSs+giijgqsK84SGaEaZib7fV1sfEtqJD7by3/NdxvxnHB5Vh3JVbbOMBOSv9XXOmY1SpH2po4CZKd/qaMuhpfMaBPuyvEJljAdLoTmRIPWb3Gzm9E6+87sdYfDJvbSX71ynxXkwFVD51G3IhmMfzv9i8jqCfTdbuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A//rmUeg6hEocXrQaJPktbK8V6//VlidG4rnCxmNaF0=;
 b=akasKGED1AQPHfJSgzIHnf+5zdpXACe2bhVQDHeKhIKM9VgM4U3MdLIhB2kGAJthg5ZRRYojDrPTQDsDGkaYNQJgNBNJ9jlEfflxG74ITfVthh/QSko2TnssOSIBT7ITKmJmfaSIdxUXG6FlR2bPs6cu0HKyJHARpeeHs8PIM8V3B8A+P6xdy4cVKCskYd8mzJ7RzDgE8qwBHtxY/E8C8NFmqW94I2lzW5q2JaSJuVZA1vywwgaORxvsoPfe0p5dJPYsjKT4t+lpq6iYIzsx0vffCN1hxS6zyYU8r6mVhGNk7gDbIi8+EzBWUVSBefRLF+RNzS12gNcYNBT6of2vcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB9852.namprd11.prod.outlook.com (2603:10b6:806:4da::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:55:50 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 22:55:50 +0000
Date: Mon, 30 Nov 2026 17:55:47 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, Martin Hodo <martin.hodo@intel.com>,
 Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
Subject: Re: [PATCH 1/2] drm/i915/pxp: access the component data under lock
 when sending IO messages
Message-ID: <aw3-88OZJLMnqa8h@intel.com>
References: <20261130220020.278579-4-daniele.ceraolospurio@intel.com>
 <20261130220020.278579-5-daniele.ceraolospurio@intel.com>
 <aw37ijh3J42bxrmH@intel.com>
 <3d73ea51-f670-45d1-b6d5-97fe5298e830@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3d73ea51-f670-45d1-b6d5-97fe5298e830@intel.com>
X-ClientProxiedBy: SJ0PR13CA0143.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB9852:EE_
X-MS-Office365-Filtering-Correlation-Id: 8cf95f93-8716-4bd8-db2f-08df4f351434
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|6133799003|10067099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: CYH09kNFMsq0/oP4iTgE1i+rtHehWA9CYLsI7QOKOpF+Ik0h+kpKoxIsj5XQ/a54Lqk09CUiT9K4t3T/bKLBruENIW1iYQLbNv87pgXnjMxvP0rcZ3FvxyQQ3WhLdkMZKnvPJzPspPHhk/cOdNfvpcgJVy1pgO7PETiulHNmvO+bebxoh+ov++myPpKsSXtHAilLjx0upTqPpsj5gAZBbXqWdiPoJMUoXyca+KhNl7GZywk82faKFU2WC+yKQEZl5P4d/65rbE0uQFMXBYUICUDHhJAMdEaiTzpXxXVwIF6OL5Iahk2vyyCmUQU0bDElJdXvRug094TeIF8cvI6s0xMFqBzeUEEupOdKaXVUvD4qS+frSzN2/wODitHIGu7vVlBjeEoJGqBujwIhaKGlBUZHfowbX9iAksVvBXrrYycTeZ6CFPRV+I1U/818aoegQfcvzmABy6Qd1V0p4cdg/6ifCrwF37u7ERf1h5XEcTqrC+pFZmhNixsDwY8Ge3Y9bMFQEdZAk/C0tays4DDYTw1fH+YGLju7Vj85aXvErzNZS5WNo/yPhg9OZNvWsfwwP8IU7NBriScw2BazxohLkl5Kxnk/1JipaVwd1oJOFZ0/baMSKaxYSP8Szew3NNyqDKzWjPGOE/V2K0TVukVYz5UW6ehQgNPfVZrGynytIY0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(6133799003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pGUPe43pY+bvuf6jVlWqNUcrAVDwD2/Cd3ykavWP31W0380ImJ/etyFWTWOP?=
 =?us-ascii?Q?wPvTIKd187WPNC7dGX9a8fg7Z1RyLBFJ8bWPUgzKLkRSvg4G2aKYovZzN6hp?=
 =?us-ascii?Q?DMluOQ8nZ13Ip2Lk1L9+TkdlXcO423wh7UKQ1TqP72kX/Y/WkSQmB7NXfqO4?=
 =?us-ascii?Q?2wfS6yZAWkZOEXRFI0A21zPRUheSZQVxedG4Dei47eabdAN+94k0XOfJdnV+?=
 =?us-ascii?Q?3PpYKskrtKaCj9mRmcwnsGCiIYnT+zjdlyB+3QIaLhxZLhRCZDSp1DKjT0q/?=
 =?us-ascii?Q?AidbYaGCvgd4lqwvBgAGUKxiihn8n5z+SlKN5CaJFoi6ISbi+hJ8ToHV9YJy?=
 =?us-ascii?Q?zKiegvtnQuBHdDVeAKMR3I6SKUubhABEZ6fbEO7n7zdZVabsVuUep7yE8g6m?=
 =?us-ascii?Q?Yk1xCUMjfk1uVPWDbvvhzsbgrgzCjssfAWIdHm9666vKkhC03ViAHEeC9OK5?=
 =?us-ascii?Q?oLVI1Tyo9o9x+9fD7FE1m6nbKyn4OihaLuE3IEKIdwTuFt+niFP62xYj+26W?=
 =?us-ascii?Q?QzephgSNTckK6fM3rBl5F+axRK9GxMF3JjhkuUAD0/PvfHlD8dufJBcRcD1D?=
 =?us-ascii?Q?+XKgOs1Q86f6/nTg4FrB5T3jFKiNUt4UusD09npQldbjvrmkoUPfYHi3j8qr?=
 =?us-ascii?Q?lDsNB/czRPd8V+5/8GnubIQNPVePuuw5Y4eW5jpL8urCp1LeRcu0tJp/MO8i?=
 =?us-ascii?Q?omlN2r6DrCJW31kc5FEXCh6czTyknUi3o3H1dnyX4oP2LBKQQJH7iN7s/eQT?=
 =?us-ascii?Q?fCGeatnNNkfGaarLECGeZ0bbJGGY88cPVRc/NreXG/may6Hlzog0zmoo5By0?=
 =?us-ascii?Q?iWN2LVvRNn65pGBUFepxksuFdR+LsL82v+r64HbYjeKNK6CPTH+XZOPsGsKN?=
 =?us-ascii?Q?6gk50IrIYLJ0RRbLVHMw7w1qtByQ3HyhGl7vNFY//4RcJxeQ+M5WK/7TOfQa?=
 =?us-ascii?Q?nCiiBaYVD59a4dcwlyuQUPdai/xuyF4jGB/FNiEJTnZIIyAV2mMs8P3V9eBg?=
 =?us-ascii?Q?d5DM4ZgPWaYN+pbmIgIX7jFv2O6MyJOUYAUYU5V3qI5+JjuOANlRNpOQcrrq?=
 =?us-ascii?Q?CnaszD02PIT4TgKhIYQL2v6JGW8hwwur8k4JLNbywjb+DGIi3/zmnaIp71Kg?=
 =?us-ascii?Q?oQw5bVc4al4TrnGtenD82D9VKcPHxLPwFM+a37dLDA53WGqtFZqiiXO43qg+?=
 =?us-ascii?Q?KBNb8jM8RMbs9w+CT/qqyIMlHF8JloN8X1oV/189ES+0/dF0d9b82KZYLpqq?=
 =?us-ascii?Q?Jg4xxV57T4JcdhKP8Ny2+/i3eq/zg0ygnzi91gcODPtBpaM8q5S+S3NMDbGR?=
 =?us-ascii?Q?d0FpXR8d9zYh/Eo4wKwWQOlHrJu/u/OHJyRolhgkw7rGSqJjJGgOVtNeexci?=
 =?us-ascii?Q?8DAi2B3AUmFvRoHePLLwlD79kmKvsNEecbnaFlN3CRaVG2FEGMWT3l8+Mwcf?=
 =?us-ascii?Q?mjsnlv9duSe/jl/LnFc1Ag0LSSZvxbdoz/6eT69xBaqluWBg8yqrgf4WmeuI?=
 =?us-ascii?Q?BTrshJgxM7dHASyuVlwmur2qA721Ai2j7STP+s2+OGc5V3JWMuHqv8i1cju+?=
 =?us-ascii?Q?o4jSrGOlgOmaxyV4M46UGu4qU/TDPNCfHiuWXj90xmU09m+sQaveqS/qJgyg?=
 =?us-ascii?Q?CgrwVnyH2Shn7NmG8CliYjL+DrFOZSikh3k8iFf83szsCpw4d/lc95RnIkBC?=
 =?us-ascii?Q?Nh3r69V0RBoFhhsSN8iG8y5al7KE/XVYW2mnL4nLEEA8ojdN06ihzt/qd6Ao?=
 =?us-ascii?Q?OmCnNyjjMw=3D=3D?=
X-Exchange-RoutingPolicyChecked: D5OXWPyqgdvI4I6rQjqb4vS/8vOiya9jm26cLBAI/dAeR0NJl5+lTC7NWpFqCZy6oAy7Yewt98fEtPTWxD/jBIX+8Nqgkk+6Xu1A8XgVWToT8vQV62xzYQcDR2Xdb4DIidyxU7QPu3C+siMBhL+71DbqAUN8TAO9Iu6En3vNJIMJlqw2lBx3jpjxH0KbnKV++g7wIT3rz//B7wEJyx8NERx9lsvm60P2bgK2W0UbRTls20S6ZSdqp3h6pqmbFuBrm3sWl658ODxwRstJ+AemR3ikYaWoDpyvS6rc9GXjT0CT9TO2N6WRhja0fsvAoMxR48UaeIprddq8ChyLOqQicw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cf95f93-8716-4bd8-db2f-08df4f351434
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:55:50.2836 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8oACVBjgeQ8XhlxZGfRRBXpOx3+BNDYbdhFuJzf197t2gboCtI76rZoD1zHpayqW2Ih8R+Sva8m/54oze5QYzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9852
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

On Mon, Nov 30, 2026 at 02:47:24PM -0800, Ceraolo Spurio, Daniele wrote:
> 
> 
> On 11/30/2026 2:41 PM, Rodrigo Vivi wrote:
> > On Mon, Nov 30, 2026 at 10:00:22PM +0000, Daniele Ceraolo Spurio wrote:
> > > The memory accessed by the pointer can be cleared if the component
> > > module is unloaded (which requires a privileged user to do). The
> > > component unbind flow takes the lock before clearing the pointer, so
> > > accessing the pointer under the lock is safe.
> > > 
> > > Discovered using AI-assisted static analysis confirmed by Intel Product
> > > Security.
> > > 
> > > Reported-by: Martin Hodo <martin.hodo@intel.com>
> > > Fixes: cbbd3764b239 ("drm/i915/pxp: Create the arbitrary session after boot")
> > > Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> > > Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > > Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
> > > ---
> > >   drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 4 +++-
> > >   1 file changed, 3 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
> > > index 1784153f0cf8..a42b786b5612 100644
> > > --- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
> > > +++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
> > > @@ -61,11 +61,13 @@ static int intel_pxp_tee_io_message(struct intel_pxp *pxp,
> > >   				    u32 *msg_out_rcv_size)
> > >   {
> > >   	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
> > > -	struct i915_pxp_component *pxp_component = pxp->pxp_component;
> > > +	struct i915_pxp_component *pxp_component;
> > why the line above pxp->ctrl_gt->i915 is safe and this is not?
> 
> The pxp pointer is fine, the issue is with the pxp->pxp_component pointer
> itself, because the mei_pxp component unbind flow clears that pointer (under
> lock). The mei_pxp unbind flow normally doesn't run when the driver is
> active, but a user can trigger it explicitly with an rmmod of the component.
> I tried to explain this in the commit message, but I can reword it if it
> isn't clear.

Ah right. I had indeed misunderstood the commit message. Mentions there to the
mei_pxp might be good. i.e. that the pointer is cleared by the mei_pxp unbind
or something like that...

For both patches:

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> 
> Daniele
> 
> > 
> > >   	int ret = 0;
> > >   	mutex_lock(&pxp->tee_mutex);
> > > +	pxp_component = pxp->pxp_component;
> > > +
> > >   	/*
> > >   	 * The binding of the component is asynchronous from i915 probe, so we
> > >   	 * can't be sure it has happened.
> > > -- 
> > > 2.53.0
> > > 
> 
