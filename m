Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45937606A31A
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 00:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW4Y3mnB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2AF710EA3A;
	Sat, 12 Dec 2026 00:15:27 +0000 (UTC)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com
 [209.85.208.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E243110EA3A
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 00:15:21 +0000 (UTC)
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6b8b20b2538so1660904a12.3
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 16:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797034520; cv=none;
 d=google.com; s=arc-20260327;
 b=meIfdTwA4dSqB0r8vWGCq3oB0VdN2Yym104oEBnXhRpDLUyKVQ+S4/tbl0SLGoELA/
 pNNx2INyb6o0tmYp/IpEhyynxF+f2ystBkXGc8a2nLvAwCGBj6iR7UGbuJUfOaDHXmDM
 2yTzhW3LxxWOtMAgmYRMt4mnGjhrwcV0zTY8pnoXzs1Lzwg8oLgcG8zx/Sg8bRf6R6e4
 yJlfDtXGrGYpSpCisk7wQBsTwoQ0r2JeguRcYjvHoHJ1kaZZbS0cMAbstf4O2HhkwoIx
 5m9b5jNMs/MHavF4EqD7iIMBwBqVXFq27u4PwptjQ2vrxSKh2UYezMh5msQTGrn/A5TK
 zsag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=JsHKiTgBovdde4dxq9aecLH7IrWB9hjGdfkJdkBwnkE=;
 fh=4T75ijmZn222jWju64J4whyetTExYepZBFOn1r77gJk=;
 b=EkMQTk0tPDGlXfJB2XBibIce/3ohBG4ZPY9aABm+Cj79uQFwrFNd+DA/o088w4v9CG
 iUi7+YuHztz4uwaCM+0qtrMhVRqFRywa1V/UBI0nTsxpP2wqt8PadCKmU+wj+3UIImRW
 KBeb8p5WHuvHOg/aCoSwxe1fo+Rjt1pKd4i//lOyymuROElgQqICUrEgWO1lu2XGxagt
 KYjQE3HAxpA9FrlhY9Vfw+c7QAoIrzqIvbM+UITKy5sfeJocJ/7mhSj9ZEUORr6AsRuB
 7hSEtsrS4szoznuErgDBCAn0qdgEHwgaLLiaoOvASYJfyN6TbDiv3ry+dRDT3+Z8LzS2
 b+7Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797034520; x=1797639320; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JsHKiTgBovdde4dxq9aecLH7IrWB9hjGdfkJdkBwnkE=;
 b=FW4Y3mnB1ypynt2BdxAW8XAclPO1DTz5eRD67/2sAKWwqLDSxv1KA/GOwXmEJ93l01
 zjKh9XV+96A9MTnzlneLwc4FI720C6hFsC/pnzgNtkEqqoi/WGhmIvEbkobV9eG3rEBS
 ob84isst6O+K3euaG0Ll/DO3GoRZjXVB+jkmbZJ6jkdMvKynVyKD4aAN5UDwDNCzj+xX
 XUeFfniL9nzbe39VVZcK7fWh9lPnVrrfGpO36vtMrS5YOMhPN/r7YmOYpwxldrEhykDv
 7KjGUT6KZQ3MHpwSHm6Z/tlUCNoCFXBww+pXqq9lmRKx+D9bGBWcX7JPMlSHazL1aAd8
 mm8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034520; x=1797639320;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JsHKiTgBovdde4dxq9aecLH7IrWB9hjGdfkJdkBwnkE=;
 b=wAJ8fo0p4cgx1xtmEl8qJ6b5+d/L6/Ey+nyU8y31bdAHkbTIK1eRgKp/RwUmyjjT/2
 fK1WvifUzBDnKUhvo4DEOtDi8fMiTO7FYHzfRmlxesa3s5nVeSKnxP+UcRGNsjQvqTxd
 OTyIBxlEJMBlgTSuNCK6uPTsEnKWxS1YngoDSV5ulILi7N+IhlrK+3H+qt8nC1zqVAHR
 WBeuC1FpA3nzohRXlyHQBvBg/t4646qPmciV2+JTwWGndpVkV+JByZtosXJzCXtVBzY0
 XNk8eqOs6iOtGODal6GiACETsg8NGYOi5lNPyoadjjzK55eAgpzNOPtjfGXn/206eZz4
 y1bQ==
X-Gm-Message-State: AB4q+uFzhf+ZC83sXhL6I03OzOlBcqZYVOO+cPdL35TIb7gTLraSU6ii
 sfbImL/DC95cUyj+p4B1g6uRWfnkFIeXPPmWwlWtaNqwEMSugQIcFI8rqq1oEdx0U+1L8eNIHEE
 94ps5SmjRMFrzJ3mRRmREmoXaXaGmGD0=
X-Gm-Gg: AZFdTZc1PP0m94UBZ9VlyQmAaq9QbUjbnHxyaXLDB6lf3ZUD+XZxN3bXJmfvemxJWM9
 AKdBVWlbqdhge/TkdiPEuJrDD4weeRJ32iRYM6nsV1sZb7PFn4UgmuUEscljjDuUc+fCtSitF68
 Cb6N1qXLjfQ5N47la7HlirjNlIbR7oC+1Ak+QPq2uoYHanlIqFwHBETXqpiIRBY6KdM5lt2jlaJ
 nce0QhxV3UeyavstxZjwldZMwG/so0pEIZO4OEJBe1EN3NTSd2YGtPhpuikURz8stY1rG6gmm58
 mGZ5NI8csuEuP6iMT48NS0z4+ZgwyggNNxndZ0+tMJ9WU0kTPJ7LyM+zIglodazOAVbWZUXHBri
 b+Py7Fzp6NR1aQwM6pnzMtiXOy2SdfF8OFspqxwNIPqHoibJ4haLX4+lUSNqI/adlqC4XpA==
X-Received: by 2002:a05:6402:c29a:b0:6ba:583e:8ca6 with SMTP id
 4fb4d7f45d1cf-6c16c7bc4bcmr1943466a12.30.1797034520225; Fri, 11 Dec 2026
 16:15:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119145709.6735-1-javiermv@gmail.com>
 <20261119145709.6735-3-javiermv@gmail.com>
 <36550aef-eb29-49ef-9b6a-37ff6e67e99b@intel.com>
In-Reply-To: <36550aef-eb29-49ef-9b6a-37ff6e67e99b@intel.com>
From: Javier MV <javiermv@gmail.com>
Date: Fri, 11 Dec 2026 21:14:42 -0300
X-Gm-Features: Aa3M54q8g1azh8VZ4O4BullP8LDFPb9gb9fyWwwiB2Y8asYppQ6zLXOKDt6kZfk
Message-ID: <CAG6q6aW4kkR=xzhUxwRN=K9s7tUCKR0OFo70VVxJ+ATt4UsfjQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] drm/i915/guc: Don't unblock a non-schedulable
 context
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

On 12/11/2026 11:26 AM, Ceraolo Spurio, Daniele wrote:
> Who is ignoring the second reset? once we set the preemption timeout to
> 1ms the GuC should reset any requests after that amount of time if there
> is competition for the HW (which the heartbeat should periodically
> guarantee), so the second reset should be handled like the first one.

i915 is. GuC does reset the context again, but guc_handle_context_reset()
only captures and replays when intel_context_is_schedulable(ce). For the
banned context it only logs a debug message, "Ignoring context reset
notification", and nothing completes the requests already submitted to
it. It's step 5 in my reply to the cover letter.

The message should say so, e.g. "the second reset notification is
ignored by guc_handle_context_reset(), as the context is not
schedulable". If you'd like this or the helper for patch 1, I can send
a v5 with both.

Thanks,
Javier MV
