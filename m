Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28796606A332
	for <intel-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 18:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=jtflSFCJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 991E1112B6F;
	Wed, 16 Dec 2026 18:07:35 +0000 (UTC)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com
 [209.85.208.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19D9E10EE16
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:46:33 +0000 (UTC)
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so2637910a12.3
 for <intel-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435991; cv=none;
 d=google.com; s=arc-20260327;
 b=py7UMi9aVY1F/YGvJlNmFVwTtjW7g3oGwdQgGbwkvD0KDnCUfpXfS8FWw0Hr/GpvbR
 SU5Eq9Qmj6Ett6RRZDmc6ipnlLE853lgxB+16r+n1uOZLr6jxMUcxes/z0lV/+qLsqv+
 6VgLgX35T1xHNbsMAJHwwLLnLbzJe4oOf5VZ5zjvY/ckJODTW1a+T+MvcX2lzyUIBUHZ
 MJTBLWgVEWLBFnexGogE0UosR1Xx0okJnEWalmpDdRLsx1i4guBodEhXmsnV5ExQjvxw
 qUrigkbH+xzbE3EKLFeLCi8zTYK/Ol/dSWT9OkqCWR/EcA61FM4ZahryZKeGVfQ6Lfvn
 Yzyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
 fh=I/DO+phT+Jivi4LDkOMgDpXNZjEneER+PkeU3S+7pis=;
 b=VRvj/MbIWm8dkY7f2LPZyD+2SU+fY9PdPCsLvvqZzpsWClJTSB8r1YRODukKHq679c
 DhBj1N1HdFT7DkzERFP6E22NqlzLRHOOow3IBEysCI6lsOi6WibF3XzTFKc09G5yV3Zo
 /CDghhxlhp1Zomy+zag22jmYRV7h5gE2l/peyzWxYrTdc5t2OS4uH1czj/CIxJtmTB6Z
 uKKNXiLilsa0r8L9EO+QxdiHHIQzoH2pYXH/naazMDweVZ0GedbMd1NzByLq711wXcW/
 av1H6nKLFa9S2zko+oL0DBVuoQvWYqFAmNrDpKXzfXvNKJj+aPUL660696Qpyb/Lmy5N
 YbEQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797435991; x=1798040791; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
 b=jtflSFCJYugMmMsvrEQqS40J9AyjqNH6c/rBLw6oB3G+zyqEGQZDF0lEZWRxft2UrJ
 vS4p0ox0j861rSfduUNgTLqbm4ufMyB7XN9EbbMhOI2R98dJc1FTpSmQWpNr23I8i97o
 mmCu1bRgRBkjRaohcW/wzd9VclxfGNnKXho0Y6gh2fDDe8RV5HL4c2VvkcZhr/hNW31y
 bKAdWT3Giz/kqmqrXj3aH2uCBfaDqKWXRq9yZ9zXZMx/gkht9gpzy/Aaf4u1xizMlrmp
 tSxsb7uTSAzzbn67zUdMDiBwMkuSk+wRVbBRf8fq+g2NgmDhpHo0F7A1PJVvpJKfNwmF
 lgqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435991; x=1798040791;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
 b=hegnUMBKqVX+cPujsXIL7EXrvxE2ObjW8ngyJmWpo1E1/K/9XIv3BQiEsrGeCZ9hlH
 p/fp9s2nX2VjkU5Tsso9L8gZv0bvep//5E3avHfBAMepSBxMNZCIabIBwCdLt9hSZFEu
 t1tBY8yxbEqEk99oPmoTn5WXJ1KXNm2tK/kklKoDLfKcJuGUDckJVn91+Y8QKQeP8wHJ
 1RaDKsKXSj8GwKqi2FKqEE6JxNpar/oZ3wkLDPMRj2ez/GuTwd18nVdnVIO0+yubvEqC
 oIwm4IvHoZ7Dz9+yvqwn+GI6vWNcelhy5P+uq0nLoMBtL84aCNDcpmn+MCS865+dAOvG
 xUJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEiFtnnWPrC7U8hMB5xf33BeGD+PrOU4Yg2xDD9VR3U19mkt3RWtLbu9SawvvAOVdm2TrhyeGmquFw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFW7a0+n0OGIVkoPHnBSaMjZT9kJ1hKdozz826nzv18vwuPJcez
 KLg2yE1ZltuflWx6SHTLzQEkEjZleZNkBPAASZNRws81WbQ/4Uye+h1gqZxoFyVzinacYWpP/0p
 ef8ep5z+bSlAncErZBQNDqLnIhkZbk+XQv2ht6De2
X-Gm-Gg: AZFdTZfQ1IKGoz57OzEmTKywZKKuWRcJZx7qz+KmqJ5v4QsFwvRg6/rao+gblqs4I0Z
 CSLf3iM09HKzE89U/cmldq/2cyVBiYWwuWohDVgFgyn8FdauE0v1nnfb8EhpbfsuqMs3iC4S8oe
 2RGZrp7l3qJFTfgkrass14X+eYRZ8vzJPYevEWgKphzqDJ0LkMzxtDsYxjDliRFxjafMQ93EC1q
 RIC2l0CS6NaR51+4Lc6MFsSLIiDquyDJhqYm3HyeetJ2EaP90JDa9mo/9NIQMbzua/YushQn9an
 1UpGEZQf7qvHfaReP63XLde8HEcbCjgfyHLQm7nj5wWw7J+lmsNO4Olqw2NcOlRFqhyB9Yy/dUd
 lBfly1WYapdCt6LU9r/Rv4FO4KKJNplJt3xgWAGVDHRhPcFd/T6SXcizEZx+XStkRTmBHmDHE0Q
 p1ee0Ykx4scYIQP61dWuMKnXK2HWBzqU6oKJUKOzwY4mdjH24ba/yR1J7QmLUeTdertmtitefvO
 A17
X-Received: by 2002:a05:6402:c4c7:10b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6c934777422mr1786083a12.36.1797435990552; Wed, 16 Dec 2026
 07:46:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat> <ayHVL1xZ4MGd1wvF@intel.com> <ayKTmVsDMMVlN7VK@houat>
In-Reply-To: <ayKTmVsDMMVlN7VK@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 16:46:17 +0100
X-Gm-Features: Aa3M54risl1tJwG-66ZzUiNW-_hBNhTCb5n6gzIK0ljtqvn0WXZkDYnmGIJchsU
Message-ID: <CAMN5SjazqzCqioA7FN4boaGH8mzu0qz8EFkm8wMFZkohandweg@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: mripard@kernel.org, ville.syrjala@linux.intel.com
Cc: michel.daenzer@mailbox.org, nicolas.frattaroli@collabora.com, 
 harry.wentland@amd.com, maarten.lankhorst@linux.intel.com, 
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 18:07:29 +0000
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

On Wed, Dec 16, 2026 at 02:37:38PM +0100, Maxime Ripard wrote:
> I'm not really sure we need to push it to the drivers either. We have
> plenty of drivers and the majority will screw it up given the chance. I
> don't dispute removing it from _check_modeset() though if you feel it's
> necessary, but we'll need another helper that most drivers will use
> without thinking about it.

I think most drivers already have that helper: it is
drm_atomic_helper_connector_hdmi_check(). It sets mode_changed when the
output bpc changes, so it only asks for a modeset when the new max bpc
really changes something.

I went through all the connectors that have the property today:

- drmm_connector_hdmi_init() users (vc4, sun4i, and every bridge driver
through drm_bridge_connector): they all call
drm_atomic_helper_connector_hdmi_check()
- meson: the range is 8 to 8, so the value can't change
- i915, amdgpu and dw-hdmi: these attach the property themselves and
need their own check

So only those three need a driver change. In v2 each of them gets a few
lines in its connector .atomic_check(), and the helper change comes last
so nothing breaks in between. For amdgpu, v2 also covers MST
connectors, in dm_dp_mst_atomic_check(). I also document in the
"max bpc" property docs that a driver which attaches the property by
hand has to check it.

v2 adds KUnit tests for the HDMI helper and for amdgpu. They fail
without the change and pass with it.

I tested v2 with i915 on my ThinkPad X1 Carbon Gen 6 (Kaby Lake), with
KWin and drm.debug on:

- eDP, 8 bpc panel: max bpc 10 to 8 is now a fastset and the panel
stays on. 8 to 6 and 6 to 8 are still full modesets, as they should
be, since pipe_bpp changes. The panel no longer goes dark when KWin
starts.
- HDMI monitor: max bpc 10 to 8 and back are fastsets, no modeset.
- Two DP MST monitors on a Thunderbolt 3 dock: max bpc 8 to 6 on one
of them is a full modeset on its pipe and only a fastset on the
other MST pipe, so the other monitor stays on. No warnings in dmesg.

If you'd prefer a small shared helper for drivers that attach the
property by hand, for example drm_atomic_helper_connector_max_bpc_check(),
I can add it and use it in those three drivers. Should I post v2 as it
is, or with the shared helper?

Ville, I left connectors_changed alone in v2. Renaming it to
routing_changed touches 23 files, in the core and in eight drivers, so
I think it should be a separate series, not part of this one.


Andr=C3=A9
