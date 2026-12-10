Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59A7606A31A
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W5savpkD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44CF510EDD6;
	Thu, 10 Dec 2026 20:49:55 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EDF5112EA0
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:47 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f33438950so41444985a.1
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935786; x=1797540586;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=n3L6avxBIrLvjmwRcVzbvOcWV58bDDwzrB/n9EVPxGg=;
 b=W5savpkDMSqFTCIH8xe2l5elZDjLWdNeiHN4idbYtK6xRWiO94pUi0Uav2NDE6HOXP
 pHHTxdST5jMrJz8jrHtbR3FJnN+qxqyyXvH2tDB2NoA5JK5/07eRxvaKOS3tT5ACyp7G
 YU1fFWzyp3C42gYl9GoQK88ujACTOfrOP9Uo4ybSkIdncd1F3QWXN+y0WBkurLInyJ3I
 6YrpFZDhlFBcic30Sm3LIP6UKXHlKIwea3qvwjRwB5QLIDXHPtu/xVJXYl3S4vsuiErb
 p6gG29PMOi2DgH+D3igxAhBPLuak1WnpzQDw52oCGqxz8nTPNbKB54vr2JQR+ny4LlQc
 ZF5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935786; x=1797540586;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n3L6avxBIrLvjmwRcVzbvOcWV58bDDwzrB/n9EVPxGg=;
 b=ldihbK8XPc9a5mGHZoN6QS2bV2+/RHfyVtj9D5qROwKKshG5+lc/RkdoFL78Ka5odf
 SZx9/NzUvtDO4OuGnSQjpzUQ2AfFM3OntGcXCow1QLWgWy9P70uuB+GZswT065bC1fPi
 FeEcCKT1niTa2Hqef8u6vKMwxjkYtLAzXWgk+qHQrRl8AncAu6IkjNsiL3yh8UOtUCvo
 ccny6wr2SQ0RIcHJESbGeKJT8RTYz7mlmBT32LLT5yji3oawV2ECFLQxGxYVpcSOY6PM
 BV8mttEQym42X2tt+kmrcEf6dJ3D6tEX7o+8a0uqgOBZTled0CRyMB34dj7ztz7KLAkp
 haEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF0CXfG511xZzo0HyrY0x/7f2aAB0f0vbsqdlTu8X6RYb2fxeW6FT22OwctsXzyZn/Y6cnYC1GeHh8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Y7jA0I/bekLnGsnBypxZwKQsdR89ay1kKGySO2r8kmsYT/e5X
 7uyVaHobMr/4v6QfBTu77zvwVICVHGJLz5hxJjpsiwiWw2jeraBV+5iWl4wF5WZ9oAJaIR6BMCb
 MkA+8SCa4OEskzg==
X-Received: from qkgl18.prod.google.com ([2002:ae9:f012:0:b0:949:511b:1cc])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:3196:b0:949:ba12:58e3 with SMTP id
 af79cd13be357-94ae6f30aadmr32419985a.80.1796935786046; 
 Thu, 10 Dec 2026 12:49:46 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:45 -0500
In-Reply-To: <20261210091340.1257377-4-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-4-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204945.1270907-1-gildekel@google.com>
Subject: Re: [PATCH v1 3/8] drm/i915/color:
 s/plane_color_changed/need_plane_color_dsb_space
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

> Not every plane color change needs the extra space, e.g. the fixed
> matrix CSC only changes bits in a register that is written anyway, so
> the flag tracks only the color blobs.

Minor commit-message nit: on HDR planes, the fixed-matrix CSC also
writes 12 PLANE_INPUT_CSC_* registers via icl_program_input_csc() on
every update (still well within the default 1024-cmd DSB budget), so
"only changes bits in a register that is written anyway" applies to SDR
planes specifically.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
