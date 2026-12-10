Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CB2606A31A
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bnxlnhM8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34E21112E97;
	Thu, 10 Dec 2026 20:49:52 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED00C112E9C
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:45 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923c287b30eso4690876d6.1
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935785; x=1797540585;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UAsER78HidkJQJAl7M1+xJUGbLzAj6y8mv9fS28Aa1c=;
 b=bnxlnhM8Ebs75ncFVB3xgYv9Wtt2xnP0mCzlociJhkUvS9O9zw2gPAWaFFV6lN9MW0
 QOY96UzmVAuig7jALfNKv5tWP5vlbaHr5isNu2hTnPyon11zEfZG1xM2dq9+IRQpgtCv
 earppLnpYEbyotHx6HHA+d9TVaK60yyEoHlstzbwnShxa+gxD+92WzQazSgIPRf3zzZ9
 RkcA+VTmbV2me974+wBGbGlebdTsMn6ZUritN11kPTEc0McM0Aycqh/wa1hReh86jhf1
 GFU0rGe8ErJAcHhyFPakcc2VdV4dJ2LgRbu3EnJNGzLN8no6s7Y9E7salazW/7EZLTiJ
 jrVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935785; x=1797540585;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UAsER78HidkJQJAl7M1+xJUGbLzAj6y8mv9fS28Aa1c=;
 b=l21fEUXjUUk6Rg8SrOKoqnvC30x6xpk4/tls16qtGb8KeYhUvim8FDK1fYZFkf4/ZV
 Uxe8/oD6HtJUeSCpKQG1htC7YLEHG6TgugNT4XYnKC4HFaDvrHFoZB+TM//COsR9Az6J
 1LLMMKho3DoF427W1ydvTvaSa4iQDwzvsYnuyW7Deh84iBzv7UuohQJR4zzP2yeaG7KP
 UGKGssxBToT3lUKuPbq3/EPqKlsqqxI6awvAliL7/B6Cyv2OxKykO4KCEniiIlxi1wif
 YWkzB+ykJNSO4hYFtl2EuniiFQVRoEAiZsugk4tzE4HDCJ99fK2Jj93oSF33qaGcsQJU
 WCAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFY0qCvFfrtYfjXqosA7rz7kgkqoS+1f2dS53d6NpYyxCfcJhR/y/kdbC0yT96nthw2xFw+I+Hf7nI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+V2/cbrQl4Kh5wAhV8r1/M6nd0XOoMtISVJ0AaHKg8g1mM7aZ7
 UJrTljWbB/4/Jv5U8AmESKGwqsZmu36BiOR51/jJR1icoF6O4eJuveSKRjTmRwwNUqQ49+CY4s1
 PI4gTzYK9QWWbZw==
X-Received: from qkcbb2-n1.prod.google.com
 ([2002:a05:620a:6e82:10b0:945:fedd:e5df])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:45a5:b0:949:bed0:b895 with SMTP id
 af79cd13be357-94ae6f0b917mr33180285a.72.1796935784649; 
 Thu, 10 Dec 2026 12:49:44 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:43 -0500
In-Reply-To: <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204943.1270699-1-gildekel@google.com>
Subject: Re: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into the
 atomic state
From: Gil Dekel <gildekel@google.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>, 
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Vidya Srinivas <vidya.srinivas@intel.com>, 
 Khaled Almahallawy <khaled.almahallawy@intel.com>,
 Sasha McIntosh <sashamcintosh@google.com>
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

> Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
> Cc: stable@vger.kernel.org # v7.1+

For stable backporting, it may help to note the two colorop core
prerequisites: commit 0d9710aeb695 ("drm/colorop: Preserve bypass
value in duplicate_state()") [1] and commit 235b333e2878
("drm/colorop: Fix blob property reference tracking in state") [2].

> @@ -994,6 +995,13 @@ static int plane_atomic_check(struct intel_atomic_state *state,
>  					   old_primary_crtc_plane_state,
>  					   new_primary_crtc_plane_state);
>  
> +	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
> +		ret = drm_atomic_add_affected_colorops(&state->base,
> +						       new_primary_crtc_plane_state->uapi.plane);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	intel_plane_copy_uapi_to_hw_state(state,
>  					  new_plane_state,
>  					  new_primary_crtc_plane_state,

Optional nit: since all colorops for the plane are now guaranteed to be
in the atomic state, intel_plane_color_copy_uapi_to_hw_state() can
switch its nested for_each_new_colorop_in_state() loop to a direct O(1)
drm_atomic_get_new_colorop_state() lookup.

Reviewed-by: Gil Dekel <gildekel@google.com>

[1] https://lore.kernel.org/all/20260310113238.3495981-2-chaitanya.kumar.borah@intel.com/
[2] https://lore.kernel.org/all/20260312204145.829714-1-harry.wentland@amd.com/

Assisted-by: Gemini, Claude
