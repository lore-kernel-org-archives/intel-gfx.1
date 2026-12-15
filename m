Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3630606A31D
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBjPAtWA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A7D310E2F9;
	Wed, 16 Dec 2026 00:59:32 +0000 (UTC)
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com
 [209.85.160.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 869D110EDBC
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:21:07 +0000 (UTC)
Received: by mail-oa1-f44.google.com with SMTP id
 586e51a60fabf-486f013db83so459176fac.0
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 12:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797366067; x=1797970867; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uWmxVJMYLNoeyR3bSKyfHkFdASge/gEFM69ZhGFEWLI=;
 b=PBjPAtWAGdk6jdnln9tZGKMjqX6NdGI2jU8jFIwKlN3tpkZW6DP2Dry7jFo1UQwSGb
 /FlvlmxEEfCrxF0UPRIVe194gFSEaPlYWGsRwW8qBVMR4rwnaDY+s+BsYEfCLwqgc3aG
 Jay04tqb3pSYWTj1SRuBSXF/LHjBtrCXvjTs4D2guJTd6VGg1H8SIfd7JG14YpVCnsUB
 1AqdSEOYEPiiBL+wEHS+XKf8cmpATNglD1NIv3cz5HysJRLVWHnS9HWHQW6KFOJ6qcYT
 BG4nn81dAKUqJ0N5GoS7vNlybACQ0cY06zOjN8WlkUmxY/I8Ga/m1ROVBfV9unwbxzBy
 Airg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366067; x=1797970867;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uWmxVJMYLNoeyR3bSKyfHkFdASge/gEFM69ZhGFEWLI=;
 b=sp/bBX6WP4504Vi5YKhBn7LRvzh3jF0FQAncllVHgsQeGYUzYQ336grWKWmIXGHhAr
 wiRYyp07fvBfG8itXsYcbttyrx2qpzi7pe/I8iIAU862BbodINcYbnjDGRdD3SlK9zFQ
 fqAgigGr1aqtswtXtRKK1t/P/pvtrXX0XXDuHyAjYy2KNzRdP0DaaezbU5d6FMcRp1b0
 oEHdsfa8m4eAyS0+y4rU1ZxrRl/McFE4mOhK7SukYDvzzEl1epQJYLl/i5Deqh+LSgYo
 nptxUk5kqXpfh8f6SdyA25HPGfF/y7/Dn1FYdBRyQnnmwjuzYNmkTuYL5IXKpG5QLVzs
 ejgg==
X-Forwarded-Encrypted: i=1;
 AL+hErF9OCyXyS9Pp4LNZ0+t9B4YTnoI3Oih0ejX8XbOQwhCf/HlaHJxaj1y9qkZJwIQ9wrdCB5QNIaAXtU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2gwpcABAIe+bCKh8EMiMH6CXF6dDZ4hkTO+dCQCxHnU+0Dcjp
 k05kfFcfZeWF5+0v71bESkBYmqEQGE6+cF9sno6fbYMZSeRiqi6IeEaa7MWxIYxH
X-Gm-Gg: AZFdTZdVpnRBMPyDdV0nZH+aw4YPDo9r5AKLzcfKwVFfn3/IkbuE88+nQTMooCsIV5j
 mCtCKyPPlJ8ldwmkJ0wk0HdwE1DvlejLVlZ2/4uz+O8mDnmL+l1OHl5qtrnSeGA4oIc9f+3FXOR
 sFs4Ab/xQtylDHPpOdNub8fWebcG8ooJV0wNOw7qlUqOoS5udg5FqOsp/8Dl5ZZT74r8+2ptshg
 XyG2zpw3nfGpanmaU3AXJQ39GNb540wN7ZkIViTqmKVwlOTLJEa9/AcwtZ1ncyvunzu3r6CRdIA
 HuTOiVeLDKS+PsDcyoCNeOc6r+15HR6kzXPrUdsTX3k+D24bKM/3HYrutw3vmSSZ8+VYAJ78l09
 p8duESn9AKJ9MgNULbSiFIN4I/ljQIOf89HyQ90m4wbnBZz75q5HLH3gtl6+PaYf7RG0Anz47Op
 3m9k3+MiEBaBrbsWqaVN9JAV1yQ/bJhww9c35GRXkDOnrrhjZlrNOzCYEIE5oTw6MYWmzEE9Pxs
 89xhoV9spkmpna3mUHPP/OJEPExz2nHO6+n9MgoL0img2esE7lsrnExJbqa/u3/QK4vgAPpJ77L
 q+KQSOdpGf8GDIjdhxDMTuqeSO+vqAuHXzWRjV6FyAJcHw/XRUvqzuJBbgwrDwMT/diUcP9IvRd
 t3v4=
X-Received: by 2002:a05:687c:4291:10b0:448:908d:27e0 with SMTP id
 586e51a60fabf-5090c5f6244mr230057fac.4.1797366066632; 
 Tue, 15 Dec 2026 12:21:06 -0800 (PST)
Received: from [192.168.1.149] (174-20-121-108.mpls.qwest.net.
 [174.20.121.108]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm2381637fac.5.2026.12.15.12.21.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 12:21:06 -0800 (PST)
Message-ID: <11a4bfa8-5895-42f4-9a20-1e408d6cc0bc@gmail.com>
Date: Tue, 15 Dec 2026 14:21:04 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org, =?UTF-8?Q?Mateusz_Jo=C5=84czyk?=
 <mat.jonczyk@o2.pl>, "Barry K. Nathan" <barryn@pobox.com>,
 Holger Raschke <hraschke@freenet.de>
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Language: es-ES
From: Tim Schoenheider <timrs2998@gmail.com>
In-Reply-To: <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 00:59:31 +0000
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2 also fixes the warning on a Google Pixelbook Go (Amber Lake-Y,
8086:591c) with MrChromebox coreboot 2609.3, the machine the commit in
Fixes: was written for [1].

On stable 7.3.8 (Fedora 7.3.8-300.fc45) the WARN fires on every S3
resume here, 9 of 9 today. With i915.ko rebuilt from the same source
plus this patch and loaded in place of the distro module: 6 resumes,
no WARN, one "DPLL0 override bit not set" debug line per resume, no
i915 errors in the log. Back on the unpatched module the WARN returns.

So it is not only vendor firmware that resumes without the override
bit; coreboot does too.

The module build and the suspend loop were scripted with an AI coding
assistant (Claude Code).

[1] https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16595

Tested-by: Tim Helgeson <timrs2998@gmail.com>
