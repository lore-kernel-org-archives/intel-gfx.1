Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87461606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 04:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVJ5HZTG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C47510E00D;
	Tue, 15 Dec 2026 04:11:33 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55D0710E00D
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 04:11:27 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38a1c3c51bfso398602eec.1
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797307886; x=1797912686; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aFnAioslCPsaTDjKHbsGKUtvsojyao9Hn9zhfwZBhzU=;
 b=XVJ5HZTGXKHAhCV4MuPbPO1JesPCR0Qk/OsYTnYzwJ1Zmrfyk+WZ6vRlDpZ1OCdeNK
 TMXI7+60WPX8IdkhzMsT18NkFfNRgaDPruLoIZw8ZEfmdZbmTYvZTCKLhCUtTpSrEgWU
 4jzYJIsAXWneStNPAIHhWVAQeHbme8X1Z6pLh8t/z7DlPCVrtOodisvlbdN9MiSkXpD+
 xztpNKUxdVjeoYtX0eLDpynKWxfXsX0GBBAyOTFnTiXgMaW7ynpMOJYoG6TEAeNTFQHZ
 eSmiQd4Hf3F5WqQ7Wmurp28oxo8BykHSbqbUz8b/Q1RDFx2t7G6o8osD2XlE1qeg8DlH
 iUdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797307886; x=1797912686;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aFnAioslCPsaTDjKHbsGKUtvsojyao9Hn9zhfwZBhzU=;
 b=vNext0bcyyPDLpZ4VN3ZtfmLPThlYbU6KcbC1B0c0jxAN6Z8xlSS4fk67uI14uRfGV
 QKw3iKxJN9LCNKnyC7IVcZYDi9eoN7Onf9OuZh2tgc27PbShe++/HMXzpaBBmmcylahI
 Seda6iYcq/MzxHnKJon3bGJRdDKS4bFURR104OdCrz+0q8arGJemNxupWE78ozinVata
 IT5dddZnQVYcXclCu7rSf1kjOqzyHqCmvtX7sRIN+3tdZSvUJVp3WXXz9E1dkl6ahviD
 SM0fyzFBBFfJmMX4XZGXn6mrOV3Xe5bsipFMZ2rrBrScxDvCmyM4HfBtwxgeqoALIJgC
 Qegg==
X-Forwarded-Encrypted: i=1;
 AL+hErFS+4KPePwWDiAbzgTMNHbrFS7mRerY9CGUwZ2fExbMqQC93KcxIWu9+so+MVXQvHjxJp2F65+dh9c=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+L6xcxSrqJ+KbUMN/dG9BiiujC0JBQlXuwejQT0IteEaWEJZhg
 BaQj0H489BS3IjIPfOOLY+X2VRJKbjr2FPxkn7hT+Ll01hHM4eNyQfYF
X-Gm-Gg: AZFdTZdf8AZ45SZWrX+4uWBk/nl2Us+XRMcmynkrLHGsUKqKKnSk4KKNxgh8oEmEdEF
 75XPAQHQtb6iy5azSc4zKZ+/9m7/OTT896sLjv7+VP092BQoS8u3SB+Ia3onnEkc3bIg/+DTGI3
 werHPuOOTZzuHh5dcwhwRMEIcBCYdNLHcoKGHeoxCBGofKQAUfad7DkHULWtUL3+nhIbSb4lxYu
 qMnhnpETIDA68kuejyPl8fIwOIQNROlLiQJBF3G8sUUc2ZzXbjkmO6JMu8kO4WHuTXyhxztLRhX
 LgwUKImYPh8u/NckZffuouJZbYm22ovckwQpcsY+iPrfBX8eCk+Ws4PR5ADB0sA9dFxKBFUISI5
 1IvBU24Gb2xJjDqipZP3E8TCEqzO6H3TrdFeiNugASBNlbRDotoLXX/FuWZgcoqhxLpCdy/8Ruq
 5dVGz89Rhrq2XkG+absVJSJRUbZqNcpcx+0rfhaAa9pv+EKRgNQbbSC9c8Ctz/8nhkSftub3wAl
 rhucTW86OgSltwphGjDcfTrdfklcO5zohuIBZRJeiF1hHtw/8yCTGchs/uvXmTuMfXdYNzZ80k6
 9Vqj8LcNuVPAESVZ9RK7koEwN9BecIBviGeTQekApWislM+8TsEqEwJ+
X-Received: by 2002:a05:7300:4305:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-389fc92e725mr9091758eec.6.1797307885909; 
 Mon, 14 Dec 2026 20:11:25 -0800 (PST)
Received: from localhost ([2400:2650:24e0:bf00:cc77:213f:afc3:65e2])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a417b1343sm1689481eec.3.2026.12.14.20.11.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:11:25 -0800 (PST)
Date: Tue, 15 Dec 2026 13:11:23 +0900
From: Zhenyu Wang <zhenyuw.linux@gmail.com>
To: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Cc: Zhi Wang <zhi.wang.linux@gmail.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, lvc-project@linuxtesting.org
Subject: Re: [PATCH v2] drm/i915/gvt: validate LRCA-derived guest context range
Message-ID: <ayC96xPzDlx-jKVh@dell-wzy>
References: <20261126102857.2719890-1-n.zhandarovich@fintech.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126102857.2719890-1-n.zhandarovich@fintech.ru>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 01:28:54PM +0300, Nikita Zhandarovich wrote:
> The GVT execlist context handling code derives GGTT page addresses from
> desc->lrca in several places:
>  - intel_vgpu_create_workload()
>  - populate_shadow_context()
>  - update_guest_context()
> 
> These paths translate addresses based on desc->lrca + page_index, but do
> not first verify that the referenced guest context range fits in 32-bit
> GMA space.
> 
> If desc->lrca is close enough (0xFFFFE, for instance) to the top
> encodable page value, the page addition can exceed the representable
> 32-bit GMA range before the value is shifted and truncated for address
> translation.
> 
> Fix this by validating the full LRCA-derived context range once during
> workload creation, based on the engine context size, and reject invalid
> descriptors before any GPA translation is attempted.
> 
> Also, use the same context page count helper in
> populate_shadow_context() and update_guest_context(), so validation
> and the later context accesses share the Broadwell RCS0 special case.
> 
> Found by Linux Verification Center (linuxtesting.org) with static
> analysis tool SVACE.
>

I don't think this check is practically useful, as we already check if
lrca's ring GMA address really belongs to target vGPU, although we
don't check full context page range...but even adding that check would
be better than this one.

> Fixes: 28c4c6ca7f79 ("drm/i915/gvt: vGPU workload submission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> v1 -> v2: 
>  - Reuse the page count helper in both context copy paths, as suggested
>    by the automated review of v1 [1].
>  - Clarify the two-page minimum and simplify the range check.
> 
> Important note: v1 was ignored, I imagine, due to the fact that
> i915.CI.Full tests did not all have PASS status [2]. Since v1 patch
> only touched GVT-g workload creation and tests showed new issues
> on GLK, TGL and DG2, there is a significant chance that the issues
> were unrelated to the patch.
> 
> [1] https://lore.gitlab.freedesktop.org/drm-ai-reviews/review-patch1-20260529132430.1636603-1-n.zhandarovich%40fintech.ru/T/#m10cace1cbe046c03d2e77ed02d37ab9e9114b2ac
> [2] https://lore.kernel.org/all/178012771442.26597.9069021566063616599@6beec6c84f66/
> 
>  drivers/gpu/drm/i915/gvt/scheduler.c | 41 ++++++++++++++++++++--------
>  1 file changed, 30 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/gvt/scheduler.c b/drivers/gpu/drm/i915/gvt/scheduler.c
> index 15fdd514ca83..42cae61d3e79 100644
> --- a/drivers/gpu/drm/i915/gvt/scheduler.c
> +++ b/drivers/gpu/drm/i915/gvt/scheduler.c
> @@ -68,6 +68,28 @@ static void set_context_pdp_root_pointer(
>  		ring_context->pdps[i].val = pdp[7 - i];
>  }
>  
> +static unsigned long
> +intel_vgpu_context_page_num(const struct intel_engine_cs *engine)
> +{
> +	if (IS_BROADWELL(engine->i915) && engine->id == RCS0)
> +		return 19;
> +
> +	return engine->context_size >> PAGE_SHIFT;
> +}
> +
> +static bool
> +intel_vgpu_lrca_range_valid(const struct intel_engine_cs *engine, u32 lrca)
> +{
> +	unsigned long context_page_num = intel_vgpu_context_page_num(engine);
> +
> +	/* Workload creation always accesses the page at LRCA + 1. */
> +	if (context_page_num < 2)
> +		return false;
> +
> +	return context_page_num - 1 <=
> +		(U32_MAX >> I915_GTT_PAGE_SHIFT) - lrca;
> +}
> +
>  static void update_shadow_pdps(struct intel_vgpu_workload *workload)
>  {
>  	struct execlist_ring_context *shadow_ring_context;
> @@ -135,7 +157,6 @@ static void sr_oa_regs(struct intel_vgpu_workload *workload,
>  static int populate_shadow_context(struct intel_vgpu_workload *workload)
>  {
>  	struct intel_vgpu *vgpu = workload->vgpu;
> -	struct intel_gvt *gvt = vgpu->gvt;
>  	struct intel_context *ctx = workload->req->context;
>  	struct execlist_ring_context *shadow_ring_context;
>  	void *dst;
> @@ -220,11 +241,7 @@ static int populate_shadow_context(struct intel_vgpu_workload *workload)
>  		return 0;
>  
>  	s->last_ctx[ring_id].valid = false;
> -	context_page_num = workload->engine->context_size;
> -	context_page_num = context_page_num >> PAGE_SHIFT;
> -
> -	if (IS_BROADWELL(gvt->gt->i915) && workload->engine->id == RCS0)
> -		context_page_num = 19;
> +	context_page_num = intel_vgpu_context_page_num(workload->engine);
>  
>  	/* find consecutive GPAs from gma until the first inconsecutive GPA.
>  	 * read from the continuous GPAs into dst virtual address
> @@ -980,11 +997,7 @@ static void update_guest_context(struct intel_vgpu_workload *workload)
>  	vgpu_vreg_t(vgpu, RING_TAIL(ring_base)) = tail;
>  	vgpu_vreg_t(vgpu, RING_HEAD(ring_base)) = head;
>  
> -	context_page_num = rq->engine->context_size;
> -	context_page_num = context_page_num >> PAGE_SHIFT;
> -
> -	if (IS_BROADWELL(rq->i915) && rq->engine->id == RCS0)
> -		context_page_num = 19;
> +	context_page_num = intel_vgpu_context_page_num(rq->engine);
>  
>  	context_base = (void *) ctx->lrc_reg_state -
>  			(LRC_STATE_PN << I915_GTT_PAGE_SHIFT);
> @@ -1646,6 +1659,12 @@ intel_vgpu_create_workload(struct intel_vgpu *vgpu,
>  	u32 guest_head;
>  	int ret;
>  
> +	if (!intel_vgpu_lrca_range_valid(engine, desc->lrca)) {
> +		gvt_vgpu_err("invalid guest context LRCA: 0x%x\n",
> +			     desc->lrca);
> +		return ERR_PTR(-EINVAL);
> +	}
> +
>  	ring_context_gpa = intel_vgpu_gma_to_gpa(vgpu->gtt.ggtt_mm,
>  			(u32)((desc->lrca + 1) << I915_GTT_PAGE_SHIFT));
>  	if (ring_context_gpa == INTEL_GVT_INVALID_ADDR) {
> -- 
> 2.43.0
