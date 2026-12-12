Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8AC606A327
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 15:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxD8yAZj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5882310E851;
	Sat, 12 Dec 2026 15:34:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CCD610E851
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 15:34:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8DAC060D67;
 Sat, 12 Dec 2026 15:34:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309C61F00936;
 Sat, 12 Dec 2026 15:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797089683;
 bh=GCZB9UPJ1SXE4hcEUcLSUYu05VcZ4rrLRVxIYHzC36o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oxD8yAZj0Lcv/Gt9EKrJYYHfyGYz4nmvLa7iVZ2fav60J0Vx5/XpaOdSDOaNLMiXG
 NBTzca2k8xS+Nn4hA2FuFLa2ov0l6yKBX+nl3zVIej3S5ifu6SWPA6E5ac9g7mmptx
 Duv6S9bg9ODEowLyouA/5ha95VG7Wk8KAESs8DLkp+DF3iKUbdT5VZFHdWsxWMBgfr
 Fm7Mm3LC25unA1JpY+aKu8/FH2tZY5pPaoDgSpuLFSYigQqQfTRNctlaF1y9/j/8hB
 jNJb4gh3cB86Fy9x8Jfnro2wOA7NpDofpkfRgCXF9hHqmHudzqN8izzmsNaVDOVKSC
 CajmRXHLIEMKg==
Message-ID: <sashiko-outbox-265739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
To: "Javier MV" <javiermv@gmail.com>, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261212151251.34606-2-javiermv@gmail.com>
References: <20261212151251.34606-1-javiermv@gmail.com>
 <20261212151251.34606-2-javiermv@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 15:34:42 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/guc: O(N^2) request list rescan in
  __guc_add_request()
--

commit aba7d18060595749bbfb29c0da6338db4c9461df
Author: Javier MV <javiermv@duck.com>

drm/i915/guc: Complete all requests of a non-schedulable context

When a context is no longer schedulable and off the hardware, this commit
cancels all requests on ce->guc_state.requests in __guc_add_request() via
a shared __guc_cancel_context_requests() helper instead of marking only
the last request complete.

Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15301

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/=
gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 788e59cdfac9b..d837e1eea3b98 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -693,6 +693,17 @@ int intel_guc_wait_for_idle(struct intel_guc *guc, l=
ong timeout)
>  static int guc_context_policy_init_v70(struct intel_context *ce, bool lo=
op);
>  static int try_context_registration(struct intel_context *ce, bool loop);
> =20
> +static void __guc_cancel_context_requests(struct intel_context *ce)
> +{
> +	struct i915_request *rq;
> +
> +	lockdep_assert_held(&ce_to_guc(ce)->sched_engine->lock);
> +	lockdep_assert_held(&ce->guc_state.lock);
> +
> +	list_for_each_entry(rq, &ce->guc_state.requests, sched.link)
> +		i915_request_put(i915_request_mark_eio(rq));
> +}
> +
>  static int __guc_add_request(struct intel_guc *guc, struct i915_request =
*rq)
>  {
>  	int err =3D 0;
> @@ -709,7 +720,16 @@ static int __guc_add_request(struct intel_guc *guc, =
struct i915_request *rq)
>  	 * request resubmitted after the context was banned.
>  	 */
>  	if (unlikely(!intel_context_is_schedulable(ce))) {
> -		i915_request_put(i915_request_mark_eio(rq));
> +		/*
> +		 * rq and the requests merged before it are on
> +		 * ce->guc_state.requests. If the context is off the HW, complete
> +		 * them all here; otherwise the schedule disable done handler will.
> +		 */
> +		spin_lock(&ce->guc_state.lock);
> +		if (!context_enabled(ce) && !context_pending_disable(ce))
> +			__guc_cancel_context_requests(ce);
> +		spin_unlock(&ce->guc_state.lock);
> +
>  		intel_engine_signal_breadcrumbs(ce->engine);
>  		return 0;
>  	}

[Severity: Medium]
Can calling __guc_cancel_context_requests() here turn submission of a
non-schedulable context into an O(N^2) walk under IRQ-disabled spinlocks?

i915_request_mark_eio() does not unlink requests from ce->guc_state.request=
s;
removal happens asynchronously in i915_request_retire() ->
remove_from_context(), which cannot run with IRQs disabled.  Each subsequent
__guc_add_request() call therefore rescans the already-completed prefix.

When a non-persistent COMPUTE_CLASS context (512 KB ring, ~2,000 requests
chained on an unsignaled fence) is closed and revoked off the hardware,
signaling the fence runs __i915_sw_fence_wake_up_all() with IRQs disabled,
calling guc_bypass_tasklet_submit() -> __guc_add_request() for each request.

That performs millions of list visits in one IRQ-disabled section under the
GT-wide guc->sched_engine->lock and ce->guc_state.lock, causing tens of
milliseconds of IRQ-off latency and GT-wide submission stalls.

Could __guc_add_request() cancel only the newly submitted uncompleted tail
range instead of walking from the head, while keeping the full walk in
guc_cancel_context_requests()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212151251.3460=
6-1-javiermv@gmail.com?part=3D1
