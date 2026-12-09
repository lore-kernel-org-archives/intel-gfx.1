Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90833606A31D
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 15:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/u4EM2C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2019210E315;
	Wed,  9 Dec 2026 15:42:49 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E463C10E315
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 15:42:42 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6b7ddb99db4so1487817a12.0
 for <intel-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 07:42:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796830961; cv=none;
 d=google.com; s=arc-20260327;
 b=OthfdqVBKAMb+bS25KcH97MwAg6jVcg6ueW2uPDznsJ0cuR4Vkn0a4hZ4WxZatHHD6
 m+2DV9QrvDUFCOicFCVt0tC5ZEGnLqKRWuDTCjJjHTn3vY1M0UJ87XKwS2JKuiZ3TY/Q
 e7qvr1NuGMwbjQdxOLLGt8sDR316zj8/a6jDohz5e4pI82nzOLFZX4FHAm++q33GgHtU
 PzeHx6F/SqY1ZbY4zzXxKL/RiqpRZOmMSxNzTA75v8RwB91H4wVJxi4wXq4pzdapz/V8
 ug2NcFdy/Yll0MjMy2/Yv6eRduucD3u8t6rQNT0skPgDCiy6MLgZlDtRLchrGZ+iO1U5
 tKrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=4vWN/R1X+9Md5iP16XnbYHSEs9DTcpp7Ckj5Ywo9YdA=;
 fh=+d/5rUQOzJkS8G4y4aBN4XmhYRV47viiLkMgJm6k12E=;
 b=BGRpSLWmd0Wi8Uk31at1l7pPocaQAOVAjU/EiEMQEWFxL18fWrewhunvSma5S/bLR8
 FApG0Bh+T9b5bC7DmsvWlK+5w9aj1iHVxH9KfmWABVzQegSMatIWJhl0WW2K4y+af/tc
 PgiDFOFTN9S/xZwl7r3+y2qirr81q75EhMjaf4KTMEAzYlSz3QUlymYSLTOxFF3g4Y/l
 c7YEeo0wQPdkWiPRsmkKYSGuK/L81y9cawVjAt2iU1FNagRrjeF3ZFvAgGhV9u4nNFfA
 xEapc2DXUFZ0GQDgp5x6NBHYn/HTOG0qaTeB5jFihQ/bNCnGv9QBkwsWidJS3rW5j9vK
 j05A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796830961; x=1797435761; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4vWN/R1X+9Md5iP16XnbYHSEs9DTcpp7Ckj5Ywo9YdA=;
 b=u/u4EM2C5oS7dWHj3VJ2Jxncq4/aLP7S6PB9Nncq9B53Z5xHvOPq7CWsHCpaxBITCH
 0ElvXAo09NfVIyuLTPx2kNwF2UvNf0BlhsAxoj9QUc9uwujrK6ktwGJkmd7Og3DmwMkc
 IfbNNjGVr4pCdEMjLo4TnoD+MvJAUD5dt7y1i44c/29ESpZroJEFL+bZkOQFJ5WGg85y
 J4+8vUxAHk1Vggfcrm7w+S6NBmBPdqi0jFGbAMlLDG5mwb+dTuqZ6Y+xY1Nedn0ouoSV
 1C3kamVCIKQJbiAzurlAF6epVaKsHh9Dcsiq8sty0hYZA59nELzOsoRMZXspheAtAT1C
 MscA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796830961; x=1797435761;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4vWN/R1X+9Md5iP16XnbYHSEs9DTcpp7Ckj5Ywo9YdA=;
 b=Wc7t7+UQT3ey2F//Uj8DpmX7b+1lPzrkTb+L68uJ+uz2TZbCqlkIqp5i1MAwz4Feh4
 WBf+o/8SJ7aW0JU2kQSWXb+AsxWnSeCSez/LTBmbXnMQiNjZyPCAfX+llHf2VmfadLE4
 WLkP9E5IaYn+KEBlW55n/dnshhfhJph3twU7wGL+vnI8070e8kaQ2J8k74iTsghViLcm
 RstSfgPCPEqNJ+eCeDaE8nsTI2dInsFiKo+Pd2Oe/HyNrvRqQN5h737VRFUCbex6PjME
 ajOd8SK0mh6LZj1rghkBoUXipTcJkCmFUmK+ziHvABGYalBoAekNYnJL1AqmG8Uqxrpi
 FnNA==
X-Gm-Message-State: AB4q+uGkcOutIFl2IPrV0mDSLqnFEwxgwClrRmuE9RxgmPcQgJcIK3YZ
 K4ampSXd6kadGU4qgbKRXKHuSw+BQ2hJrGN0h2WwFtmAHsH0MUT/6kbKLIJCpc88fslqW0aWV8z
 3UaArzGiR6vks0bruLDVnPGxa8l+LjZA=
X-Gm-Gg: AZFdTZeQFNmVT3LDeSmeQDOKj7xTAurIZdefr8jjPefKQbmx0fXbqse+vRKiGBm9EXx
 71+fOlUvn1z1riXEvy/OqiC1/k1ShkpRQawWV7t91+4icdXoy9Tqsr34ZEmL9iQrT5X22kQfMh0
 4EKeqHqBqVpYCskDNubSmCiJG54Sx4gNqusIZcjdLcOMaIRjzww9yuvTVkx/ObRD9enc69EiyTa
 izK8kJWRA15Q5IQFnzW9q1ftWQd7G46pEBvsV8QRkmi2WCFCtcE28sjIPPFCBOeSThVKoolw38L
 tYD6bibRplUc6fudw6bTDjLiq2xQ8xj18355vmKaRmMbtG+vt0HoksGbGVt/llV0WHAjZB3RWw7
 AgqA7HPmbZqpjeLN1azrFb3juN9U03A7YRnq/9WHxBydc6sKEmLV1AWFFjhXOtjrDNqHKrA==
X-Received: by 2002:a05:6402:c4cb:20b0:6bd:e427:d703 with SMTP id
 4fb4d7f45d1cf-6be65e598d7mr1315008a12.36.1796830960973; Wed, 09 Dec 2026
 07:42:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119145709.6735-1-javiermv@gmail.com>
 <CAG6q6aVe7=t0NPckgsq4UuvxXzHejyxKHu0m0Cw5pkZAoKLXzg@mail.gmail.com>
 <9abdcb32-c0cf-44fc-8388-ff19f5180838@ursulin.net>
In-Reply-To: <9abdcb32-c0cf-44fc-8388-ff19f5180838@ursulin.net>
From: Javier MV <javiermv@gmail.com>
Date: Wed, 9 Dec 2026 12:42:04 -0300
X-Gm-Features: Aa3M54ojoi3dDcwfP3vJ5FYCxuvMIThBhz5_GFl6HSx8kfsFsb310BboehgpL54
Message-ID: <CAG6q6aViXO-nF7rKNXoOuBKX+br0YdC5bD5CUn7mUr=OuwEf_g@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] drm/i915/guc: Fix requests of a banned context
 never completing
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: intel-gfx@lists.freedesktop.org, Javier MV <javiermv@duck.com>, 
 jani.nikula@linux.intel.com, joonas.lahtinen@linux.intel.com, 
 rodrigo.vivi@intel.com, matthew.brost@intel.com, 
 daniele.ceraolospurio@intel.com, umesh.nerlige.ramappa@intel.com, 
 "vinay.belgaumkar@intel.com" <vinay.belgaumkar@intel.com>, 
 "jesus.narvaez@intel.com" <jesus.narvaez@intel.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 12:16, Tvrtko Ursulin wrote:
> I triggered CI but question is if anyone will review GuC backend changes
> from the Intel side.

Thanks for triggering it, Tvrtko. BAT found no regressions. Full flagged
one possible new issue, gem_pread@exhaustion going from WARN to
INCOMPLETE on shard-glk5, but that machine runs with enable_guc=0, so
this code isn't reached there.

Umesh, Jesus, Vinay: I see you've been working on GuC submission fixes
recently. Would one of you have time to look at this series? It's 15
lines in intel_guc_submission.c, limited to the banned/revoked context
paths, and it still applies to today's drm-tip. Your review would be
very welcome too, Tvrtko.

Without it, a GuC context reset that races with the request watchdog can
leave a process waiting on its fences forever, with its memory pinned
until reboot. I hit it on ADL-P with long compute jobs (llama.cpp on
Vulkan, as used by Ollama); #15301 is the same with whisper.cpp.

I can test changes on ADL-P.

Thanks,
Javier MV
