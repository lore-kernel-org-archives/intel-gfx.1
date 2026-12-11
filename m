Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D4D606A31D
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 09:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=GoKMYzs+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 118D910E2DB;
	Fri, 11 Dec 2026 09:12:31 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5FB310E926
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 09:12:25 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-491971ac844so474940f8f.2
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 01:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796980344; x=1797585144; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aHId/spzyJpIGOXmg/A+NNdk2O0xp+ZLhvrfrIkRCME=;
 b=GoKMYzs+rVZdoA+0t6KiZHCzilHCWZjj4wds5ILeUi+++b2/8HUmglgHmT0T8zvkKo
 oFlHmn8vg+cEWc2RJVGytuzi6Bj9Sp6wYNiHe0pHhvZ746Q1ppcrrJAS2tV6y65LZ1Ti
 JmUL9xCQXnzDgQzV+lhbfrV4enT+Fugu5Wsoxwca31JY/95TPCrdJNVfeUcBYDUMZVyy
 i1LKEJi5ivHYDlkZHLW/U7D/sTZvCs6MbyAq9gzHgTZrYOZvb7R2KJ4R6wWaE67quyIX
 XhuPp4bhCzjVYN6mohwCNxQz1ZBWlKuxTo1SlF7H2/ZtbhwVZ5TfPjX+9oaCF1e8hG7g
 Y7Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980344; x=1797585144;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aHId/spzyJpIGOXmg/A+NNdk2O0xp+ZLhvrfrIkRCME=;
 b=SUbDVEcAT4scKJWy7963nhKk98yfYtbIi80PlQUdTRwiUOY1MyWZJYIDBbKUpjRu8P
 NObGhBLdv/C0z2j5NLsNfz3F7YLPqh6561nr4y0UofyzsHj2N2l5gP+piGJExGM0XgDM
 3qyau1eqlm0+HGIjQb3bcVpKKEkFnbCQhOEVZdZOxlk/TUqLEN+VPy0h8Zu6f0HTfJcP
 lr7JIYvD6RUjJnvUqFjUcnqe6Tk3TUpbWUIs6D1Kztu5b3VVnApK3KYNjYax58oddwBl
 oJEHQult3fRm5YAyqROdbYt3QQGvZfAbgpDvU37c8pxs/haxL7cY2TV+7w9zMGrajh4x
 QxsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3Jx6jfgDuOeiC/fPTZ6RVhJ0uZfBSQ64dJSeBf4SkY6ZMnwknlIaCCPCYH8LgCC//i6kVQcPj2rA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9bIqugsKMdrJnARFfJtJShFoUSP9rbjTvwLJeewpcZ0uZ4tvRl
 zTSe0+hBcTSRUNKD5OUX16Qx6K4d800TEa2XtWYB8nVzKHV0sMot/PisHwhSF2NgDPw=
X-Gm-Gg: AZFdTZcFCI/XJ+KaJNBYsOg98lY7hb15S/WGJ6LDRqObXc4GehygpMy2OFwgt3RlC8V
 s2U3Y21RqYLA3PwgrPgl43ULQrXWPZceVa1eb19fYSZLfGbiZjkVJ2vhYfKHBt75fpKCB854vf3
 TzG4y8iKYTGv975NiloxQNXWqsbt9KrYnmC7nvN1EFSyQmDCHIDxYN7zI1518z6qckWM+f+WkfW
 fLCC5mDIk2xD1e7srDmJ9CP2gmqgyYoHQMGfJNHFW3CLgw1vHyou+ZvHM3lfZyfIRKT/z0mPo41
 GX9PaZKoyxsv24lYSJeGhLFI2F31Wls4H125r/3qij+/ZmkypDTAeyDoEbaXKOll9wBJ9IUIZmj
 KULm3Y58O5HvgnkOPEgOXvb1CBhDdsDzb8EUbd8QPcvHBHiPzijxLA4n+Oy0XZtTFmHXJsNsZHT
 jyK6kzwKrXAk0ES8f+fg1niF47BDaQn0LOB3p7hu61FTB2Elb9EUSnCy4Wopx+JxXJ/JYx6XqJW
 jV/CBWP5CMdHIYA4eYwK954/9kyysbzPxSBDLfDLYWU8bKL+B1lrHRNoGMPQQkGgd1yIajBVV8o
 R3BrRJAzlNXPcbFLXq6rWLJbaJ2ky5GEnCxop46zBkwZxw==
X-Received: by 2002:a05:600c:3ba4:b0:49f:e772:6ddf with SMTP id
 5b1f17b1804b1-4bc27a4ef4bmr37573725e9.32.1796980343670; 
 Fri, 11 Dec 2026 01:12:23 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4a86fcsm35264315e9.10.2026.12.11.01.12.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 01:12:23 -0800 (PST)
Message-ID: <8a9fca7c-1f20-4ede-b1f6-f12a0177f022@ursulin.net>
Date: Fri, 11 Dec 2026 09:12:22 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Andi Shyti <andi.shyti@kernel.org>, Ian Romanick <ian.d.romanick@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/12/2026 19:59, Rodrigo Vivi wrote:
> The i915 request watchdog (20 s default) has two problems that break
> long Vulkan compute, e.g. llama.cpp on DG2, ADL and MTL:
> 
> 1. A cancelled request records no reset. ANV returns VK_SUCCESS and
>     apps silently get wrong results.
> 2. Time spent queued counts. Short requests queued behind others get
>     cancelled, while xe only counts time spent running.

Yes, and e8dbb566b338 that is referenced in patch 1 recorded that I was 
raising this issue from the start, but we still had to do it like it was 
done. :( Ie. tie it to dma-fence lifetime and not the actual execution.

It could be that changing this requires revisiting the top level 
DRM/dma-fence discussion. Sounds like xe is already not compliant with 
the rules mandated back in late 2020/early 2021?

Regards,

Tvrtko


> Patch 1 reports the cancel as a context reset, so ANV returns
> VK_ERROR_DEVICE_LOST. It's the stable fix.
> 
> Patches 2-3 stop counting queued time. A single request running past
> the timeout is still cancelled, now with an error.
> 
> Why not exactly like xe: xe counts the context's own runtime, using a
> marker written into the context image on every restore. That is a
> bigger change to every context than this needs. Here, time preempted
> by other clients still counts, so it is never stricter than today.
> 
> Testing on DG2 (Arc A370M, GuC), GPU capped at 900 MHz, same kernel,
> only i915.ko swapped. llama.cpp GLM-OCR on a full page, 3 runs each:
> - no patches: garbage output, exit 0, watchdog cancels in dmesg
> - patch 1 only: ErrorDeviceLost
> - all patches: correct text, no cancels
> - xe (job timeout 10 s): correct text, byte-identical to i915
> 
> A synthetic Vulkan test gives the same results. Short jobs are
> unaffected and IGT BAT is identical. Not tested: execlists and
> virtual engines.
> 
> Tool use: the analysis, the patches and this letter were written
> with Claude Code (Claude Opus 5.5) and reviewed by me.
> 
> Link: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16166
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> 
> Rodrigo Vivi (3):
>    drm/i915/gt: Report request watchdog cancellation as a context reset
>    drm/i915/gt: Record request start time in the initial breadcrumb
>    drm/i915: Don't count queued time in the request watchdog
> 
>   drivers/gpu/drm/i915/gt/gen8_engine_cs.c    | 14 +++++-
>   drivers/gpu/drm/i915/gt/intel_gt_requests.c | 15 +++++++
>   drivers/gpu/drm/i915/gt/intel_reset.c       | 18 +++++++-
>   drivers/gpu/drm/i915/gt/intel_reset.h       |  1 +
>   drivers/gpu/drm/i915/i915_request.c         | 50 +++++++++++++++++++++
>   drivers/gpu/drm/i915/i915_request.h         |  1 +
>   6 files changed, 96 insertions(+), 3 deletions(-)
> 
> 
> base-commit: e83cb74fcf79862fb1034af8c6584ad407f01ed4

