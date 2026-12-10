Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E205B606A31D
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=efF6dD2y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FAF0112EAF;
	Thu, 10 Dec 2026 20:49:55 +0000 (UTC)
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A1A2112EA3
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:49 +0000 (UTC)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b3b7d66416so2786327b3.3
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935788; x=1797540588;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bDGJ8MpJ1i8asxkLsAAMeHUvR1r3vV4omJysJ0FYXio=;
 b=efF6dD2yZBA6aLuAw1EN1+qznJqAMWJpBNMCcu1DQ0r5z2tL+wMR+4lHkW48z+IQjn
 6h+1Q7MFxywYaTQ6K112d3HTrMhVpcRNgaQGkH8+3vwchXI9bddhqFxoRVk5ot7Xnvf7
 9XDqQ3nBzDkcjrfYPB5HlbRm6ASAlFmwHDBFYDKQ/aySP1qHfCM2YEa6UdWcdNugWnxj
 vmwwMsVNZfuzKa1koJuXGWs/90mZcVULd+RctnjpVsUCOliYqfqGGU67BwsmaVjwNs6i
 cMAPB/RIN8hc9DutSwAu4X5LpSVbHuPcLSZSucM/Xr9bc4Qoqbiy6GR5JUdLk4KJObQ8
 x0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935788; x=1797540588;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bDGJ8MpJ1i8asxkLsAAMeHUvR1r3vV4omJysJ0FYXio=;
 b=vrLJFgR6+Y3lmFi19QMIVTuXCWxtYu4GS/EFvNNd9DRLnavUk9zkvQIbzuF3mjDenp
 cgVjzchtp24hZxYafLex8qtiy/5VqInofR7eqJlN7i74HEmgGorJ2tLpIFLnREDoN7kL
 /DBFHYD+EAoOVsU3DJ0mGCQEmysx4ZW4Z7N6gHqFclFLSVJUVyf/UEeI996IWJCL6GU2
 C3d+AqSLRbrzR1syKCuC+2wiKJGfz0PiHNnjsjr3e8E1Av1mUKtgLtZqex8CbUf94j7a
 xXJOLkpfLDw6Xf4IHW9fXRc/XnjBWIgCZoetMqUOpftK7Fx9JI1piStr8EUUk22viEBP
 OsXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE7sbPIV1W+5HxXLgNoGddB2FTUz4j6dOEL2H35xxkQQtL29YgS9j8gaNZh1/RXmxKNMIhncVP2Wtc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Xz8xWEuMtnwkmfIQcs2mI47jycxZYKqY5jsqiAn6MlET6CUWs
 AwNj1Xq1BlgvFE9T0LwRexzXss9NroqdnBeeIOh+8xdhEelyjLz36o/zYykqJuNUVJd0H0VohF5
 nPSFMJyx1oCiU+w==
X-Received: from yxai7-n1.prod.google.com ([2002:a53:acc7:0:10b0:676:9355:a2e])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:11c1:b0:67c:cd5:f5a3 with SMTP id
 956f58d0204a3-68050134c80mr272150d50.109.1796935787813; 
 Thu, 10 Dec 2026 12:49:47 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:46 -0500
In-Reply-To: <20261210091340.1257377-5-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-5-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204946.1271205-1-gildekel@google.com>
Subject: Re: [PATCH v1 4/8] drm/i915/color: Don't enable plane color stages on
 the NV12 Y plane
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

> @@ -2459,6 +2459,11 @@ void icl_link_nv12_planes(struct intel_plane_state *uv_plane_state,
>  
>  	y_plane_state->ctl |= PLANE_CTL_YUV420_Y_PLANE;
>  
> +	y_plane_state->color_ctl &= ~(PLANE_COLOR_PRE_CSC_GAMMA_ENABLE |
> +				      PLANE_COLOR_PLANE_CSC_ENABLE |
> +				      PLANE_COLOR_POST_CSC_GAMMA_MULTSEG_ENABLE);
> +	y_plane_state->color_ctl |= PLANE_COLOR_PLANE_GAMMA_DISABLE;

Optional nit: PLANE_COLOR_INPUT_CSC_ENABLE (bit 20) from an HDR UV
plane is also copied onto the SDR Y plane where icl_program_input_csc()
never runs; clearing that bit here as well would be consistent.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
