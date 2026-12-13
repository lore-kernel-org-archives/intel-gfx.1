Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE52C606A31D
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxNRvzu2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6624E10E7D1;
	Sun, 13 Dec 2026 21:02:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC3C110E78B
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:01:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9A7F1448D3;
 Sun, 13 Dec 2026 21:01:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F061F00936;
 Sun, 13 Dec 2026 21:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797195716;
 bh=VwHVQDY8ogBzNEiXirCqnhOuSVXU+y1i8bdwonORX6c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QxNRvzu2tNuUutMGv6K4+KM9Wv4ICWfr+cq6DDzSy6IehT00NRdCGrMHdsLKf91yK
 /jtRxA+bc69cHSe78zta/8hnfe0MhVXhtIxGckWtj4wBgH0DC3djAcf43yVv0gFRFN
 tKAmCaaZI7KjzI3h7oiwl1Gi1prjhCZPKgkm/JNqKQvRCG2Hxb6JAHdnaLDJ8WGFpE
 3CwNkD/FUqKFXd0HQ9Txy4zjLpniWC8jaQBX9HnWR76P5GBxGcBtwmEKK2F3WBThgZ
 /KOhtl3uCuo4o6aLTea7qjnM/7B8zxrrMSy68YT1xZywurGXxys8+KlpqAIwS9U5ee
 1P7v1/EgH9tRw==
Message-ID: <sashiko-outbox-267260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
To: "Javier MV" <javiermv@gmail.com>, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261213203942.26168-2-javiermv@gmail.com>
References: <20261213203942.26168-1-javiermv@gmail.com>
 <20261213203942.26168-2-javiermv@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:01:56 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/guc: reverse-order request completion in
  __guc_add_request()
- [Medium] drm/i915/guc: __guc_add_request() early break skips older
  multi-LRC requests
--

commit 07abfef1b2d47a92d0c29288cbf9d804191b34db
Author: Javier MV <javiermv@duck.com>

drm/i915/guc: Complete all requests of a non-schedulable context

This commit updates __guc_add_request() to walk ce->guc_state.requests in
reverse and mark requests with -EIO when a non-schedulable context is off
the hardware, stopping at the first already-complete request.

Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/=
gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 788e59cdfac9b..8b3633cb9dd56 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -709,7 +709,27 @@ static int __guc_add_request(struct intel_guc *guc, =
struct i915_request *rq)
>  	 * request resubmitted after the context was banned.
>  	 */
>  	if (unlikely(!intel_context_is_schedulable(ce))) {
> -		i915_request_put(i915_request_mark_eio(rq));
> +		struct i915_request *pos, *eio;
> +
> +		/*
> +		 * rq and the requests merged before it are at the tail of
> +		 * ce->guc_state.requests. If the context is off the HW, complete
> +		 * them here, newest first, up to the first one already complete:
> +		 * the revoke or a reset unwind left none incomplete before it.
> +		 * Otherwise the schedule disable done handler will.
> +		 */
> +		spin_lock(&ce->guc_state.lock);
> +		if (!context_enabled(ce) && !context_pending_disable(ce)) {
> +			list_for_each_entry_reverse(pos, &ce->guc_state.requests,
> +						    sched.link) {
> +				eio =3D i915_request_mark_eio(pos);
> +				if (!eio)
> +					break;
> +				i915_request_put(eio);
> +			}
> +		}
> +		spin_unlock(&ce->guc_state.lock);
> +
>  		intel_engine_signal_breadcrumbs(ce->engine);

[Severity: High]
Can walking ce->guc_state.requests in reverse while calling
i915_request_mark_eio() complete requests out of order on the same timeline?

guc_dequeue_one_context() merges queued requests rq1..rqN onto
ce->guc_state.requests in ascending order before calling
__guc_add_request().  On the first reverse iteration,
i915_request_mark_eio(rqN) immediately marks rqN complete.

Lockless readers such as i915_request_wait() and i915_request_retire_upto()
do not take sched_engine->lock or ce->guc_state.lock:

CPU0                              CPU1
__guc_add_request()
  spin_lock(&ce->guc_state.lock)
  i915_request_mark_eio(rqN)
    i915_request_mark_complete(rqN)
                                  intel_ring_begin()
                                    wait_for_space(rqN)
                                      i915_request_wait(rqN) returns
                                      i915_request_retire_upto(rqN)
                                        reads incomplete rq1  <-- GEM_BUG_ON
  i915_request_mark_eio(rq1)

When i915_request_retire_upto(rqN) sees incomplete rq1 at the head of
tl->requests, it hits GEM_BUG_ON(!i915_request_completed(tmp)) under
CONFIG_DRM_I915_DEBUG_GEM.  Otherwise i915_request_retire() stops early
and intel_ring_begin() underflows ring->space, overwriting unretired slots.

Scanning backward read-only with __i915_request_is_complete() to find the
first incomplete entry, then walking forward to call
i915_request_mark_eio(), would preserve both O(k) cost and chronological
completion order.

[Severity: Medium]
Does breaking on the first already-complete request skip older incomplete
requests on multi-LRC contexts?

For a parallel context, add_to_context() appends both parent and child
requests onto parent->guc_state.requests even though they have independent
timelines and seqnos.  Preemption during schedule disable can leave child
C1 incomplete before completed parent P1: [C1, P1(done)].

CPU0                                CPU1
intel_guc_sched_done_process_msg()
  clr_context_pending_disable(parent)
  spin_unlock(&parent->guc_state.lock)
                                    guc_submission_tasklet()
                                      lock(&sched_engine->lock)
                                      adds C2 -> [C1, P1(done), C2]
                                      __guc_add_request(C2)
                                        i915_request_mark_eio(C2)
                                        hits P1(done), breaks <-- skips C1
                                        intel_engine_signal_breadcrumbs()
  guc_cancel_context_requests()
    blocks on sched_engine->lock

While CPU1 keeps draining the submission queue under sched_engine->lock,
a concurrent execbuf waiting on C2 in wait_for_space() can wake up and
call i915_request_retire_upto(C2) while C1 is still incomplete on the
child timeline, hitting the same GEM_BUG_ON() or ring->space underflow.

Unlike single-LRC contexts, even a two-pass scan on
parent->guc_state.requests cannot stop at the first completed request from
a different context in the parallel group (compare
intel_context_get_active_request()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203942.2616=
8-1-javiermv@gmail.com?part=3D1
