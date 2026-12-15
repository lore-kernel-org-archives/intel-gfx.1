Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA00606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 04:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO//5hrS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F0C210E365;
	Tue, 15 Dec 2026 04:28:48 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CF4210FB62
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 01:27:31 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-55eb0cae896so1175131cf.3
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797298050; x=1797902850; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qMOCX+TuBvfV9brd+MPJ6urbX3B/4bVJP9qJkV5/x2s=;
 b=OO//5hrSJB+dYraDbygMIU575KXiiwdBIJl9gjPPThvqNT1rWJQqLMJAs/6c2TaRAl
 chRzxTceQB/HNiwda0mmB0ouRDT60tsb7Iwmv8+62yiRVIh/j6yIsyClMnzMvd8+cO5r
 CXtjHvjMeZbL05PBabWoRkdjXUKWEOQi19JmXTtEHbbkU7y1ssADlX4+lsIrs/nh+IFj
 FpSZ4VcG1Ok3oXHMvZeAnBL5Wold8q+gyYecQQgmzUXUXpDgszKwHNQjJDqTIDfJ3bON
 P5J6ysFsxfWopMh0T+QoxIR4E1V134Ew1r96HRekvPPJ/y1/IfI5iFELkgtK4NYJJVhd
 4umw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298050; x=1797902850;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qMOCX+TuBvfV9brd+MPJ6urbX3B/4bVJP9qJkV5/x2s=;
 b=mdV9H34AtyUreDl97DFBegbp6CYWdRY73sFKpu/KlSdkHHxc1V8B+yIdL/xyeV3UuS
 iXmzrLUwDPJNlcoOSJV4LAEhisdS8BW6UZMAyT9Iz+jZLP5tQ58trt62rCEU89Qe81KV
 mvYUXGlHMru13S7T8cL9P92nyfpLcNta+OpP2THV77Na1i9UvWru3KtL+eRqQ/UibAC5
 WV+K/0L9Oj2hO1KFoCVUcKAu31a0TpC445wQDu1yA8XVLC9C75BBJST+zZbKVUE7hVG2
 DoFWFNQqLGynBKy3iXOFk5Yuj1fpzVFV1LtWdCZ45wi/+TvtyMPFAp5V3Y9atz/S+tx8
 qdDQ==
X-Gm-Message-State: APuU4Z/Xx96zj5P+WM+LCae5oiZYhuVas+DuThJyrsDDAiTquTkGnuOv
 YnMI4YClrv7kkWI3QMt4dAYTvxAgddzzMpLtGY8ZgePMCBPbELfjtM1YIuDsQPouxDU=
X-Gm-Gg: AZFdTZcqc0e9j4XhCjwIOn7xXofqxGF6lQz5wM6s91qmsOggxJiAkB5ThjOyVtjtCf0
 W3PS0YL0j/KgLxBSSsw2teqbepQwMykZgz8Z1qe8PPljRI+Tqysx7XkRpwXRxTunZncA8gDvD+w
 wBgXL7t769SlbCLPminMoHoDcsp5hw4hnD1pv2h8jbIDlHIa38NMIlph7KV7JBeV/baLa5iW25H
 kPKByBtUBHNk5sUQhq9GlytoPuaiIzrmfajBIEEtvwGair78pysHW1MM/vgC9WJvqaenP39xlfP
 lq5G40XoenzSvaUHdyMODRmtd3FYQ3PImGsSu2yULh+itFH6TdzM5YMX7WtlwV73EFQFbLCg87e
 FMvPN1OQ+cZ7F+4N3ZE5pMSdAXEjRGHAWXK3lAjCY3Ppncs1Fe6cZlSc4yBf5opbpTGzYAJ4oK6
 PGjFbDVLH7pJFzcmnvdMk7pFMSjZlFlmii/6NNqwgKGECJfoNc0Zc0D50I76lMShlMPsg1py057
 yfvM8bJkMQaIp3HB6VYC1LCmiWvWf3vBa44nhjOmUGy3HN9vy47PX584IMNNHXi1ZWS265UzFXm
 7QVYqq7SCDkOyR7H/wNrbhBnEiOOyZmDO84HylUOScetKHf9uNf4GutMi4DIfuE3frxa1Oj7Gvn
 ebDSg75vs5bElU/UPEWz/F9PmuImBGqyMX1iqxQGovcwC9yFgF1zMvh3f/d3/Ig==
X-Received: by 2002:a05:620a:4411:b0:94c:9729:98e8 with SMTP id
 af79cd13be357-94c972998fdmr879872085a.77.1797298049807; 
 Mon, 14 Dec 2026 17:27:29 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cad73065fsm55183485a.21.2026.12.14.17.27.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:27:29 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 ville.syrjala@linux.intel.com, jani.nikula@linux.intel.com,
 chaitanya.kumar.borah@intel.com, ankit.k.nautiyal@intel.com
Subject: [PATCH 0/3] drm/i915/hdmi: Allow fastset for infoframe changes
Date: Mon, 14 Dec 2026 20:27:24 -0500
Message-ID: <20261215012727.785000-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 04:28:40 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On HDMI, any change in the GCP packet or the AVI, SPD or vendor
infoframe forces a full modeset. On some sinks, such as the HDMI LCD
controller board of the Alder Lake-N (N100) mini PC that I hit this
on, every full modeset blanks the picture for up to 2.6 s. Two cases
caused one:

- The first commit after boot. The firmware sends only the AVI
  infoframe (infoframes.enable 0x10), while i915 also sends GCP and SPD
  (0x31), and the AVI infoframes differ in scan mode, active aspect and
  RGB quantization range:

    firmware                              i915
    scan mode: No Data                    scan mode: Underscan
    active aspect: 14:9 Top               active aspect: Same as Picture
    quantization range: Default           quantization range: Full

- gamescope setting the "content type" connector property to "Game",
  which changes only the content type and IT content fields of AVI.

The full boot log (drm.debug=0xe, unpatched 7.3.8), EDID and VBT are in
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18095

The transcoder can send new infoframes without a modeset, so this
series programs the change instead. Nothing is left unprogrammed, and
the post-commit state checker still compares all the infoframes with
the hardware.

On DDI platforms at 8 bpc, this also makes the first HDMI commit after
boot a fastset whenever the rest of the state matches, as it can already
be on DP. It used to be a full modeset almost always, since firmware
rarely sends the GCP and SPD that i915 does.

1: write the fastset infoframes in the vblank evasion critical section,
   next to intel_pipe_fastset(), rather than from update_pipe(), which
   runs outside it [1]. On its own, this moves the existing rewrite of
   the HDR infoframe.
2: AVI, SPD and vendor infoframes. This also makes fastsets of "content
   type", "aspect ratio", "Colorspace" and "Broadcast RGB" changes. The
   HDR infoframe is now only rewritten when its data changes, so a
   fastset that changes no infoframe doesn't touch the DIPs.
3: GCP, only at 8 bpc: VIDEO_DIP_CTL restricts turning the GCP DIP on
   and off with TRANS_DDI_FUNC_CTL enabled at other depths.

Tested on the Alder Lake-N (display 13, HDMI, 8 bpc) with this series
on drm-tip, with i915 and with xe (xe.force_probe=46d1):

- Boot: the first commit after boot, from the firmware's infoframes
  (0x10) to i915's (0x31), is a fastset.
- gamescope's first commit, which sets "content type" to "Game", is a
  fastset.
- Atomic commits without DRM_MODE_ATOMIC_ALLOW_MODESET that change only
  "content type" (Graphics, Game, Cinema), "aspect ratio" (16:9,
  Automatic), "Broadcast RGB" (Limited 16:235, Full, Automatic) or
  "Colorspace" (opRGB, BT2020_RGB, Default) succeed.
- The vendor infoframe turned on and off by such commits, after
  overriding the EDID with one that sets HDMI_Video_present and
  reprobing, then removing the override (infoframes.enable 0x31 -> 0x71
  -> 0x31).

No state checker mismatch or warning in any of them (drm.debug=0x04).
With CONFIG_DRM_I915_DEBUG_VBLANK_EVADE, the longest update under
vblank evasion was 16.8 us for the boot commit (GCP, AVI and SPD
written) and 9.3 us for the property commits, with either driver.
Without the series, the first two cases are full modesets.

Not tested: other bpc, other display versions (HSW-TGL, or Xe2+ where
some DIPs are double buffered in the transcoder clock domain), and a
CONFIG_PROVE_LOCKING kernel, where each MMIO access is slower.

This series was written with an AI coding assistant (Claude Code,
Claude Opus 5.5): the code, the commit messages and the test tools. I
reviewed it and tested it on my hardware as described above.

[1] https://lore.kernel.org/intel-gfx/awBw3DlWwFrl16Vw@intel.com/

Alexandre Bury (3):
  drm/i915/hdmi: Write the fastset infoframes under vblank evasion
  drm/i915/hdmi: Allow fastset for AVI, SPD and vendor infoframe changes
  drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc

 drivers/gpu/drm/i915/display/intel_ddi.c     |  11 --
 drivers/gpu/drm/i915/display/intel_display.c |  28 +++-
 drivers/gpu/drm/i915/display/intel_hdmi.c    | 166 +++++++++++++++++--
 drivers/gpu/drm/i915/display/intel_hdmi.h    |   7 +-
 4 files changed, 177 insertions(+), 35 deletions(-)


base-commit: 2adb902e67553993bad547b974bdb8c868554055
-- 
2.56.1

