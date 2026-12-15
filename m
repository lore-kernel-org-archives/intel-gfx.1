Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B6F606A31F
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 01:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=QWgRkqAQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 958F610E738;
	Wed, 16 Dec 2026 01:00:06 +0000 (UTC)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com
 [209.85.208.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97C2C10EDF0
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 22:27:45 +0000 (UTC)
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1f1so1540762a12.1
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797373664; cv=none;
 d=google.com; s=arc-20260327;
 b=Eyjyv5kxCDGinPoLQGpFJqWj82dFMM0CXf/fB7FWkrVGmDNbRKK16VmKQMUHsKejS4
 SmieNgwHUrswt80vk2KuYeCYZ/MpGP4wJnaG1wm6+lSOAcojK2D4aIbf2+yxXuOIt/ya
 4eNy/IJXkCpLDhIsh2/SuZWcd1E2mcPYETXd13fLflO5083gnh1kMxNxIuxHR3dAqTGs
 a5y25S3sZ7Nes86eGgNOcEWYuntVDIlbot9gA8tTvYckMi4KiT1S2lp9bcc8rsSZrt4W
 uhHcZSvCdf8Zivbs4W61ZWY7MT0UzrVuNFx51XCzXDlPAVPV5dJCGbYJfU3izzE9GFi1
 DnyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
 fh=86OdpDmhsh2Ix98e6AEe2iWuFVsXbnPPrjDiBqj+lkw=;
 b=PbS9XZxqbCrmtTVKAMJboC1aKps1UXlpHY2xs/uvaM8AUonWf+okSpONzMXmNWmrSI
 /7tAQqFg26WFKLcyt2EILFtBjZaH6kIn9SwwEUPW1ovylrRSujeFKwUCGsPgswEgUHSz
 7HHwVKkFbfTaJODXA9W4xC8Ss5Tx/Frcw9L323UvR2bNHFaXZHbuoI7HqCSYkATWNDKI
 GA9jvkpIBHgnzgiN340CHkaZ7bjCGx+4DTzfdrbEwq9/d/OCv1fRFerCPozsNn1CDEha
 A3lwJ3/BnyxKJKmAdJe+ySHv75w+PA6RvdqadrK6y/kr3U38ZIVD5r/8Lr1tFVaRN/YI
 DgMw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797373664; x=1797978464; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
 b=QWgRkqAQrfslShLMqXGXzzFDHTqxZLu0LBa95rvKZ9tT470q7vICS0m1/9U4nBAs+9
 rjIIUdhEIeEKSCs35dGiMtOsmih9lPGKG8HeQHV9HHRVvf37LhcYbxRoekOGl/y9CSk/
 WSwziGIB06tmC2IOKRS1g2/69mSafFBtf+3rLN6nqHQTzejdfVZm1jzKh9n0ZLaJyzlT
 JgJUKf46T3CGWXeNVa5HXRiFZFr2qdhSC5SfTiBAlBxW7og4IvnF7yggUQPaiY/B/BpQ
 NAzUEwUmmlF67vHil2Tu7vpx1o/XT7FeX/N9K00143BuNr+RyXITGcQ8XDE4mjAh8bL8
 9fzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797373664; x=1797978464;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jVd1m+hFoZv4cqOa+Jgw9NtoNFrJ9srEiPn8JJd+XAE=;
 b=Dw1Q91kP4Gan/A86FGoc1R6J1g8RgHJih6llvBxqwH4SYHbjutAwriVqPGineVzECM
 dQMB6mPBd4SqOnzBYAbMhI1TkIPb6UnbOc/d7XkqT/Ek2b06vNxHqNFod1ufm6Q0yccQ
 UUdGcH52g5QVGeU/ZPRWc19zLgyx6AFnn6AWCbm4eVQ5FmRlujMbu2TEhdkQdDQXoYEl
 cEHmSfRmeIBgjR177U3FeVrvYLOL4IVdw5u17Co2Y+47Rm1D8P6XIkdaXxd6fGmG55PQ
 CINcdM+0VbARMU/0x8lUGn7eBg4LXZ9tUvaykerol9oVw+98x9lb7f1i+r5DHRH4ha6t
 nATA==
X-Forwarded-Encrypted: i=1;
 AL+hErGI+xRH3Au4cJTaF/+gIwzuEOh3ZW1vmA1fsC8QJtRNLgIVgiQ8cIl9/jVjeiqmFBiYZ2RyvsmhBQA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHHINRppc8hzOxpyZWQDNuArdnuw4IJNvTvvHVF+qH5Y8pMecK
 bzr20Q4uG2XOHthitP69WMeZBqd72Z8LJpFuhkCtNiHfkwtaMjpdCnp9wrEARzx4TTpI/nNEXLq
 PwBsCo3BK6j9jHUbzAzg2BdcOvnXHOrhbh+76/kEA
X-Gm-Gg: AZFdTZe7Qa6bufKyHljNUvMQOVtGWTOFK0/OMb7oUtuSuiIk2DOpcwmzQx9hg6T6aSY
 d3uFkZp6T3RB3s2gvm29RsJgEUS/7yLmE/JuCsmcv+PZoGYfK7whbd9wt7S4xnPmlIJHFlNbjX3
 okyZTVOU0XSWsYbtJ1rpfjVJGGHqRhyMDTLT4vsBv/XgJL/L2qy3gx0zovzeUJP59F5tWYUBWbJ
 fB7YEtwKcaCO0ZBaAxT6PP1PsvH9rSlziCk6v0zuRwwK9L4JfQ80D73/quclFxTc8rFPI8sEG1l
 vZM9gDzQTmxfllncNv8nn5HrHYEHNvMBXsI5c7OG7QpuXl/WsTJvhnyNxuSU3gnRJqEmqmCyZGc
 pJ3kVBp4c488faoeco9mvlKk4hOTH0pizx72DIunv7+/cQDTEUNEmWsiHDlvf8ctsltlDRlUC/s
 LyUqKZzPZYPLk+pwMFbKd6I9GqRMYrIm0QjE7JDxzC1zlwJTiC7kJBNCI=
X-Received: by 2002:a05:6402:2102:b0:6b9:c43e:19e9 with SMTP id
 4fb4d7f45d1cf-6c960b58a07mr229530a12.16.1797373663747; Tue, 15 Dec 2026
 14:27:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
In-Reply-To: <ayFwANyYfKsZjL6X@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Tue, 15 Dec 2026 23:27:30 +0100
X-Gm-Features: Aa3M54rLNTWaAn8gUONthotUx2pWUXzeadZWK1rTTebx4436EwwpWLzlYBaw9jw
Message-ID: <CAMN5SjaCtwsiqs3B0xjxEmvuVsHbhnUDPdKOnrvEbAMZXW3x_w@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: mripard@kernel.org
Cc: maarten.lankhorst@linux.intel.com, tzimmermann@suse.de, airlied@gmail.com, 
 simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 00:59:31 +0000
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

On Tue, Dec 15, 2026, Maxime Ripard wrote:
> > If "max bpc" changes, connectors_changed gets set, and that always
> > causes a full modeset. i915 and amdgpu compare the old and the new stat=
e
> > and skip modesets that aren't needed, but they only clear mode_changed,
> > so it doesn't help in this case.
>
> Then it might be what we need to fix.

Hi Maxime,

Thanks for looking at it. I checked that, and I don't think i915 can
clear connectors_changed. It sets it on purpose when it wants a full
modeset that the fastset check must not skip, for example in
intel_modeset_commit_pipes_for_atomic_state() (used for link
retraining), in reset_link_commit() in intel_tc.c, and in
intel_dp_initial_fastset_check() for an unsupported link rate. If
the fastset check cleared connectors_changed, those would turn into
fastsets.

> That's not the same thing though. max_bpc is the upper limit userspace
> sets. output_bpc is the actual value used.

You're right, my comparison was wrong there.

> As far as I'm concerned, the connector did change but the mode didn't
> necessarily. So it's not really where it should be fixed imo, if it even
> needs to be fixed.

The kerneldoc of struct drm_crtc_state says that mode_changed,
connectors_changed and active_changed "are intended to indicate whether
a full modeset is needed, rather than strictly describing what has
changed in a commit". That's why I picked mode_changed: a driver that
doesn't compare the states still does the full modeset, and a driver
that does can skip it when the result is the same.

On this laptop the panel goes black for about a second at every login,
because KWin sets "max bpc" when it starts. I first sent a workaround
to KWin, and Xaver Hugl closed it with "The unnecessary modeset should
be fixed in the driver rather than worked around in compositors."

If the helper isn't the right place, would you rather have the helper
leave max_bpc to the drivers, like i915 already does for "Broadcast RGB"
and the other properties in intel_digital_connector_atomic_check()?
Then each driver that reads max_bpc would need to add it to its own
check.

Thanks,
Andr=C3=A9
