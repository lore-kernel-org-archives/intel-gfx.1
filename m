Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E703606A31D
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 05:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Up90owqg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C404110E2A7;
	Wed, 16 Dec 2026 05:12:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E816410E0C5
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 05:12:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1BD34611A5;
 Wed, 16 Dec 2026 05:12:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6FCB1F00936;
 Wed, 16 Dec 2026 05:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797397953;
 bh=9wqYcEuNLTaOnTdZ9QL3JYh8xssvQ3XPvNWuALCm4N8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Up90owqgCHY8Ql3ie1DGz/UH1yN7Hk6H0CELMnTlebRSjk8Eav6eKMhvGO4mX1k2i
 rhvgqTnvR0Rlk3jEhceN6yX+9CbM5pYy0KSrnBQ8bXR746LFyTNp3daAYMqCWZZcvT
 J/2j0fUFFEYiOfN76n60gRBadsP8vhz2hak+OtitL0j0RPi08dqcKLapBeRpcaSevx
 ue5fRLNka5hGkQpq8rhNiiwCOvIiwAJuhKneIDkB8W/ietR8/gke0LiQ6aqG8+0x69
 oiCUvd/oSv7KgpgS+iI5z8PPeTZiQJlqvwCB+eqc79cSSWklRQFZRFxtsj4zfDxWGk
 +ZQBaj6Rr5Q1Q==
Message-ID: <sashiko-outbox-272141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/6] drm/i915/vrr: Send VRR push only from the joiner
 primary
To: "Mitul Golani" <mitulkumar.ajitkumar.golani@intel.com>,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <20261216045010.2314075-5-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216045010.2314075-1-mitulkumar.ajitkumar.golani@intel.com>
 <20261216045010.2314075-5-mitulkumar.ajitkumar.golani@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:12:33 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/vrr: VRR push omitted when DDB realloc adds only
  joiner secondary
- [Medium] drm/i915/vrr: intel_vrr_send_push() skip breaks on mid-commit
  DDB vblank wait
--

commit 2daea7830583e31c3e8f8ba73782de97e9362224
Author: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>

drm/i915/vrr: Send VRR push only from the joiner primary

This commit skips sending the VRR TRANS_PUSH and checking that it was sent
for joiner secondary pipes, relying on the joiner primary to send the push
after all secondaries have written their armed registers.

> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i=
915/display/intel_vrr.c
> index d7267d7b722f8..b828d99697c0a 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -776,6 +776,10 @@ void intel_vrr_send_push(struct intel_dsb *dsb,
>  	if (!crtc_state->vrr.enable && !intel_psr_use_trans_push(crtc_state))
>  		return;
> =20
> +	/* A second push would terminate the next frame's vblank early */
> +	if (crtc_state->vrr.enable && intel_crtc_is_joiner_secondary(crtc_state=
))
> +		return;
> +

[Severity: High]
Can skipping TRANS_PUSH here leave a joiner secondary's update unpushed
when DDB reallocation pulls only the secondary into the atomic state?

In intel_atomic_check(), intel_joiner_add_affected_crtcs() runs inside
intel_atomic_check_config() before intel_compute_global_watermarks().
Later, skl_crtc_allocate_ddb() adds only pipes whose DDB or slice mask
changed, and nothing adds the joiner primary afterward.

With adlp_allowed_dbufs, primary PIPE_A uses DBUF_S1|DBUF_S2 while
secondary PIPE_B shares DBUF_S3|DBUF_S4 with PIPE_C.  Disabling PIPE_C
therefore adds only PIPE_B to the commit, and this early return drops the
only TRANS_PUSH.

Because joiner secondaries have no uapi.event, nothing waits for PIPE_B
and intel_atomic_commit_tail() proceeds to post-DDB updates and cleanup
while PIPE_B's new DDB and plane registers remain unlatched.  Pulling in
the joiner primary after DDB computation would avoid this.

[Severity: Medium]
Even when both joined pipes are in update_pipes, does
skl_commit_modeset_enables() guarantee that the primary updates and pushes
in the same frame as the secondary?

skl_commit_modeset_enables() visits update_pipes in reverse order, so
secondary PIPE_B updates first and skips TRANS_PUSH.  When PIPE_B's DDB
changed and primary PIPE_A is still in update_pipes, it immediately waits
for the next vblank on PIPE_B before PIPE_A updates or sends a push.

That stalls PIPE_B until vmax and latches the two halves of the joined
display on different frames.  If skl_ddb_allocation_overlaps() defers a
secondary past its primary, the primary also sends the only TRANS_PUSH
before the secondary writes its armed registers, leaving it unpushed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216045010.2314=
075-1-mitulkumar.ajitkumar.golani@intel.com?part=3D4
