Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAC2606A33E
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 12:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ND5rnN92
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C38310E7F4;
	Wed,  9 Dec 2026 12:51:47 +0000 (UTC)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F09C1120A4
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:37:05 +0000 (UTC)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-ce146f2b8f9so275753a12.2
 for <intel-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 01:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796809025; x=1797413825; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vSx/sGFIabQSRO3FvMqSEfSzgsJ2mgvPfc6tiefJtlE=;
 b=ND5rnN92hV/Yo90qKdSTkDbFcAfgNXI6mlDsF0TNZlyP6918MXOOd3qQTbrq/CnL/f
 Ku5dIT/recUzbezSbjseTSo8QZ1H6EtZYbdL5RD9cQ6gqjHCyxDgwgaqTjmOWzxfqzlb
 HtPDovrcVNWlWfYBWcDJXUgZzFwdmeBcsycr4Kuswo3eri+uCIix8AlEqltLLhGQ2Uo0
 EUrlRkUiIrZH5BedFMgz8uXpZUcSeb6tB3z7vH3NaMply4LPhfJ8kDmr2ib10zZOjx8+
 78g93zyDMpz/7YgrfNh20D+Npi1Zy9tRbyWDPeWc2UMdpz5642y+ld/zodyHMCGEv3oQ
 cLZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796809025; x=1797413825;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vSx/sGFIabQSRO3FvMqSEfSzgsJ2mgvPfc6tiefJtlE=;
 b=or00czN5A2/nRj/+vT3I2WXpDNgdlcrWZObnBVWWMVtljaKsBhvJSsxo6RnZo4ebjA
 p5W15BISsWuh8mI5POLU0IBNIdeGaHzvulGgkDws4xjCmQALn105w8bjWxInC42mDURf
 m+bD9auOj6gkQ2wYyU22RUHxk1LPjsy8vgnvTL13ZeLfmBfS/xhbOeO61fCJiLAnWm7e
 NSrTipetdt23a5+jTY4OJL4f85odZsKh2jwy3FO/m2TyG3qK+qF/cgs9Lshp0mep0EaM
 1VQ0G6Y3wP38Mvw8Xgfa3I3uCKvZql0pqZddmMfJY+wfKMYr0Jk5K1CaXW4qIqL1htPX
 VFzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGiFr1RlPsj3tmqMMCRzBAXNLr2BY11lemCGcX7XgLEzMavhm58i5TztoYimDNyctwA225mpBIUnHU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGU5djX3szPP5FfmtgnMUlSWYrM8a9VsnbCFAIktFGOofAx1PRz
 +8UyHsQ0W3D4qpe7U6khqp45unKbiBVa68O3pMoj2g4Na/bUcHRFcFI0UKnmOEDMDjL5RlbaMFN
 eNo43C04=
X-Gm-Gg: AZFdTZenUCPnclzlMVyLS1t6fMX89f/OfodwwtRKJyEdHDek0H+SxBs0QsGKtq546/A
 6xHjuOz+c5u3Akdut/8B/pZqKebJAussrzuUxyhhcH4YmWNFF5nWULcAkgZw208pOO2XTBJF0uf
 eKN7AXoQqevgN1ySn/ql7G8hDjIoA0XuTY2wS1ZZgTpmuo/OndI7ic/aNkyOl7RPUdSCUB5rTav
 ScdWYr/dvk6aFh/WSzElCy9iRIItuHX3JNV4sQdvMEhqtR9PVRAyMvB1QD91hUlXrK85XO0UESR
 q/EUEHWRNd2Zu7MUM0P4nhA7m5hu46f8L/9S5CviOmA9DwBW9OXVG8CZZSrm7BIYnQ7XXFeuWQ0
 U9AVO7jKZic+tsE2RcPYqhR3xes/bTw5ITGrZgHsckP3HyZ7A+91u22vwtWiLhq/rZ8dj93cvAC
 TnvDqf9OM+XaWpwLPNy4EOBluP+REZax+N4L4FIR7x5KAuwkIJAiXaZ9S/dZo74sasTQhuv00as
 I5Ko9yS9umeSbT/usW5cGEH3Kzbd3pMkNme4jGHzWLVV7RJQV+4oABB9mRtyu4oDrWgHVID/POQ
 nx5PLA5lkanLT3VCttuP4KV+KGK5RvJZ+SeL1PxiBHxw21t6lV0CwoN3GYCqU7k=
X-Received: by 2002:a17:90a:e706:b0:3b0:9f53:e8a8 with SMTP id
 98e67ed59e1d1-3b86f386417mr2638322a91.52.1796809024881; 
 Wed, 09 Dec 2026 01:37:04 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b881ff9fc8sm1593003a91.0.2026.12.09.01.36.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:37:04 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, dri-misc@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH 2/2] drm/i915/panel: anchor VRR on the highest vrefresh mode
 of the panel
Date: Wed,  9 Dec 2026 17:36:11 +0800
Message-Id: <20261209093611.1839943-3-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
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

intel_panel_fixed_mode_vrr() picks the fixed mode whose vrefresh is
closest to the requested one. When the pipe is newly enabled, or when a
seamless update has no compatible reference mode, there is no vrr_ref_mode
to constrain the choice, and the closest-vrefresh pick can land on a fixed
mode of a different pixel clock family.

For the MRR panels that need this, the panel exposes several fixed modes
with the same resolution and different refresh rates, and some of them are
inside the VRR range. VRR can only stretch the vblank to lower the
effective refresh rate, so starting the pipe on a family that cannot reach
the requested refresh rate turns every switch into a full modeset, visible
as a flicker. This also happens after resume, where the pipe is re-enabled
with a full modeset and the readout state gives no reference mode.

Anchor the pipe on the highest refresh rate fixed mode whenever the
connector is quirked as having a preferred timing that is not the highest
refresh rate one, and the panel provides at least two fixed modes of the
same resolution inside the VRR range. The fixed mode is picked from
connector->panel.fixed_modes rather than the probed modes, so the EDID
fixup of the same quirk only has to make sure the high refresh rate mode
exists, and the anchor is decided in one place for both the seamless
switch and the first full modeset.

The picked mode is validated with intel_panel_mode_valid(), and must still
map to itself after that call, so a panel whose fixed mode selection would
disagree falls back to the previous behaviour. intel_panel_mode_valid() is
left unchanged, so its target_clock reporting keeps the existing semantics
for the other callers.

Panels without the quirk, and panels without a VRR range, are unaffected.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-1,
CSOT MNE007QB5-1 and TMA TM140ADXY02: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 152 ++++++++++++++++++++-
 1 file changed, 149 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..35e3241ac596 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -72,6 +72,10 @@ static bool is_best_fixed_mode(struct intel_connector *connector,
 		abs(drm_mode_vrefresh(best_mode) - vrefresh);
 }
 
+const struct drm_display_mode *
+intel_panel_fixed_mode(struct intel_connector *connector,
+		       const struct drm_display_mode *mode);
+
 static bool is_vrr_compatible(const struct drm_display_mode *mode1,
 			      const struct drm_display_mode *mode2)
 {
@@ -82,6 +86,119 @@ static bool is_vrr_compatible(const struct drm_display_mode *mode1,
 			      DRM_MODE_MATCH_3D_FLAGS);
 }
 
+/*
+ * Some MRR panels provide several fixed modes with the same resolution but
+ * different refresh rates. If at least two of them are inside the VRR range,
+ * the refresh rate can be switched without a full modeset by stretching the
+ * vblank.
+ */
+static bool panel_has_mrr_fixed_modes(struct intel_connector *connector)
+{
+	const struct drm_display_mode *mode1;
+
+	list_for_each_entry(mode1, &connector->panel.fixed_modes, head) {
+		const struct drm_display_mode *mode2 = mode1;
+
+		list_for_each_entry_continue(mode2, &connector->panel.fixed_modes, head) {
+			if (mode1->hdisplay != mode2->hdisplay ||
+			    mode1->vdisplay != mode2->vdisplay)
+				continue;
+
+			if (intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode1)) &&
+			    intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode2)))
+				return true;
+		}
+	}
+
+	return false;
+}
+
+/*
+ * Pick the highest refresh rate fixed mode as the VRR anchor. Stretching the
+ * vblank of the highest refresh rate mode gives the widest range of refresh
+ * rates that can be reached without a full modeset.
+ *
+ * The mode is sanity checked (valid timings, fixed mode still matching after
+ * the intel_panel_mode_valid() refresh rate remap) so an unusable mode makes
+ * this fail and the caller falls back to the normal behaviour.
+ */
+static const struct drm_display_mode *
+panel_anchor_fixed_mode(struct intel_connector *connector)
+{
+	const struct drm_display_mode *fixed_mode, *best_mode = NULL;
+	int target_clock = 0;
+	enum drm_mode_status status;
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		if (!intel_vrr_is_in_range(connector, drm_mode_vrefresh(fixed_mode)))
+			continue;
+
+		if (!best_mode ||
+		    drm_mode_vrefresh(fixed_mode) > drm_mode_vrefresh(best_mode))
+			best_mode = fixed_mode;
+	}
+
+	if (!best_mode)
+		return NULL;
+
+	status = intel_panel_mode_valid(connector, best_mode, &target_clock);
+	if (status != MODE_OK || target_clock != best_mode->clock) {
+		drm_dbg_kms(connector->base.dev,
+			    "[CONNECTOR:%d:%s] VRR anchor mode " DRM_MODE_FMT
+			    " rejected (%d, clock %d)\n",
+			    connector->base.base.id, connector->base.name,
+			    DRM_MODE_ARG(best_mode), status, target_clock);
+		return NULL;
+	}
+
+	return best_mode;
+}
+
+/*
+ * Pick the fixed mode which drives the panel at the highest vrefresh of the
+ * family of @mode. Only used without a vrr_ref_mode, to anchor the pixel clock
+ * family the pipe is started on: VRR can only stretch the vblank down, so every
+ * lower refresh rate of the family stays reachable from that anchor without a
+ * full modeset.
+ *
+ * Membership of the family is decided with is_vrr_compatible() rather than by
+ * comparing the resolution, which also matches the fixed modes of a different
+ * pixel clock family (e.g. alternate EDID timings for the same resolution).
+ * Stretching the vblank of such a mode cannot reach the refresh rate requested
+ * for @mode.
+ *
+ * Modes the panel fitter would need to scale are not considered: the pipe is
+ * always driven at the resolution of @mode, so @mode itself still gets picked
+ * when no unscaled fixed mode of its family can reach its vrefresh.
+ */
+static const struct drm_display_mode *
+intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
+				   const struct drm_display_mode *mode)
+{
+	const struct drm_display_mode *fixed_mode, *best_mode = NULL;
+	int vrefresh = drm_mode_vrefresh(mode);
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
+
+		if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
+			continue;
+
+		if (!is_vrr_compatible(fixed_mode, mode))
+			continue;
+
+		if (fixed_mode->hdisplay != mode->hdisplay ||
+		    fixed_mode->vdisplay != mode->vdisplay)
+			continue;
+
+		if (!best_mode ||
+		    fixed_mode_vrefresh > drm_mode_vrefresh(best_mode))
+			best_mode = fixed_mode;
+	}
+
+	return best_mode ?: intel_panel_fixed_mode(connector, mode);
+}
+
 static const struct drm_display_mode *
 intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 			   const struct drm_display_mode *mode,
@@ -97,6 +214,23 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 	    !intel_vrr_is_in_range(connector, drm_mode_vrefresh(vrr_ref_mode)))
 		return NULL;
 
+	/*
+	 * Without a vrr_ref_mode anchor the pipe at the highest vrefresh mode
+	 * of the family of the requested mode, so that a later seamless switch
+	 * to a higher vrefresh does not need a full modeset.
+	 */
+	if (!vrr_ref_mode)
+		return intel_panel_fixed_mode_vrr_highest(connector, mode);
+
+	/*
+	 * A seamless update cannot change the resolution, that would need a
+	 * full modeset. Modes of another resolution are still compatible when
+	 * the sync polarity flags differ only, so filter them out explicitly.
+	 */
+	if (mode->hdisplay != vrr_ref_mode->hdisplay ||
+	    mode->vdisplay != vrr_ref_mode->vdisplay)
+		return NULL;
+
 	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
 		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
 
@@ -111,8 +245,7 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		if (fixed_mode_vrefresh < vrefresh)
 			continue;
 
-		if (vrr_ref_mode &&
-		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
+		if (!is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
 		if (is_best_fixed_mode(connector, vrefresh,
@@ -246,11 +379,24 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
 	const struct drm_display_mode *fixed_mode = NULL;
 	int vrefresh, fixed_mode_vrefresh;
 
+	/*
+	 * On panels whose EDID preferred timing is not the highest refresh
+	 * rate one, anchor the pipe on the highest refresh rate fixed mode
+	 * whenever it is (re)enabled. This keeps the pipe on the same clock
+	 * family as the seamless switches that follow, including after a
+	 * suspend/resume cycle which re-enables the pipe with a full modeset.
+	 */
+	if (crtc_state->hw.enable &&
+	    drm_edid_has_quirk(&connector->base,
+			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
+	    panel_has_mrr_fixed_modes(connector))
+		fixed_mode = panel_anchor_fixed_mode(connector);
+
 	/*
 	 * Attempt a VRR based refresh rate change if possible
 	 * when userspace has forbidden a full modeset.
 	 */
-	if (!state->base.allow_modeset) {
+	if (!state->base.allow_modeset && !fixed_mode) {
 		struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
 		const struct intel_crtc_state *old_crtc_state =
 			intel_atomic_get_old_crtc_state(state, crtc);
-- 
2.34.1

