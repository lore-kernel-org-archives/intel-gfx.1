Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F174606A69E
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=i5jgDU8O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E27D10F08F;
	Mon, 30 Nov 2026 13:59:18 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B29510E5C7
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 05:59:41 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-385c497bf94so12876497eec.1
 for <intel-gfx@lists.freedesktop.org>; Sun, 29 Nov 2026 21:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=archive.org; s=google; t=1796018381; x=1796623181; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wfuq1+MkUjni4WiwB55lFT85mbNDmNSgRDesqnPLnCg=;
 b=i5jgDU8Oun39ZIBj8WX07tQT6apjdXYRsWq9FmkJRwVqAVuFxuVGgyPO9RIOcVrVlu
 GwEHwt97RIpgTcesCAaXC+rNHMEBKNmy5qcgTPqbs3xlCZ3YrbTS5V592PpH+x6i86YT
 TVNGQ5J3dRv7nhGNKEZ+B8MDSa93DDdJ0OmxRC58qlNLx630Gm26u4ltnu8BcYXSUTHW
 HvEyVgtxfuXi/MMlcuZoXEt8dHAbCztmSdrM03SkYGDEnc73T2AdnBzMGLuXyFY/aCNT
 /GscRzaeT6v4mFw9Pw1OR72JHHHBdcgid/HbgdBX7pPrZmUaaDglqJtUp7n33oqBaQJA
 2Zrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018381; x=1796623181;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wfuq1+MkUjni4WiwB55lFT85mbNDmNSgRDesqnPLnCg=;
 b=t6+Th3iIzJnY6rYZsgDRBLqGb36I7Soru2Mfnf8e82VzWDxAZBAh3jPskw4xyXLosu
 FgBYFLCzvsF268ioBgzZupFEGyPV+7UP9ThLLBgqgq7xB8hRvygYu5PjGRjXZl2EOm++
 q6CCVfp1+d2wZikUfE0l57eIFnnuaoHPi9wEO3g/paWNNoxksaE0RayoWi60XiVxNPOL
 fk3NxakQU+5+Xq/eGzVrelWwvxQbKqUwotOIVoI0A+fKc+yfK0jxYpw1AoVBpLUTf8Wy
 u/Xc1pzGwn9xpJXX9q9tDd5Ucx9EhXs/6Hi1KC2ckUkXeHpSZrbMwBFeMpFwxelaytK7
 Srhw==
X-Forwarded-Encrypted: i=1;
 AL+hErHJAmWJUjwnbC9ZGyzH6sRNAQgSnVkUDCLzGe0uM2H2IVGCvLkS8D2X73SZLDqJAwWRNZeEjOPX4wk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/M90lxTPb2MO0gY3/t7fYv4lE7suPl7SnEyzLFi2iwVHXTutHW
 HkI8g6AD7ZWpGNYZTuFbvvuY35eVpC8W8elti6X5PCON+LjO3mUaIw8T3YX4nhoCzdc=
X-Gm-Gg: AZFdTZfQJT5vIKi3tQjzfRwyB/3+33ueOoGmzYyQ2zTtshb1i/sIwI9Y1eAhi0kAOJz
 tvjvbY70y2VPNd/X/zyB6mrBeEi4k3ni7EXijoG5Jk1hvuiNlNbQusKcbrnjtqVCNP8IvqUTkf/
 nlVSbeCUpTNihXRcKZwYa7OjgFDQwyMEEt7NfWqsS3udThwcCHYnCGBjGG52IE/aVkDQcsbpq/T
 AcpJbudGMS/mtxPL5tTlpFyzT2q0O7SGfCnwlG0860nFhbaCDV05+w6oasYSsHMp4WtC6jnN0ZD
 /vsodtj/8u0ng4rfVb6yUuLMH5gLuXiptQpRx1eVnTZSto4w7Cg6UU0FbeNvg07GXoSwFg2CPhj
 d6NIWGsqw+wtZhdtyBoeNBu/wT+5atNDV5qr/mqN8c3zLop/3ZhAMEERTxSY9yoh6+Ikzk7VBea
 ugMOEMkYi954Fdu70/T9blUFxlmsAFmig32UfLShYlhKOkvVB2OtwkJeHI6DxZvqCQfFC+e1l5/
 Mgcw2GOb5aQDFNbm9XcQt7hdjThREuU7SFoXQhh2+kOqFk8grJoMZPraU9Vy1d1ItW7/urkqaD9
 LECyJZSFMQwe6dNa2eox5jtIwA==
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id
 5a478bee46e88-3856c0d0961mr31903512eec.2.1796018380591; 
 Sun, 29 Nov 2026 21:59:40 -0800 (PST)
Received: from omarchy ([98.47.114.6]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385c6830815sm87498891eec.20.2026.11.29.21.59.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:59:40 -0800 (PST)
From: Raymond Berger <ray.berger@archive.org>
To: aditya.garg@linux.dev
Cc: Lukas Wunner <lukas@wunner.de>, Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Jose Roberto de Souza <jose.souza@intel.com>,
 Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Andre Eikmeyer <dev@deq.rocks>, Yossef Osman <yossef.osman@proton.me>,
 Alexander Fischer <alexander.fischer@kait2en.org>
Subject: Re: [PATCH RESEND] drm/i915/psr: enable PSR on Apple T2 eDP panels
Date: Sun, 29 Nov 2026 21:59:24 -0800
Message-ID: <20261130055924.17083-1-ray.berger@archive.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112165956.61633-1-aditya.garg@linux.dev>
References: <20261112165956.61633-1-aditya.garg@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:58:59 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on a MacBookAir9,1 with 7.2.15 plus the t2linux patches. v4
doesn't apply to 7.2.15, so I tested v3, which differs from v4 only
in using drm_dp_dpcd_writeb() instead of drm_dp_dpcd_write_byte().

The panel enters PSR1, with no visible problems while typing,
scrolling or playing video. Idle on battery, screen on at fixed
brightness, toggling PSR via i915_edp_psr_debug in one boot (60 s
each):

  PSR off: package 1.37 W, PC6 32%, battery draw 5.38 W
  PSR on:  package 1.10 W, PC6 46%, battery draw 5.17 W

On Ville's question about matching on the GPU subsystem IDs instead
of the T2 bridge: here the iGPU is 8086:8a5c, subsystem 106b:020d.

Tested-by: Raymond Berger <ray.berger@archive.org>

I used Claude Opus 5.5 to help run these tests and go through the
logs.
