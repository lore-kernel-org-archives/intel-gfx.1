Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC28606A324
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 17:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AOZy9xye
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17C0310EE10;
	Wed, 16 Dec 2026 17:30:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4102410EE10
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 17:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797442245; x=1828978245;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=EMpjtEvZ87fiyY0Y9DKZHCl6ZMr0C37+I2m3iV0DFms=;
 b=AOZy9xyeRO2IL9kVNDiM4zoalnEgIT27kzXCYX2ZLhU9mL4KQ+0G42sC
 TuwrlwRo2pvAAzQbvVaQg51qZBgxsJO4TxoVJCPtqr/7M5GCVd31vaP/M
 mUs63xBgv/+yYx61nIQG6AiAI9uAM64cd7kQw9kdGyypKwUMvv5PXmmPD
 iwr5iLg7MMtq8N55nWclCeKYnTmGMwEr0NOREwrU6u3I+HLxK8YkebvDE
 Meg7YBbluVTrln4+zppOPHg/WAkqcJuKgVB6LUN0a46QpTUZBbJEwHDIe
 God/I6UZZDSln4kXyT+89ehNXbLfLytH7AQLGdtAYCeOVCCR6C51f7/dG Q==;
X-CSE-ConnectionGUID: ujIqPSO/Q62yyon7w4AL/Q==
X-CSE-MsgGUID: F3uGr83xTYmOUSStxh8txw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6438442"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6438442"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 09:30:45 -0800
X-CSE-ConnectionGUID: JoXGLGTnR7qHLMVPV19wog==
X-CSE-MsgGUID: vjG0waPVS3yrbzjbL81QJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17323744"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.111])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 09:30:43 -0800
Date: Wed, 16 Dec 2026 19:30:39 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, stable@vger.kernel.org,
 Mateusz =?utf-8?Q?Jo=C5=84czyk?= <mat.jonczyk@o2.pl>,
 "Barry K. Nathan" <barryn@pobox.com>, Holger Raschke <hraschke@freenet.de>
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
Message-ID: <ayLKv028VucPISRv@intel.com>
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
 <d5a051ce65e11e1f993e2870719bdefeae212591@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d5a051ce65e11e1f993e2870719bdefeae212591@intel.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:05:13PM +0200, Jani Nikula wrote:
> On Mon, 07 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> > From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> >
> > Apparently most (all?) SKL/derivative systems come back from
> > S3 with DPLL0 enabled and locked but without the override bit
> > being set.
> >
> > Suppress the WARN for the missing override bit but proceed to
> > sanitize DPLL0 to make sure it's in a state we want. During
> > boot the GOP does set the override bit correctly, so the
> > sanitization doesn't kick in there.
> >
> > So far this behavior has been observed on HP 17-by0001nw,
> > Dell Latitude 7480/7490, Lenovo ThinkPad T14 Gen 1, and
> > NUC7i5BNH.
> >
> > v2: Only suppress the WARN, not the sanitization
> >
> > Cc: stable@vger.kernel.org
> > Reported-by: Mateusz Jończyk <mat.jonczyk@o2.pl>
> > Reported-by: Barry K. Nathan <barryn@pobox.com>
> > Reported-by: Holger Raschke <hraschke@freenet.de>
> > Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17997
> > Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization")
> > Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Acked-by: Jani Nikula <jani.nikula@intel.com>

Pushed to drm-intel-next. Thanks everyone.

> 
> > ---
> > I decided that since this only happens during S3 resume that it's
> > probably better to keep the sanitization and just skip the WARN.
> >
> > It also looks like this might be how it works on all SKL/derivative
> > systems. In addition to the already reported machines I dug up a
> > few KBLs locally and also saw the problem there. Sadly someone has
> > removed all suspend tests from the CI BAT runs so we're not
> > catching any of this in CI :(
> >
> >  drivers/gpu/drm/i915/display/intel_cdclk.c | 16 ++++++++++++----
> >  1 file changed, 12 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_cdclk.c b/drivers/gpu/drm/i915/display/intel_cdclk.c
> > index 5d50f0e3b0df..9e969ac9c7fc 100644
> > --- a/drivers/gpu/drm/i915/display/intel_cdclk.c
> > +++ b/drivers/gpu/drm/i915/display/intel_cdclk.c
> > @@ -1020,12 +1020,20 @@ static void skl_dpll0_update(struct intel_display *display,
> >  	val = intel_de_read(display, DPLL_CTRL1);
> >  
> >  	if (drm_WARN_ON(display->drm,
> > -			(val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
> > -				DPLL_CTRL1_SSC(SKL_DPLL0) |
> > -				DPLL_CTRL1_OVERRIDE(SKL_DPLL0))) !=
> > -			DPLL_CTRL1_OVERRIDE(SKL_DPLL0)))
> > +			val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
> > +			       DPLL_CTRL1_SSC(SKL_DPLL0))))
> >  		return;
> >  
> > +	/*
> > +	 * On most (all?) systems DPLL0 gets enabled without
> > +	 * DPLL_CTRL1_OVERRIDE being set during S3 resume.
> > +	 * Don't WARN about a DPLL_CTRL1_OVERRIDE mismatch.
> > +	 */
> > +	if ((val & DPLL_CTRL1_OVERRIDE(SKL_DPLL0)) == 0) {
> > +		drm_dbg_kms(display->drm, "DPLL0 override bit not set\n");
> > +		return;
> > +	}
> > +
> >  	switch (val & DPLL_CTRL1_LINK_RATE_MASK(SKL_DPLL0)) {
> >  	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_810, SKL_DPLL0):
> >  	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_1350, SKL_DPLL0):
> 
> -- 
> Jani Nikula, Intel

-- 
Ville Syrjälä
Intel
