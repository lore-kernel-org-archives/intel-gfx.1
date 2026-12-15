Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E7B606A31F
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 17:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=kl/UznEM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B50AF1120F4;
	Tue, 15 Dec 2026 17:13:41 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49B2C10E8FE
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:37:09 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c516a574bffso181700066b.3
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 08:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352627; cv=none;
 d=google.com; s=arc-20260327;
 b=EWUeQQik5OwzkdUzOIQWW0Bv0qG6V7OomKlfPaqOp5AKzs+y0Hyyolw9QsFN+J/ChX
 TY8J+Na1oPHOXM4u4ZwN3gtm9uXNE461kRjQ7NEtLTGweg3+wBZaSCEQY122G68gBe3z
 jWqQcGA0nRgoirVJQGSTaC3Kl3iK9MKjcpZiMT1G6WfCCgPz/X54ddmhfTMPrkU/b58+
 TPVrMrRwM3PZAC7fO3Q2wQT8xKYYxDxQPZR++1x2e+T3iIp5jJUYO0ksOe7qbcZ7XNlW
 erACClxJFqE2BYfQ5V/HcfrQS3SNGYj7Wy1ALWRq7lilkXbN6xkxxcMDFly13NE9HeSk
 kt5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 fh=gDLFR2nl0UHBV+fyk/mMyT1Or0QvnPTf/sQBjg8BqXc=;
 b=rXmODm3LosWJDE04AKYWH167IohsMoDZn1LEQbbsl6KKHBZ1qC76+295izxAY6vNCt
 +OR8XM3CXoY5E+O88oIRmuUi9eTx1qU/A3Xse8ngr10vvrxUwxbMepHpnVxKjCsGxBy8
 kfkDwPqaOVtjkWvlNartVxR4D20BWQVNzt5UthwiISCVIzH74il7/7nWAR+kKBYAV/S4
 PRyNkX9EeR7vjP1Pjo2BjytAJOjW7GM/ZOd1ghxo3tkmeLeukkAgQpL3jIupviFjNWFD
 +GJedKwcMb5KV2HmlOLwnn/O2BZgGTW0ihfrFUIHc4x6yelg84su7nH1fViBaKOZ03vl
 H98A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797352627; x=1797957427; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 b=kl/UznEMmSRuHSCA1wD5skEwPz0h/Ovj9FZ9tOYa82sfS1HZVH5fCL+U/h0xJHW6Qh
 UMv72Bb1My13LXbPr2PLDvAwKP4kATFnHd7oJeml4UUkwsX7V36nvbifY3WG44T0Hc/y
 RtJDB+eb7Vp1WYGNVmJhFNkYWGB6TfArTsFl7p92Dlo8MozXiEpQ/7Ndb3ZEYOJ2KZ0Y
 nZ0dYSLGQ4AP19CWxZOZBCZ+xAk/VFMf3oiPGjVqytXnMAKZLgsxFkVes0/Ewhmwe7am
 ade/SaW1r46/Cq/Ks6ZCB3CZvhw4MKp6uOLK7fbm+VmMCI4K8H1+g9dhYo0JZFKgImdd
 Rgdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352627; x=1797957427;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
 b=EH1+K57viJKGb9OrN12LJsin8NlGz/6TJsIsjYx6yXNeAQskN7o+9vIiX9NypC8RGT
 Sde+W47EX5lZLHfOwaEXITq7EBgTGqGTiEgLPlntI9vHUMmCdzvbMQseM/H7MJLm2sH+
 RnB7VYyfWa5910T6nSb+WG5BJUDQEwrrgIpAWh1lM1PcoAcvNiwWHDlhMAseLYlhE7S5
 3gqSi3LI0sgILpBT7FUefCEZiVOYQUR3V1HHaFg496G0bDNJsM3qJXZczfmsdit9g/IH
 n/UMgrHAszd+LXhA7gT3d5LaRiBBaXNRdvh8PsTd4XHWEAW01yn4p86GjO9fiF2Gu+dR
 NKww==
X-Forwarded-Encrypted: i=1;
 AL+hErF2hZwF5Fb6jYYwtvXFOTdZmFpfgH1MboLsiUq8ShqR03F+6EUYYGZ9zIpde1r7rWb2IXzpDQR9YlI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/AxjdQNnnOUdo5uMu+6C2LmdubndpPBLOhm5s7YPBx9ss7uq76
 iVei0+InqzcZP7EDgL4hEgTJ4hq9KPFOcuoO7nbFmGRu+Ujhbdilw8nhKNFNsAVqNvHghjhHcoK
 SkBfPzO18q/80+Ym8w375JroKZGQ0ukIl/Xt/hc/g
X-Gm-Gg: AZFdTZcX8Ay8NSHDUr3LxYACfzgCUQIZCk+/+AnBeZbiTwGNBOX5J94RerfMfQZjy8B
 OOlXbl2HtW/VxcKRQPhwYnHH5/ywIC2io/+KX1i5EfMvRUEgHsEx57dVeVxwlFTb0RaCc/zO1mD
 tnLF36z/K+KmDKekMsDk3M0xqYKgL8pys8K5AWq18gm7FajvDBkbgzfpalHB0n1HF8SwTCy5Ycw
 2U0ScsO9r9pYQzlX1sAd1wAULM0jyLsU++qcC6qazh8JBZAP4VRplBaSefSCRyll9PsRSdvN9Vp
 irts/YYbyeAzQvz8v6VR+S1eVIYjXWnPwdxyYnLuORP46zkQyzEH0yBgmoLAj3G2Wo8XHCpym4I
 zofKIyvO3T11NYNfEKM/3GzpKXngUMFqjFOAJZz2QS54Fd6aZTn5JEEUag/wVTxW6oEAEuu7Pp0
 ZxopGMEJP6fBOZxUWAK24Zg9WxqDlNuiLD1m05GnK4Ftp97USGu8Ot6mY=
X-Received: by 2002:a17:906:4fd2:b0:c55:90dd:4ab2 with SMTP id
 a640c23a62f3a-c566e261253mr15414266b.3.1797352626738; Tue, 15 Dec 2026
 08:37:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
 <ayFkUqImPsDgcfkU@intel.com>
In-Reply-To: <ayFkUqImPsDgcfkU@intel.com>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Tue, 15 Dec 2026 17:36:54 +0100
X-Gm-Features: Aa3M54qAEJJMxjfPPkVaNhv0DlhhK70aJtldoGgPjzYwOuHSRG8neO82bB-BNvc
Message-ID: <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
To: ville.syrjala@linux.intel.com
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com, 
 joonas.lahtinen@linux.intel.com, tursulin@ursulin.net, airlied@gmail.com, 
 simona@ffwll.ch, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 17:13:40 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:01:22PM +0200, Ville Syrj=C3=A4l=C3=A4 wrote:
> We're not going to add these kind of fastset hacks back. They are
> basically unmaintainable. The correct solution would be to actually
> implement proper SSC support.

Hi Ville,

Thanks for looking at it. Understood, no more fastset special cases.

I'd like to add proper SSC support for eDP on the SKL DPLLs instead:
set DPLL_CTRL1_SSC, account for the downspread in the M/N values, and
set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL. Then the state that i915
computes is the same as what the GOP programs.

Which signal should decide when to enable it? On this laptop the GOP
enables SSC, but the VBT has lvds_use_ssc 0, so intel_panel_use_ssc()
(what intel_cx0pll_update_ssc() checks) is false. The panel sets
DP_MAX_DOWNSPREAD_0_5. The VBT general features block also has
dp_ssc_enable, which i915 doesn't read today. Should it be that bit,
the DPCD bit, or both?

Thanks,
Andr=C3=A9
