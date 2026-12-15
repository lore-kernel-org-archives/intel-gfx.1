Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB1C606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 03:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNAqWnDd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4182B10E7CA;
	Tue, 15 Dec 2026 03:24:58 +0000 (UTC)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03EC010E7CA
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 03:24:51 +0000 (UTC)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b546061d58so679163c88.1
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797305091; x=1797909891; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=n0mcsZZPjkO2WmbiSIR1clWBB+mZmIz1x98euZRrrxw=;
 b=tNAqWnDdlS3aIsj+G+/o0v7vCPXSZ1oJD0DUFiaUD4fBZWc1T8Q2rxcguNIE6qKSgS
 4JorJWBjpSpiHWUXZS35U1FCthYwys6+HtpNKVmEuRriCvzb73dTjfKJc/FS5Bv6zWZR
 yVNIGZDIRJkicKp+j50Bs7nkL6jFgiongTLt6l/5aJqaoy6lcETwqUz2cP6V/FaLyqti
 8YXvRBztp0ViVRmcrdyB2N2ztEm51CZ/waHavKH1GC+NqlLnlPdfdZT8P+jFBZjVjRKJ
 UPSB/lq6Tzx5Jlai1w2AV/TMxGR/JuxsnOhNUH7Y9LUkAcejw4CTPPUFylpH8hBmKQ1K
 aBDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797305091; x=1797909891;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=n0mcsZZPjkO2WmbiSIR1clWBB+mZmIz1x98euZRrrxw=;
 b=fI9IAChWbvLKc6OlPsom01ssO+6Wl/uBl9K7e56luNzwNoJc874XoFq3/xCpGeokFj
 41ignjHE2+VpC299NmvK7ModQnranPg+E7H0JfD/GRaNlWfSUagP+8bwX2T1D2pxFV8K
 FRnovYfeX8+WwdkljkxRfQ53+zy9YF0h1OLiR7/uxyKwwxfPYCxkxSukaW5uCfW33m97
 L9hkmThNXSRUfZrg8X3My2sf4Slg4/z2n9AORN8FiYsx8+tegqrpWpTovgJKT9MoL02E
 y4GOV/gQqar003M+MZU0rV/Ba1RX3GESryx1i0z4PKzAZ6cvt04J+bUBgtVrlRwPI4FC
 WgFg==
X-Gm-Message-State: APuU4Z+nqvTl6yrnVlk8XDNNrhIPSFHWqQ8FtDDs+6XL2I6vw9w2PRX0
 nwa63uJyNsi5QHsYdK60dog0vAqffXrE2lhcRDUy2ojel3nU68VI/KWa
X-Gm-Gg: AZFdTZdglJfnSDxn2ew+YhZ9EXEfy0Z22TpoQfE8ykqxYlNk4YtPWqLHXsWrY2nzWEn
 ByunKs/hflp/SXHI8S7kkWiR3KIQQF37C9rEGOy6rt2aMA4pJJAIFiFElaZU4Ebw66t17LUPo2u
 62TpsmCJQfr5oABSXo0+G8eYaWKvJRWMx06QVkqrNFfadq3UB6fdqWHfW56aXmFkR7LFWEXa8NY
 TQs6keKHAiIRdMi7AXcRlWPbJq2SyYGiqrWNGrurmL05lfKx66ZfDT3JnVistZ6UUY4rlQMYH9i
 X0D05wH9RZkiG+lc3gtpLzUaZ4O0cxYQOtMIv1SocONo70YlS9iuwXgd7ZMjZGrUjU5jyUEpdvR
 eYDEH1MhkbqaCcLWP+VT6vswY4ZGWpZIvcqn7Iso/u5fwozKAOTeu8pSzyOdeal+taNIJj2nWpO
 pWyyhTN6kTmKol9421fWjkeCqw7TEC8yETVw1wENgn2YvmCO+HoapPjUi2sn8B/u9DhpnL63Zts
 cZd3vVHjaC7Cqi81+ebq0iSwHTfFZkZ9h4AKE9dPKncTrMK/2yciUER2IWVc8ZH4DoYNTr6LVm3
 CL7QroURb+6wJyizzSL8iAfFyZ7A+4z3lh9T8+FAPbMIOTSHX/3fBonM
X-Received: by 2002:a05:7022:ea81:20b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1b625190564mr6181357c88.6.1797305090996; 
 Mon, 14 Dec 2026 19:24:50 -0800 (PST)
Received: from localhost ([2400:2650:24e0:bf00:cc77:213f:afc3:65e2])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm1333516c88.2.2026.12.14.19.24.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 19:24:50 -0800 (PST)
Date: Tue, 15 Dec 2026 12:24:49 +0900
From: Zhenyu Wang <zhenyuw.linux@gmail.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Subject: Re: [PATCH 0/3] drm/i915/gvt: change display register includes
Message-ID: <ayCzAfMqTI3IO6Y4@dell-wzy>
References: <cover.1795802238.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1795802238.git.jani.nikula@intel.com>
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

On Fri, Nov 27, 2026 at 07:59:50PM +0200, Jani Nikula wrote:
> Prepare for using different _MMIO definitions for i915 and display.
> 
> Jani Nikula (3):
>   drm/i915/gvt: rename display_helpers.h to display_registers.h
>   drm/i915/gvt: group all display includes in one header
>   drm/i915/gvt: reduce some display includes
>

Looks good to me and sashiko suggested change could also be included.

Reviewed-by: Zhenyu Wang <zhenyuw.linux@gmail.com>

>  drivers/gpu/drm/i915/gvt/cmd_parser.c        |  6 +-
>  drivers/gpu/drm/i915/gvt/display.c           | 11 +--
>  drivers/gpu/drm/i915/gvt/display_helpers.h   | 37 ----------
>  drivers/gpu/drm/i915/gvt/display_registers.h | 73 ++++++++++++++++++++
>  drivers/gpu/drm/i915/gvt/dmabuf.c            |  4 +-
>  drivers/gpu/drm/i915/gvt/edid.c              |  3 +-
>  drivers/gpu/drm/i915/gvt/fb_decoder.c        |  8 +--
>  drivers/gpu/drm/i915/gvt/handlers.c          | 28 ++------
>  drivers/gpu/drm/i915/gvt/interrupt.c         |  3 +-
>  drivers/gpu/drm/i915/gvt/mmio.c              |  3 +-
>  drivers/gpu/drm/i915/intel_gvt_mmio_table.c  | 26 +------
>  11 files changed, 85 insertions(+), 117 deletions(-)
>  delete mode 100644 drivers/gpu/drm/i915/gvt/display_helpers.h
>  create mode 100644 drivers/gpu/drm/i915/gvt/display_registers.h
> 
> 
> base-commit: c365fe77cc4964431963813514be95adc0cfb56f
> -- 
> 2.47.3
