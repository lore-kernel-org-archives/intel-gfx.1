Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9373606A32F
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delmaradv.com header.i=@delmaradv.com header.a=rsa-sha256 header.s=google header.b=cQ7V4wJq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0581B10E4E1;
	Sun, 13 Dec 2026 17:33:16 +0000 (UTC)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com
 [209.85.208.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15DCA10E6D3
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 02:08:07 +0000 (UTC)
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3b00804c30aso18845551fa.1
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 18:08:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797127685; cv=none;
 d=google.com; s=arc-20260327;
 b=FhLhyJLWrma6+3b1vLJ24t/nBDr532+ImaYfumdCcIHKf6hT/jot7ub9DBqk6/0UBF
 880IsX8SAidGwsh7B0+2PD0hZRNriE/dOu6kWRmh/6r0D1xl/1ikXjTXx0CTwK/vT7IZ
 /eCOXzQK2OSIhChYVTnnCI6avu0PABAqfpoiQieybt6BdvnsED4g4HCNt567pOoe1V7r
 bqOtUaP1IagU95KLlnShb2RzGLKrDimn+q5FtKnaNJEIV/w0PmSSx4VeW1sjaEmBXB17
 lx+KkpdwmOR+pyPqm/kgvkQ+IaR0BaTIQPs7PrkrKmAG1xU7LSUSMM8TJOmOHhjoPTrx
 pzig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
 fh=QTzvs7MsILKjy19RB2IPSSVK9y+u8wsbdTvjuSeVIiI=;
 b=lVgDfREAl8eyu2P9MGp1WwppOn7LmzwdufavjlUxBM+L+RZsp4GOfUVVip5PFodpnr
 NwRWy54244fHtNmogn86SmDMLX5H960BRQmMU91ewptB52RtaIFV1aZ52AToktKqd8NL
 o8r1Jfe1UJhr3vmw3dO2tAYeV219pQqkfnm0DH5NHkzOS0jctwsnNa/W1IA/Gz3ULv55
 f3EN1ADl6aTv8zfhj80fIHkN/nwf4IS2B67dcRJCvzKLMqvMNhPnmlCZLg0Zi+dM8+RM
 xz3+P+wndmyAdntkdS2WgYQFF2gxCcFU1P5NORTBEw2eyAaf5O5IUHw5sGMR1PiaaEy5
 uzpQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=delmaradv.com; s=google; t=1797127685; x=1797732485;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
 b=cQ7V4wJqK1hHkcNQdgrpiXSD3++zEZ//K7VCNyQsvtih/H1gplgNHyn6a70VorGjTH
 PcnxDq/5Loflg4Z3xD+nwwW7lyfzpxv6uETXIz/Mb/GYELYwXE6QCsh8ys0SUQilSBFK
 Z9cUsenctHLHglVjb42UuSrMsWudgKJzzaCpQomHiNMN7h9VH1h8cuRexcE+bpDirAgO
 y0p+BhPgTgpzo4BwBUs5oLi+8Go6RUQiChmAJhZ4Jj6N28rsHHpN0at5CQrUGPC6EmJ9
 DVgGLN5jeT3x4e2+2v59bUw/BUWk0auYo3nIVBUyh7D7S77ZkFo4akGo2rmAlaeRiAlA
 nY/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797127685; x=1797732485;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
 b=I8Ehz9Xc4AxaaJwKmgvdYDjb7jvDwgETw5StaLhtQcSGWirKs9sDmIVS4f4IyxvB/i
 p6gE0n7noZ6BFEj6tWHdw25slNy0oavKNzz/SygTAxruUqYud8Z44TxjlGqASDZVz3fs
 WAvygBpJ5p5DkhFkjE/xiv3tqjHJqPaCHevInbEqLtG7wBFAcSNtUS9o6+fGk7/fwnQ6
 f1arLvwr6GsfeHXXdm6ffiO8CURy4I8LbDfQhne/4OZoh89zV1zb5wTqHKn/L6mixlbp
 alaS3aXCr6j+D+FiGlhQhMFuD7RHJKZirSLY4IsDkkwfWBxRIr6pgG5FiUWjIShFF+bH
 YZZA==
X-Gm-Message-State: AB4q+uG3T9A3n5RRSTKdZFIjL70xvKcDRhoKIcyKlt+jC+TH/M5cGWaR
 zE8cRcuW5QOPS6Pg/M+zUSVzFC7pV6RhzKS+ImGJxnTNhm2iKStAWO22swGHn1MoC0r6CLldY26
 oJDnytKr/u+fw/t8uFxScTq4JLUb+vVpRllyUsNaBLg==
X-Gm-Gg: AZFdTZe7x/aeUguCQ6ifvKB+FDI10Xa+IiizBjPVVzVmqzT5vUcONeqgLcT4ev1HOL1
 0faqNajDogfYENKPFb0FdXk9TimPejFvnc0Kcj1vxj/3c5rJ8SGPHGf8Z5Ghwf4aMaxSV7jf7hO
 cwgqH23iUgR4WTt3VFkUk+cdr8L8nfDkk5C8vT5fg9Lvhux4wJ58oldRZghZAtmQ3V9ytA0J0rP
 ZW+dekDWg9mFbW3gUeqkkEBVkQGjBbpzWECahtC3Qp38E8d9IFa4+v14UlU7tlOK5+wQQ4OFmBd
 OhKqFggR4DyvegihIBAupa3h0JQFbfRwBW3G4khnE3o+sg+4R3G8yCjw40wodEh9Qv8YnYrQHk2
 iDup7kRu/r7F5AbGBIQV0FZzzVXeyE8sX7j3AcRQrm5d1R8VnDn2OUrRhP8gLU1PNfmuvvyYQgU
 VPpjT5VOPY9Wn96jn1IYJh7HORWQMdeM1M/E0av4+TnZbe7duT77B8RiOq+PhtyQ9c7XAXNpyIE
 Qw8gEkZ7VE0pvUwHjdqvB7RDSIvX7mBb2iwnw11zoclMSaRINkyI0SQ0TT/f7YJvGx8VPE4RBRh
 OLHeUVvFXHbdnzVXir8uvMTgdYSq3KyZD+A=
X-Received: by 2002:a05:6512:a88:b0:5c3:a4f1:2528 with SMTP id
 2adb3069b0e04-5c5128df14bmr707045e87.10.1797127685274; Sat, 12 Dec 2026
 18:08:05 -0800 (PST)
Received: from 673534119842 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 03:08:04 +0100
From: Andrew Kellogg <kellogg@delmaradv.com>
In-Reply-To: <20261028070404.1913843-3-vidya.srinivas@intel.com>
References: <20261028070404.1913843-1-vidya.srinivas@intel.com>
 <20261028070404.1913843-3-vidya.srinivas@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 03:08:04 +0100
X-Gm-Features: Aa3M54r7YSxe-wau7mQk_V062QVgjaaENoXHU_ejelIRQTB6J40yQ-nHBcOXfJM
Message-ID: <CALDVwUhZ5LLDDcFFUgciz5z5ESkmuj1MOk7bxMNwu2RanS9stg@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] drm/i915/display: Disable pipe joiner on WCL
To: Vidya Srinivas <vidya.srinivas@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 stable@vger.kernel.org, regressions@lists.linux.dev, 
 Uma Shankar <uma.shankar@intel.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 Charlton Lin <charlton.lin@intel.com>, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sun, 13 Dec 2026 17:33:15 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vidya,

This patch took away display modes that worked on 7.2 for at least two
owners of the Dell XPS 13 DX13260 (Wildcat Lake, board 0865D8), so I
wanted to report it here.

My setup is a 5120x1440 ultrawide on USB-C DP alt mode (2 lanes HBR3,
through a dock, DSC on). On 7.2.15 the driver joins two pipes and the
monitor runs at 144 Hz (about 1306 MHz pixel clock), 10-bit. On 7.3.6
every mode above the single-pipe limit is rejected with CLOCK_HIGH,
including 120 Hz (966.8 MHz, just over the 960 MHz single-pipe maximum),
and the desktop falls back to 60 Hz.

With only the intel_dp_has_joiner() change reverted on 7.3.6, 144 Hz
works again. I have used it daily for two weeks, including dock
reconnects, with no underruns or corruption that I have noticed. The one
oddity is a WARN in snd_hda_spdif_ctls_unassign() at boot from the DP
audio ELD update. It shows up on stock 7.2.15 with the joiner active
too, not only with the revert.

A second owner of the same model reported a similar result on a Dell
U2725QE: 3840x2160 at 120 Hz used joined pipes B and C with DSC on
7.2.15, was rejected on 7.3.6, and came back with a joiner exception
for this model:
https://github.com/omacom/omarchy-pkgs/pull/3788

The commit message says joining is not supported and points to the
documented 4K60 maximum. Could you say what goes wrong when the joiner
is used on WCL? Is it a hardware problem that some configurations will
hit (underruns, hangs, power), or is the mode just not validated? If it
is the latter, would you accept an opt-in, such as a quirk for systems
known to work or a module parameter, instead of rejecting these modes
for everyone?

Omarchy, the distribution I use, plans to carry a model-specific quirk
for now, but I would rather this got sorted out upstream.

Thanks,
Andrew Kellogg
