Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C059606A326
	for <intel-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 01:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRzVWZEQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B7D310EB26;
	Thu, 17 Dec 2026 01:46:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92EA810EB26
 for <intel-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 01:46:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 17F0F611E0;
 Thu, 17 Dec 2026 01:46:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2DC31F01567;
 Thu, 17 Dec 2026 01:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797471996;
 bh=iz1p2ozzenRCDs41Z5ZtsrcinaPcsTK8iVdEBabnjNc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lRzVWZEQ2o9upcOAvL4nrC+wsuzPAmucsQ95hSA2GSm20WLXWnWdsLn72mtF69LAl
 dypy56KD5xjZgPX2lVW//EiKrG/Weyt5FTbDYHulvF8hUiIa6Zve+J/vzCCVo1pv2J
 oZlcyjlhm6FjN+FLfpDZ20wBd4TlAFQRr73Mc00G8xpAIu90o+fTC0BPD7qKbNytoY
 cNsmjHRWg0glqi07iVobq5nUcnmAq4xYtiT9GSJ/qhLwN8UzOQWwUGQLZV/7yTs0Jg
 CVSgfq2+LZSg/qboXR/egISRGPtQoz68MHz0Y24b8J8HA2Sn2WzUYkA9MgdMtc/+Br
 xnYXWW6TcaD9g==
Message-ID: <sashiko-outbox-274327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
To: "Javier MV" <javiermv@gmail.com>, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261217012703.54272-2-javiermv@gmail.com>
References: <20261217012703.54272-1-javiermv@gmail.com>
 <20261217012703.54272-2-javiermv@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:46:36 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/guc: guc_cancel_new_requests() breaks parallel
  request ordering
--

commit 4d59f57eaa4c6187b0310e4506bf323e783f9df6
Author: Javier MV <javiermv@duck.com>

drm/i915/guc: Complete all requests of a non-schedulable context

This commit adds guc_cancel_new_requests() and calls it from
__guc_add_request() when a non-schedulable context is off the hardware,
marking earlier merged requests on ce->guc_state.requests complete with
-EIO.

Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/=
gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 788e59cdfac9b..ea7955277d3c3 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -693,6 +693,24 @@ int intel_guc_wait_for_idle(struct intel_guc *guc, l=
ong timeout)
>  static int guc_context_policy_init_v70(struct intel_context *ce, bool lo=
op);
>  static int try_context_registration(struct intel_context *ce, bool loop);
> =20
> +/*
> + * Complete, in order, all requests after the last complete one of ce. I=
f ce is
> + * the parent of a parallel context, that includes its children's reques=
ts.
> + */
> +static void guc_cancel_new_requests(struct intel_context *ce)
> +{
> +	struct i915_request *rq;
> +
> +	lockdep_assert_held(&ce->guc_state.lock);
> +
> +	list_for_each_entry_reverse(rq, &ce->guc_state.requests, sched.link)
> +		if (rq->context =3D=3D ce && __i915_request_is_complete(rq))
> +			break;
> +
> +	list_for_each_entry_continue(rq, &ce->guc_state.requests, sched.link)
> +		i915_request_put(i915_request_mark_eio(rq));
> +}

[Severity: Medium]
Can guc_cancel_new_requests() complete parallel child requests out of
timeline order?

eb_requests_add() adds parallel batches from the last child down to the
parent, placing child requests ahead of their sibling parent on
parent->guc_state.requests.

In the fini breadcrumb handshake, the parent writes its seqno right after
signaling CHILD_GO_FINI_BREADCRUMB while preemptible children still poll
MI_SEMAPHORE_WAIT before writing theirs.  A parent request can therefore be
complete while its preceding sibling child request is not.

If guc_context_cancel_request() disables scheduling via guc_context_block()
without cancelling parent->guc_state.requests, and a concurrent ban or revo=
ke
lets a newer child request reach __guc_add_request(), the reverse scan stops
at the completed parent request and skips the earlier incomplete child.

Marking the newer child request -EIO ahead of the earlier one violates
per-timeline completion order, tripping
GEM_BUG_ON(!i915_request_completed(tmp)) in i915_request_retire_upto() or
firing i915_active retirement callbacks prematurely without debug GEM.

Factoring out a locked full-list helper shared with
guc_cancel_context_requests() avoids this, since i915_request_mark_eio()
already returns NULL for completed requests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217012703.5427=
2-1-javiermv@gmail.com?part=3D1
