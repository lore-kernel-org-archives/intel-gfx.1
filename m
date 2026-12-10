Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D21A606A688
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UpqO3wmc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XHv/0rhE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3384112AB4;
	Thu, 10 Dec 2026 13:34:58 +0000 (UTC)
Received: from fhigh-a3-smtp.messagingengine.com
 (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CE751128B9
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 08:39:46 +0000 (UTC)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.phl.internal (Postfix) with ESMTP id A6E4C1400228
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 03:39:45 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
 by phl-compute-01.internal (MEProxy); Thu, 10 Dec 2026 03:39:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1796891985;
 x=1796978385; bh=S67U5L4NXuDes9CeXAMa+ZapNSUz8ItdLjjs88bSG78=; b=
 UpqO3wmc4qornn10RhoTAzCpX/ZJ5zG/u7v7bo+XQhtzUpL+CmSjaPHg5mstdwQO
 u6JiS6qA6ZvDBfIct4ZVnPOrXK4ysybqAWKKvppEIbZz15x4taO5wQ+lL7trQdfX
 2814Hy+p1TXiolIfSnaCl42bQ8zauYEsrS+kfkLls0Zq/7F1VaRB2J+KaQIDPpuu
 qK8URttXinAGIMHeYBx9QIt17yWD0gq5XrMJ7870Zw+vWGUX7SWu6o20O8vvC1ia
 r2ZiENyzo3fyCmkYJ/yyK0Y8GU2uPKNS15O0xArA9shm8Muu2+3neM3CBScIW12s
 DRDm0mmtczlhLTFm9vX19A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796891985; x=
 1796978385; bh=S67U5L4NXuDes9CeXAMa+ZapNSUz8ItdLjjs88bSG78=; b=X
 Hv/0rhEgn2sMIXtHHgbb1uznxjuiVfrf8snVIi8WFliWlWfe/+0CTExx6QJ1w8m9
 lvTLVsMtgionseLbLxJeiQuO1LbUqDIdpYIAmzHymBF7WeCxkYjTuAWKf01e0pJc
 C1mVbmotBgIB908AxDs10OjjbpIuDPXI4RkSepaljeEHTSbjliXRKTzU5fkCyq4Y
 cJUtE8lxHj12zGctv39cTU/XUw6tMwmCWLtM01HK98d9ujfuXfe6BKSvGD1OOddb
 JnLUyLd6Vm6k5se9ITKJXMGhUnsr/vRmK+EhTMJ12VZNYIXTokAumezDO2vhB6QH
 dVChzKG8DwLjkLOpd09IA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796891985; d=pobox.com;
 mf=PGJhcnJ5bkBwb2JveC5jb20+;
 rt=PGludGVsLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:eOn/msMRZGZDko8EGLY3BpAb9FDE2QNtsow7/kRvpNiVVQZ
 roeM1E+ZkGgAT48Wvc7KkoWLqbDjShcHcHicWzj3kVXEFIeCZyJLYF8lulKIowSH
 oTfKITTr7S2tNyWXuDIwS7wdya50rYCfRDou6sGT55EBHJOY0QFeYuMEyE/O76ij
 gQLuOTzsSq4JvN6JAjxe1oaoiLPxlvJ7LuwyMcRr54nb+CWjsZ9HPSkJhNLSgfiJ
 cFrADxEvPD0JgMLuqHccqy560lM2GBwnX3NxyqW3rLoeva5bnybPzrfe7I30aQCk
 r259hmwQ0IipQRZnPiSMB1P5fv54etw64x98w/Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=14;
 hn=cc,content-language,content-transfer-encoding,content-type,
 date,feedback-id,from,in-reply-to,message-id,mime-version,
 references,subject,to,user-agent;
Message-Instance: m=1;
 h=sha256:pFw78IxxSzMJfXwob3U3WkamaU4uFvOmD6p1QThAXA8=:5UhAf1NBCqszNKP7lUzEVsKVUMPgk6ZRBcJkZNuCAG0=;
X-ME-Sender: <xms:UWUaa1-K-AY57buQ-gZOnwhH75HEbOi1TmthYonS7Lfk-dQkHeAX8Q>
 <xme:UWUaayqetDnpAx4Q5y40cxZQGnBQsss07wdeMYiyefY8s2xJt_HTq2P31Q0-LRnJX
 9EGJu0XS6vn6_tgiBxymX5ajODPIGK0GoB8twNpOPWIBjD6pxM9mQ>
X-ME-Received: <xmr:UWUaa-lb8mg1aa7y0Ybt3bZoKqy0yO0s39faDgTrQG9ODVin3EpJ-axU-c8nKRFKl5hfZ8jniVDC1JsrQGsM3xhwvKETXAlJ>
X-ME-Proxy-Cause: dmFkZTGYBnI1Rbwllm899fwPAAs5jAU+C5PgsW7fKwTed3sags3IjPCnYAF2WdcM9XeRW/
 hzCtyQwM9ZDdtFFR2aL9CrL+BIq5JPpA5l7WpKvn/5cxdXuoGAYF1ZU6r/haYhaUi99KqU
 BReMLuGTBqq6++UcfYSS3TNv//BYOC9nzzoZjIFMDah+M6vo0TOcBssEthPVxmlOo4njJ9
 zqhQWa8RZxRWRfxsXjghyvrchNPmkzzWyGYYnDZJajEeal8iiyM5g5u7bqQonrecnu0jiO
 LiBlGQQ20S/tudf1ZrggmffYAaWyjpPs0qTPpzVZq3jESXzAA5C5aMVTFG9vWKSwCzaABH
 BFeboF1A16wBqId9AASjZtqlZhTljfq05VuO0Ml8wm0f7MRj0D/Dukg8XSlSw8NYip+5m1
 A0Fn1YaX6guyu/YUcQVBXR8M6qCipbZtY6LAsJQO8VOHwSXpLILxnF5TmRZKNnCu1vYWZ8
 GNN11GaAQf6Nhx7CxuBQdNafTmNE3Gwfg3plK5QSE99MD8izh6Es5b5sjL7asa4dlzAzzc
 bj5xUSJ9f0Yo60ugleyCmdaA6iLRJpy70fJWkkVHyRxo2ujXNFImdlQd5gqAAyioKpMIAd
 98iy+SpuQ2WMW+vLAibaM5AjobjTtZxYJPuak98ShUkUEj/GYMgdZlffyQJg
X-ME-Proxy: <xmx:UWUaa5i5AS46r2jbHEXPwDltaaQGr0Q6nQQAJTaS94c6aOjaVoNVqA>
 <xmx:UWUaa2fwXVQrPPV-7OvuQwe6fTPWheMIVNBuJOeOJUhO6o1gLgsMpw>
 <xmx:UWUaa5hV3SbAyhDVw5siSDMk0j6NG7pmvqH70dmWLxtbY2iFvVTyiQ>
 <xmx:UWUaa-zQuYWkUjQX3XgM9-KACNxJdgLL527IT9VcZ2M1eiIJpOcGDw>
 <xmx:UWUaa_DX4mElo-a06HoOaJOzKz-o1W8Y7yUMuDpOIbROcQxJkBDdZ9WA>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 03:39:44 -0500 (EST)
Message-ID: <45b69d05-80ca-4981-9e09-254eee5c9e68@pobox.com>
Date: Thu, 10 Dec 2026 00:39:43 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org, =?UTF-8?Q?Mateusz_Jo=C5=84czyk?=
 <mat.jonczyk@o2.pl>, Holger Raschke <hraschke@freenet.de>
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:34:52 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 11:29 AM, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Apparently most (all?) SKL/derivative systems come back from
> S3 with DPLL0 enabled and locked but without the override bit
> being set.
> 
> Suppress the WARN for the missing override bit but proceed to
> sanitize DPLL0 to make sure it's in a state we want. During
> boot the GOP does set the override bit correctly, so the
> sanitization doesn't kick in there.
> 
> So far this behavior has been observed on HP 17-by0001nw,
> Dell Latitude 7480/7490, Lenovo ThinkPad T14 Gen 1, and
> NUC7i5BNH.
> 
> v2: Only suppress the WARN, not the sanitization
> 
> Cc: stable@vger.kernel.org
> Reported-by: Mateusz Jończyk <mat.jonczyk@o2.pl>
> Reported-by: Barry K. Nathan <barryn@pobox.com>
> Reported-by: Holger Raschke <hraschke@freenet.de>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17997
> Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization")
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> ---
> I decided that since this only happens during S3 resume that it's
> probably better to keep the sanitization and just skip the WARN.
> 
> It also looks like this might be how it works on all SKL/derivative
> systems. In addition to the already reported machines I dug up a
> few KBLs locally and also saw the problem there. Sadly someone has
> removed all suspend tests from the CI BAT runs so we're not
> catching any of this in CI :(
> 
>   drivers/gpu/drm/i915/display/intel_cdclk.c | 16 ++++++++++++----
>   1 file changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_cdclk.c b/drivers/gpu/drm/i915/display/intel_cdclk.c
> index 5d50f0e3b0df..9e969ac9c7fc 100644
> --- a/drivers/gpu/drm/i915/display/intel_cdclk.c
> +++ b/drivers/gpu/drm/i915/display/intel_cdclk.c
> @@ -1020,12 +1020,20 @@ static void skl_dpll0_update(struct intel_display *display,
>   	val = intel_de_read(display, DPLL_CTRL1);
>   
>   	if (drm_WARN_ON(display->drm,
> -			(val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
> -				DPLL_CTRL1_SSC(SKL_DPLL0) |
> -				DPLL_CTRL1_OVERRIDE(SKL_DPLL0))) !=
> -			DPLL_CTRL1_OVERRIDE(SKL_DPLL0)))
> +			val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
> +			       DPLL_CTRL1_SSC(SKL_DPLL0))))
>   		return;
>   
> +	/*
> +	 * On most (all?) systems DPLL0 gets enabled without
> +	 * DPLL_CTRL1_OVERRIDE being set during S3 resume.
> +	 * Don't WARN about a DPLL_CTRL1_OVERRIDE mismatch.
> +	 */
> +	if ((val & DPLL_CTRL1_OVERRIDE(SKL_DPLL0)) == 0) {
> +		drm_dbg_kms(display->drm, "DPLL0 override bit not set\n");
> +		return;
> +	}
> +
>   	switch (val & DPLL_CTRL1_LINK_RATE_MASK(SKL_DPLL0)) {
>   	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_810, SKL_DPLL0):
>   	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_1350, SKL_DPLL0):

I tested this v2 patch against both 7.3.8 and 7.4-rc6, and it also
fixes the warning on my ThinkPad T14 Gen 1, just like v1 did.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
