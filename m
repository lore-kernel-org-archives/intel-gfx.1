Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1573F606A31A
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 00:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jqa8WTxg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8EBE10E96B;
	Sat, 12 Dec 2026 00:13:29 +0000 (UTC)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com
 [209.85.208.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C1C310E96B
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 00:13:24 +0000 (UTC)
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6b7ddb99db4so1907778a12.0
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 16:13:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797034402; cv=none;
 d=google.com; s=arc-20260327;
 b=OU9NQ9n3Z+/E/eEqcRTw9cTRPK5qBIALgXiGDr4KlfZg3i1baI8cMJQ+fT10P/C2Ob
 iW/Fw0187PV+JbqbTF8rQHmQ4AzXVfhFfMRUo9C61VhT1WLs1FOJ0XQgGu9F01vaRUQl
 txquL92h2EWfCXmmzZcO3exF/Bh0mSjkhoQ0Tlgh+x2Ucef7WoEcp5icgGEfKxuY6fMX
 Pq9NR5mgksBBjLU4yQEnyYLUvBqpq2df24ujm8eFWiATzKe6tmcLnjv70hAjDBzfeFbl
 YVCOg2yzytRQ9DUNzG6upRdaWwMZmTYa7I1hMc/Vowt/kr187L00DrRXk/thUyLvRO7b
 qteA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eG8uhEk5PSf5HjDmbJJ5SUnYo6oE194vgWGR4frvp48=;
 fh=4T75ijmZn222jWju64J4whyetTExYepZBFOn1r77gJk=;
 b=TANKOnzMibHUUmOmoMZSTA5Ih60f1ytu6Z1Y/1bBqAblQKoQEYjIob1oqCSt64ajP6
 Xv8npuYoIq7LydLAHzkNo/+25Kfa7WeA7Da9AoipAqod2SMUmJ4gXvI2afcaEqj3411x
 w50XV5BI1b7IVAXlcfhEDscFabbi9lts6zpRE4Z8bLDdEdWsHqq1QMvP0SaGpPWuN35V
 cR+viKyI1+xvLA9XtJY56N5u0KiPbEILrLPy773aa5Gx5rteAJlLN2xZx49YN/zaVCl1
 mudO9Dc2o9UfGnuHH2DyBBXoxzz7MBdJ92H7MrQsPp0YGzGsqSIr9js9RaWS9KGaXA7J
 cM/w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797034402; x=1797639202; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eG8uhEk5PSf5HjDmbJJ5SUnYo6oE194vgWGR4frvp48=;
 b=Jqa8WTxgIrFpZfoKopU7KRHbRnbgazNUeRJYWZojKbvNXGDRI1ar7+K2Ae7/OeVUYm
 nsbC7TJboJ/qzJO8zIbv5hEnudptHvPWMWuEyk1V05apRrw7tHa1BV1IJi7tpCtDisxX
 L2732LsmIJgKDwt7yKECDjQVqGokM1Nyfs7Uyyt1I8axw2NWPuFnJcoBs7eHxSdrfUFO
 bpwHKxNSiOKc+tyXpSggfsU1XVY08pufkYmIiPay15Srt9qLpRmduJA9aBYVDIWHV06I
 5WW2RKpyE0OIrk9U1nwiBbi1h27M+Z0iMvxHZGDecBXDOFvQ8YQg2fcPOQo2zpVOvjz9
 Soyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034402; x=1797639202;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eG8uhEk5PSf5HjDmbJJ5SUnYo6oE194vgWGR4frvp48=;
 b=GO/Ai/KQvHl/n+GL9uioCtME1LZ75EyI5KGlvcKU3h+NMB1P+755gXxGmeEezOSXf0
 SzN8pRiqf8ifV0if2ELTu0c+uQHF0kztft8Lpz55FjzCpwyXXCjZ2Vc9maZiBIWuC1t9
 f/BfUO4d5HMAbuVGEbTp7wWT0W+nts4z/1Pq0Twlu1ERKECPd08UYD1wcGrLZJ+1NSXf
 wfjFfmLfiUSBLW6U5vNYEvCgJHZI9oOBNr+JCgkrk8BMNz5hEMCvV6gyfz4gV7JPuBDL
 CsyAemPY1OcVFwI2D/CFfOXaFN37/kllejrK7CKzCOW+qPKR82YCRXTb1TnzSfzTbbRy
 HBYw==
X-Gm-Message-State: AB4q+uFId/mf9mzNjMAIG5sJRpCmnkMb6WZDJaJWKNgYBwFPldcleoQ9
 n2wQ1a13cxutJ/x8wXYZVveK0bbtZUAiyY0KWUP61dMROSx1/F6aAH5tG0GaFtGx0UxKKgp7Lmj
 ePnFQS7ylEBhwzompnKgck5lwmSWx6dE=
X-Gm-Gg: AZFdTZeJwWCbvmLqBQEpq7Uww7NxM/Bk433pvZdO1YleG0xW7jVGeffsreVo8w4+VSC
 BW5/m7oDg9QgBhtyXLMwPKD0UCkw2Wc0xbRBd1UAwfyZ4WGZvSdDPwiAyHf9LDI/GMieroXpxE3
 +Y0m9HfymqVBoc54fhOIvevWqiSUIyzUSEKJpYQtsa44zeGKIqeb8qwYs2HA/BPr6Mg0206fXxL
 OTG04siiBNWhL30G9yWGJjq4pzywhshfwVsT1/MdReU8+EhDa0ViA1zAs1fxPYQHTpCpT2q78d4
 LGSpS0AQTR7tknaV8Ad3byFzS5DMiTn+3VdWdZUul8DUW0hLWJ34Oaz5U7wwWY1n1/Za98P926a
 /AQhocA8taQ6dqAun91z9Ud65EK3X2h/9P9DoUYs4sm9Gy7Z/izkP+NT49TGpWnETGM5FIA==
X-Received: by 2002:a05:6402:5519:b0:6b5:e088:eb92 with SMTP id
 4fb4d7f45d1cf-6c16cd8d940mr2564245a12.34.1797034402441; Fri, 11 Dec 2026
 16:13:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119145709.6735-1-javiermv@gmail.com>
 <20261119145709.6735-2-javiermv@gmail.com>
 <cc5fefec-5f42-42be-91e8-3998fc40bb04@intel.com>
In-Reply-To: <cc5fefec-5f42-42be-91e8-3998fc40bb04@intel.com>
From: Javier MV <javiermv@gmail.com>
Date: Fri, 11 Dec 2026 21:12:46 -0300
X-Gm-Features: Aa3M54p-6DLAoljbBz_paTqDF7DT2wveGvGza8Qy9aUeTp1GRkiIftHq-tYhggs
Message-ID: <CAG6q6aWNiZxFos_R+oDHZ2iVK_eQXBnp3Rde1uVfLDjJL=mkKQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] drm/i915/guc: Complete all requests of a
 non-schedulable context
To: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
Cc: intel-gfx@lists.freedesktop.org, Javier MV <javiermv@duck.com>, 
 jani.nikula@linux.intel.com, joonas.lahtinen@linux.intel.com, 
 rodrigo.vivi@intel.com, tursulin@ursulin.net, matthew.brost@intel.com, 
 umesh.nerlige.ramappa@intel.com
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

On 12/11/2026 11:18 AM, Ceraolo Spurio, Daniele wrote:
> In other cases where we signal requests from the list we also take the
> sched_engine->lock, like in guc_cancel_context_requests.

__guc_add_request() already runs under sched_engine->lock:
guc_dequeue_one_context() asserts it, and guc_submit_request() holds it
around guc_bypass_tasklet_submit().

> BTW, any reason not to call guc_cancel_context_requests like we don in
> guc_context_revoke?

It takes sched_engine->lock itself, so here it would deadlock. I could
split it:

static void __guc_cancel_context_requests(struct intel_context *ce)
{
struct i915_request *rq;

lockdep_assert_held(&ce_to_guc(ce)->sched_engine->lock);
lockdep_assert_held(&ce->guc_state.lock);

list_for_each_entry(rq, &ce->guc_state.requests, sched.link)
i915_request_put(i915_request_mark_eio(rq));
}

guc_cancel_context_requests() would take both locks around it, and
__guc_add_request() would call it under the same guc_state.lock hold as
the off-HW check. Would you prefer that over the inline loop?

> I also don't really like that the requests are still on the list after
> being signaled; I think there might be a possible race with
> guc_context_revoke, but that was true beforehand as well for the single
> request we were signalling, so not a change introduced by this patch.

Agreed. I'd leave that for a separate change.

Thanks,
Javier MV
