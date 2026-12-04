Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28507606A334
	for <intel-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 23:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B8qZotUI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A555710ECFA;
	Fri,  4 Dec 2026 23:42:43 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B01F410ECFA
 for <intel-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 23:42:37 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f2373e9b4so176971885a.1
 for <intel-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 15:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796427757; x=1797032557;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=06B9lsEJfQBaAaQRCoWHW+BURxK078Gyf28YEwao9wM=;
 b=B8qZotUIDqDNa0T3S+iMU127E5vFPG6wEbZLdS7wnU1TJ+Jb2SE1sfnAUubcXjVDIr
 7fKeovfF/x7yEuRvjbDsVnTnsqvSfl4SOXQtuS5TnzRXxs8URuXIRARD6MeT937R1du0
 +d3ImUa3moUqB+fjdYRyANB9xlNtUXLyNTObQiT2icPFC2uAsdGrCXw+dKZVc+D5XF6M
 +oJlhGzY/QuqF1FmMkUDWgJXILay52bU6K9Y9K0jfkk8d96wSxkhaqIo9c7aGCnQtjzO
 kTMktuON6lAhm2dCIGL7Mm9SpEDVgpT9DwaAp63E70Mz0+bv4CIyK8gfN4m25RmAD1Nd
 QoqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796427757; x=1797032557;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=06B9lsEJfQBaAaQRCoWHW+BURxK078Gyf28YEwao9wM=;
 b=LliVxXhrC0j4Wke+8DXFnHlJS2ApuXQSFHVB4H5Kt8rFeQJiOSIcFEj9rbB1YBcSUS
 1zqngWZum7+HxgT2EBF7HDQvhDBupfro3uDoBgtPNVuIOUFsIBFiAF3AZNoOanh31Nrl
 F/s0M8oN83bZQ4NDMMrA2Gxuy0nsDkrIfDmNiGT+jWGdfFYqpmGGSEBQjpNH3ll27IgZ
 RhNF4cY3vGlD60f8mqF6y/tpwnq8k//taomaF+Zy36L02kO6xhN23XbJ6xSgxrCIBY30
 jBZ3RmJjRB9UShpX9qDF6JjFxSkYiheNrmyt2k15H+897xlluyM5Ai+DIbdgx/YtPPye
 duAw==
X-Forwarded-Encrypted: i=1;
 AL+hErGpzNB/C0HSdsFCtGPP5zM7qFBlGxcYhIPHsafKZpDRnmKzusSTKTimICnPwwOKnm1s2zRLLqx7qCA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+/Sy8l6Al6lK5a3dS+8MAL+X3KeP5WFitq7fCGNcaSTotQm3b6
 eMHB5FA+Hew+kLKCJKsccwnKHLZutu+P6qG0z+y9sWx2odg6uBEbiM12icI4CFAalU/bnPF6YSJ
 WnNgcXoZUtwkmhw==
X-Received: from qkjb6.prod.google.com ([2002:a05:620a:cc6:b0:94a:58bd:f31a])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:6313:10b0:94a:8337:5cb6 with SMTP id
 af79cd13be357-94a83375f31mr437483685a.45.1796427756606; 
 Fri, 04 Dec 2026 15:42:36 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:35 -0500
In-Reply-To: <20261111160814.21326-9-mwen@igalia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-9-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234235.2132255-1-gildekel@google.com>
Subject: Re: [PATCH v5 08/15] drm/atomic: check if an active colorop has a
 blob if its type requires one
From: Gil Dekel <gildekel@google.com>
To: Melissa Wen <mwen@igalia.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 Uma Shankar <uma.shankar@intel.com>, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Sean Paul <sean@poorly.run>, airlied@gmail.com, 
 simona@ffwll.ch, mripard@kernel.org, tzimmermann@suse.de, 
 maarten.lankhorst@linux.intel.com, alexander.deucher@amd.com, 
 alex.hung@amd.com, aurabindo.pillai@amd.com, christian.koenig@amd.com, 
 harry.wentland@amd.com, sunpeng.li@amd.com, contact@emersion.fr, 
 daniels@collabora.com, sebastian.wick@redhat.com, siqueira@igalia.com, 
 Xaver Hugl <xaver.hugl@gmail.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, kernel-dev@igalia.com, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
 freedreno@lists.freedesktop.org, louis.chauvet@bootlin.com, 
 John Harrison <John.Harrison@igalia.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Melissa,

Enforcing DATA != NULL when !bypass makes sense in core (and by code
inspection looks like it also closes a potential NULL blob->length deref
on amdgpu, though I have not tested AMD). A few comments inline.

> Clarify this in the documentation and reject the atomic commit if
> colorop TYPE requires a DATA but set bypass to false and no blob
> submitted.

Worth briefly noting here that i915 and vkms previously accepted
BYPASS=0 + DATA=0 as pass-through and will now return -EINVAL
(including on a deactivating commit that clears DATA while leaving
BYPASS=0, if this behavior has not changed given the discussion on
patch 06/15).

> Fixes: e5719e7f1900 ("drm/colorop: Add 3x4 CTM type")

Because this patch edits drm_atomic_colorop_check() introduced in 06/15
(which has no Fixes tag), it cannot be cherry-picked to stable on its
own for [1]. Introducing drm_atomic_colorop_check() in this patch first
(before 06/15), or guarding !blob in drivers for stable, would avoid
that dependency.

> +	if (new_colorop_state->colorop->data_property &&
> +	    !new_colorop_state->bypass && !new_colorop_state->data) {
> +		drm_dbg_atomic(new_colorop_state->colorop->dev,
> +			       "[COLOROP:%d:%d] enabled without a DATA blob\n",
> +			       new_colorop_state->colorop->base.id,
> +			       new_colorop_state->colorop->type);
> +		return -EINVAL;
> +	}

Two notes here:
1. As noted on 06/15, returning -EINVAL here also triggers the caller's
   "isn't in an active color pipeline." log in drm_atomic_check_only().
2. __drm_colorop_state_init() initializes bypass = true unconditionally
   even when DRM_COLOROP_FLAG_ALLOW_BYPASS is not set, so a future DATA
   colorop without a BYPASS property would not hit this check. No
   in-tree driver creates one today, so should we either document that
   limitation or handle it (e.g. in __drm_colorop_state_init() or by
   checking !colorop->bypass_property here)?

[1] https://lore.kernel.org/dri-devel/20251115000237.3561250-19-alex.hung@amd.com/

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2

Thanks,
Gil
