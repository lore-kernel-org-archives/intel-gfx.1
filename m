Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBB0606A33A
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 03:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjsK+Gw8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD50B10E625;
	Tue, 15 Dec 2026 03:08:37 +0000 (UTC)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D2A410E625
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 03:08:32 +0000 (UTC)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1b6202bd026so103281c88.0
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797304111; x=1797908911; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jl2LmM3/x35f7b0DaAckQZ2A9tn4g9oZDbucX4Xd3ls=;
 b=QjsK+Gw8/1EpiCu4QvtO8wQuCkq++pynHg2/ibvEZboeSofYCMVnvd77PocsMHRPJJ
 zvVTuy46KVGssb/cjZ1Zal7yzSJAhjD/IrXVFTvv3H/UqOP04fEtWOZ8JInlNnKFMYBU
 tla4NT/ue3hPbtBsU7x/6BI451dbKQ//6FtwnpjXZnHLckwdPPZDcGipKVW7SfQ2yCVU
 ZGyEoWqJ0+mEV3przQsjzz4qxOogqFO2sb37lELJZpaAljWxSyFwORv6lpjeqsNRdO7+
 V3q9mPiC7cFNHpcplvo78yCp328JRVyj2MKmODBlN8QICAV5Su5futdchJ58samDybeK
 albg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797304111; x=1797908911;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jl2LmM3/x35f7b0DaAckQZ2A9tn4g9oZDbucX4Xd3ls=;
 b=Xe27uYUx6uYIuSTmeLNKQg1W9FvSFsUA3TNLEIrr0Kp94ZM7M7yhCoSr8qZZ0z4YG9
 E65M6RPo/XEH/r2+jLJcrbKKkUWZrzMm/IL223UCEtcYv0k8EfCLBuh9H5TnhA4VlBwu
 T5qPb4Rrg0E6fT+BsQFRs6vQGPPu4GHcTo/Yawa7gMO96YI8jlEtiox+mEXR86mytd+R
 jm251w5EjZAM1YOt6i+touDibl4ZTt9U9/squ6yp2R7svwHcnyhXq9sZSdmfRyXG4MBQ
 3OAlEUE64k67JHijaew17JiO7aW45N6zNFrmSqGKF31ycicUpcL7SGHh6dwN/tOHe+ww
 iqHA==
X-Gm-Message-State: APuU4Z8d/JFHjuXlevBsy/4OAcZlOXJ6iy+b1K3vQfLL+7legpdz37Mx
 UklRtb04oQyuGThN/N1FQt9PLeDee6y3HO7+LDtYIYQlGSDRHxJBZovo
X-Gm-Gg: AZFdTZccwPW8VRfyDA7wSLydgcUB5PHWkC0uX0OJBmKzdsSAMLrYfWVpVi77zdSr3nY
 2sKGU5QhAnMun3MNtn3gAbqCAIFkg+ZGbDNOsNmUgB3e0kDYo5vN7slwvAMw8tBb8+ZjOxIMfBP
 5srgflcRqNrmgR6H+rPQVHwDinhoRosmeylO+StzfmyXIgtJUDaiapnGNzuRip03L/s5e3QOlIi
 keKxO69reVXcQVjHPv8gQ6BP7fOxEmSwlGcnDJOFakXIxF+7zqHql3RW/zmeYxNQTeORCuDZKb7
 Pyx85Z2iR8p/dv9JVaFI8yoSHov2HTQ8uUsXgKXwmOPo38G4q/recI6d97sc/7oQtWbG0/quN2+
 zUzLA3K9HUHzI95hmGoUSQZ1jhDo/vwMR8euH5CeoKtomGX/bPYbDa7cOSCUrStUU+7aPOYE5pW
 iLxOuKDnyZ20qoTh4YgSq4DFLiW3dDSu1EGlpbjwre0y4Wfj/7QHwT5aOeQBr6lcfkqHe9UsKTw
 QSLJIB2l2/x85VxIGEBKINDxv2HfckzxpKy+z4H4U1H6NOutgCq/9/Bo+PrX1+WAFMbUCEqaISL
 mmJox2TjSVHoRCY+ZWcQyYUnseCy3UalKbT/EZJa6kgH+D3nxCsMXtSlPA==
X-Received: by 2002:a05:7022:ed0e:b0:1b7:7c3d:552b with SMTP id
 a92af1059eb24-1b785edbff5mr182699c88.5.1797304111137; 
 Mon, 14 Dec 2026 19:08:31 -0800 (PST)
Received: from localhost ([2400:2650:24e0:bf00:cc77:213f:afc3:65e2])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841bdb5csm1163770c88.9.2026.12.14.19.08.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 19:08:30 -0800 (PST)
Date: Tue, 15 Dec 2026 12:08:28 +0900
From: Zhenyu Wang <zhenyuw.linux@gmail.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Cc: intel-gfx@lists.freedesktop.org, andi.shyti@linux.intel.com,
 krzysztof.karas@intel.com, krzysztof.niemiec@intel.com,
 jani.nikula@intel.com, janusz.krzysztofik@linux.intel.com
Subject: Re: [RFC PATCH v3 17/25] drm/i915/gvt: Convert wait_for_atomic() to
 poll_timeout_us_atomic()
Message-ID: <ayCvLNCHSavsJLSz@dell-wzy>
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
 <b5162e8ae2422439a9c93de51340c72c2b9a4c49.1796722009.git.sebastian.brzezinka@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b5162e8ae2422439a9c93de51340c72c2b9a4c49.1796722009.git.sebastian.brzezinka@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 12:58:33PM +0100, Sebastian Brzezinka wrote:
> Convert the wait_for_atomic() in handle_tlb_pending_event() to
> poll_timeout_us_atomic().
> 
> poll_timeout_us_atomic() has no clock and only charges its udelay()
> against the timeout, so use a 1us delay. The MMIO read in each poll is
> not counted, so a wait that times out can last longer than 50 ms.
>

hmm, yeah, I didn't realize i915's wait_for_atomic really not counts
that...so is this to prepare to abandon i915 wait? I think this change
is fine.

Reviewed-by: Zhenyu Wang <zhenyuw.linux@gmail.com>

> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  drivers/gpu/drm/i915/gvt/mmio_context.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/gvt/mmio_context.c b/drivers/gpu/drm/i915/gvt/mmio_context.c
> index a93999ba8092..b871dd2f9510 100644
> --- a/drivers/gpu/drm/i915/gvt/mmio_context.c
> +++ b/drivers/gpu/drm/i915/gvt/mmio_context.c
> @@ -33,6 +33,8 @@
>   *
>   */
>  
> +#include <linux/iopoll.h>
> +
>  #include <drm/drm_print.h>
>  #include <drm/intel/intel_gmd_misc_regs.h>
>  
> @@ -45,7 +47,6 @@
>  #include "gvt.h"
>  #include "i915_drv.h"
>  #include "i915_reg.h"
> -#include "i915_wait_util.h"
>  #include "trace.h"
>  
>  #define GEN9_MOCS_SIZE		64
> @@ -372,6 +373,7 @@ static void handle_tlb_pending_event(struct intel_vgpu *vgpu,
>  	u32 cnt = vgpu->gvt->engine_mmio_list.tlb_mmio_offset_list_cnt;
>  	enum forcewake_domains fw;
>  	i915_reg_t reg;
> +	u32 val;
>  
>  	if (!regs)
>  		return;
> @@ -398,7 +400,8 @@ static void handle_tlb_pending_event(struct intel_vgpu *vgpu,
>  
>  	intel_uncore_write_fw(uncore, reg, 0x1);
>  
> -	if (wait_for_atomic(intel_uncore_read_fw(uncore, reg) == 0, 50))
> +	if (poll_timeout_us_atomic(val = intel_uncore_read_fw(uncore, reg), val == 0,
> +				   1, 50 * 1000, false))
>  		gvt_vgpu_err("timeout in invalidate ring %s tlb\n",
>  			     engine->name);
>  	else
> -- 
> 2.56.1
