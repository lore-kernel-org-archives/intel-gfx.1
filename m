Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE6C606A33E
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 12:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWDKL/KS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 120C410FC65;
	Wed,  9 Dec 2026 12:51:53 +0000 (UTC)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93DC011205F
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:36:28 +0000 (UTC)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so412438b3a.2
 for <intel-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 01:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796808988; x=1797413788; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U4/ZghlXJ6hF5rI9HwpTY6KS+hFHQPTZYLLpEzZxv1Y=;
 b=TWDKL/KSfg5Ip2elkjP44DmDTmU/DpLRJqYzAXr5dFvDnwpbjE6SIiVjj2lKAr1fTb
 GTPAZtk+2ROFYjlwukiJt0RnHri1PDITd6DQrV53DjL33rxqz0LwokzOaMchrABFGEIt
 //jKwSFXk2Vf5oEGwbpqisEeKvrfb3OlU1V5ZCdlRa4qXuQ5oqcaa4M4u6E2dCplzO4u
 zyMjSslYAWub4ZZaoe7/iNdJ/lwkOGPJVMn+2s7BT+N9E3S7Plh7X8DdvAuAKUSwzNWT
 nAQ7JsH/fAVGZdMrVDpuq10oYaOwdqh/egZtvqsBzMHw4OKPWNVfVxlYXqo8YneD4GfS
 UGNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796808988; x=1797413788;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U4/ZghlXJ6hF5rI9HwpTY6KS+hFHQPTZYLLpEzZxv1Y=;
 b=JUoXKZ3G0862dmYuUCqQRIbPs3FuxvSOOFfYqyyrZVDwxbN+DWbM2bq1Ebgp7xuDAJ
 s0V8BOc9e4vgEfFiFuJ/BDcRL17xAKtba8XrvvNxG4zil5Qb+XIQGjMbyiLozQTtzYLm
 UP2e0F51ze3oi1kgd5cuYjf5VcZj4T3WgICod7cTeEjIPM3bNWvmhihZmjE2pxzlNV32
 dguK9o9WmDc69/svhuxOmjc5T+hyGK8vZ9kCxHctd60sXAoOQgQ4Ww6f7mNOKT6DLOg3
 5yF/FIO7Fe7DpDl8Hx6fGj+V8/JuSApIpnJJUNnepbCuGQfhpmBAsXgygrF1yoCYe9wg
 IWAw==
X-Forwarded-Encrypted: i=1;
 AL+hErGr1GO7oKEYQNleAwTz0EAME5piqfRbObXm+6Repvuy7DYe1g0vg2lDtFocYjeKv7ntgt8jDnz/C6k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHX++SLwZE0I1JznP9NmfwTfJ5UiQz+8854ORliQPDwRpYRpmLa
 kig3eiMWN45z2WjnEr0ba6Fv57SPt2c2ZOaPtQeZgWnhKxB83/qSadGy7c/DkZCucvY=
X-Gm-Gg: AZFdTZfrDkcz2yWZqs7R7+z57PMr/tX6W3lwa7axq8M7QPXaGXKPTIZWEuhmKB6Rd26
 ziulS1ZqJ1CzrO0EqEGyU9yP4tUYUGbbwOL1lEbVlQfC+M887Tbsant7iiVmoJyfyvQNPNi7qqo
 49K//lDH+Bco5xwyNdmXr8TQgqVdDXLOcGFw0xeqErv9U2Cekpi9MDbdGkYtFG6rumkVW96UMze
 9UKSImhULCLRGhMMy39vcr20t1wRewPo1GHKwGf87xh3X+AeqIopwxg7QwxSI0PDk0SaBLzP7oa
 2FmJQruxAhK2fGK6f/84WopcjJqIWwvHeo77fcq1mk+ER4UFjwEUL8w5ZDZY1bZhc00b5Nq13MR
 CI2lsw9mWGC3IS3YrxPI/btsd8CYuASHt8B8bmdKG/x1H120UlKbFZjfzPVtWVl1aXEGkxO79HB
 JZByJOuWWgjS7U0RkhIapxJi05naN+qsVQRsqmnmWNb6y1yhtn2r9wGsCAlPHhnEat3+jdJrpxd
 Q6tEGpBBQ8SrDZViC7cc11WfTGqioLcpbQ6/sz6eR718nVPby32EV9CMkFjGWMZQDpNFau9Wm6b
 cn1X58jiDSr+w4p1BTf2w+/pKcos9JM3XEyjuOuz6F8uAJ+3TtLx91LPtzZ9RVM=
X-Received: by 2002:a17:90b:4b8b:b0:3b5:29e:11b4 with SMTP id
 98e67ed59e1d1-3b86f33b648mr2598569a91.44.1796808987859; 
 Wed, 09 Dec 2026 01:36:27 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b881ff9fc8sm1593003a91.0.2026.12.09.01.36.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:36:27 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, dri-misc@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v3 0/2] drm/edid,
 drm/i915: anchor VRR on the highest vrefresh mode of an adaptive sync
 panel
Date: Wed,  9 Dec 2026 17:36:09 +0800
Message-Id: <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:51:46 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>

Some eDP panels advertise the same native resolution at several refresh
rates and mark the lowest one as the preferred timing. The pipe then has
to be anchored on the low refresh rate clock family, and because VRR can
only stretch the vblank down, every seamless switch to the high refresh
rate becomes a full modeset with a link retrain, visible as a blink.

v3 splits the fix in two patches:

- drm/edid adds a quirk that promotes the highest refresh rate mode of
  the preferred mode's resolution to be the preferred mode, so the
  driver already gets a usable anchor from mode probing.

- drm/i915 anchors the pipe on the highest refresh rate fixed mode when
  the pipe is enabled, gated on the same quirk.

This replaces the single i915-only patch sent earlier. Compared to it:

- The anchor no longer changes intel_panel_fixed_mode_vrr() selection
  unconditionally when vrr_ref_mode is NULL. Closest-vrefresh selection,
  and with it the lower clock fixed modes for power saving, is kept on
  every other path. The anchor is applied at a single point, only when
  crtc_state->hw.enable is set, and only for quirked connectors that
  report at least two fixed modes of the same resolution inside the VRR
  range.

- The resolution comparison that made every panel fitter scaled mode
  fall through is gone. The anchor candidate is validated with
  intel_panel_mode_valid() and must still map to itself.

- DisplayID handling is added, since DisplayID can provide the preferred
  mode both before and after the base EDID block.

On the preferred mode being "removed": the fixup is scoped to the quirk
and only moves DRM_MODE_TYPE_PREFERRED between modes of the same
resolution, so the preferred mode concept is unchanged for every other
panel.

Fastboot: the refresh rate programmed by firmware could not be read back
on these panels. Entering from fastboot to the desktop does not produce a
blink, which is what the mismatched case looks like on these panels,
since every switch to the high refresh rate clock family becomes a full
modeset with a link retrain.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-1,
CSOT MNE007QB5-1 and TMA TM140ADXY02: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>

cengjianeng (2):
  drm/edid: prefer the highest vrefresh native mode for adaptive sync
    panels
  drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

 drivers/gpu/drm/drm_edid.c                 | 166 +++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_panel.c | 152 ++++++++++++++++++-
 include/drm/drm_edid.h                     |   8 +
 3 files changed, 323 insertions(+), 3 deletions(-)

-- 
2.34.1

