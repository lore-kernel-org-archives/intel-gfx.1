Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7852606A32D
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 13:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QgF1+lVU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6079E1121FB;
	Wed,  2 Dec 2026 13:51:03 +0000 (UTC)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B74AD11207B
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 12:35:30 +0000 (UTC)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f01f296937so97300645ad.3
 for <intel-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 04:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796214930; x=1796819730; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DDrwaBwXQifPQUxgMqpHyVQamvqgKcX5EOe00GB8+sM=;
 b=QgF1+lVUEI7e32QCtI+3tFKKh07u/RtkJ1Ewk6P0IkRpl185B2vnWhwL5ZEe377aj1
 qsAB428ycdMHu9HYU0BJNe1zcI/kJ0hYod9r7vlJ+z1jsyn/It1eo8gJRQ8mSJ7DLhWE
 nfvjfU4Dn2jiVzZt2gN5xgcrO2HEWxYYDn4RcyWoLqDzoOkTW+JVwgWwdQZ9n2Di6JPT
 ggFJw6+wYn2m6eiKKxMpgNvveC6H7X3uWm7BPYu6XnK8atil0Jmg9ENVmCK/DUETClCd
 0zpkoyB7E+Ui26t6VcubNTuZUJK5sBbqW8b0QeVlQPYJXynWraxUSw7KC7PRY9ddFLOh
 Sxpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796214930; x=1796819730;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DDrwaBwXQifPQUxgMqpHyVQamvqgKcX5EOe00GB8+sM=;
 b=NRfrSCfOO7VPFf6B0o9LId0m+nQHX2bBTpBcbgDI31nJlOpi9SF737B9R/9/veSd8T
 5C8fuqx2cRWuH7w7zdPy8qkCVcEj38sshVUaCVYza9JP/RFryq5ydkM3wLRNxwF/jYTN
 IdVBx8bSFscyeUZlcIAEKTkgOEGjFNZVWCQCuE4wdn7+Qv48jcEQ9WACcNt9zSWR+8Gl
 XB6R+nx2R2jkfu70gwfDCKP+H3HyLbIgp/KhKoIYt10eHWpGJwB4nUORfQX0hvWnE7hp
 H4BfAeR6ViGzWCZo1M+C23IOGiy7StHZHI6Q2ea/aWL00TnDmg3OldMRKqguHXsxMG6x
 yPCA==
X-Gm-Message-State: APuU4Z8z/QeFNNO+/vubpGkXXXfPsNBh9PdqVxSQoud1Airzuuiz+hQM
 Gne7bP/r/yLMVS79frhHHViAlUaEHxdwlp5huSK/erVnjlNE4hhcy8HDK7pk4EGiK22qRtrUxy9
 fQStc
X-Gm-Gg: AZFdTZcmnsqL4PCFiHGL4Iks5VNrc/v4rq634Rla419cjeoICjhWfdXrKL23FBqkMI/
 MYWaoUwbqOT1z9mdE30ad5sLCFOh41ydkCfrwKvpTvC9EbA9k67uOuHqsoxlAWJe1o8wSmtpCbh
 Gm0R51GaoKTj2Nb8schUrO3xb5SlMjcs3Afe3OVnnypnCihD3526+wtiBW2TGZiiUZNppEktEg5
 jDqS2+CFBOC0myl1OcD2kERj+GADNl4NDC0jAmTGshUtCRobTgzL6wJ68yWV4TyNyTbrP89gAcm
 6xDEB9CnsxtZ/ec/lkXBbd78kq0vDDJ0wnqBxITyl1c17TAyyB2mVleQrwrGu1Y6gTY1FNQ0LTy
 0Ev9ticHwuTSSUheR379E7hSxpl2yM0Dri2jN97gv1VX4PrxYwReo9MeZ7EA1L+T7KzqrRJuiv3
 BxUXokIONL21mS3RdFbjN7ODXcmU7TloFs5xoby3MhUqrtpViAfGCe2rI1TnKyEbN1YVvD7sxZp
 7PHAgNpgeep37sCAD8Mn82/YC+mzte6IXmkrnAh2+Cz2Ui2vxzdrmSnfVFKvRqVmWHEfKO8zsGB
 Ozf1SO1D0qAnjdPfVYMskeeerRelMEBUqXELL1WB2TM0ykwyWdvPhu3iyW8musY=
X-Received: by 2002:a17:902:ec8a:b0:2ef:e25e:e13c with SMTP id
 d9443c01a7336-2f03efb015amr443922425ad.5.1796214930213; 
 Wed, 02 Dec 2026 04:35:30 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f15663fsm200500925ad.76.2026.12.02.04.35.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:35:29 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: jani.nikula@linux.intel.com, rodrigo.vivi@intel.com,
 joonas.lahtinen@linux.intel.com, tursulin@ursulin.net, airlied@gmail.com,
 simona@ffwll.ch, linux-kernel@vger.kernel.org,
 Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH] drm/i915/panel: anchor to highest vrefresh fixed mode without
 a VRR reference
Date: Wed,  2 Dec 2026 20:35:23 +0800
Message-Id: <20261202123523.1181723-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:51:02 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>

intel_panel_fixed_mode_vrr() picks the fixed mode whose vrefresh is
closest to the requested one. When the pipe is newly enabled, or when a
seamless update has no compatible reference mode, there is no
vrr_ref_mode to constrain the choice, and the closest-vrefresh pick
happens to select a fixed mode from a different pixel clock family on
panels with non-VRR-compatible fixed modes. The pipe is then anchored on
that lower clock family.

Since VRR can only extend the vblank to lower the effective refresh
rate, a later seamless switch to a higher vrefresh cannot be done from
that anchor: the pixel clock differs, so the switch requires a full
modeset and the panel blinks.

Instead, when there is no vrr_ref_mode, anchor on the highest vrefresh
fixed mode of the requested resolution, so that every lower refresh rate
stays in the same clock family and can be reached by stretching the
vblank. The seamless switch to the higher refresh rate then no longer
needs a full modeset.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..3a6ed5c5a8d8 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -115,6 +115,27 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
+		/*
+		 * Without a vrr_ref_mode (pipe newly enabled, or a seamless
+		 * update without a compatible reference) always anchor at the
+		 * highest vrefresh mode of the requested resolution. VRR can
+		 * only stretch the vblank down, so picking the closest mode
+		 * would anchor the pipe to a lower clock family, and a
+		 * subsequent seamless switch to a higher vrefresh would need a
+		 * full modeset and blink the panel.
+		 */
+		if (!vrr_ref_mode) {
+			if (fixed_mode->hdisplay != mode->hdisplay ||
+			    fixed_mode->vdisplay != mode->vdisplay)
+				continue;
+
+			if (!best_mode || fixed_mode_vrefresh >
+			    drm_mode_vrefresh(best_mode))
+				best_mode = fixed_mode;
+
+			continue;
+		}
+
 		if (is_best_fixed_mode(connector, vrefresh,
 				       fixed_mode_vrefresh, best_mode))
 			best_mode = fixed_mode;
-- 
2.34.1

