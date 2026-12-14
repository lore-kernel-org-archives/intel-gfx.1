Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A8D606A31D
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 23:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbYrBtbj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12E1210E26A;
	Mon, 14 Dec 2026 23:58:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DE5410E26A
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 23:58:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E811F43EE0;
 Mon, 14 Dec 2026 23:58:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B954E1F01564;
 Mon, 14 Dec 2026 23:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797292683;
 bh=zJRo4lk0CLsH4VNV0rlTF/MRf5xCyAFxw1UHmt4Qyek=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LbYrBtbj3I+WQPft1WuP+975NSvq4tLot8C7IDKGpqYqfLvRZnnWOH32RNwYwMmqh
 N4DTkA4P6ECQ8DZh0rF9Itf37ftmzhlBXQ3qOZJeOD6NR7LxwIXI/NG+aQCewBl3AR
 52VEEw/mQR6fwL3/SqIfr//mGAloUubuoLghSKHApQMClEDytED3sLM67khdI1wXT5
 MCOSiUxUUUik2l1xbHpf4bcQ+Q+/RmMrT7Und2ofyByBElwDkGATH3uda/Dkhmte5L
 oBhLrC3t8UO2I0l3vXrJ+kTgGkliubYUxDcQKuXJFBi1iYYdDV+IaYFtaoBUJXMANT
 ECyd4aN9etC7A==
Message-ID: <sashiko-outbox-269656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
To: "Javier MV" <javiermv@gmail.com>, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261214233921.100738-2-javiermv@gmail.com>
References: <20261214233921.100738-1-javiermv@gmail.com>
 <20261214233921.100738-2-javiermv@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 23:58:03 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/guc: empty-list dereference in
  guc_cancel_new_context_requests()
- [Medium] drm/i915/guc: O(N^2) request walk for banned parallel
  contexts
--

commit 8a8695b4514c5f867480a0fdafdd919b27c6c47b
Author: Javier MV <javiermv@duck.com>

drm/i915/guc: Complete all requests of a non-schedulable context

When __guc_add_request() sees a banned or exiting context that is off the
hardware, this commit completes all pending requests on ce->guc_state.reque=
sts
instead of only the last merged request, using a tail search on single-LRC
contexts to avoid rescanning already-completed requests.

Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/=
gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 788e59cdfac9b..f968d68aa21e2 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -693,6 +693,42 @@ int intel_guc_wait_for_idle(struct intel_guc *guc, l=
ong timeout)

[ ... ]

> +static void guc_cancel_new_context_requests(struct intel_context *ce)
> +{
> +	struct list_head *requests =3D &ce->guc_state.requests;
> +	struct i915_request *rq;
> +
> +	rq =3D list_first_entry(requests, typeof(*rq), sched.link);
> +	if (intel_context_is_parallel(ce) || !__i915_request_is_complete(rq)) {

[Severity: High]
Can ce->guc_state.requests be empty here?  If so, list_first_entry() comput=
es
a bogus i915_request pointer into struct intel_context, and on single-LRC
contexts __i915_request_is_complete() -> __hwsp_seqno() dereferences garbage
as rq->hwsp_seqno under sched_engine->lock with IRQs disabled.

This happens when __i915_request_submit() sees an already-complete request
and skips add_to_context(), while guc_dequeue_one_context() still calls
__guc_add_request().  Checking list_empty(requests) before list_first_entry=
()
would avoid the out-of-bounds read and oops.

> +		__guc_cancel_context_requests(ce);
> +		return;
> +	}

[Severity: Medium]
Does falling back to __guc_cancel_context_requests() here introduce an O(N^=
2)
walk under sched_engine->lock for non-schedulable parallel contexts?

multi_lrc_submit() returns true when !intel_context_is_schedulable(ce), so
guc_dequeue_one_context() stops merging requests and calls
__guc_add_request() separately for each parent and child request.

Since guc_submission_tasklet() holds the GT-global sched_engine->lock with
IRQs disabled across the entire dequeue loop and completed requests stay on
ce->guc_state.requests until retired, draining a parallel context rescans t=
he
whole list per request, stalling GuC submission across the GT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233921.1007=
38-1-javiermv@gmail.com?part=3D1
