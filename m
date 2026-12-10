Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B3C606A31D
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SD+lSNek
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 452AF112E9C;
	Thu, 10 Dec 2026 20:49:59 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1391112EAA
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:50 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f2c0e6653so33934185a.1
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935790; x=1797540590;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lddnmPdmiOYjaAuBWWtb1DaiwySxnI0TT4fwoHAi8rg=;
 b=SD+lSNek/gjERkxshlUd8/auuSgmfsSz5LGZUOjJYd2VLIxsV8NanrMCt8hCxpak4g
 V1XQX5JitTChGJx8ZYlhLb+iw8uYX+w4jm2HYI5JNVg0QqTSA6h5hgyji4QHPfuT1Tpi
 e63K1/FOC1e2WJ+YktoNCBH55YnzfHs+exELJJ2USqeG0YSc5puG/DkE+RvOrsrq8Ie3
 pa0ef7jCD+TSZ/IHyfn94FOJUeW0sV+ukk+FGeDF14lmSLfCWcVoOe43ajwOw/apwBrh
 vw3qHVeVruYwQruaWyD7Nq9/q4dt7ttEd8b8jHJ5sXuLjvO49zhNClOCtMjIQFbYZUsm
 Ks5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935790; x=1797540590;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lddnmPdmiOYjaAuBWWtb1DaiwySxnI0TT4fwoHAi8rg=;
 b=TGIB1ohPBLwtETBAObrpUsnL1BlmZkdhRQyereQ7gdr+uYaiLvle2DYBmWhqRiDVsy
 5GZyKTrCp9N0Fa/5CMsxw8MdutyYejjFjzLdAjIe2dsIKdI5BO00KqC26HI2xYgTYDt3
 V0k17zV41CJsjLql4L2TfI/nIeynWEL9DAhkPdElQyavCqve5qXsiWHKTbRudqu5caey
 5MLOe8sun4x8lisss9YwdNkCyOAiwVNCvB7M/naRL9CM5sXWMY0mv7dsLNUouxFbBDAj
 MrqqPK4gijXeLuMZ2fp1QfJFGpJg5gYS85GwfSv2BIOOeRCepJMWyZrzmULB0NfjSQmU
 Pr+w==
X-Forwarded-Encrypted: i=1;
 AL+hErECo8krUySEKUuKnyJWNDmYAXSn9IiK5P87cCu6Y5GvXbcQod9+djsV5/CU2qiIWNi+R8ySPmOI6V4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+uLQPcGrWCLeBhKKys/LgY9nd3iCcIIakX/MVLD5Z5Ezi1/00H
 hkQIbZHj4++qvGZc2hpXbVJMgMXuQmH8AOuU0a+srolH3wwK1NSyYAL0NRWGljD/CM7OtxvZ3CN
 edkVSIU3fcL8Nig==
X-Received: from qkcg16-n2.prod.google.com
 ([2002:a05:620a:a8d0:20b0:93f:2ede:1069])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:7082:b0:947:8344:17a7 with SMTP id
 af79cd13be357-94ae6aa8037mr40178185a.11.1796935789574; 
 Thu, 10 Dec 2026 12:49:49 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:48 -0500
In-Reply-To: <20261210091340.1257377-6-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-6-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204948.1271539-1-gildekel@google.com>
Subject: Re: [PATCH v1 5/8] drm/i915/color: Copy plane color_mgmt_changed to
 joiner secondary planes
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

> @@ -1007,6 +1007,9 @@ static int plane_atomic_check(struct intel_atomic_state *state,
>  					  new_primary_crtc_plane_state,
>  					  crtc);
>  
> +	new_plane_state->uapi.color_mgmt_changed =
> +		new_primary_crtc_plane_state->uapi.color_mgmt_changed;

Separate follow-up note for joiner secondary planes:
intel_color_load_3dlut() and intel_color_plane_commit_arm() read
plane_state->uapi.crtc (NULL on joiner secondary planes instead of
hw.crtc), and glk_plane_color_ctl_input_csc() checks the secondary
plane's own uapi.color_pipeline (also NULL).

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
