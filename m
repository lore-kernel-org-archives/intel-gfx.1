Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AAA606A31F
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 04:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtvETIUE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E487610E027;
	Tue, 15 Dec 2026 04:28:41 +0000 (UTC)
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com
 [209.85.222.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 653A310ED14
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 01:27:32 +0000 (UTC)
Received: by mail-qk1-f181.google.com with SMTP id
 af79cd13be357-93f2f2edb19so22322585a.0
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797298051; x=1797902851; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TV2VnvyNo/Fg8r0DyIXUy90cTl6O9LH5TY4y+MqLzK0=;
 b=UtvETIUEIbFf7I0CGgSYo5uE0B4LY1s3VL+AEAJzcbtDWnVHEvbJcsoe8iZ+qbnpRT
 wMqSqUL+RR0d+aw87Z4GSLMdH7Bolt+5svOSlEKekCVmJqQdlXDXaz9rFYXfXCBYY50z
 Y+hLqM6ukee0FPC5Ox0YUVlCvPD/Mt88/vNTTTW/ju/0+t0Xr8ZtJjdUd8CZ6Whxc7Uk
 /OoPSI67MqhtF6xP6ESabYHPIHYgubyv0N8TPb4tkOVTee0tDtnsympHrdrPd9YwrxsX
 Fq2ZuwdKev0bgrc4Wvgw5e0sKaq/zTFkftI+UdxOaWKVldb2bHFvfOxtz3hXVF/++5t1
 Oejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298051; x=1797902851;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TV2VnvyNo/Fg8r0DyIXUy90cTl6O9LH5TY4y+MqLzK0=;
 b=wW4/M37ZkH/5jeZM/rOQyxH35dNxTXrPQ7WAsC7QQDMYXHU3Rs4nWzzstEf2jQGe4t
 vDffAwun4qXJ5peItBCgn+YHRfNZyDgXynu1OKwqiYPeADacKflW+42fOszqTOYv+uI/
 PpVp5HRbi5KtS9W8FklXSxfFs8N5/zt9rqk9tS9BfHafeKKlyieY4uL8XmR8Z2Jopt4N
 LoTmYUqLOZYLAYZV+YvaOgAgbkA01+/89JgQ3vcsPWQSQKW6gx+WuucYDGdoJYiRSJU0
 BbArb2Dktys73LiRnKP0Ct59OsehHsfWCnmgIyu9MlEiUsqQbHD3aY8klsZ16+dEe4J6
 BHRg==
X-Gm-Message-State: APuU4Z+6rS3Jze5XnPk5ykcGeFHsI7RxmJSgnf+AYRUR0kEBXeArVXFu
 Bik1Y9ilwkjFUAAqHuGgR2EYMs+SiyuCyiZ8Ewo7Jyp9SYzf1OeiA6yKb3KM4sBUSF0=
X-Gm-Gg: AZFdTZeutTZbC35XJM+gooyUFbIRAWvo4qljDQ5VEOoe6np1hJzCZ+We22kpi3rU0EV
 by3F2TPqXLT5G0813C1tvbTq9oxycP+//HW9DUroD8HmFdVMWK/eAyMgw8u14B9wTvfvS1oO02U
 AwJvG7BwOVKiR0LvisQSSrcduqY2mmYNJ1yapuDYO85PUIpUg5dn0Z3871NG0E9ZYIGRNRTGn9P
 dbo0JktmMqV6+mNZk+K/yP57frt3Tgm1rRktpdkv5R/O1j/fZw+5mBgfDTHPAnFlFnGgl9TaqnE
 2dQLZTijOReqzT50Zp2yk+W99bV//KLzDxuZOQZIheuRicAxDhl5Von6GutRN8WnDyO2hKbdn2J
 Yfbp76lBXtlmrSE1TKgKTw6CTxeP/B+CT//06C/c8I3BkHjhXA8iJyab/bKq19xI+C4g2Sgg9zq
 LqcYbJhxeWI3wQRzbIX4ZHGfL4PWgUcCPc/tGR0Vv52zJQRE2RAz0JhEBKrpqWhc/ZU2DhL4bE+
 pfdZVfqnRTEb3WKZ0CstgnhXqn+L21Gtu4q9JQ9Ct03u95B36ECZ/9OwqdWNADmZiI92tC7CopC
 eJ4MY0t5SYl1LvY2qvXkBwPSnHI3YoF5oFUoqe9YbqoBIb4QLwh2ZMaqf26h9V9JCTRqOhJP4JU
 yfdkRVRJa0r22x5BfzFMsjZ/3MNfGt65uBejhN9mLPk4hXeZAhjXS7hU7W4Nl
X-Received: by 2002:a05:620a:5e06:b0:93f:1e3c:4a31 with SMTP id
 af79cd13be357-94caeab9915mr102590685a.61.1797298051204; 
 Mon, 14 Dec 2026 17:27:31 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cad73065fsm55183485a.21.2026.12.14.17.27.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:27:30 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 ville.syrjala@linux.intel.com, jani.nikula@linux.intel.com,
 chaitanya.kumar.borah@intel.com, ankit.k.nautiyal@intel.com
Subject: [PATCH 1/3] drm/i915/hdmi: Write the fastset infoframes under vblank
 evasion
Date: Mon, 14 Dec 2026 20:27:25 -0500
Message-ID: <20261215012727.785000-2-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215012727.785000-1-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a fastset, intel_hdmi_fastset_infoframes() rewrites the HDR (DRM)
infoframe from the encoder's update_pipe() hook, which runs before the
vblank evasion critical section. Many DIPs aren't double buffered, so
the new infoframe can be sent a frame before the rest of the commit
latches: the vblank evasion that follows may wait past a vblank, and
anything that waits in update_pipe(), such as an HDCP enable, can delay
the rest by more.

Call it from commit_pipe_pre_planes() instead, next to
intel_pipe_fastset(), so that the infoframes are written in the same
critical section as the pipe registers of the fastset, with no vblank
in between. The HDR infoframe is now rewritten
after the HDCP update rather than before it, with interrupts off.
Fastsets are always MMIO commits, and the rewrite is about 15 MMIO
accesses that don't wait. The DP infoframes and SDPs are still written
from update_pipe().

This prepares for letting a fastset change other HDMI infoframes.

Link: https://lore.kernel.org/intel-gfx/awBw3DlWwFrl16Vw@intel.com/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Alexandre Bury <alexandre.bury@gmail.com>
---
 drivers/gpu/drm/i915/display/intel_ddi.c     | 11 -------
 drivers/gpu/drm/i915/display/intel_display.c |  4 ++-
 drivers/gpu/drm/i915/display/intel_hdmi.c    | 34 +++++++++++++++++++-
 drivers/gpu/drm/i915/display/intel_hdmi.h    |  6 ++--
 4 files changed, 39 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index 25e8dedd1..5ef41e12a 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -3656,13 +3656,6 @@ static void intel_ddi_update_pipe_dp(struct intel_atomic_state *state,
 	drm_connector_update_privacy_screen(conn_state);
 }
 
-static void intel_ddi_update_pipe_hdmi(struct intel_encoder *encoder,
-				       const struct intel_crtc_state *crtc_state,
-				       const struct drm_connector_state *conn_state)
-{
-	intel_hdmi_fastset_infoframes(encoder, crtc_state, conn_state);
-}
-
 void intel_ddi_update_pipe(struct intel_atomic_state *state,
 			   struct intel_encoder *encoder,
 			   const struct intel_crtc_state *crtc_state,
@@ -3674,10 +3667,6 @@ void intel_ddi_update_pipe(struct intel_atomic_state *state,
 		intel_ddi_update_pipe_dp(state, encoder, crtc_state,
 					 conn_state);
 
-	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_HDMI))
-		intel_ddi_update_pipe_hdmi(encoder, crtc_state,
-					   conn_state);
-
 	intel_hdcp_update_pipe(state, encoder, crtc_state, conn_state);
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633..008c593aa 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -6914,8 +6914,10 @@ static void commit_pipe_pre_planes(struct intel_atomic_state *state,
 		if (DISPLAY_VER(display) >= 9 || display->platform.broadwell)
 			bdw_set_pipe_misc(NULL, new_crtc_state);
 
-		if (intel_crtc_needs_fastset(new_crtc_state))
+		if (intel_crtc_needs_fastset(new_crtc_state)) {
 			intel_pipe_fastset(old_crtc_state, new_crtc_state);
+			intel_hdmi_fastset_infoframes(state, crtc);
+		}
 	}
 
 	intel_psr2_program_trans_man_trk_ctl(NULL, new_crtc_state);
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
index 26aafaaa0..f98d574a9 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -1237,7 +1237,7 @@ static void vlv_set_infoframes(struct intel_encoder *encoder,
 			      &crtc_state->infoframes.hdmi);
 }
 
-void intel_hdmi_fastset_infoframes(struct intel_encoder *encoder,
+static void hsw_fastset_infoframes(struct intel_encoder *encoder,
 				   const struct intel_crtc_state *crtc_state,
 				   const struct drm_connector_state *conn_state)
 {
@@ -1261,6 +1261,38 @@ void intel_hdmi_fastset_infoframes(struct intel_encoder *encoder,
 			      &crtc_state->infoframes.drm);
 }
 
+/**
+ * intel_hdmi_fastset_infoframes - update the infoframes of a live transcoder
+ * @state: the atomic state of the fastset
+ * @crtc: the CRTC
+ *
+ * Rewrites the HDR (DRM) infoframe of the HDMI output of @crtc. Called in the
+ * vblank evasion critical section, so that no vblank falls between the
+ * infoframe writes and the pipe register writes of the fastset.
+ */
+void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
+				   struct intel_crtc *crtc)
+{
+	struct intel_display *display = to_intel_display(state);
+	const struct intel_crtc_state *crtc_state =
+		intel_atomic_get_new_crtc_state(state, crtc);
+	const struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	int i;
+
+	if (!HAS_DDI(display) ||
+	    !intel_crtc_has_type(crtc_state, INTEL_OUTPUT_HDMI))
+		return;
+
+	for_each_new_connector_in_state(&state->base, connector, conn_state, i) {
+		if (conn_state->crtc != &crtc->base)
+			continue;
+
+		hsw_fastset_infoframes(to_intel_encoder(conn_state->best_encoder),
+				       crtc_state, conn_state);
+	}
+}
+
 static void hsw_set_infoframes(struct intel_encoder *encoder,
 			       bool enable,
 			       const struct intel_crtc_state *crtc_state,
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.h b/drivers/gpu/drm/i915/display/intel_hdmi.h
index 2abea7b8e..f94a1fcf0 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.h
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.h
@@ -17,6 +17,7 @@ struct drm_display_mode;
 struct drm_encoder;
 struct intel_atomic_state;
 struct intel_connector;
+struct intel_crtc;
 struct intel_crtc_state;
 struct intel_digital_port;
 struct intel_encoder;
@@ -44,9 +45,8 @@ u32 intel_hdmi_infoframes_enabled(struct intel_encoder *encoder,
 u32 intel_hdmi_infoframe_enable(unsigned int type);
 void intel_hdmi_read_gcp_infoframe(struct intel_encoder *encoder,
 				   struct intel_crtc_state *crtc_state);
-void intel_hdmi_fastset_infoframes(struct intel_encoder *encoder,
-				   const struct intel_crtc_state *crtc_state,
-				   const struct drm_connector_state *conn_state);
+void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
+				   struct intel_crtc *crtc);
 void intel_read_infoframe(struct intel_encoder *encoder,
 			  const struct intel_crtc_state *crtc_state,
 			  enum hdmi_infoframe_type type,
-- 
2.56.1

