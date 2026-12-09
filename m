Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD16606A689
	for <intel-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 12:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqEJ1nLJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 181E7112060;
	Wed,  9 Dec 2026 12:51:53 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 472C111229D
 for <intel-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 12:45:17 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so801222f8f.0
 for <intel-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 04:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796820315; x=1797425115; darn=lists.freedesktop.org;
 h=content-type:in-reply-to:content-language:references:cc:to:subject
 :from:user-agent:mime-version:date:message-id:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
 b=nqEJ1nLJFBX/hk0zxsZ1G6GkjU8AfWxUgm4Q68GfJEL+sCm4BChAjyGEiyeU8Xuj4h
 kuh3Qp3vO+6SBXiCQvwrkjzIsBkNJmtQmFZB06YAlk4kn4y3V98gMYjV77iG19+Y3n8a
 8OK0Eq1nZDgNVKrsmvbdOublm7unbTGrIT8UtpOVz6DEUu6AUSeo6dO47ItKvV6FDQML
 kvN0doJvC9IR3i0vBQLnFwWuzujIYYYTptBBsvVRMV6PlM1tXE0zvf3hvC4gnUGoaZpm
 Eku7LaSqm1qz7B+XyoN/dUZ+IKVkFuXCWkktIwHf6PJsSHiLf+Z49C3XGw14UOnp9+5y
 4zBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796820315; x=1797425115;
 h=content-type:in-reply-to:content-language:references:cc:to:subject
 :from:user-agent:mime-version:date:message-id:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
 b=b46oeVR8cNVZRMnAhhhtFQww+9o9OwuzNOlJyEzS6NqPOxSBWpsJbvEiN48Vjq7uYL
 ydGy8cRB3IryOnnOIHHvqf6A0f7u9hlHCTBYv4ISkUF/cdr/THdwhGadaNTp780idhBi
 t3nzKN+vy3FmSh6Os+7bN87C5yyPk+U/t4+DpksqTXy2wQYIarhOSGu/aQpKyclzuhGq
 4m+x3A6Bh9d5o0V/dcehie/c8ytm6qANmUX7YGOxh1866YxmJ+/eeKAZY7Xf6OgcZYX6
 Up/l6HJ0quia9yVUWd6rbGiOVpg88KpQAK5svP3qRWO/ezOcnyBaOrTEiW63jIm9eFBV
 sZtA==
X-Forwarded-Encrypted: i=1;
 AL+hErFrp+og2Ee+ov2BmCMM2oRK8ykIxNGX8OWzMhrYeScrD4qn35ZeqvSGNbV0vjgNcJx+nnOAelXjCbs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFH3l82aTwNsjliIvRSWe1tF5QDHfgmeKQ9z4DLnssgxBi431Vz
 GubaONrAcs6tAMiT4zLx8xk8XyWUi9vbPCMeNKmtB6k9cnaF15qtHkJc
X-Gm-Gg: AZFdTZfQzBJN1TyhHS2e0+tN3SMp35pELnsqr72yVHwZijIPTvqXvMpOztqmBVe+e2J
 ea1O8mYeHvoOEU5PJ/iiu19b2M/IOcupx0PNKBjzla7+Z3NUAB/Yp557adOOBFYfgb6SKoXqjpl
 dkHHL0yiAeaL6CMNnPNK0GnTvKjMCjdwcqnAKOidbRmwmIffBt5bwigSRo+egCcT1s0ONQl8Jes
 8ma/3MiUBKJdzi+sZQ2+cGJggdnXpOLWmd8B/BfzpdxgKJq3xye0ubKNLvCIVrIvYbqWtWaRCtZ
 jYOkFxs0O5C7Lsx/Z6wO3kUp70KJGCYav23hlii1frM93tzbR8X60SvzeYB4GVHs1P3wy+rFZFA
 Dyt3re17ijbp2WQ4YWDsk3jj9IPHwuy99/KHEeoI5nWTspQFrk6fso5LkcEnSfcIm2O9gsElhPC
 sadZ3NYnp/7hGZyVJaCkf+Vdd1ni7SoKNMpt/vIdsx5xvfRJiRBuyBncIlGq03FjnC/VU1vP0BQ
 0LG0Mszdj8KtMhDc5Z8wbJXZQmkYntnOPzTCQw+A1/4xTwaF3mzfr+1yGpUfvca8jLb6UwklOyj
 in+57/smCegbEGBalL5ltlPWGa2fBHfOswljdOr1V00YEZ9KcIe+NDn4wf3lYvGjGkHiPPGXYeC
 fiRh+Uf+SfOYeBBSk
X-Received: by 2002:a05:6000:1aca:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4e03cb9e859mr5469333f8f.0.1796820315267; 
 Wed, 09 Dec 2026 04:45:15 -0800 (PST)
Received: from [192.168.0.41] (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6c20sm6688709f8f.6.2026.12.09.04.45.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 04:45:14 -0800 (PST)
Message-ID: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 9 Dec 2026 12:45:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
To: Nathan Chancellor <nathan@kernel.org>, Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
Content-Language: en-US
In-Reply-To: <20261208215920.GA858219@ax162>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------VzdfgdyrvrcVoJm0wARDB4fc"
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:51:46 +0000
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
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------VzdfgdyrvrcVoJm0wARDB4fc
Content-Type: multipart/mixed; boundary="------------pktOFxhE50Udl4fV048yBPZ0";
 protected-headers="v1"; hp="clear"
Message-ID: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 9 Dec 2026 12:45:12 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
To: Nathan Chancellor <nathan@kernel.org>, Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
Content-Language: en-US
In-Reply-To: <20261208215920.GA858219@ax162>

--------------pktOFxhE50Udl4fV048yBPZ0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/8/26 21:59, Nathan Chancellor wrote:
> Hi Jani,
>=20
> + Julian, in case he has some thoughts

Thanks for the CC -- I have many thoughts, as usual:

>=20
> On Mon, Dec 07, 2026 at 04:48:12PM +0200, Jani Nikula wrote:
>> I'm trying to use the "transitional" kconfig symbols, seems like a
>> useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfi=
g
>> and drivers/gpu/drm/xe/Kconfig.
>>
>> Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
>> block, and that is in turn included from drivers/video/Kconfig inside =
an
>> "if HAS_IOMEM" block.
>>
>> It took me a while to realize those if clauses were the cause for the
>> "error: transitional symbols can only have help sections"
>> messages. Apparently they effectively turn into dependencies for the
>> transitional symbols which you can't have. The error messages weren't
>> really helpful at all, but I figured it out.
> Thanks for trying to use this and reporting the poor experience. It
> definitely seems like we should do better here. I am not sure how
> quickly I will be able to look into this though.

I've got this one, will send something soon

>=20
>> The bigger problem is that I'd have to move the relevant kconfig symbo=
ls
>> somewhere pretty detached from the driver Kconfig files to not have th=
e
>> dependency. It's ugly, and I fear they'll also be forgotten there.

Yeah... it doesn't make sense that 'transitional' simply can't be used
in drm

>>
>> Is there a way to ignore the dependencies for transitional symbols tha=
t
>> are not immediately in the kconfig description itself? I think we'd wa=
nt

Kconfig is already full of hidden complications so I'd be afraid to add
a caveat to 'if..endif' being syntactic sugar for repeated 'depends on'.

But, I think we could effectively reach the same UX result by making
'transitional' simply *ignore dependencies*.

And then add a (more helpful) warning message if the user adds an
explicit 'depends on' to a 'transitional' option.

>> to use the feature all over the place in the drm subsystem, but as it
>> is, this requires a separate "Kconfig.transitional" dumping ground
>> Kconfig files included somewhere high up or similar.
> It is possible that we may want a Kconfig.transitional file anyways if
> we want to clean these symbols up periodically. We had briefly talked
> about  letting them proliferate to a certain number of LTS releases so
> that configs could get updated then removing them at some point upstrea=
m
> but it has not been long enough to actually consider doing that yet.

Another workaround: the drm subsystem currently has 100+ duplicate
dependencies on DRM. I sent a cleanup patch earlier this year, but the
maintainer would prefer to get rid of the 'if..endif' rather than the
explicit 'depends on' lines. [1]

The maintainer's approach would also resolve Jani's issue.

[1]
https://lore.kernel.org/all/9937cd6d-7724-47bf-8bf6-a5d0580bdd60@suse.de/=


- Julian Braha




--------------pktOFxhE50Udl4fV048yBPZ0--

--------------VzdfgdyrvrcVoJm0wARDB4fc
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxlNWAUDAAAAAAAKCRDElYPCBXNxIDdw
AP4+pL6CqgJEwaHiauSKUC5leEnnEq/BcqZl/VydwwqdTQD+NmMUMXY7HTio3W4K3Xka8GY0taAT
nM9HwsPTPf3cEwA=
=Qswa
-----END PGP SIGNATURE-----

--------------VzdfgdyrvrcVoJm0wARDB4fc--
