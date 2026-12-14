Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56727606A327
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kmL7FjGT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E60F010F61B;
	Mon, 14 Dec 2026 13:33:51 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1224910F363
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:35:33 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-67db23d8892so2456759d50.2
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 00:35:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797237332; cv=none;
 d=google.com; s=arc-20260327;
 b=GVpqqLe5+EbbNZUlJLNjpkpuFRKUbMVimPFzx65mjaujNrjtmKU9PlD2F9QMWzJC6B
 OUWZfZuVNawDbYfiqQ4deDkkjGXd8muH4P+TwiCTq9ArjaKYfQvhYYC+A9Cjk0gdzQ7H
 gcv/BngJLPA1HiXlnHvq8PMzaFYz83O8pzu6RmDrnOTqwmcBbsYVXphbmHgF7pM8jrJh
 pZ4lDTd1QaJ8Jjdyqg83jodE4HLSMpRO04nQZAu8BK/PXqVwc0JlBXutFtyF0YqWnUtz
 sK2cAT2qbPbJG2AYfhJciKDbnVdyWq7gRtbCN2eu6SDH+fcDjhIjGjiwAqB6G540IXZa
 mSPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=b9aCcJ7zx2erFeZQrCvVKv+kQ4DYPKWo+vjLSfI3CBM=;
 fh=lTEKaq3WvcnzB3eOdWtpCu0wUoBn0TpTcULpCE5MRMY=;
 b=PHCaMXv7tl0o3bSZQ+VCk6UJi3SaYwKOjQVTsdMl4Inm3N4alQcBiEQKEHHzniPef/
 TVcTkJa7rll4Imkiqy8K/jpvamMkZ9XBfzkmv6GeAQyvatTtrXM69uKrTbpJl1RQ1YFo
 PLqhe/7CdXl9KME+BMjp9UQboI9brrQ2Gkn/KD+ufhawfgVGN1/vivJ0npIhD0oEDfOb
 czyp8BSdgj0fCmGLE/zS0/vKezYUv0mXwry/ETrfJHqHnJuwxdjbR4pL3d1q5gtFf22B
 9fWssPIdE+C9lCVe7vWCFXYfL0FqitFXcd6Qve+nfgTwVqoxNuMwg1yIgibY5Kzp5VyV
 Fu7w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797237332; x=1797842132;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=b9aCcJ7zx2erFeZQrCvVKv+kQ4DYPKWo+vjLSfI3CBM=;
 b=kmL7FjGTtnQsX6i9Q0pJvV5E4+uydO7qfykce6tAIR1xWtxQmY6HOL9/idMK/klVDs
 LoNYRkEO6BzPT0ebi6huB/OX9MpAjrRdxemKKai4npNc0QkOOFSl3BJ4Q4oc0tKHYCPW
 XqOoy8ePSktOPG7aM4DJZ3jxR1D810F9XNS08qsvhrkSNl37bePIFJKstnaAKK+VPRiV
 MraxTd82pwPSrOwJ+TbvIAwo7V3Ff4lUousPpR/KnZHMXTE26xgxTeXI8XsHsm6laadf
 QBTmpCjM+JKSvrZRWvU8lmU9ofyyXZQu1SzP3mcVI7LhNAEu+sdtzMUj5n1l4xl0j/5x
 otXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797237332; x=1797842132;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=b9aCcJ7zx2erFeZQrCvVKv+kQ4DYPKWo+vjLSfI3CBM=;
 b=XwCdRz1DBKVMlCJj08mKg36SsQSdlz+puezLZqRuLmqeYxp97gEg8KCfR+kMvMbMHH
 a7ALSmUVB7tdBpGTGcSEZM5UNlMkX+n98DsPt6fSr+LEL7dC/DcpHn9aedU2XpiMFdQT
 4mrlDplMcbjxDHmtSzdrA1fUdEmUp+mdDRh5W+XDFX2Qashjc6Sf4rxylse/hz/qaY5I
 DWOh8UGWn+CrwKOkWlGD9gt0jr3P8JIEwUXXaiCvCiphU8Mdv3ZnTd4RLC9SZMh2TKrv
 Yh7th7r0lagdB4EXRY9fi3fbdz4YxMGDNqCKYvvpbUPXGuFylJdJ5bTO31sLp96b9TCJ
 sBLw==
X-Forwarded-Encrypted: i=1;
 AL+hErEnhnnHqorA/UacpZEG3awZow53+4OcM5fCjZ/ZN8ZJI8UmGuk6NWzpn8QLqiEICAwswv37tF4LSBw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG5Nam8AMLgn6uqXDHybU9m5EmFShRIK/H9YlCY5yfisV13Cgd6
 QWQXVE7tx+3KbcBQr7WoZEUoOLlbrT02PnsrJV+Y7Fis1q4FupxOlPZHldphYTp6fLeLWeiLyRA
 3ewTZ/Slx4gJrSuzCGbOwEhDb4qd/lZ1f4cewhjMgaMoCr5mSYhP58KDFeg==
X-Gm-Gg: AZFdTZfjhBAmF6iYZA24uSwJah85zojEc/J9Nqp1fZw2p5h2nE586ERdNDYMaawW+Wp
 YCd2EwAgXeCMyknGM/r3c8YV8XGbJVJZIqjc6KZAVN9vuj4VBGFeRRreqnXE/fxfBJEWZ3NzwpR
 FoQ3N4Sn5L4rfiezbFpsB5i/s9iomXiiyUB1/CngHHADGAGsmvAkMwRcgOEgCy3BTI9/4aTmh2t
 vckDiKjf8sM2tbhQr9M8WdJBLi3FT/90q5hIxg1xW8SDeZaQoz/mytlg1xk4FAQ0nG2x8CZuLMa
 Gv1teVdDg4DJkB9emVLYVpWlOxuUBzigkYt7HY2CP3EEGGGhKgcGUgKahQHNZ8472XRjGn35ECm
 /+diua3qFL0Tg3BxxeTX1yiakEFpl2L8Yikhfcg==
X-Received: by 2002:a05:690e:11cd:b0:67d:b299:df5c with SMTP id
 956f58d0204a3-68064486996mr2637397d50.22.1797237331863; Mon, 14 Dec 2026
 00:35:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
In-Reply-To: <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
Date: Mon, 14 Dec 2026 16:35:20 +0800
X-Gm-Features: Aa3M54q7cZ0K_gKOPRkw2P21-yZbX7pkbu5yYqpwnz3KNCUJKgs64fa_tNKMnoU
Message-ID: <CACNLgL2vO-Yv3JKWVdP5Qg0vsyw=GUuOy4Wr-CMfhBPpE34ikA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] drm/edid, drm/i915: anchor VRR on the highest
 vrefresh mode of an adaptive sync panel
To: ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000be3f36066293ecee"
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:33:31 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000be3f36066293ecee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

v4 posted here:
https://lore.kernel.org/intel-gfx/20261214081631.1543137-1-cengjianeng@huaq=
in.corp-partner.google.com/

Changes in v4:
- Update the quirk panel IDs to the production panels (CSOT
  MNE007DX1-3, CSOT MNE007QB5-2, TMA TM140ADXY03), and adjust the
  MNE007QB5-2 entry comment: its EDID preferred timing is already the
  highest refresh rate one, the entry only drives the i915 anchor.
- Fix an unused variable warning in intel_panel_fixed_mode_vrr_highest().

On Wed, Dec 9, 2026 at 5:36=E2=80=AFPM cengjianeng <
cengjianeng@huaqin.corp-partner.google.com> wrote:

> From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
>
> Some eDP panels advertise the same native resolution at several refresh
> rates and mark the lowest one as the preferred timing. The pipe then has
> to be anchored on the low refresh rate clock family, and because VRR can
> only stretch the vblank down, every seamless switch to the high refresh
> rate becomes a full modeset with a link retrain, visible as a blink.
>
> v3 splits the fix in two patches:
>
> - drm/edid adds a quirk that promotes the highest refresh rate mode of
>   the preferred mode's resolution to be the preferred mode, so the
>   driver already gets a usable anchor from mode probing.
>
> - drm/i915 anchors the pipe on the highest refresh rate fixed mode when
>   the pipe is enabled, gated on the same quirk.
>
> This replaces the single i915-only patch sent earlier. Compared to it:
>
> - The anchor no longer changes intel_panel_fixed_mode_vrr() selection
>   unconditionally when vrr_ref_mode is NULL. Closest-vrefresh selection,
>   and with it the lower clock fixed modes for power saving, is kept on
>   every other path. The anchor is applied at a single point, only when
>   crtc_state->hw.enable is set, and only for quirked connectors that
>   report at least two fixed modes of the same resolution inside the VRR
>   range.
>
> - The resolution comparison that made every panel fitter scaled mode
>   fall through is gone. The anchor candidate is validated with
>   intel_panel_mode_valid() and must still map to itself.
>
> - DisplayID handling is added, since DisplayID can provide the preferred
>   mode both before and after the base EDID block.
>
> On the preferred mode being "removed": the fixup is scoped to the quirk
> and only moves DRM_MODE_TYPE_PREFERRED between modes of the same
> resolution, so the preferred mode concept is unchanged for every other
> panel.
>
> Fastboot: the refresh rate programmed by firmware could not be read back
> on these panels. Entering from fastboot to the desktop does not produce a
> blink, which is what the mismatched case looks like on these panels,
> since every switch to the high refresh rate clock family becomes a full
> modeset with a link retrain.
>
> Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-1,
> CSOT MNE007QB5-1 and TMA TM140ADXY02: the 60Hz <-> 120Hz switch stays
> seamless in both directions, including after resume.
>
> Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
>
> cengjianeng (2):
>   drm/edid: prefer the highest vrefresh native mode for adaptive sync
>     panels
>   drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel
>
>  drivers/gpu/drm/drm_edid.c                 | 166 +++++++++++++++++++++
>  drivers/gpu/drm/i915/display/intel_panel.c | 152 ++++++++++++++++++-
>  include/drm/drm_edid.h                     |   8 +
>  3 files changed, 323 insertions(+), 3 deletions(-)
>
> --
> 2.34.1
>
>

--000000000000be3f36066293ecee
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">v4 posted here:<br><a href=3D"https://lore.kernel.org/inte=
l-gfx/20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com/"=
>https://lore.kernel.org/intel-gfx/20261214081631.1543137-1-cengjianeng@hua=
qin.corp-partner.google.com/</a><br><br>Changes in v4:<br>- Update the quir=
k panel IDs to the production panels (CSOT<br>=C2=A0 MNE007DX1-3, CSOT MNE0=
07QB5-2, TMA TM140ADXY03), and adjust the<br>=C2=A0 MNE007QB5-2 entry comme=
nt: its EDID preferred timing is already the<br>=C2=A0 highest refresh rate=
 one, the entry only drives the i915 anchor.<br>- Fix an unused variable wa=
rning in intel_panel_fixed_mode_vrr_highest().</div><br><div class=3D"gmail=
_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed,=
 Dec 9, 2026 at 5:36=E2=80=AFPM cengjianeng &lt;<a href=3D"mailto:cengjiane=
ng@huaqin.corp-partner.google.com">cengjianeng@huaqin.corp-partner.google.c=
om</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
">From: Jianeng Ceng &lt;<a href=3D"mailto:cengjianeng@huaqin.corp-partner.=
google.com" target=3D"_blank">cengjianeng@huaqin.corp-partner.google.com</a=
>&gt;<br>
<br>
Some eDP panels advertise the same native resolution at several refresh<br>
rates and mark the lowest one as the preferred timing. The pipe then has<br=
>
to be anchored on the low refresh rate clock family, and because VRR can<br=
>
only stretch the vblank down, every seamless switch to the high refresh<br>
rate becomes a full modeset with a link retrain, visible as a blink.<br>
<br>
v3 splits the fix in two patches:<br>
<br>
- drm/edid adds a quirk that promotes the highest refresh rate mode of<br>
=C2=A0 the preferred mode&#39;s resolution to be the preferred mode, so the=
<br>
=C2=A0 driver already gets a usable anchor from mode probing.<br>
<br>
- drm/i915 anchors the pipe on the highest refresh rate fixed mode when<br>
=C2=A0 the pipe is enabled, gated on the same quirk.<br>
<br>
This replaces the single i915-only patch sent earlier. Compared to it:<br>
<br>
- The anchor no longer changes intel_panel_fixed_mode_vrr() selection<br>
=C2=A0 unconditionally when vrr_ref_mode is NULL. Closest-vrefresh selectio=
n,<br>
=C2=A0 and with it the lower clock fixed modes for power saving, is kept on=
<br>
=C2=A0 every other path. The anchor is applied at a single point, only when=
<br>
=C2=A0 crtc_state-&gt;hw.enable is set, and only for quirked connectors tha=
t<br>
=C2=A0 report at least two fixed modes of the same resolution inside the VR=
R<br>
=C2=A0 range.<br>
<br>
- The resolution comparison that made every panel fitter scaled mode<br>
=C2=A0 fall through is gone. The anchor candidate is validated with<br>
=C2=A0 intel_panel_mode_valid() and must still map to itself.<br>
<br>
- DisplayID handling is added, since DisplayID can provide the preferred<br=
>
=C2=A0 mode both before and after the base EDID block.<br>
<br>
On the preferred mode being &quot;removed&quot;: the fixup is scoped to the=
 quirk<br>
and only moves DRM_MODE_TYPE_PREFERRED between modes of the same<br>
resolution, so the preferred mode concept is unchanged for every other<br>
panel.<br>
<br>
Fastboot: the refresh rate programmed by firmware could not be read back<br=
>
on these panels. Entering from fastboot to the desktop does not produce a<b=
r>
blink, which is what the mismatched case looks like on these panels,<br>
since every switch to the high refresh rate clock family becomes a full<br>
modeset with a link retrain.<br>
<br>
Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-1,<br>
CSOT MNE007QB5-1 and TMA TM140ADXY02: the 60Hz &lt;-&gt; 120Hz switch stays=
<br>
seamless in both directions, including after resume.<br>
<br>
Signed-off-by: Jianeng Ceng &lt;<a href=3D"mailto:cengjianeng@huaqin.corp-p=
artner.google.com" target=3D"_blank">cengjianeng@huaqin.corp-partner.google=
.com</a>&gt;<br>
<br>
cengjianeng (2):<br>
=C2=A0 drm/edid: prefer the highest vrefresh native mode for adaptive sync<=
br>
=C2=A0 =C2=A0 panels<br>
=C2=A0 drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel=
<br>
<br>
=C2=A0drivers/gpu/drm/drm_edid.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0| 166 +++++++++++++++++++++<br>
=C2=A0drivers/gpu/drm/i915/display/intel_panel.c | 152 ++++++++++++++++++-<=
br>
=C2=A0include/drm/drm_edid.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A08 +<br>
=C2=A03 files changed, 323 insertions(+), 3 deletions(-)<br>
<br>
-- <br>
2.34.1<br>
<br>
</blockquote></div>

--000000000000be3f36066293ecee--
