Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED94C606A31F
	for <intel-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 12:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lS9Ls1J4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8075B10E3F8;
	Wed, 30 Dec 2026 12:44:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6F7510E00F
 for <intel-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 12:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798634638; x=1830170638;
 h=date:from:to:cc:subject:in-reply-to:message-id:
 references:mime-version;
 bh=YaP40eGxlWmalwmXBipDxAnrIYA2y4afizJ/o8AQj4E=;
 b=lS9Ls1J4NhmWzAav4cO21cm+LI86jp+6rVMfpLr1qqRGRNeJbw8ft5Ay
 XTc01P5wETzXVp5U4G4Bk84V01oNxbEMNDEBsIyn3iz8ZacbroDDVzBmy
 0SVmGI46ZtCZ+7g/uRCr8QgeDAFBXvF6f3JFa/aXUPDgowizqMc2Jvgyt
 UPpI00OSyxwNbehYYWpcexGUuzgeuj0mjLSpRidzoLXqLAUqktYhw4rxG
 JjYxV0z11XEVNmsjS5ReULdhmm2UpNmNwXP0HwToDLJAM9RT8XVKrstJg
 6n5LJGAe1VL+7EvXDsbr9VN79HERWw8u5/ScL8xgyVmwFZ9nleVCt359z Q==;
X-CSE-ConnectionGUID: KWR1AsIAQNCihy93mpMXVg==
X-CSE-MsgGUID: VdSd3eVcQfCWgNfSPOzCWw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7497411"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7497411"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 04:43:57 -0800
X-CSE-ConnectionGUID: AsRCkwxCTWWgCtFnyFHSxw==
X-CSE-MsgGUID: tyhvuUxSSQOBjhQUen/ZYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="22333683"
Received: from abityuts-desk1.ger.corp.intel.com ([10.245.244.73])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 04:43:54 -0800
Date: Wed, 30 Dec 2026 14:43:34 +0200 (EET)
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Jani Saarinen <jani.saarinen@intel.com>
cc: linux-sound@vger.kernel.org, Takashi Iwai <tiwai@suse.com>, 
 Jaroslav Kysela <perex@perex.cz>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 intel-gfx@lists.freedesktop.org
Subject: Re: [PATCH] ALSA: hda: intel: Release HSW/BDW display power when
 delayed probe fails
In-Reply-To: <20261229134228.1155669-1-jani.saarinen@intel.com>
Message-ID: <c8be4ac6-aecf-2607-a167-5a6edaf17b80@linux.intel.com>
References: <20261229134228.1155669-1-jani.saarinen@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7 02160 Espoo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, 29 Dec 2026, Jani Saarinen wrote:

> Commit fbaccb1b19c7 ("ALSA: hda: intel: Don't free card in the probe
> work") made azx_probe_work() only disconnect the card when the delayed
> probe fails, leaving the free to azx_remove(). Commit 49cc1269bfaf
> ("ALSA: hda: intel: Release i915 power also when delayed probe fails")

this commit id seems to be wrong, this patch is
0a5550dd94e61852941fb37142f4664ecddef312 in upstream.

> then restored releasing the display power on that path, but only when
> !hda->need_i915_power.
[...]
>  static int azx_probe_continue(struct azx *chip)
>  {
>  	struct hda_intel *hda = container_of(chip, struct hda_intel, chip);
> @@ -2458,6 +2486,8 @@ static int azx_probe_continue(struct azx *chip)
>  	if (err < 0) {
>  		if (hda->vga_switcheroo_registered)
>  			dev_warn(&pci->dev, "GPU sound probed, but not operational: please add a quirk to driver_denylist\n");
> +		if (hda->need_i915_power && HDA_CONTROLLER_IS_HSW(pci))
> +			azx_hsw_release_power_on_probe_error(chip);
>  		return err;
>  	}

Looks ok and test with i915 trybot seems to confirm this is working in 
an actual scenario.

This could in theory be extended to all "need_i915_power" targets, but 
would need separate testing on these targets, so I'm ok to handle 
separately.

Br, Kai
