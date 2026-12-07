Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA903606A31D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 09:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCi909vU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1898410F12C;
	Mon,  7 Dec 2026 09:49:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52FCB10E4F3;
 Mon,  7 Dec 2026 09:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796636991; x=1828172991;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=IZOpT721d4AWr+noycot5TuJ9lJH7JOWCnbZpRTrFqU=;
 b=CCi909vUp/w4wdCERgoY6nVWloSU8CFS0BdyR0baO7QMUfa5A3AHoRUw
 eg1f+c+fbIb+GI9/AWksAvGFBefBXJwRhN/5a2idqUWldc0J3fFTpgXI+
 fjTuoJBvFTtnk5WwrWb50zUrE0Co1K0PX2dI1qiJmcD8trmtCOxXf1I31
 /uf71MAHMR90x/BkmHRI/2qoJcAVpWbYiC1jFtZq3PiPUJvlQ66gqKpGO
 W0JtqWPZSHVCWtampvJ+AxIIX65IK23KxeO7dezkr49+iD6UPZ8KLurXj
 GuZdYpzdIk6GOgyHs5LxTimX4BwXamrut5OV/lKVnlzzIJTORjBCVmXmV A==;
X-CSE-ConnectionGUID: StzZLAu8QFijDjnT3RUQ+w==
X-CSE-MsgGUID: WIx62T+QT1SHU3hvrMyLwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5560937"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5560937"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:49:51 -0800
X-CSE-ConnectionGUID: mPBuKDxcR4+SUp55av00ng==
X-CSE-MsgGUID: YNviqfbxQw6kWNojPEO7MA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14577775"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost)
 ([10.245.245.253])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:49:49 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 intel-gfx@lists.freedesktop.org, igt-dev@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>, Sk Anirban
 <sk.anirban@intel.com>
Subject: Re: [PATCH v4 i-g-t 1/2] lib/xe_gt: Add function to toggle
 efficient freq
In-Reply-To: <20261204204924.2529951-3-vinay.belgaumkar@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261204204924.2529951-3-vinay.belgaumkar@intel.com>
Date: Mon, 07 Dec 2026 11:49:46 +0200
Message-ID: <e5dc2575d839de62edf3f987423deae96fb135f3@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026, Vinay Belgaumkar <vinay.belgaumkar@intel.com> wrote:
> This writes to the ignore_eff_freq sysfs interface to toggle the use
> of GT efficient frequency. The KMD patch that introduces this
> sysfs is at: https://patchwork.freedesktop.org/series/178352/

There's no need to send IGT patches to the kernel lists.

BR,
Jani.

>
> v2: Address review comments (Anirban)
> v3: Doc fixes and skip retries (Anirban), rename from
> use_rpe to ignore_eff_freq.
> v4: Minor comments (Anirban)
>
> Cc: Sk Anirban <sk.anirban@intel.com>
> Reviewed-by: Sk Anirban <sk.anirban@intel.com>
> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
> ---
>  lib/xe/xe_gt.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  lib/xe/xe_gt.h |  2 ++
>  2 files changed, 56 insertions(+)
>
> diff --git a/lib/xe/xe_gt.c b/lib/xe/xe_gt.c
> index 1f0b77986..74ca28510 100644
> --- a/lib/xe/xe_gt.c
> +++ b/lib/xe/xe_gt.c
> @@ -345,6 +345,60 @@ int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq)
>  	return ret;
>  }
>  
> +/**
> + * xe_gt_set_ignore_eff_freq:
> + * @fd: Xe drm fd
> + * @gt_id: GT id
> + * @val: Value to set ignore_eff_freq
> + *
> + * Set ignore_eff_freq sysfs node.
> + *
> + * Return: success or failure
> + */
> +int xe_gt_set_ignore_eff_freq(int fd, int gt_id, uint32_t val)
> +{
> +	int ret;
> +	int gt_fd;
> +
> +	gt_fd = xe_sysfs_gt_open(fd, gt_id);
> +	igt_assert_lte(0, gt_fd);
> +
> +	ret = igt_sysfs_printf(gt_fd, "freq0/ignore_eff_freq", "%u", val);
> +	close(gt_fd);
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_gt_get_ignore_eff_freq:
> + * @fd: Xe drm fd
> + * @gt_id: GT id
> + *
> + * Get ignore_eff_freq. Function will assert if the sysfs node is
> + * not found.
> + *
> + * Return: ignore_eff_freq value
> + */
> +uint32_t xe_gt_get_ignore_eff_freq(int fd, int gt_id)
> +{
> +	int ret;
> +	int gt_fd;
> +	uint32_t ignore_eff_freq;
> +
> +	igt_debug("Opening attr: freq0/ignore_eff_freq\n");
> +	gt_fd = xe_sysfs_gt_open(fd, gt_id);
> +	igt_assert_lte(0, gt_fd);
> +
> +	ret = igt_sysfs_scanf(gt_fd, "freq0/ignore_eff_freq", "%u", &ignore_eff_freq);
> +	igt_assert_eq(ret, 1);
> +
> +	igt_debug("gt%d: ignore_eff_freq %u\n", gt_id, ignore_eff_freq);
> +
> +	close(gt_fd);
> +
> +	return ignore_eff_freq;
> +}
> +
>  /**
>   * xe_gt_get_freq:
>   * @fd: pointer to xe drm fd
> diff --git a/lib/xe/xe_gt.h b/lib/xe/xe_gt.h
> index 9ef15d7dd..4b7109e48 100644
> --- a/lib/xe/xe_gt.h
> +++ b/lib/xe/xe_gt.h
> @@ -29,4 +29,6 @@ int xe_gt_count_engines_by_class(int fd, int gt, int class);
>  
>  int xe_gt_set_freq(int fd, int gt_id, const char *freq_name, uint32_t freq);
>  uint32_t xe_gt_get_freq(int fd, int gt_id, const char *freq_name);
> +uint32_t xe_gt_get_ignore_eff_freq(int fd, int gt_id);
> +int xe_gt_set_ignore_eff_freq(int fd, int gt_id, uint32_t val);
>  #endif

-- 
Jani Nikula, Intel
