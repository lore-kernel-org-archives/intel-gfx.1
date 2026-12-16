Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449B3606A31D
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 05:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYjLzlxu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D21E710E0C5;
	Wed, 16 Dec 2026 05:12:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B67310E0C5
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 05:12:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3E1361882;
 Wed, 16 Dec 2026 05:12:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4940C1F00936;
 Wed, 16 Dec 2026 05:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797397959;
 bh=c45Oi8c8pFpGw8nwNy7sUinxH5c2uiMCrzNDy0iodUQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XYjLzlxurwajNCLE3/R3GPGSnbbSYNcC4y/g97nOvWtgTt7mSJUP3HexWWqz0zslV
 MZuuFxb75X/1QYJIdZy15mDmEadIL2PlJ8jGnCMSb5Oe8Q8rynnOnUzabSJNV6HE6S
 Wrhl7/pDfTdbPXzVLw4JgcSLXLe1pzgtV17PpHyBVN7rkD3kIRwt5feNkkORokiu35
 FOxco7AgBA6HgCOeq6w9at9+btFTmdzwcXVtyhjlCamhDmSMjZum6v98egmgm46fgO
 Ab5uP5MyFhGasVMl/OucRrxdG76xr6hJobW5e/Nd70mDVYycHYIPLvhFNow/HeGRBa
 /kkES0uxvFdnw==
Message-ID: <sashiko-outbox-272142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/6] drm/i915/display: Use MMIO commits for VRR with
 joiner
To: "Mitul Golani" <mitulkumar.ajitkumar.golani@intel.com>,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <20261216045010.2314075-4-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216045010.2314075-1-mitulkumar.ajitkumar.golani@intel.com>
 <20261216045010.2314075-4-mitulkumar.ajitkumar.golani@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:12:38 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915: skl_commit_modeset_enables() breaks joiner pipe
  order on DDB change
- [Medium] drm/i915: MMIO commits launch async DSB LUT writes racing CPU
  TRANS_PUSH
- [Medium] drm/i915: per-pipe MMIO evasion allows VRR vmax split-frame
  joiner latch
--

commit d4064a3a775511f2a145982a7b08e65154093cc6
Author: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>

drm/i915/display: Use MMIO commits for VRR with joiner

This commit selects INTEL_COMMIT_MMIO in intel_atomic_commit_type()
whenever both joiner_pipes and vrr.enable are set, so that joined pipes
use the sequential MMIO commit path instead of per-pipe DSB commits.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 2e6b0a7de5bbb..7447f5cf89e14 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -7521,6 +7521,10 @@ intel_atomic_commit_type(struct intel_atomic_state=
 *state,
>  	if (new_crtc_state->do_async_flip)
>  		return INTEL_COMMIT_MMIO;
> =20
> +	/* TODO order the joined pipes' DSBs so that the primary pushes last */
> +	if (new_crtc_state->joiner_pipes && new_crtc_state->vrr.enable)
> +		return INTEL_COMMIT_MMIO;
> +
>  	/* TODO handle VRR with flip queue */
>  	if (intel_flipq_supported(display) &&
>  	    !new_crtc_state->vrr.enable &&

[Severity: Medium]
Can skl_commit_modeset_enables() break the reverse pipe ordering assumed
here when DDB allocations change across active pipes?

In skl_commit_modeset_enables(), skl_ddb_allocation_overlaps() defers any
pipe whose new wm.skl.ddb overlaps another uncommitted pipe's old DDB.
With adlp_allowed_dbufs when pipes A, C, and D are active (primary C on
S3|S4 and secondary D sharing S1|S2 with pipe A), shrinking pipe A expands
secondary D into pipe A's old range, so the first pass skips D and commits
primary C first, sending TRANS_PUSH before D writes its armed registers.

Similarly, if enabling or disabling pipe C changes secondary B's DDB while
joined pipes A and B are active, skl_commit_modeset_enables() calls
intel_crtc_wait_for_next_vblank() after updating secondary B and before
updating primary A, stalling until VRR vmax and latching B on an earlier
frame than A.

[Severity: Medium]
Can double-buffered color LUT updates still run asynchronously on DSB0 and
race against the CPU MMIO TRANS_PUSH under INTEL_COMMIT_MMIO?

When HAS_DOUBLE_BUFFERED_LUT(display) is true, intel_color_prepare_commit()
still populates dsb_color and intel_atomic_dsb_finish() builds a dsb_commit
GOSUB stream even when commit_type is INTEL_COMMIT_MMIO.  In
intel_update_crtc(), intel_dsb_commit(new_crtc_state->dsb_commit) starts
DSB0 without waiting for completion, and the CPU immediately proceeds to
intel_pipe_update_end() -> intel_vrr_send_push() while DSB completion is
not waited on until intel_atomic_commit_tail().

Both the secondary's and primary's DSB0 LUT writes can therefore still race
with the primary's TRANS_PUSH, latching partially written LUT entries.

[Severity: Medium]
Does per-pipe vblank evasion in skl_commit_modeset_enables() allow an
autonomous VRR vmax vblank to latch a joiner secondary before the primary
updates?

CPU                                 Hardware (VRR TG)
intel_update_crtc(secondary)
  intel_pipe_update_start()
  ... arm secondary registers ...
  intel_pipe_update_end()
    local_irq_enable()
intel_update_crtc(primary)
  intel_pipe_update_start()
    intel_vblank_evade()
      local_irq_enable()
      schedule_timeout()
                                    vmax vblank starts
                                    latches secondary + old primary
                                      <-- split-frame latch
      local_irq_disable()
  ... arm primary registers ...
  intel_vrr_send_push()

Because each joined pipe runs its own intel_pipe_update_start() and
intel_pipe_update_end() critical section, interrupts or preemption between
the secondary's local_irq_enable() and the primary's intel_vblank_evade()
can land the primary inside the vmax evasion window.  When the primary
sleeps across vmax, the VRR timing generator autonomously latches the
secondary's new registers with the primary's old registers on frame N,
causing a split-frame update across the joiner seam.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216045010.2314=
075-1-mitulkumar.ajitkumar.golani@intel.com?part=3D3
