Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB77606A320
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 13:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pG7a3ZdZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC5A711289A;
	Wed, 16 Dec 2026 13:11:43 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57D0F10F7E7
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 02:30:30 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-3869f03af6aso1777170eec.1
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 18:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797388230; x=1797993030; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pT6db2iwJrVlAO8K8cK+O+POWr7cfTpob8+lrFzr8p4=;
 b=pG7a3ZdZV0Q8o6EA9TgRCmJxAi6ysIowsDKWyDp7YaeXpZyhAk1yCJzJEKSQETneeJ
 QEDW6RE5kb+EcbXRQC/pUJEBo7Fq0nLufdZuR3VB7u1iF7aB/l3uocbqdLNUnugpa2RY
 9dSJgvLbIydtp/HqH9DZ9Wag695YWfY0x56tv8r3ysFOlAcMrvdwfQstjXcA1zyK2t47
 M6DMqyj337jWg/CZbs5YEHR5BQruIZXjEt0uXNFBFNa0LwHxQRTqAEttigSDXAvXLK1Z
 h5CF76LRYACk0VWCmOILm+hWYfJ4bIHv5DhEQkihDNRqM/CWiFDozgo2M3Yo3iinofYF
 oiGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797388230; x=1797993030;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pT6db2iwJrVlAO8K8cK+O+POWr7cfTpob8+lrFzr8p4=;
 b=O1zg+AndPjPTjfzmy8mwMiajZVOxAOn+wNUbpodXPIMbcs4bGhTS2smnZLPZ4iZYEW
 Pj9TPNBFpZyXRd/edASMbOJtK528UqNztAP5OjVa5+biyK9UxcL2jHSJUGFd0uJG1fAn
 Sn+mIspmcjQ2ULqfBjkL8qsWHzcvqPE6httCtgyhsKECrnyoVFv5bJPAxYQdijRofL8P
 FxsCfEhxYd/E1K4HEMH7AogV5A/h0tt4S+8Ojc7FyoOltNZwhhpKNXQay4Y1EsJNVVgF
 UBUbEgp5aLVAAxhPTst3DxYRMjaURJO2YuwOLXdbdLLZ6qgLZGaYQGaT8OMmGmmehJ9u
 hXNA==
X-Gm-Message-State: AB4q+uHS5j4VUMHjLPuHcVs+j/M2edNEz2VjuJy8Z7ADiQ5blMW2WUhY
 VOjHsbyFvXbTz0Bysi+cQUa+5VpdlerWLnOvcIuSbSk0blLVKDnoUtLQ2HffzK8E
X-Gm-Gg: AZFdTZcxU0s/9Sr8cLlPYJ9eMcwKDs0lWDy4zxNJJpeVB65a9y7/C0G3jHndJSy004p
 zZ0B+SwNLOgarNg+fhKVGBX1c0qyvL7TThPqxuGO6Q2sEJK/jRTQ4x6w53X0bdRvfNV8r8XTQLh
 mrRtDwU8XYqM2oiqb+DgM5MmmoW0KfnpyECZSogGzLdiTfP5FL992ih6ISmKEwsn5Dh57Jo1UKo
 0iX4WN5aU3m2YfOMEPqLwr+9KEEC6JIE0pekVZAF+ZwOzjxA3Q/WJrncX+Qxo0r6ikv6hDIXNZI
 W+PDSvXFtaq5p7ZiOFj0V7+Sw5+vumaTRmdThhOnpqTNd2rOx4/Bv+4O+2/OdzHox7EAKlEEjzG
 IeW6GT7uj7SbkPcdg6qJ6cJuVegbQmMTWL6rYe5w7yHlqbLnYrlPkrloi0YWayCynFpE6McS/hg
 2g2yXaNj5ychDCS2ONM5vMX5cNFDQJxXasQLqtaRB4ztRJZEIrK1TG1AiwUCxU1bDFXTF44b9hL
 cEC4bea0NZ+ur5LQica/S+XxTdXbIdwnfMYHcCBXzWeaz3/3Zox3hb71xvMkscpUkRmD+I1GJGw
 I81fZoHfjxjYxCoMsDRQD0TWQri5AFWJWvEXhJAlQPfEf+sur9BFhp8sK8XPekvvbvlzTb8GOj/
 Ih+odcOkpPw==
X-Received: by 2002:a05:7300:23cd:b0:38a:4653:4fd6 with SMTP id
 5a478bee46e88-38a57b5e92amr804148eec.15.1797388229044; 
 Tue, 15 Dec 2026 18:30:29 -0800 (PST)
Received: from HP-Z2-G5-ubuntu-26 ([2402:800:610d:453a:bc61:da52:eb4a:1f11])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a5a05ec8dsm396724eec.21.2026.12.15.18.30.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:30:28 -0800 (PST)
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
To: intel-gfx@lists.freedesktop.org
Cc: I915-ci-infra@lists.freedesktop.org
Subject: Re: =?UTF-8?B?4pyX?= i915.CI.Full: failure for drm/i915/userptr: Fix
 sg table size for objects of 4 GiB or more
Date: Wed, 16 Dec 2026 09:30:14 +0700
Message-ID: <20261216023014.466630-1-anhnh.4work@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179734656275.2199.12492178309418380800@4e37c511c3a2>
References: <179734656275.2199.12492178309418380800@4e37c511c3a2>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 13:11:41 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 14:56:02 -0000, Patchwork wrote:
> #### Possible regressions ####
>
>   * igt@gem_ppgtt@blt-vs-render-ctxn:
>     - shard-glk:          [PASS][1] -> [INCOMPLETE][2]

I do not think this comes from the patch.

The patch only changes the size that i915_gem_userptr_get_pages()
passes to sg_alloc_table_from_pages_segment(), and the value is the
same as before for objects below 4 GiB. gem_ppgtt does not use
userptr: blt-vs-render-ctxN works on 512x512 buffers from
intel_buf_create().

On shard-glk3 the kernel log stops about 5 ms after the subtest
starts, with no warning or oops before that.

Could this be re-reported, please?

Anh
