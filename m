Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF1F606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 17:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8lxl1cs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FC0910E294;
	Tue, 15 Dec 2026 17:46:38 +0000 (UTC)
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com
 [209.85.217.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D274F10ED6A
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 17:46:31 +0000 (UTC)
Received: by mail-vs1-f54.google.com with SMTP id
 ada2fe7eead31-7777fa8f1ccso337084137.3
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797356790; x=1797961590; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QZHCJOwYFxIITe5S8oWYAWk7HDxfnHgNOlNEe3MHQNc=;
 b=U8lxl1csHdFEKt81ImxRCyxaKh932SJPgita+E7lIjuVm2JKbxg4PLECQGHCVqcoVb
 ssNDHZowcf5Krws/ZjjATH5VF1iD5JdYEYux3l+Vo7Fy3d6L+P32UvN9dmHHFN8C6fG/
 uc6EWvA4pmH5MmkAkpIp1qIXGuNhArRV1sM+T3xpLvi5pkdMIugp4ltoG0E2l9EbcRhD
 vvz/BFWeFK/BkpfDEtcFbQzW8YOLfk0/zAQcjtoVkFkzp0kRyp2TVpRBUgIqTdccdqEG
 wddQyv9OK5QT2xQsKDQxXTCklJlE2w0NmaOpmVfe8hDqBoowYlxpAecczaWR3clX8Yd1
 NPBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797356790; x=1797961590;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QZHCJOwYFxIITe5S8oWYAWk7HDxfnHgNOlNEe3MHQNc=;
 b=PN4PgGR9uXuSEU3unHk+CJGMmFxEYEk8dERUv9bztqiHWUBkOKYDeliOzNw4FWtTor
 BM2AnzxENUMYPeFIi9pJXJDnZSaQryg/2wlN68q1Fvkz6/1fYHU+tyAPi+mElcrmvq0L
 RaV5tpvD2Sm6dRKH2yKJahU/4oYmYvkwgLD+/QwATdUaKdf9vg7oSjmfPOZm3VSWCmBR
 Jc1M8ohRSa7zkpIGE30+j2lUbcD4M/g7vg8Zl0tygUFyQMLxDJyfkakrC1fFqpqwdYeg
 lkyjpMgsrdSCKRf5d/Ml86/JdRpiu/TnZbNLzr93xdGsEO6et4UhtoG+Mfb0vp4g89Bz
 FV+A==
X-Gm-Message-State: AB4q+uFI745vwMAAT/OzfECWkVU9QUtMIO+RraNcmOF4z5PtwMTiqClO
 QR4JhsMDH3+UK7XbtdyUMsYU6p2wTtyVZW7IqbeIFtLlm5qbbR2uyK2m
X-Gm-Gg: AZFdTZfpbA3YmFtSdHCapSCk7Nx5dGnW4VjvJ6XeGZO+OjZbOQIWS9zktl+vonHDcPy
 V/lOFbi/tilsfKXXiod3A75Ms39qVVzKFE0GuIkY6Q942JFFZLrSqAzxgDw2ZszHcl2wfmMxyNK
 vMx3b7yY3SKrmFtFPThAANuf83l7aax8s4EI7BP5WqI9qgPaCBdcUm/sb/U6GQXSmYbnwwj/nVV
 g3vXfVvh3aSfymgiHMWoDK6ESBa1tAq8e14nC7An4wQgsVYyYtpxy9c/FQ31D+oRwKkP2RvThbb
 d2D2IJ2KfU7b5jS4dxtKdZZEK0OGskcBGC3mxVSYAczJGB4mMVCDw54Jn96hvf9FsZowXOAhNyd
 JVqSG8Ozd8SiR8FT+Pf7UjWSBWheyxU5tHslCRiv5s4hyI5ZIx8O7V0C5PIHQNuUzThKzGrNViv
 d5UYrE8XFOAV52czFVlNZp2M0LUEpmyzmeZKigJWUWvpl3VWRGnMthIjcePvWYAEEQojYW3PYSo
 GuLwFvmlWE9anv5hV9yKNXLLx8XfUDg2dlOYIl6lfJPBerCYBy0vyEDIUNe95tlaOKGulB/TT7L
 YRhc71IXfUjkrGVirtzKz+QFybddl8h6WsDKDDhXQ5etm//fE5MxqaOzO0lddFoZvN9NocXLxbG
 pq3RcBdGA7CkNemsL2vNymnafyeh9o4R3Jxl5HSWf1gzzYarsDZxDilgrPSux1DFk3K/QCxdYB8
 KSUWzyEA==
X-Received: by 2002:a05:6102:3e94:b0:7db:1778:fb53 with SMTP id
 ada2fe7eead31-7dbd035ef8amr166996137.32.1797356790409; 
 Tue, 15 Dec 2026 09:46:30 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92426a68c57sm15417706d6.44.2026.12.15.09.46.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:46:29 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 jani.nikula@linux.intel.com, chaitanya.kumar.borah@intel.com,
 ankit.k.nautiyal@intel.com
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 12:46:28 -0500
Message-ID: <20261215174628.1854680-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayFrF5p8OV8gA8cB@intel.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
 <ayFrF5p8OV8gA8cB@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

On Tue, Dec 15, 2026 at 06:30:15PM +0200, Ville Syrjälä wrote:
> The video DIPs may not be double buffered, and the transmission
> line (and/or double buffer update point if the DIP is double
> buffered) may be different for each DIP. Live updates of the
> DIPs might therefore result in corrupted infoframes being sent
> out.

True, the patch doesn't make the update atomic. Disabling the DIP before
writing it doesn't tell us whether a transmission is still in progress,
and if the enable bit is double buffered, the disable may never take
effect. The HDR infoframe that is already rewritten on fastsets has the
same problem, but this patch does make it wider.

> To make this sort of stuff actually safe we'd need to figure out
> the double buffer behavior and transmission line of each DIP, and
> then come up with a way to make sure the update is atomic.
> Unfortunately that stuff isn't really documented for older hardware
> so this would potentially require some amount of reverse
> engineering.

Maybe we can start with something narrower. gamescope setting "content
type" to Game only changes the ITC and CN fields of the AVI infoframe,
which stays enabled. The ACM PRM (Vol 12, p. 304) says:

    HDR (GMP) metadata, VSC and AVI are double buffered.
    Most recent update at DB point will be used by HW.

On p. 287, the same volume gives the rising edge of the delayed vblank
as the double-buffer update point. If the whole AVI infoframe latches at
that point and is sent after it, then rewriting its data in the vblank
evasion critical section (without clearing its enable bit) would latch
it together with the pipe registers. But the PRM doesn't say which
update point AVI uses, or on which line it is sent, and I have no HDMI
analyzer to measure either. Do you know whether AVI latches at the
delayed vblank on display 13 (DG2, and Alder Lake-N, which is what I
tested), or at the undelayed one as M/N and TRANS_VTOTAL do, and whether
it is sent after that point?

My reply to Sashiko on patch 1 was too categorical about this: it said
that the DIPs go out a line or two after vsync, but the comment in
intel_vrr_use_optimized_guardband() only says that many HDMI infoframes
do.

On p. 307, the normal DIP write sequence waits one vsync and disables
the DIP before writing it. The MMIO sequence for dynamic DIPs only
writes the data, but says to "Wait to be outside the VBlank region".
Which sequence applies to an enabled AVI infoframe? The vblank evasion
doesn't keep the writes out of the vblank: a commit that the evasion
delays can write at the start of the vblank.

If the AVI timing can be confirmed on some platforms, would you be open
to a v2 that only allows changes to an enabled AVI infoframe as fastsets
on those platforms? It would program the whole AVI infoframe and keep
the state check against the hardware. Changes to the enable bits, SPD,
the vendor infoframe or GCP would still need a full modeset, including
the first commit after boot on my machine. Would a separate patch that
stops rewriting the HDR infoframe when its data doesn't change also be
useful?
