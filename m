Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DA0606A327
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+Sa4YIK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65A1B10E766;
	Sun, 13 Dec 2026 17:33:21 +0000 (UTC)
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E86E810E4A9
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 15:19:35 +0000 (UTC)
Received: by mail-dl2-f8.google.com with SMTP id
 a92af1059eb24-1379d236149so1033067c88.1
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 07:19:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175175; cv=none;
 d=google.com; s=arc-20260327;
 b=js5izrJjr/qw4tSlx67JqTtck5YVEACZl8d4clCpGu9C8xulL54Gn0CJfq/UlLObIy
 NwaGIbdHy6xLDBxrtApwobx5hGoO5aBdiVEMLGIvbRdiIGq/V/NUptTcO0PAnoVdbpg+
 X9nz2+/Z/PiGh8ZXV+A0r9V5CMvqyy2DnuL8VprQQdJ+gy8Vu0cohE+o8fEyAoi5AGVs
 PDDyeSjjIDsw48WbDv07LA7unbMWYTwaiQ4d/pX4+0LA1XxO10e9CxtMLt1wYSaGfvne
 IjTKpMdMoODG+HCcfexcozCBR/1+a3Y78cP2X6KO0YGVlZf85rcx8BUdbRDElUlGCf9r
 +h2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=gp4wJsCSm0tHjJuyIf+xycVS0anvvdLgIOG/2Z7wM1g=;
 fh=U2hDhQmXr2DvZ64paUYCsMlsJ30ePjIVMi5hCHuAsck=;
 b=FRqGc0sjjPMdB51u9XWEYr4YTF4lcNcXtlzu4dQ1bHPJY0sdvLFywGoIh0Hr+7pbvt
 9gQwHHOLtPw78I5Gtenw8O7gOZZLfRT2QenK+ILUI+koXh1ENsx8hEfG9NQo/h+aug78
 bmojwYoKgabjLkD8lk+fBstQgHisJtWK+g3MYYoVPGEiGsOMljq/mBCnp49pZaB3P91e
 Z5SZiVIZRDF2txwS4KotvsRe4DcShaUpWUMzsdgsaGbNIcguKh9xEk6EoHSXqQqpitmS
 gbqtHwHC1D9fhIA6UjDa7ez9Aqirnvg/lCOBgQrU4nl7bvka06G0MfwGhHxhG9ovrG+y
 0Wxw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797175175; x=1797779975; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gp4wJsCSm0tHjJuyIf+xycVS0anvvdLgIOG/2Z7wM1g=;
 b=p+Sa4YIK3YSLmVQOoE1glS1+NqD1TYg8wAUNhqdW/P5Qmm7YQUr2Rdae1nxwMaovlY
 VaRkvi4fTB1s4CdcpiS5YkUOTFNsi4tfVIm6TWjibs1F9WVlobQXkEbgvZtCSngTqT0M
 DHq9EXjG4NcnEuFob5OKOZG6xqXRlduB5qlXE8xe3w889k0orvJNi//w3YH8jxqbURrN
 JQyYABH71LUSTS4wF5HjLkMK8rbhF+9rwiQspm6sDm8+ildTjETsmYayZpmXLv2o0gQZ
 e4VEn32arzeFnB0fpwozZh+LvnJdIif8Oi6Rcm/zwyDT/ivQeBflqNDg7y9P8JJ8TsW1
 D6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797175175; x=1797779975;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gp4wJsCSm0tHjJuyIf+xycVS0anvvdLgIOG/2Z7wM1g=;
 b=0rXwcl4z8UJoz+VwsYzcWJuYBw8IZ0dhKHQX88mbX8ltByZdd8CICqtZLUhpgpM84I
 +RcSbEAmZM3daQB40HsJZ2BH82XmsgKxxKn4wba3lrIEFBGDtjD2GDrNsFU1gPy8AEQH
 KkIm0zuSFEqfh2/90r1tIkh1EQlAkw3PUTKinhHAcoKhUvbc1r2uhkolGwN7bKO+WJP/
 uaOJUB+t70bLHhGaxSU+bHUuSIJhuiJF54AssPzqqNrA7NCXeRKJIrpQPVyFZl5W9SAe
 BeEnC7ZhppyUMD2RGbgPY+/vvqBDGidb3rQyv9dOz4JlmHAbGr8+nIVI77xPowtefG/v
 Q4DQ==
X-Gm-Message-State: APuU4Z+cErhc3o484yjkoNBKxpCDSdstzpLY0ls6hQIZQgZYl8wWmVqL
 FtDKcaDAx/4n5iv8tIaURB4ulF61oTLInTGDNI4fkwFI6lheFRIb/wPp1Php3Mn693KVvXuMTPs
 i+t4sNKEWw5Wu/vlh+p1HxMTs/jC+bPm8/viybjJbNVVY
X-Gm-Gg: AZFdTZfipIYHMDitMGmF0EyQBr4bZ8Fy24EeOrnpSycT8JfxPRaUG64HY3PFug6NRne
 AHqxZuOOtxxmedOIkeuu4tre6yBRcPAUuCh2aHXrQ+hJUlsSrOhsxFu6C3RK/0QmoKz5+mKdHIx
 JRKlwFBCfuZJdJg1ZBs7BXY5UoR3h8sF9FlTO1lFwAyBOEZaOcwXPb5JMWZfhexu/UQTwEb69x9
 Y4vS2eyDmLLMxtxXaFLevVADTdJin1lVez1whRcGK+4aL2WF5QWLNJp1sWhF0vokeOXKLkA21OZ
 xZxTgNl0hy18OCmtupSxkx8WlaIX6+FN2nwzIXZ8WKLLSTj/i6uTGQ4ImCbfCXueBn4I5F8exOK
 X93xbjafBN8Rl0zBQ2PaiezX1i9VXI7TIIcQikA==
X-Received: by 2002:a05:7022:b193:10b0:191:444:425 with SMTP id
 a92af1059eb24-1b6250e1e39mr2516735c88.2.1797175174921; Sun, 13 Dec 2026
 07:19:34 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 07:19:34 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 07:19:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Sun, 13 Dec 2026 07:19:34 -0800
X-Gm-Features: Aa3M54q5b4vyE2JoFpMAnlquTWbmegakQmPkl1F2-tPUCoZcuSxvwjn8FQCc9zE
Message-ID: <CAFJmquDxDvGjjvcFbq=pqECqqYcGD-GyPchmXETBVwL5MAoCLg@mail.gmail.com>
Subject: [PATCH] drm/i915/wa: Fix logical operator for Wa_16025596647
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: luciano.coelho@intel.com, jouni.hogander@intel.com, 
 jani.nikula@linux.intel.com, rodrigo.vivi@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Qianyou Wu <qianywu@gmail.com>

Commit bbcf7efbd1b6 ("drm/i915/display: convert W/As in intel_psr.c to
new framework") inverted the negative guard:

  if (DISPLAY_VER(display) !=3D 20 &&
      !IS_DISPLAY_VERx100_STEP(display, 3000, STEP_A0, STEP_B0))
      return;

into:

  return DISPLAY_VER(display) =3D=3D 20 &&
         IS_DISPLAY_VERx100_STEP(display, 3000, STEP_A0, STEP_B0);

Because DISPLAY_VER(display) cannot simultaneously be 20 and 30,
INTEL_DISPLAY_WA_16025596647 always evaluates to false, leaving the
workaround half-applied on Lunar Lake and Panther Lake A0 (e.g.,
intel_psr_dc5_dc6_wa_init() skips INIT_WORK() while inline checks in
intel_psr.c still use ||).

Fix the operator to ||.

Fixes: bbcf7efbd1b6 ("drm/i915/display: convert W/As in intel_psr.c to
new framework")
Cc: Luca Coelho <luciano.coelho@intel.com>
Cc: Jouni H=C3=B6gander <jouni.hogander@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: <stable@vger.kernel.org> # v7.1+
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/gpu/drm/i915/display/intel_display_wa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_wa.c
b/drivers/gpu/drm/i915/display/intel_display_wa.c
index cc0b28d..2b85dc1 100644
--- a/drivers/gpu/drm/i915/display/intel_display_wa.c
+++ b/drivers/gpu/drm/i915/display/intel_display_wa.c
@@ -137,7 +137,7 @@ bool __intel_display_wa(struct intel_display
*display, enum intel_display_wa wa,
 		/* This is a GT workaround. */
 		return display->parent->wa &&
display->parent->wa->wa_16023588340(display->drm);
 	case INTEL_DISPLAY_WA_16025596647:
-		return DISPLAY_VER(display) =3D=3D 20 &&
+		return DISPLAY_VER(display) =3D=3D 20 ||
 			IS_DISPLAY_VERx100_STEP(display, 3000,
 						STEP_A0, STEP_B0);
 	case INTEL_DISPLAY_WA_16029024088:
--=20
2.56.1
