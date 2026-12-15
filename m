Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2294B606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 03:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOchdyEF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC83F10E097;
	Tue, 15 Dec 2026 03:16:56 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEDB610E097
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 03:16:50 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so124407a91.3
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797304610; x=1797909410; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SfqgWzP3JL8xTHd4Z0pouPQxzUaUZz15cb42hZaql1U=;
 b=OOchdyEFfHkkXLn+KlgjZepqi6oAHttfj/BqXSdh9bhshv8xVIY3mTtiolXTqtckTE
 JKlTf1DlD7JoCJXbX1h+abc9PXl1Vse0aaKUbcAa1VXYb2jtIn0fmCbhKo/V77LS8W7/
 ZY5fMcjeBtbZPpD6gp2vL7Jay4S0FKQ8/B24t+pKED76x9CtlbhfBuVc2ubmz3dT/knx
 TYGPQDHn3N8XXPOYMdySyP1saucGPI/vAP1KKmDB6v+0rfRAjd/ISYdr0Sdar5PqAgAy
 WQzTpqmIZNUvu63LISXTX0rbuH+BFXskzZDyqY9RgyY511DUNmY5Dao/Pc12wL86FGc1
 fuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797304610; x=1797909410;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SfqgWzP3JL8xTHd4Z0pouPQxzUaUZz15cb42hZaql1U=;
 b=FJawM+8gJ/15BjrhoAJ9gGOmDG4jJazBKyxfCZ50FcimV9ZOUC+ulqkeonGfqHP5zM
 q5QBdqFz6TcwwzO36ZzrXY4BmBQmzO/tYnev/PkVFIz5Y7SN8TwdHNtEukD7moPy3JnB
 iATbpujEZKLwA5qCo4gucI3G5mxJZyjbFAqGs9h+D62e0M1uE96I+59imtvXj67crPGO
 N4lsSRJizzcEUX7FYHZWVptYakwLYYNGqzMWH6IyUwFYM7ufNiZpNmWXC0Nh7uEi7TV2
 AjcfxYpB7+hVukiPFkXdq4xNOurcjbq0Cc+psoHlmYTI6n8kvsSlNLZoE7G3HHG9qHNC
 zGCg==
X-Forwarded-Encrypted: i=1;
 AL+hErFgA1qA9eZ+lX9PVj2UG7gI5FZOxOqtwpD+Cz7/kJZqfAiU4udlyBjofLVmHI00ENQVG+RlSSfEGVk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGay9Hy6I7uFinewZSs+G0EY75TblsszEIQ1WNen6O/57ZpeJ0i
 1Zbn6mjQnUYENPdDXY6zveEgzoOgaWuQ52FdlK4gzqnfMsFhPVjaqryC
X-Gm-Gg: AZFdTZf9sx3yDFl0Cpa8KtBI/Ljrf+8DWNQxmYvIAVsrAHKm9bMZQqf7vK4IOL6slQx
 EWHY/1nfoeft/6meD/XD9EqWSghItr6a+HOhWfQOGC7TOQU4uM/HeeFsuYeKWWrd0uc+XxG6YZz
 OjVdHnJbVx/TvgBiuFybQuAuqtQiR3jc+X79qiW6Dtb3t++tV3FHM8FiWJhP6//VhSn/cmjL8We
 C18ELJlrwpPhtiYYnL+LA4PwrvCbf5lk6gHwTT20Kof/isBCM4RcORr+HsYVgDcVkaSHqVNdXdz
 PLoxmJ9Jvh8dzGs6Visvl+KGWMPf/A7K1sPlQB06/QN3uJEqq6ypIjFGe/xAiuZZyodzUEQ6rqR
 hIqwY9DnMYBq79kRftG9iU948WIEf9x4zAP1uuuEj0wColBUrQSVSgHcWOMotIysmLE1Svtl/a/
 67bA6BxYGGp14G4pgaDIsI1Y1rtiOpcSdfLy+TyPyNWR96vEkvAPlF6ItccxtRypJTDsWThyPhW
 9W741D2HZMhx86GCKO5a0jqUJl5kySudwLpwY8IeT9GLkEh0MEBzYy3b4n0rc9S3E4CdGjxhjAx
 hoUvgVr/rla1iXrbhj7wrZgEmVQh+bej6WZZoHfkThTXwZXFLcGhd04t
X-Received: by 2002:a17:90a:1c97:b0:3b5:dd3e:91a5 with SMTP id
 98e67ed59e1d1-3b8ea002e0emr4173512a91.33.1797304610368; 
 Mon, 14 Dec 2026 19:16:50 -0800 (PST)
Received: from localhost ([2400:2650:24e0:bf00:cc77:213f:afc3:65e2])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351edd6csm680950a91.10.2026.12.14.19.16.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 19:16:50 -0800 (PST)
Date: Tue, 15 Dec 2026 12:16:48 +0900
From: Zhenyu Wang <zhenyuw.linux@gmail.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: zhi.wang.linux@gmail.com, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 ping.a.gao@intel.com, intel-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 matthew.auld@intel.com, thomas.hellstrom@linux.intel.com
Subject: Re: [PATCH 1/2] drm/i915/gvt: Fix potential GGTT leak on scratch
 tree failure
Message-ID: <ayCxIMQVEEf7aJRP@dell-wzy>
References: <20261204133112.1953285-1-202300460064@mail.sdu.edu.cn>
 <20261204133112.1953285-2-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204133112.1953285-2-202300460064@mail.sdu.edu.cn>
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

On Fri, Dec 04, 2026 at 09:31:11PM +0800, Tian Xuechen wrote:
> GGTT allocation precedes scratch page-tree creation. If the latter fails,
> its local unwind releases only scratch pages, and the outer vGPU unwind
> skips GTT cleanup because initialization did not succeed.
> 
> Drop the newly created GGTT and clear its pointer on this failure.
> 
> This issue was found by our static analysis tool under development.
>

Oh, exactly same patch generated by AI tool was sent before, pls check
my comment then.

> Fixes: 3b6411c2c205 ("drm/i915/gvt: implement scratch page table tree for shadow PPGTT")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/gpu/drm/i915/gvt/gtt.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/i915/gvt/gtt.c b/drivers/gpu/drm/i915/gvt/gtt.c
> index 5056a5887b31..17d61548ec05 100644
> --- a/drivers/gpu/drm/i915/gvt/gtt.c
> +++ b/drivers/gpu/drm/i915/gvt/gtt.c
> @@ -2403,6 +2403,7 @@ static int create_scratch_page_tree(struct intel_vgpu *vgpu)
>  int intel_vgpu_init_gtt(struct intel_vgpu *vgpu)
>  {
>  	struct intel_vgpu_gtt *gtt = &vgpu->gtt;
> +	int ret;
>  
>  	INIT_RADIX_TREE(&gtt->spt_tree, GFP_KERNEL);
>  
> @@ -2420,7 +2421,13 @@ int intel_vgpu_init_gtt(struct intel_vgpu *vgpu)
>  
>  	INIT_LIST_HEAD(&gtt->ggtt_mm->ggtt_mm.partial_pte_list);
>  
> -	return create_scratch_page_tree(vgpu);
> +	ret = create_scratch_page_tree(vgpu);
> +	if (ret) {
> +		intel_vgpu_destroy_mm(gtt->ggtt_mm);
> +		gtt->ggtt_mm = NULL;
> +	}
> +
> +	return ret;
>  }
>  
>  void intel_vgpu_destroy_all_ppgtt_mm(struct intel_vgpu *vgpu)
> -- 
> 2.34.1
