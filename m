Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE6B606A68C
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 05:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM1clubf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7920010E03E;
	Wed, 16 Dec 2026 05:27:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB44E10E03E
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 05:27:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E84D86111A;
 Wed, 16 Dec 2026 05:27:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E3401F01562;
 Wed, 16 Dec 2026 05:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797398846;
 bh=+zUskovJ52KyGg+olUDp2aGU9IOKcyiD/oN4aH0f/yE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TM1clubfTduthNCSmtgkFCub7nIRN/O4ZxQPZq9+JMA4Oin2Aj36fmicrduaY/cHk
 HkVjQvrjboFqyplEV7SqHhFYWTLzgKUPNvMI/rf58XTnIcaRiIjCT4o6TndGF0glg+
 kM3ELowp6RfO/vsgL14j+nqk7K9ijRxhCBfTScaVrN8JMWH0MNxwOgvqiHtTU/NTOq
 GuKURpNdarg+HN5fzIv0hDZx/ZyBbtj5za37O+JWQRTrLvzRxJHma03kExThO0GINM
 E7H3OadbQQsZq1e6onKnLLUTC9hJTWCZ7Ru2dfR7j75JE9XkXdMyEVzcr/pLiouCp3
 lqiO1YHuYZ4ZQ==
Message-ID: <sashiko-outbox-272160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 6/6] drm/i915/vrr: Allow VRR with joiner on platforms
 always using VRR TG
To: "Mitul Golani" <mitulkumar.ajitkumar.golani@intel.com>,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <20261216045010.2314075-7-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216045010.2314075-1-mitulkumar.ajitkumar.golani@intel.com>
 <20261216045010.2314075-7-mitulkumar.ajitkumar.golani@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:27:26 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/i915/display: skl_crtc_allocate_ddb() omits joiner primary,
  missing VRR push
- [High] drm/i915/display: skl_commit_modeset_enables() breaks joiner
  VRR push ordering
- [High] drm/i915/vrr: 32-bit signed overflow in
  intel_vrr_compute_vmax() with joiner
- [Medium] drm/i915/display: MMIO VRR push races with async DSB LUT load
  on joiner
- [Medium] drm/i915/cursor: TOCTOU race with intel_vrr_send_push()
  splits joined cursors
--

commit 881ae9c4dad2af2c25d7be3ebf634f26a69059e6
Author: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>

drm/i915/vrr: Allow VRR with joiner on platforms always using VRR TG

This commit stops clearing vrr.in_range for joined pipes on platforms
where intel_vrr_always_use_vrr_tg() is true, enabling VRR and LRR with
pipe joiner on DISPLAY_VER >=3D 30.

> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i=
915/display/intel_vrr.c
> index d7ca4d6e65e80..6e50e7bbc4ea0 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -499,14 +499,11 @@ intel_vrr_compute_config(struct intel_crtc_state *c=
rtc_state,
>  		intel_vrr_is_in_range(connector, drm_mode_vrefresh(adjusted_mode));
> =20
>  	/*
> -	 * Allow fixed refresh rate with VRR Timing Generator.
> -	 * For now set the vrr.in_range to 0, to allow fixed_rr but skip actual
> -	 * VRR and LRR.
> -	 * #TODO For actual VRR with joiner, we need to figure out how to
> -	 * correctly sequence transcoder level stuff vs. pipe level stuff
> -	 * in the commit.
> +	 * Allow VRR with joiner only where the VRR timing generator is always
> +	 * enabled. Elsewhere allow just fixed refresh rate with the VRR timing
> +	 * generator, skipping actual VRR and LRR.
>  	 */
> -	if (crtc_state->joiner_pipes)
> +	if (crtc_state->joiner_pipes && !intel_vrr_always_use_vrr_tg(display))
>  		crtc_state->vrr.in_range =3D false;
> =20
>  	vmin =3D intel_vrr_compute_vmin(crtc_state);

[Severity: High]
Can intel_vrr_compute_vmax() now overflow signed 32-bit int with joiner
pixel clocks?

drivers/gpu/drm/i915/display/intel_vrr.c:intel_vrr_compute_vmax() {
	...
	vmax =3D adjusted_mode->crtc_clock * 1000 /
		(adjusted_mode->crtc_htotal * info->monitor_range.min_vfreq);
	vmax =3D max_t(int, vmax, adjusted_mode->crtc_vtotal);
	...
}

With pipe joiner enabled on DISPLAY_VER >=3D 30, pixel clocks can exceed
2147483 kHz (for example, 8K@60Hz at 2376000 kHz or 8K@120Hz at 4752000
kHz).  For clocks in [2147484, 4294967] kHz, crtc_clock * 1000 wraps
negative so max_t() clamps vmax to vmin and silently disables VRR; for
higher clocks it wraps positive and can program an invalid TRANS_VRR_VMAX.
Using 64-bit arithmetic such as div_u64(mul_u32_u32(adjusted_mode->crtc_clo=
ck,
1000), ...) would avoid the overflow.

[Severity: High]
What happens when skl_crtc_allocate_ddb() pulls a joiner secondary into an
atomic commit without its joiner primary?

skl_crtc_allocate_ddb() runs inside intel_compute_global_watermarks(),
after intel_joiner_add_affected_crtcs(), and only adds pipes whose own
DBUF slices or DDB changed.  On DISPLAY_VER >=3D 30, joined Pipe A (primary)
uses S1|S2 while Pipe B (secondary) shares S3|S4 with Pipe C, so enabling
or disabling Pipe C pulls only Pipe B into the commit.

Because intel_vrr_send_push() skips joiner secondaries and Pipe A is not
in the state, TRANS_PUSH_SEND is never written.  If another pipe is still
pending, skl_commit_modeset_enables() stalls in
intel_crtc_wait_for_next_vblank() until vmax; if Pipe B is the only pipe
updating, the vblank wait is skipped and post-plane DBUF/watermark updates
and state verification run before Pipe B's armed DDB latches.  Adding the
joiner primary when a secondary's DDB changes would ensure a push is sent.

[Severity: High]
Does skl_commit_modeset_enables() preserve the primary-last VRR push
order when DDB allocations change on joined pipes?

Two cases in skl_commit_modeset_enables() break that ordering even when
both joined pipes are in the commit:

First, if joined Pipe C (primary, S3|S4) and Pipe D (secondary, S1|S2)
commit alongside Pipe A (S1|S2) shrinking while Pipe D expands into
Pipe A's old DDB, skl_ddb_allocation_overlaps() skips Pipe D on the first
pass and commits Pipe C first.  Pipe C then sends TRANS_PUSH_SEND before
Pipe D updates, latching Pipe C's new state with Pipe D's old state.

Second, when a joiner secondary's DDB changes during a flip on the joined
pair (such as Pipe B shrinking while Pipe C is enabled with joined
Pipe A+B), Pipe B commits first without pushing and then calls
intel_crtc_wait_for_next_vblank() because Pipe A is still in update_pipes.
Without a push, hardware stalls until vmax and latches Pipe B's new frame
with Pipe A's old frame, splitting the joined pipes across frames.

[Severity: Medium]
Can the CPU MMIO VRR push in intel_pipe_update_end() race with the async
DSB LUT load on DISPLAY_VER >=3D 30?

Even though intel_atomic_commit_type() selects INTEL_COMMIT_MMIO for
joined VRR commits, HAS_DOUBLE_BUFFERED_LUT(display) is true on
DISPLAY_VER >=3D 30, so intel_color_prepare_commit() still builds dsb_color
and intel_update_crtc() launches it asynchronously before pushing:

CPU                               DSB
intel_update_crtc()
  intel_dsb_commit(dsb_commit)
                                  gosub dsb_color (writing LUT...)
  intel_pipe_update_end()
    intel_vrr_send_push()         <-- vblank ends before LUT finishes

intel_atomic_dsb_wait_commit() does not run until after
drm_atomic_helper_wait_for_flip_done().  When the commit arrives during
the VRR vblank window, TRANS_PUSH_SEND can terminate vblank on the next
scanline while the DSB is still streaming LUT writes, latching a partial
or mismatched LUT across the joined pipes.

[Severity: Medium]
Can a legacy cursor update on joined pipes race with a concurrent VRR
page flip and split the cursor across the joiner seam?

intel_cursor_joiner_commits_idle() only checks hw_done on PLANE_CURSOR,
not on in-flight CRTC commits, so intel_legacy_cursor_update() can run
concurrently with a nonblocking primary-plane VRR flip:

CPU0 (flip worker)                CPU1 (cursor ioctl)
                                  intel_legacy_cursor_update()
                                    intel_vblank_evade_init()
                                      intel_vrr_is_push_sent() -> false
                                    local_irq_disable()
                                    arm primary cursor plane
intel_pipe_update_end()
  intel_vrr_send_push()           <-- terminates vblank mid-loop
                                    arm secondary cursor plane

Because intel_vrr_is_push_sent() is unsynchronized against CPU0, CPU1
selects vmax_vblank_start and does not evade inside the VRR vblank window.
When CPU0 writes TRANS_PUSH_SEND between arming the primary and secondary
cursor planes, hardware immediately latches the new cursor on the primary
pipe and the old cursor on the secondary pipe, and CPU1 logs an atomic
update failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216045010.2314=
075-1-mitulkumar.ajitkumar.golani@intel.com?part=3D6
