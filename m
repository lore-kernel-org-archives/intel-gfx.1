Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4405606A339
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 14:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lj04uEdA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2922710E3FD;
	Fri, 11 Dec 2026 14:58:29 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5631510E3FD
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 14:58:19 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6a642495d81so1614307a12.2
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 06:58:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001098; cv=none;
 d=google.com; s=arc-20260327;
 b=LS76vmQkdVlIAlzYLT+bzZossuCw3jBc1ct6JZkwEoqPO3hvK5htXBSKdVTANEhJx7
 l8AIW2KhTgjHK+h/Seug3Ybc+ibT0Vnj6jmG20NH19SKDKPMtw7D8pEoxzGIVe3Gwygy
 x6+0H8HNaqWEiiwhjw3ASgbaehbQk5uo0aVaAEfnQt8mMsFNl7UQz+MnA56e4s3pGAYa
 F8ZR51xZwIWTNBWulrjbeJ8rNgXhXWuGXOWF75Ti090rMXQxRwFxBknq8HYr7+hBTTra
 GbpgLlKpyOQFHU4QMWDiX+DR2VtM+HcFIdURvliPUOnuxaE29NEqot/0ghufLDCxnos1
 8pzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=u5c/LDsp+19o6GTk12dVVgiUoIqWjJObk0r5iFYf/N8=;
 fh=SNRvz7irdN2YtmXrzL5KJU1eMhMh/6QihQQh5H4msdI=;
 b=CW8TDLjpo1wSEw8aLRTfrJ9h5YnKtMo3CFqhUoCszvcI9NtrX9Zr+B4AFtZOQzSvnD
 DCDOuujWaJss1ZK1URrvRcwha7O/ckdsuTE4RueSzMFz8vuEvhqlKfErgLUwBxGjVLI+
 +ypLHbkTA2JTni5imTVqyjM2qdg+bYFhnzsdSmxwDhckG00VG/SgQyL+jStpNLF5wU3S
 lTwoCRiM7USdShjejCLn3aVuqe+u/VRIRLUnWVVihevgqyMhvLzQJAv9rBNlIZJd5JQz
 84/3UM4Sx2Oad7L47rB7ETGbycNsV8Hg2YrTE5vyJQeP9lpF62nf6fw/w6EWhz7Zxnb4
 StrQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797001098; x=1797605898; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=u5c/LDsp+19o6GTk12dVVgiUoIqWjJObk0r5iFYf/N8=;
 b=Lj04uEdAEYJGgVGY16tt9lBGRYu82fMnTcCNdYOb54NvgF5ZRIdeJ6wpIhBtg6FzSY
 umngxiGbPxscFMassvtyjAGNBqyHMl/YSeqGoUjsKA7hKJslymDkhAI5aTyth1vKsPOs
 bZy6uuyuWtD70HGqTjhY7nEnRYwnVyW+fxP8SPME4cGQankPEC3jxFhebJkUeSFVjKnN
 icNVNmqBH0J4GOzJ3Peg6uZZXaxdbztENTxyDdMbCacX4KBmZrnHb3O1xW0AKGKBJXtd
 7kAfa+mKiNj5oV7AS/feM/wrYoR/kJuyjmSR9T4FSklw0rlNlpaQmMWHFmL2aZxms4p3
 RIng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797001098; x=1797605898;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=u5c/LDsp+19o6GTk12dVVgiUoIqWjJObk0r5iFYf/N8=;
 b=VQO8w5XseZqzLucZm+6p+QF2dkkQbesbHHfXLGXSGGEzCTghrxj7EVIFG3x88n359u
 qvSVYrwe9rgLJVEVxa8ewiikdiv7iGyzMW9t929hcaz/tcRuSsA+B0Pi2POqpkDZZbog
 NQOZS5QJQ1LefrPv5VrxOtKzEpiVom4FE0vV0i8JVrPmxalpUa9JABAkow2CcgDKqGrj
 7fqF12Qt2YFPNoKEAVY7D1IZZffrq6gtbm65QS3l8hIii1E/owEK/iuNzBLDZyhBhNzH
 hm/ytd7MzDOi1H9/AUZeXoUXHaMdJAY86e31xdPEf7zJz7r91PV//pYhCpcOuB9yhebI
 LIkQ==
X-Gm-Message-State: AB4q+uERnxpLzJ+zoIFm6eu8l3yTFnAJjkOIC1KvOoktSHo2XzA/FdN4
 Eqk1oU3QObSMuEXL3dG3vwfsHM8XMz0ZYcXJWEp/GGpYF0GBFSFJ3gvKUY/a6PIdWR8vDohC4rG
 2P7/XxvznNzSHu7MlbhzQw+zYUjzREUoBEWg7
X-Gm-Gg: AZFdTZclc0VF4u8mWwE+mlGJLt08cDK+wFV68cu8S0ByG7O76lDr3HidMN8FNiATpLM
 DPjthKLJQnkMBLiBbxz+jvU6S9QOBNWAmcVqnUIrxQBB4VxGKgoyC2xMV5yf6R3TullUrlL1yM3
 Ec4dMrw4pz0ndE2fqWfiY67t6q6xZz/y6JFsnRrlWdnIovxsfJpS9PMJbik3RTL9RRr6yeBAQLG
 k/gvPZHdtyXvNFhRT+SN/ZzqTnhGoc6DHYubpbH9EIq9CHZLyjmDO1wranGkD24s59NuuxeA72/
 0l5deSCwqZPgy+eRI8uMHipGhyiNvSn5ynRr9u8uIpgGCGnsT1XyCn2YW8UDm1bsY3H/3ipMxZg
 NHKAzR6CNAcD7pCo75t3krjDwD4ZVrSBl+AflstBvQhSmWwOVze1dYxC7m96wTprriAhZpTcjWY
 UAYlnPe48ORFypDXg=
X-Received: by 2002:a05:6402:f23:b0:6bb:1124:708 with SMTP id
 4fb4d7f45d1cf-6c168d61733mr1424998a12.1.1797001097489; Fri, 11 Dec 2026
 06:58:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119145709.6735-1-javiermv@gmail.com>
 <CAG6q6aVe7=t0NPckgsq4UuvxXzHejyxKHu0m0Cw5pkZAoKLXzg@mail.gmail.com>
 <9abdcb32-c0cf-44fc-8388-ff19f5180838@ursulin.net>
 <CAG6q6aViXO-nF7rKNXoOuBKX+br0YdC5bD5CUn7mUr=OuwEf_g@mail.gmail.com>
In-Reply-To: <CAG6q6aViXO-nF7rKNXoOuBKX+br0YdC5bD5CUn7mUr=OuwEf_g@mail.gmail.com>
From: Javier MV <javiermv@gmail.com>
Date: Fri, 11 Dec 2026 11:57:40 -0300
X-Gm-Features: Aa3M54r9yVd201Do-5sTgx0ZbDvcvvsdC8Xl_3FjVK9rjXOG4jlF4lIf2gjOqfw
Message-ID: <CAG6q6aXhtEF8cHdYoPgYwneNp16LwCsE5F8xKgeOyZxa5xF-=g@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] drm/i915/guc: Fix requests of a banned context
 never completing
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 jani.nikula@linux.intel.com, 
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com, 
 matthew.brost@intel.com, daniele.ceraolospurio@intel.com, 
 umesh.nerlige.ramappa@intel.com, 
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

Hi all,

I have new test results for this series, on ADL-P with 7.3.8 and
request_timeout_ms=500:

- Without it, 3 of 35 GPU hangs left requests that never complete, with
  7 to 8 GB pinned until reboot.
- With it, 0 of 42.

The counts alone aren't conclusive, but I traced one of those three. It
doesn't need the full GT reset that patch 1 describes. Within 0.5 ms of
the GuC context reset:

1. The context is banned and its 9 incomplete requests are unwound.
2. The late schedule disable done finds no requests to cancel, and
   clears SCHED_STATE_BANNED.
3. guc_context_unblock() re-enables the banned context.
4. The requests are resubmitted, and __guc_add_request() completes only
   the last one.
5. GuC resets the context again. i915 ignores it, as the context is
   already banned, and nothing else happens.

Patch 2 prevents step 3. The context is then off the HW in step 4, so
patch 1 completes all 9.

This also hangs the next reboot, in all 6 cases I've seen. I crashed the
kernel 3 minutes into the last one, and PID 1 was still running here:

  intel_gt_retire_requests_timeout
  intel_gt_wait_for_idle
  intel_gt_suspend_prepare
  i915_gem_suspend
  i915_driver_shutdown

From reading the code, intel_gt_retire_requests_timeout() waits only on
the timeline's last request. That one is complete, so the wait returns
at once with the timeout unused, but the earlier requests can't be
retired. intel_gt_wait_for_idle() then loops forever and never returns
the -ETIME that would wedge the GT.

Rodrigo's watchdog series [1] makes this harder to hit, but I don't
think it closes it. If the watchdog cancels a queued request while an
earlier one is running and can't be preempted, the reset can still ban
the context in the middle of the cancel. I haven't reproduced that.

Umesh, Jesus, Vinay: could one of you review this? I can share the full
trace and the crash dump, and test changes on ADL-P.

Analysis done with the help of Claude Code. I ran the tests.

[1] https://lore.kernel.org/intel-gfx/20261210195937.1486041-5-rodrigo.vivi@intel.com/

Thanks,
Javier MV
