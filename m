Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C587606A329
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7noMMLG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 209D9112037;
	Tue, 15 Dec 2026 15:25:49 +0000 (UTC)
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com
 [209.85.219.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF9A6112039
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:25:42 +0000 (UTC)
Received: by mail-qv1-f42.google.com with SMTP id
 6a1803df08f44-923e8a3a857so7882116d6.3
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 07:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797348342; x=1797953142; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mcjXwgfW8OcseI8fNQDoAc/t09K0Tnzgrz3w2n7AZKw=;
 b=w7noMMLGz197ALrAVG1WiyjRXR4WYV7LuHR3393eSLFIACDqeFORoPaDft74oMd09l
 por65K3qkr2rsPFVaGGUSDJAkBfAZZmJZJeMuTD2ncpa8eGWH+iycXo+6U6qynNYg3Bt
 c0BVIVtylZfrXXnWe6DISwQY+XAPGPF7vkMQF7E4p905vjw+2AWCiuec58lIZmyx81Q5
 oGISRjdX/DupEP45PtrhUsXPX/idZUipmEP3BstNSbl5prLJW3hKhLfxNF/Yb8UIWtmB
 u6kGboCurIoIzN12gN06fPxOzxaCs7nF/vjYSlAl4WQobpGbF5V+1CUqo1OwWh0fNWgT
 eZnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348342; x=1797953142;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mcjXwgfW8OcseI8fNQDoAc/t09K0Tnzgrz3w2n7AZKw=;
 b=WfJ9DjzAT911HGSH2U7UB47GxRXK4llmuLAr3Jw/KRYp6c3gh5JQQtB0v2QIqLdwSY
 NL22HwrqejOOOQjIELPZ10YtEe9uesC0T/Mvhrak37xEjOng8Z0pczn/pKOUoDWgK/5A
 bljUkVzX7BO7RoXp6SwuJGTLRs9EbGT8UtZnBaCi2tyIDsY28vCE0REF5yJoP6b7f4AJ
 p9sRBuDq4TXYnKT+BrIzyZcPJ6aM5dLcjeDk/TV0CgiYMxnV665Sa1zVwQtL80liwdVK
 MfTy0Wle6RNTHRU5flUp4/gOMHWDP1UvrNA9bDO1dbuvtmVBBhldGhjLC3icmvqZLnsS
 k5dQ==
X-Gm-Message-State: AB4q+uFBFuM6XcXVnOK6QqW7elLt+4Fc7K2YiurO2KYsoPdIB5UA4Ue2
 UEtyISgkEzLodizWDo6AEklX1XE9vIXswGcEZjvtJvik3nE927gA5644RIaVhB4XFL8=
X-Gm-Gg: AZFdTZfNt9lx8mI5vVdFE1Y/jcShiUHHAkY0bCLq4VYSHbdQzEmAAtoXl75khUHpGOZ
 o5udiL8A9nnlabhxA0Ufy+NTs4vHAs+UdUY5Rd5CMVM7YSmjUkQ/bpbp6MSKkbJBM/lMlDVysSk
 FyPbj2qp+P/qeTLuEDoicMPHIjaZKi7Yl27E54qBH6WKZdWnRhRF+4d5kNp/6qnhk/Dum5aBrOu
 56LQqdtpHNOyNm2ZOmdXZoKYsA2gIOYVffKIBJSd2e1tBCrTdKBkJBM/n5U4giL6MkJtztfJCYV
 udg136ZCgd2T/ai2bR16Cc+9rdkot/6C0ZAoCygm5f6H/U3+v+YPrcG4MjBEPS/CgKLJwHJVaob
 /GMAPMvNCqJROc5J6G6CEJ4nU+UUruwiypk1zFIcKjMrjn9KbGZl8wNdC8uzh1MnwMjy5rf99HT
 Tv/8oVyeJmiIE3SUJ2HygA1mlR8k9CBuVgVMx78x976KwSHzzP3O7/L+ud6/m10+FQ+6buYq7ZS
 TUoKLa0PCsuMt6w7PKOljEp1tiZ8l9sV1LRELApiXDt81CMJHtwEGvWgVybURDdXjdMoZ+7tl/E
 2NbZnTEjfwZlOIpIkCGvFlISyaoBpVg9lzemkmvc4Xnt+lbxECkiyQ+F75SMdO2Fx07KZAQ/yMn
 3VezCbMjCzhZzBmBOHWHDtuHyDaviQqREyWMSUgATlBGCgeqYaAZIB56q1QeAinwN5K2Qauxj32
 p3yIkt9IU=
X-Received: by 2002:a05:620a:4142:b0:949:7774:9824 with SMTP id
 af79cd13be357-94b0018f709mr1783589785a.9.1797348341578; 
 Tue, 15 Dec 2026 07:25:41 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:25:41 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 1/3] drm/i915/hdmi: Write the fastset infoframes under
 vblank evasion
Date: Tue, 15 Dec 2026 10:25:37 -0500
Message-ID: <20261215152539.1736889-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269991@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-2-alexandre.bury@gmail.com>
 <sashiko-outbox-269991@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does vblank evasion actually keep non-double-buffered HDMI DIP writes
> synchronized with the double-buffered pipe registers?

Not entirely, where the DIP data isn't double buffered. The pipe
registers latch at the start of vblank, and the DIPs go out a line or
two after vsync. A commit whose critical section starts between the two
misses the latch, but its infoframe writes still make this frame's
DIPs, so the new infoframe goes out one frame before the rest of the
commit. With the mode that I tested (1024x600 at 60 Hz: vblank at line
600, vsync at 603, 26.7 us per line), that is a commit that reaches the
evasion between lines ~596 and ~604: those that arrive in the evasion
window (596-599) normally resume at line 600. Before this patch the HDR
infoframe was written before the evasion, so it could go out early in
more cases, and more than one frame early.

I don't know if this happens on the machine that I tested (Alder Lake-N,
display 13). The ACM PRM, also display 13, marks the DIP data registers
and the VIDEO_DIP_CTL enable bits as double buffered (Vol 2c), and says
"HDR (GMP) metadata, VSC and AVI are double buffered. Most recent update
at DB point will be used by HW" (Vol 12). Vol 12 gives the delayed
vblank as the double-buffer update point, so if that applies to the
DIPs, they latch with the rest of the commit. In the TGL and DG1 PRMs,
the DIP data registers are plain R/W.

For the older platforms, the TGL PRM (Vol 12) gives a sequence for
"MMIO programming of dynamic DIPs" that starts with "Wait to be outside
the VBlank region". Should a fastset that writes DIPs on those platforms
also avoid the vblank?

On a torn infoframe: the same section says "Partial DIPs are never sent
out while the port is enabled. Disabling the DIP at the same time it is
being transferred will result in the DIP being completed before the
function is disabled", and that a DIP enabled when it would have been
sent goes out on the following frame. It doesn't say whether rewriting
the data during the transfer is safe, so I can only say that the driver
disables the DIP before writing it. Where the data is double buffered,
the hardware takes the data at the update point, so it shouldn't tear.

> Should this include:
>   Fixes: 82ab75c4520c ("drm/i915/display: Allow fastset for change in HDR infoframe")

I left it out, since the patch narrows the window but doesn't close it.
I can add it if you prefer.
