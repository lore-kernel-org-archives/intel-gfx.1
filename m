Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94285606A31C
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 12:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=b9mlvKe+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27A2510EF3D;
	Mon, 30 Nov 2026 12:17:05 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 797B710EF5A
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 12:16:59 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so89787265e9.0
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 04:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796041018; x=1796645818; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zMWtIElgCedWDoY8volpR1Nobe9JanRlMWQ+LFCVuT8=;
 b=b9mlvKe+Zy5R5M4svuC2r9sNnKbDU5gANcYcQ6LZd8SO4Mcwp4lT2PQkdaVeUpQfz5
 PFpJthIGF5zzKMhNNYa6A+eVMn8uOrhInI367DvPSbQgPlC3kR3Dl2K+spd6xi0nddMT
 /TD2KcWYspqw2Pbgi5Gd8h4SPpFhiaz5QLZ0pVwDJ9BKdyLbZk/Z170/g4I3dl6+E5k3
 2Wt3GLyUhkRmoIOcLEC+7/nFAoWxWfKegEJckqv9q01kBD7NzkwdTlUod5aEGqrusV1O
 HUyjnR9qnIr0pTVHvuu3AVzjcd99zp39+9l+cb1oTYJeESPLSd/IGwd4+BPDXxa0Xppj
 DpmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796041018; x=1796645818;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zMWtIElgCedWDoY8volpR1Nobe9JanRlMWQ+LFCVuT8=;
 b=zJnPjSYgHpalJ7MgJ1V6vaEF5I4kIlz9bvVDt/+HTzAPFPF4a8L81EnvG9V9bC/EZX
 f/JVEo7JQa7FP76xNBaF28Q38Jqdl3mhF5ES5cqAE8W1oLgkhe6FVhoNrUNwgKKMMTSn
 jeC2iybeJw/2e1TipK4sqmyTTfAu0xcyMMTwYPibvoBUtJl57NxpH0V7oiLJE/oc/g0Z
 d5inUaogZykTvHbEg/1xsKUluNVYCxhw2h8T2fxudhVe/3gtarE5E/u4vwIexRa/mFdG
 X8DdwqxRG0Ts0hFvJZbf1QND8mEfc9t4jwgEVQiPbn306YErFghrUls0iofMEgLNmpwv
 JnFg==
X-Forwarded-Encrypted: i=1;
 AL+hErEBPUIXNXyYf+/Ds4Syg3TkIj9lz+bqWpVUXwnFebeCZct4Q55UL7eJymzgbuhAvY4SX9otFnRC4+k=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+KsOF6C1LMSWyoFk4nSdcYSmf7WUkQzjq0DbjcV2bcl+CiCIjO
 FFal8X2CML+jS161/7tgQF0olkdLAHu5dWW4BiQRjEIqFFko0ON+lKm/nzUUzZJL6Mc=
X-Gm-Gg: AZFdTZdGO7FHXvBn4MiykBIt9PoTrakLiYNFnd1+os7TIAJTeoGa2TX0fduTmIz9GV4
 Khlplv4LsU84xSz63W+barsP3sODbXgcvVOimLB0SuozuhZ2UQzp1TQTfAVQqkov/92IVPbfvkI
 7dWOTE4iCc4Xiy3XXPOxvTAywHOfOAV39jlb82eRhOnd/rpptbhFQr2befabqzy/8+BREcQzuwZ
 Eg/jcaNypzBMC+Cp/Yif8AofiP5kTa9EXW05nd/1PhGKiXlWHXfpvCFcq6N+BGARvpIwdUC85NK
 wZ2+ZBJPKnhImhGn/FIbgP97eGXCFu5NMAg58/Qtne5RTPMI7BGFfxejFfjx2bL+hmWXqQr8jC0
 ftkGMh2a4vn9P92ZUOe7u2bZpeGDrudOozRbiYddDvJqINi8o3XnE5aO8dMJCRBoFUOVYVIkReT
 qpWSJgWFRGOmM5tAPIqWkeN1q93UHH/Df1drhdNWnhNCnoByFSEpNq93QDoKyUewKYSDyCRRhG5
 uiuOp3vUpM0sPkaofiD4WPGaCim5IQ1MP8zJiqHZCJF8YhevrXP/I+jQbIUZrqDnO07HkRaTAQF
 cADKvw8gTEEZhBUk6K62fDIqy6gwLR827xdQmrRWNOuWo2367ky+uQ531SC4NWoJ68s=
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bb88820e06mr672136105e9.26.1796041017731; 
 Mon, 30 Nov 2026 04:16:57 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba6a0d65fsm442599585e9.3.2026.11.30.04.16.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 04:16:57 -0800 (PST)
Message-ID: <9abdcb32-c0cf-44fc-8388-ff19f5180838@ursulin.net>
Date: Mon, 30 Nov 2026 12:16:56 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] drm/i915/guc: Fix requests of a banned context
 never completing
To: Javier MV <javiermv@gmail.com>, intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 matthew.brost@intel.com, daniele.ceraolospurio@intel.com,
 umesh.nerlige.ramappa@intel.com
References: <20261119145709.6735-1-javiermv@gmail.com>
 <CAG6q6aVe7=t0NPckgsq4UuvxXzHejyxKHu0m0Cw5pkZAoKLXzg@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <CAG6q6aVe7=t0NPckgsq4UuvxXzHejyxKHu0m0Cw5pkZAoKLXzg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30/11/2026 12:07, Javier MV wrote:
> Hi,
> 
> Gentle ping on this series. It still applies unchanged to drm-tip. The
> Patchwork CI run only failed the sender allowlist check, so the series
> hasn't been tested yet. Could someone trigger a CI run?

I triggered CI but question is if anyone will review GuC backend changes 
from the Intel side.

Tvrtko

