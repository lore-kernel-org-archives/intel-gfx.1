Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6105606A330
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kq/LUIwQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0561310E4A9;
	Sun, 13 Dec 2026 17:33:16 +0000 (UTC)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com
 [209.85.217.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FDF110E011
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 16:33:57 +0000 (UTC)
Received: by mail-vs1-f47.google.com with SMTP id
 ada2fe7eead31-7d2d1b4a83aso678375137.3
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 08:33:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797179636; cv=none;
 d=google.com; s=arc-20260327;
 b=gKsVgksGZziC3pWlqoeu0LuzJ53uYwqgjMQRhgRvKgdvFMwJ2rs12A/3jJF5r4Knc9
 7TgmkTicHslTqiMjkQS+HkdbWbvFoXMKM8G/vOzelWJo6vosZEKabnVFK0DvFcdMGwKj
 GXrwaojwgKz11/PQznt8tyU86XFtR7orfCleODZzSJXSzVxskY4g+me26kcUka+qhxCH
 it0pVuqkW5wo/8Pb5E2oFhOofQfZna9XPxIoSp9BfnhLG/YU9JAgVD+/at+Isk2kj1TI
 Pxfxd6ckhKQz1ks2mhX1Q1pxpD/AchQY+CXbj2WCkQGjFCbOKKzax8ktj38/bNIClbwH
 EYuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ICZGDTj7ffLPXcFI4ZeLckFfv0K+e+PJP5hQFazDuLc=;
 fh=PiQol9XOxCxfHLHdLVpTTuHy6gw0PgbMcaBTWCuhSz0=;
 b=rZRuQlMGFtLPGLZQ839Ea89s6oU3u2KWCqTf0P8ZSqIeBaOBaW/os16bC908bt1qa8
 F3/JD9HbyM5zeSRwtYtrSaoyV2ql5BDPbIeQrstfD9wc1+z8OOZmq2o40iQ67zQmeJB/
 WEZ9O/tDCG/uT3z8+sOmKPlJflatSa7KeYoRzk7OgZyF7YYWPpBx8cOKmGmjmMP0LGq7
 ZY7AXs4CCR7PZmH6DyOG4Xx+gLgIsSCZSG8SxYI5uzv9Ad1K4C/5LyF6CMy4QCiSqE/e
 XpM+1dSIQ7MwvHpHMun5eNgGNqu8rsAZ6H0bc0AihyKS4comrX2lqIVrSjm0akAEdV0l
 6Weg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797179636; x=1797784436; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:subject:message-id:date
 :from:in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ICZGDTj7ffLPXcFI4ZeLckFfv0K+e+PJP5hQFazDuLc=;
 b=kq/LUIwQPtGa1KOcrnugwaXRWPppgiVdxnfNHWdahOwhoUUYzi/N4OBYk6oAN6wzrN
 l05UqBBed7Z1+3EI4wRjqZDs9+nVIghH/LsKHO08w2r/r2RHwlrHASTSIW61MdjDaPoL
 qAsd/eSvdseuCLp3fnVPYBlCYSV6doPAJG0tDdRnfylnudot0cdubmsy753zwXih+h3y
 XRZTC9FDOt7ULzCeFXLOMO/qT3gBn43JMXp8JgZ1EjBQ1/c4Zb5qBfLsrnlEN3NlDR19
 eI4AR/Eb40M5irYwQmyWlKP8fH+t+br6ISw9LV2lRA/l9P48FPnoXvhi009bsorYXt01
 h+vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797179636; x=1797784436;
 h=content-transfer-encoding:content-type:cc:subject:message-id:date
 :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ICZGDTj7ffLPXcFI4ZeLckFfv0K+e+PJP5hQFazDuLc=;
 b=ODfluhHiEWt7LvzLAwepiOnzVsd9/R3bOPZk7ICxLNM3DdlZAIAdoq5yrgG0NO8AZ0
 YO29gvU/DsL+hNte9Rm2zmYTOZAHpqrCOgb61feWYXQcrw6YWvPhZeKKdhR9ZiS34eGg
 07RA2juyFgBXAYiRQuZkbXFSftqCt6NQ3R8jpqng0FT9xC9Vy8cP4t7DfvyMXQ7TCg9c
 of3fqaiGvIZhpiB3TyWduusExp+zJraIeKThLrJTkjZp3VC3Z05AWDq9eGt9LUIFiaf6
 AUloZME3dFDh+4ZNgOw/0d7KLg2kZr9Oh47c+cIZaX09pPj16202ymUttNrh3P+k7w6H
 HKKw==
X-Gm-Message-State: AB4q+uHW34/gnWI7XnoUg4KeUuwW31tpYxxq0nAlYr42Vngv37xjLF1t
 XZXO4qQz5Qtu9rL/rt0ybSDvoq+P6GJwMTBayOAUWaPoAWXXUhd6x+Y2ffiwUZFURF6Ud0cQj6r
 CXW0nehU8ufe266jhNtXRaKMVvM6m055SrwQI
X-Gm-Gg: AZFdTZe1WMnCTtniCQH+9hTPbquGLffOWxKD4BPQj4+JVdcXzl/UwoukQlE04VRCTlr
 TzWkzr3KQvp8NZlxsrBaHhMK0UeKgO0rMbOWjSJvvJSVpocVPVDvx8TTaL7geFXDpI39X5TGB5y
 B9mvgaG64NDntjbOLatBcGYbkcfhV5WHy2uBGc7X8kf3Vaj+C2xS3F7niAZG1DDiBsvlAzTiQV8
 hw3owTSIComJ7HY/Mjak4vGnnonbJvb6U+lhvXiy8ET0IABLXGY4OpTErMWr3TUj/QNwbLVzPPD
 8VJASR9C1mhrcWawIv1X/lvc81zpd23fTdG5K51QIpuDVpHJF4OeVzSpkiDSGdZeykxN7eBp0qc
 +BzgFhOSimHKsjdwskMlh17eqk0Q1QsITNeEOWhYf4s2gAVJbZcoH5uGhsnWEUalPvtrga1P7GU
 uYZVznaRJgJ3R5LRQHkE4vgTJQ47DfKNrXXd1kZMSSr9+LCYfoqxWrQ7yE
X-Received: by 2002:a05:6102:3746:b0:7db:75dc:714c with SMTP id
 ada2fe7eead31-7db8e1c3c59mt1671373137.23.1797179635749; Sun, 13 Dec 2026
 08:33:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
In-Reply-To: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
From: Ani Aggarwal <antiani100@gmail.com>
Date: Sun, 13 Dec 2026 08:33:18 -0800
X-Gm-Features: Aa3M54pGGu5qhUwj4l8sGMlCytOjOIaIjPi_rWwKQf1BapBPhWXLGybR4_ryzMw
Message-ID: <CAOE9uVYKYpocOvv2aNJZsR63dzCxM1Ke1xpvooTzQSj11QVWhA@mail.gmail.com>
Subject: Re: [PATCH] drm/i915/psr: Add quirk to ignore PSR setup time on Dell
 XPS 15 9520
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 Jani Nikula <jani.nikula@linux.intel.com>,
 =?UTF-8?Q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Gentle ping on this one, no rush. Happy to rework it if a different
approach is preferred (e.g. matching on the panel EDID instead of the
PCI subsystem ID).

The Xe.CI.FULL CI failures (xe_pmu on PTL, kms_hdmi_audio_bw skip on
BMG) look unrelated to me, since the quirk only matches 8086:46a6 /
1028:0b19.

Cheers,
Ani Aggarwal


On Fri, Nov 27, 2026 at 10:22=E2=80=AFAM Ani Aggarwal via B4 Relay
<devnull+antiani100.gmail.com@kernel.org> wrote:
>
> From: Ani Aggarwal <antiani100@gmail.com>
>
> The Samsung OLED panel (EDID SDC 0x414d, sink OUI ba:41:59) in the
> Dell XPS 15 9520 reports a PSR setup time of 330 us: DPCD 0x071 bits
> 3:1 are 000b, the default encoding. Its only mode, 3456x2160@60 with a
> 528.19 MHz pixel clock, htotal 4016 and vtotal 2192, has a 32 line
> vertical blank of about 243 us. intel_psr_entry_setup_frames()
> therefore rejects PSR on this display version 13 (ADL-P) platform:
>
>   PSR condition failed: PSR setup time (330 us) too long
>
> so the panel never gets PSR, DC5/DC6 are never entered and the package
> does not go below PC3 with the panel on.
>
> Forcing the check to pass (a 220 us setup time, which fits the vblank)
> lets PSR1 enable. The sink enters self refresh on a static screen, no
> PSR aux or sink errors were seen, and idle package C-state residency
> moves from PC2/PC3 to PC6 and PC8.
>
> Before display version 20 the setup time is only compared with the
> vblank length and is not programmed into the hardware, so add a DPCD
> quirk for this machine and panel that skips the check.
>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17943
> Cc: stable@vger.kernel.org
> Signed-off-by: Ani Aggarwal <antiani100@gmail.com>
> ---
> Tested on 6.18.64 with this backported; build-tested with W=3D1 on
> drm-intel-next.
>
> This is my first patch, please let me know if I need to change anything!
> ---
>  drivers/gpu/drm/i915/display/intel_psr.c    |  9 +++++++++
>  drivers/gpu/drm/i915/display/intel_quirks.c | 16 ++++++++++++++++
>  drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
>  3 files changed, 26 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i=
915/display/intel_psr.c
> index 438cb1502..5a7a35bfb 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -1347,6 +1347,15 @@ static int intel_psr_entry_setup_frames(struct int=
el_dp *intel_dp,
>                 return -ETIME;
>         }
>
> +       /*
> +        * Before display version 20 the setup time is only checked again=
st
> +        * the vblank length, never programmed, so a quirk can skip the c=
heck
> +        * for panels that report a setup time they don't need.
> +        */
> +       if (DISPLAY_VER(display) < 20 &&
> +           intel_has_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME))
> +               return 0;
> +
>         if (intel_usecs_to_scanlines(adjusted_mode, psr_setup_time) >
>             adjusted_mode->crtc_vtotal - adjusted_mode->crtc_vdisplay - 1=
) {
>                 if (DISPLAY_VER(display) >=3D 20) {
> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/dr=
m/i915/display/intel_quirks.c
> index ec3a79c87..cce29a9b6 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.c
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.c
> @@ -94,6 +94,14 @@ static void quirk_disable_edp_panel_replay(struct inte=
l_dp *intel_dp)
>         drm_info(display->drm, "Applying disable Panel Replay quirk\n");
>  }
>
> +static void quirk_ignore_psr_setup_time(struct intel_dp *intel_dp)
> +{
> +       struct intel_display *display =3D to_intel_display(intel_dp);
> +
> +       intel_set_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME);
> +       drm_info(display->drm, "Applying ignore PSR setup time quirk\n");
> +}
> +
>  static void quirk_disable_psr2(struct intel_display *display)
>  {
>         intel_set_quirk(display, QUIRK_DISABLE_PSR2);
> @@ -303,6 +311,14 @@ static const struct intel_dpcd_quirk intel_dpcd_quir=
ks[] =3D {
>                 .sink_oui =3D SINK_OUI(0x00, 0x22, 0xb9),
>                 .hook =3D quirk_disable_edp_panel_replay,
>         },
> +       /* Dell XPS 15 9520 with the 3.5K OLED panel */
> +       {
> +               .device =3D 0x46a6,
> +               .subsystem_vendor =3D 0x1028,
> +               .subsystem_device =3D 0x0b19,
> +               .sink_oui =3D SINK_OUI(0xba, 0x41, 0x59),
> +               .hook =3D quirk_ignore_psr_setup_time,
> +       },
>         /* Dell XPS 16 DA16260 */
>         {
>                 .device =3D DEVICE_ID_ANY,
> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/dr=
m/i915/display/intel_quirks.h
> index c64d0fc39..1d05fd439 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.h
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.h
> @@ -25,6 +25,7 @@ enum intel_quirk_id {
>         QUIRK_DISABLE_PSR2,
>         QUIRK_ENABLE_DPCD_BACKLIGHT,
>         QUIRK_ALLOW_EDP_JOINER,
> +       QUIRK_IGNORE_PSR_SETUP_TIME,
>  };
>
>  void intel_init_quirks(struct intel_display *display);
>
> ---
> base-commit: accacc0e5e1f1446af365770e88d344b7786ac82
> change-id: 20261124-xps9520-psr-setup-time-c24d3512cf2b
>
> Best regards,
> --
> Ani Aggarwal <antiani100@gmail.com>
>
>
