Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA0B606A327
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aA7sAIgj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CB9410F609;
	Mon, 14 Dec 2026 13:33:37 +0000 (UTC)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8CBF10F0E0
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:16:41 +0000 (UTC)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8e8f515955eso1579881b3a.1
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 00:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797236201; x=1797841001; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kaVowuzfZBgVvzf4KglZ6nhYO8uPvq3Xo580qYcja2U=;
 b=aA7sAIgj/Iw1KhJIQbSXusTJ3xKhTJa9NtG11nOZieAM3her1q/2sjOP65vUSscd2L
 0hZPan9l4wcW67Ikep/IL/DSPcOfjluQ3vYpwO05xxY1+LnuC4sIxxcF0Nxv3JbtBrd1
 vgvJgNwtCXgrNPfUqWRfGBSMj2b9yIjqh2QF7N40+7WR7EfWXN/AhHkoqmbn0XikX1PE
 GDyr6DRQeB71GXMNO4valsJZym3E1X6yq7r4KoDoSs76tUABw4H1/wHkxojMtrzHq6y2
 Gn6b9kkxfp+4jIu+2UbPzl/OoDa7j8smB6KpCVagMGnefeGwyeLDkZvtFCjopw1ql8kn
 vp4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797236201; x=1797841001;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kaVowuzfZBgVvzf4KglZ6nhYO8uPvq3Xo580qYcja2U=;
 b=leEkws/ZeycuiyfLvsVRiNuqWNHml+wKj93+JN3QhlkPpbeAOuQZbHLiXIHWo8rsia
 rvidusDIBrD9DHaMG0cBja45u6zJrxEk5zfOCIZbEr48y+C1mcAWAN04DL9dGVf878RR
 pGriCxmpjkyk+ngZB0sS3lfmGhmYi60cKDPlYExBPM00+1BSvlhxeVkTyaaQ3Q49HxGp
 3hTVqlyWE6LbbZU7mwPQPZINkcW6JRN8CJXM8c8B81dgtBfwKKXricUtrAtSxWFDeiCD
 a5qg2kXwTo2uxjzI22d5HwaTiP/RO7lfOXDKsKo/LZreSEFo9RSDQkTeCimEL3lPmunt
 /qPQ==
X-Gm-Message-State: AB4q+uHam/mVjhJtZDm0CfoD538tTLySOAp6NZvw4f/kJks1hl7S0MkJ
 Pcn/HIz1Oi6Vam05igfr/IcEZBqLa/a8SWPSIx06MrYMtttKEIlYX5kN7+sAGyID0/pketTLa+u
 u4ouQkDQ=
X-Gm-Gg: AZFdTZeQI4oxCOJYtYrHIx8i31YYtnGYFH/Glak6InwuOIOxVKtpSQTZatOyzqwwIds
 ZGbU43K9aGeWRKSB3XP7BrHO+Vw0lpVuvO6yxy+v7WIjNMq3NuiRyPmYYA4RM+iyc20Jy+Oahhd
 N8WE1PnDyQQxeGTrOg/ojL4hkZ+aEWSCZ/phARkPwkPhb8vzc+c9vebCe0hTzfMYdasYKr9Is7m
 /OxOrCNqaIqWDnBzqOz9kv3mRIqwF85KK/kFEztiAu7LIaNJgJB399kWgOtWMHT9el9eRSOoh7n
 6HtX1cOizlHkPY1RrZBIKsmUn+Dk+vzESGbtsmGLYtMS6/GHf6D/LOPEBXqd0/jyjX1N8iOAz2W
 FQKdyDdwQUZ/Y0FbOssq8ak8ShyglEfRLTgFX32woqJ7jbvJsGQ7Jo+tWkinFRtPzKNTBJnHQWn
 GLSmcinyeriecBE8NHyRd1G3mbdBI6dyXlLZvfpYibeEjdFzwhSGscSKEbED8lCa4sGF54fN3OJ
 HCkWe5jY6qksCKd56ILBVmZPeQQXTUgPUDirL8h2cgCgAwUawz4ZyjY/3CbtFc8T8065xJPma5V
 Bu8XvWgWVPYIZ6kQ3KosfeiWl3pAuLHrrn02nLNJPv0sTBCthqVUhLjllOIcMrOw
X-Received: by 2002:a05:6a00:ba02:b0:8e0:bb65:66fc with SMTP id
 d2e1a72fcca58-8e981d21482mr4122933b3a.4.1797236201148; 
 Mon, 14 Dec 2026 00:16:41 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4574d6dbsm2956478b3a.55.2026.12.14.00.16.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 00:16:40 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH v4 0/2] drm: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Mon, 14 Dec 2026 16:16:29 +0800
Message-Id: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:33:31 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some eDP panels expose several fixed modes of the same resolution with
different refresh rates while the EDID preferred timing is not the
highest refresh rate one. Anchoring the pipe on the low refresh rate
clock family turns every refresh rate switch into a full modeset with a
visible flicker, also after resume.

Patch 1 adds an EDID quirk that promotes the highest refresh rate mode
of the preferred mode's resolution to be the preferred mode. Patch 2
anchors the VRR pipe of quirked panels on the highest refresh rate
fixed mode, so seamless switches stay on the same pixel clock family.

Changes in v4:
- Update the quirk panel IDs to the production panels (CSOT
  MNE007DX1-3, CSOT MNE007QB5-2, TMA TM140ADXY03), and adjust the
  MNE007QB5-2 entry comment: its EDID preferred timing is already the
  highest refresh rate one, the entry only drives the i915 anchor.
- Fix an unused variable warning in intel_panel_fixed_mode_vrr_highest().

cengjianeng (2):
  drm/edid: prefer the highest vrefresh native mode for adaptive sync
    panels
  drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

 drivers/gpu/drm/drm_edid.c                 | 166 +++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_panel.c | 151 ++++++++++++++++++-
 include/drm/drm_edid.h                     |   8 +
 3 files changed, 322 insertions(+), 3 deletions(-)

-- 
2.34.1

