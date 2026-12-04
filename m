Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FE9606A322
	for <intel-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 11:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=cMT3K5Y5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9067112ED2;
	Fri,  4 Dec 2026 11:06:55 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25E1110E708
 for <intel-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 11:06:48 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so6736445e9.2
 for <intel-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 03:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ffwll.ch; s=google; t=1796382407; x=1796987207; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:mail-followup-to:message-id:subject:cc:to:from:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LptF2zRIMXCWARwqLJ+dMsvgyegQ8Kk6hjrtcK1dfU4=;
 b=cMT3K5Y5G91fskX+3mJTB3IsrGJT2BqTaNW4IYfJnhSSNqip04X7QwX3TdOmfXGKsk
 IjIjchiShKTJdvJRtyfdN7bUXolCCgViO3Qda9B3lta/BETWfRD4+oAtNtLKKUy5mRD3
 BVvx0Q8bHsqeq/GOEBIRbEWi/xY3ojDk487K8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796382407; x=1796987207;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LptF2zRIMXCWARwqLJ+dMsvgyegQ8Kk6hjrtcK1dfU4=;
 b=tw8fn1g6SnXYIKxHXFRMslOsuyHcvWLul5LekgmaFYCTX2yhVZRVNKVna7cWf/NZbu
 7OIBgkIM8t8866Bztq3pWNbglsuI3XUmAePrD3Gep8K7iGrP18tQoFZKzjPewK11LkLo
 aW16LO1ya3sC1R3M/de7oamKvA/5KfHZfQ+Pqoo3a+FKb8CBBlN1tN3lcV5Gnwcn0wnx
 r7KDqRAlc2W0XvWXp1zfg/riMCF5ipS2B2qIObX067o1PoyD7wYkSYQsATOWP7ayl/Wt
 UL8AI4ZgPE5hQM5nNt75nvZb/rY8l8bPA08K8qIOUdy2WphjfXQjzOnllN1/DdnTQsUY
 EOQg==
X-Gm-Message-State: APuU4Z9YL77DHpbNaHSwH3Q66msdNy6y9cR5lDaERMNIcnDLfbi2F6mr
 FUEYaotd4Lax+X8AP/aQtMuGFWS7Mn/9fmiF/t3idpTrsNxJQYzgSOFGQPUyN/TetZQ=
X-Gm-Gg: AZFdTZd5LKDrhqygtguTqEUdjg1IBwa2VTmUNDRr8hf8zISTZNfKqxVkgmGwh5u5oy2
 qnyDgzoXWo43quB1jHUWWZJxHXw2DgFU48VTjE9P7s7PYDMq27ixknOplWbN3/45dVhYvSYlu50
 ZnKZMJ/dCUA6xgO1nIzPH35gZpDix5H6zbeFdFckUIXHRcqU73w+oS6lWcQL5q6PpBUsH1+Vp+N
 Q55EdctLzeU+xai/i6ZWqDZknCkWTUDKCt46qfZyb4yQ70qBMR/psZQ3CQy5llu5WZuTezcrz50
 O2HfvwcPGJjBQQQQdv/a1FwQ8hnqFiSZeGQ7C8cZA4+QY92NOBCa1sZuurTDfEn2yhN2MnkRwah
 C3DsYDVWVkoAqkXdfy9L13jkM2SnKAMIAQGOdn9X8+F5EtDs9yPvqFaugRCIVZIZs0s735kJUv2
 LJUQMLblwLT3gIePXhFeSyB0+HLoADCkjkGE3swbXullglWpXmjzLwhdEfYideLZy9F/4c7RtIE
 mYakTxlf60avT0B+K/PbCgD2Rlz3aNP+AsGPcxL1gviy43Bs7La6dEsrJTCuBfVaxQ4oA/twQuX
 FtOXabJQ/IpPpiX7NJ6/YkEddavU2TxuiQmQjbs=
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bbeb603179mr33919285e9.0.1796382407177; 
 Fri, 04 Dec 2026 03:06:47 -0800 (PST)
Received: from phenom.ffwll.local ([2a02:168:57f4:0:5485:d4b2:c087:b497])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea29f9fesm43087835e9.10.2026.12.04.03.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 03:06:46 -0800 (PST)
Date: Fri, 4 Dec 2026 12:06:44 +0100
From: Simona Vetter <simona.vetter@ffwll.ch>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dave Airlie <airlied@redhat.com>, Simona Vetter <simona.vetter@ffwll.ch>
Subject: Re: [PATCH 2/2] CREDITS: Add Jani Nikula
Message-ID: <axKexJFvaK6OG7Zl@phenom.ffwll.local>
Mail-Followup-To: Jani Nikula <jani.nikula@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dave Airlie <airlied@redhat.com>
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <20261203204011.28738-2-jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203204011.28738-2-jani.nikula@intel.com>
X-Operating-System: Linux phenom 7.3.3+deb14-amd64 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:40:11PM +0200, Jani Nikula wrote:
> As I move on from drm/i915 and Intel display maintainership, it's a good
> time to add myself to CREDITS.
> 
> Cc: Dave Airlie <airlied@redhat.com>
> Cc: Simona Vetter <simona.vetter@ffwll.ch>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

Acked-by: Simona Vetter <simona.vetter@ffwll.ch>

Thanks a lot for all the work and care you poured into this, really
appreciated working together with you over the past more than a decade!

And all the best for your next endeavour, wherever that may lead you!

Cheers, Sima

> ---
>  CREDITS | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/CREDITS b/CREDITS
> index 226a71e45edc..dd5a1028cda8 100644
> --- a/CREDITS
> +++ b/CREDITS
> @@ -3087,6 +3087,13 @@ S: 2364 Old Trail Drive
>  S: Reston, Virginia 20191
>  S: USA
>  
> +N: Jani Nikula
> +E: jani@nikula.dev
> +D: The drm/i915 driver, DRM subsystem, Sphinx-based documentation system
> +D: drm/i915 and Intel display maintainer 2014-2026
> +D: drm-misc maintainer 2016-2017
> +S: Finland
> +
>  N: Sekhar Nori
>  E: nori.sekhar@gmail.com
>  D: Maintainer of Texas Instruments DaVinci machine support, contributor
> -- 
> 2.47.3
> 

-- 
Simona Vetter
Software Engineer
http://blog.ffwll.ch
