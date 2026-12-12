Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7C1606A31A
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M51Doj7i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E144310E5EF;
	Sat, 12 Dec 2026 19:44:12 +0000 (UTC)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com
 [209.85.208.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADA1010E634
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:44:05 +0000 (UTC)
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so974023a12.2
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 11:44:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797104644; cv=none;
 d=google.com; s=arc-20260327;
 b=KBbeumZnW3BTtbW7mcyu/YhzUNsVBoOiEtrmR0/0cCubMkQf36XDL7GnAJMn3H8sXP
 M8IyNG7SzTcnJJCY0dCEERBGYrYFwn/3/bEqgBt6Uc7d0DlCJSixipocRRULlTg9J7BN
 HafQLcyAR1BdGCnE3R3iHIx6hCuSNzGjA8zt1h9pQOHklLsCr8YmReTHHOQINtrvY9dm
 bRcRYVhHnO7o9i2LNHfhNlhhwzqPVakFsV5dBGkQTcb9almnDZ4PqV1hXrcYHtWRkX3A
 VPudcmZVNA4Yng1bA1voo/5psWhjjnPeiIUWPUIGrTlxsjJ9uEWQ1LDSkU9meQTQJ+cZ
 wlqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
 fh=ne1AfpdpkQj33y33W7QsCiYpLL7aRgkb0q/40paWEuY=;
 b=R7Cw4r2vfJW/Zrsr+4+FU3lASRlVnrGHFVWC3juf5QIAFokjFnkfBjwEvmjQFDdY2Q
 3KPh6/Aj/TNuSaBlGD37Q+wHEDXeG2rEgpfigP4H908mpIuQxsX4svVzYr3vihIwxZe1
 YPnhfL1FNx1FHWzusPIINy+57aV2Y/h4QTHvhg0WKhQzwHh6GYveTntOoL2vDEq3tfjX
 zZ5nsMW2FZX9oZQutJQjLWtua12NkJy+i7M31ANzfs4/IOAq8wwke+StfgqUGn5DNdfX
 7+fmVCJUGDAPvlP2YbFs6cL6tFIi8/y4VtdrKDOeiKphIxZ+Za8ehZ48Gfvlj3stjab2
 fIkw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797104644; x=1797709444; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
 b=M51Doj7iJIp/a89CIiS5asDt3BDiyRCdCvNwLa4WGgRvhcQbZYUONc15GQ3kN+9/wT
 ilV/bVCjdGaYMAxFokndpSsFIx/tDCoRUWBtpb7lnf0uTRQXni3+jbQA1ZPAGGTh6CgV
 JlcUOE5itvBz3vEFlFiAyoMCEleCSeLqeP3hkSQKpSSc/FaT7PZik9C8rMKGEcIbiiXb
 HZqZmyiB5cexunnMP3p0wpU6FVZYt8nlRt2ctwVL9R7j6Kw3OZ80RUArtzXgj+8oTWQu
 OHD2PvoA4VGPE75ysdGqv+zXICLFqzzhyCDjNKXwcXZoOpYg622VjHeo/xckm5qmE7MG
 uoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797104644; x=1797709444;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
 b=Eq1VA5pNOUbT9D1nlgSzJboOrHgyvph5mBkgvkPSWM2NOxZcIEp5qdL8Cv1wpvIg/x
 lrhQStWBGDx1cQU9Ze0qBDGMY2ZdKHUmag0aR4GEoVQq4KDnMLM4aph9nF/46NVs5hFa
 FkshZ3GgeCrbjWhGxOvua2T6U6i5szidJYBKx3ts/Dr+CCKQ9wZRj4INv7DVQiSNLgVW
 NPjCsqjqN4rTcSRvYT31dH5YosH7Rj2cCzQLzIjhAWS7KCLsxAzVLCpejRald5KDvOhQ
 2+pVLX6T16NkEIQSxF4jQbnKMU0sjN6Nlop60SBfDTJ4MP4Re48OqOzB05s01KSsOlTN
 Y7KQ==
X-Gm-Message-State: AB4q+uHTf2O0NQGx0xaxfuiyADKpu8NlaspQgxnemlx0JUcrq8OI1mT8
 R8upLqLhsFVQBlyjiUHa/Cj9j9QVYYbEjKJfO9yIKs+HS+ac0RNK46SF8TaqnEOYKsHVO5SzKcK
 KGpYhmp4dvDAU83OP+Xx/eA0UBke9cgI=
X-Gm-Gg: AZFdTZf09nxJsYC4lbskCdsxGCpEeE1xpFMrTUpiJYAQdRfExhoQFJR5E4cGhGLRdzL
 o9S96W8vZazaFw3BXe9QVm35HEMaY0ToUwH+0hWE3+Fbgwh8GWXHT+DhLPA5AktAHK0wg0oX+er
 ofr4Swm9gQQWxzrwJGsAC+sLFq6nD/zGqtRDh6M5B9pP2aMcw+nkTy+Ll3mWmhxroZrilwvIXGi
 J8JxJ5ELq+XNW26FkhcfbUt3eUb8WB7oKMZhRWAqT2qgcAq2E0TVC7fJHOLKA99kvOHLn029aoM
 JHRPfdqYWx2FuO0fbU7cZMdg33119thTSNrMmz05St9c7Vngr+5eQIh9DIjIoebDTPnAsyZWOOX
 PvWALIILEeCwzEJc+j2WtBSpDejcq+brP6M4EcyJbkYIeI3cYX9ZxbnqR9x8at7HoSB5bJeJjW1
 Dx3XojvlguqZMBVpA=
X-Received: by 2002:a05:6402:c515:b0:6bc:d93f:b587 with SMTP id
 4fb4d7f45d1cf-6c36c952f6dmr704269a12.26.1797104643832; Sat, 12 Dec 2026
 11:44:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <20261210195937.1486041-6-rodrigo.vivi@intel.com>
In-Reply-To: <20261210195937.1486041-6-rodrigo.vivi@intel.com>
From: Javier MV <javiermv@gmail.com>
Date: Sat, 12 Dec 2026 16:43:26 -0300
X-Gm-Features: Aa3M54rVW0jq7Y-i0NZwXd-JKsVY7iwUn18Z9YUESm7ufD9EUhb9aWecOsGJV7A
Message-ID: <CAG6q6aWdKrGzGZ+hRbmVh+OyUKg1yumAMQUYQ1ZVKFoOkj9F9Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/i915/gt: Report request watchdog cancellation as
 a context reset
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Andi Shyti <andi.shyti@kernel.org>, 
 Ian Romanick <ian.d.romanick@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rodrigo,

I tested patch 1 not as posted here but as it is in your unposted v2
branch (i915-watchdog-v2, commit 0b850694bd56), on ADL-P (8086:46a8, GuC
submission), kernel 7.3.8, Mesa 26.3.2, llama.cpp through Ollama, with
request_timeout_ms=500 for llama-server so that long prompts hit the
watchdog:

- 20 runs: all got VK_ERROR_DEVICE_LOST, none returned a wrong answer
  (without the patch, the same runs return wrong answers as success).
- 20 runs with the series "drm/i915/guc: Fix requests of a banned
  context never completing" (v5, posted today) on top: the same, no
  conflict.
- 300 runs with leak instrumentation on top and vkcube running: the
  same, and no leak.

If patch 1 is posted as in 0b850694bd56:

Tested-by: Javier MV <javiermv@duck.com>

One thing I traced in the 300 runs, which is the ordering that the
Sashiko review raised:

> + i915_request_cancel(rq, -EINTR);
> +
> + if (banned)
> + intel_context_ban(rq->context, NULL);

Your branch keeps the ban after the cancel. Once in the 300 runs (one
cancel each), a second request of the same context expired right after
the ban, and its cancel ran on the banned context. __guc_add_request()
then found the context non-schedulable with 40 of its 58 requests still
pending, and completed only the last one. That is the sequence of the
leak I traced on stock 7.3.8 and posted in that series' v4 thread:
https://lore.kernel.org/intel-gfx/CAG6q6aXhtEF8cHdYoPgYwneNp16LwCsE5F8xKgeOyZxa5xF-=g@mail.gmail.com/

This time it didn't leak: no engine reset landed in between, so the
late GuC disable reply still found the requests on the context's list
and cancelled them (47). In the traced leak, an engine reset had first
put them back in the queue, the reply cancelled none, and they were
never completed: about 7.5 GB held and a hung reboot. So patch 1 makes
the race reachable on a plain watchdog cancel, and that series is still
needed (its patch 1 makes __guc_add_request() cancel all of them),
unless the ban moves before the cancel. Its v5:
https://lore.kernel.org/intel-gfx/?q=s%3A%22PATCH+v5+0%2F2%22+s%3A%22banned+context+never+completing%22

Two smaller things:

- The instrumentation also showed 100 GuC resets of already banned
  contexts in the 300 runs. i915 skips those in
  guc_handle_context_reset() and logs nothing, so they don't show up as
  GPU hangs.
- Every cancel logs "context reset due to GPU hang", although there was
  no actual hang.

Traced with the help of Claude Code.

Thanks,
Javier MV
