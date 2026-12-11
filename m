Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E64606A325
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 07:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fffAeago
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1338D10E8BA;
	Fri, 11 Dec 2026 07:15:05 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A027C10E8BA
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 07:14:58 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so96891466b.0
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 23:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796973297; x=1797578097; darn=lists.freedesktop.org; 
 h=content-type:in-reply-to:autocrypt:from:content-language:references
 :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
 b=fffAeagorVWL7k4xLjGtGbvs7YNkcPQslHfV2e7BSgzrsuWb/AX9ssIhd/VbRxmcxe
 OKVnypofAJeWurc6UBoJPkdXnyUSTG+lA+120tmp+rgFFyldrDy7QuOh0QmbHX+wNocS
 d17S2jxR4kD3Tt3RhudMkxj+xesaCqF99I4S/g7cjycMWkbuORvqz0o3e2zm5+T7HGyG
 G6+sN3FT8O07PLH4kuRgBD4ud8m/yYLWSTFPRVrw9gNgz17BiT8i/cMx5a2Jxr6mTv6J
 UgH5rPAVy4lhDB5JlszEd5Y09Tjihx+zbJu/EPs8dg1/iAQchXmhdvLxhkCtnkMgHJv+
 iv1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796973297; x=1797578097;
 h=content-type:in-reply-to:autocrypt:from:content-language:references
 :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
 b=Xw1CDhgKZoi+DvVk8sCF1YlHg2GscDEG1enbbCE0KIYIgrrJXsJMx711k9+W/IbyHz
 QhHWb7B5pBSRPXRsrdazV+q9Nl2WpyQyNOkbzBGqM6nBzI5/Y+Iqh4WQ/CiQUZewUWSP
 ofmETf3L9XeRC+Avt4CDE01jP7BS+Fm5thzZ/UWdE5p+0DsuAVD41J9gbTRLhJ4RtZOc
 AaDPunbyHCiU2ciBjlgs8mrRfl9wbNYngdzn9qtNk25FBie7dWxxBNWxj+OHaEcw1P5g
 gtNFxsMmKRHyQc/cF0kF8tprk2o7pMD2vbvZIXU+58KHrqLPOQy8KBbEN9qhFR4hdyGH
 ZzRw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7zy9J4+j8srdzrgNCUEFqwKvfzCatsGh9v/OOC1Xp7Q+/nIR/zBRIgzUfYw6ciflgFkN+gT1wQlQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGFAFFnH4/P9wRitsJyvHjFaPOo0ZZQge3yvR8kLGJCNQ+6T/GH
 8EpBhor8dB7HR0ehvd6B20V0Nd6pe7em86c5szoKQoQ0T9M+SqI8qIYpMTexA1zn82I=
X-Gm-Gg: AZFdTZciyErITw/wpb1wAjhI36zDlxP31fd8tgHnyQsQyvZLu3JTplURSdTCpVU1WIL
 DWBQNufRUEe3D7F25PDyqk3bSCe8uMCNnGDzvUJZpa5Ju7g2xXh906n8d5K/g4PzQ16AEQrK+iO
 TedOjKS2BgaWstd4MuSHClI/vSi4OexuMUVZpWarNoFCVJvoKgoRWAA8a2OEEkkGyGyrXVbgEn4
 TgbiO/CyzNY1eN9mmEhlwlLUvoIiGr9ddA8U557zvOxQGuKgfcuWpMnP+Oql+KYfHV7zxLJQHBc
 RU3qazYhXAt9e7sI67YI/SY45cAPZfbf3Fp2jlf07uJHJZ0+IgtBXHPj0AvCtYHigs9o7ca/3QU
 opd6+iCdKzSrNJXy394VK8RLmKf/A65bSNCC2sinNJrImu4oz1cgY8Fli0MYXpvTRVu+JadUX+r
 gZC1vg1CtJTBjCT/1eplw9Q1ORM3UxqLe0UIT6+4dnzpBTOPNM1DZKlD2LqUz5eoYz7KNHirWPu
 KHlDaPYD1Yk1pQQMye83V7Lk54DDxaXKM5V3uLrSzaMGmA7Gq5NOZrxwCHawb0ts7Hpy6gwAn1U
 QtCdG7tHcunKpy6dXvDYTdHY+n1bz7zPKVmpSAMnqYsD6b7XXTT3bpJQQua+MLE55XssZCV+eVd
 Ms2c6EE2cxiAu4oWHEr6BIeXNvlrQ2M/eM7uvM4ZWR2KMrhW2YwQ=
X-Received: by 2002:a17:906:7306:b0:c31:7495:e57 with SMTP id
 a640c23a62f3a-c55d1192dbamr110802366b.44.1796973296942; 
 Thu, 10 Dec 2026 23:14:56 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1?
 (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de.
 [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0985528sm50837466b.44.2026.12.10.23.14.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 23:14:56 -0800 (PST)
Message-ID: <1ad0cfad-9ae0-40db-87be-6294726e84fc@suse.com>
Date: Fri, 11 Dec 2026 08:14:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Christoph Hellwig <hch@lst.de>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
 <20261211070223.GB27360@lst.de>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261211070223.GB27360@lst.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------Zm2XGXq1ZXg099U4h3Znvei4"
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------Zm2XGXq1ZXg099U4h3Znvei4
Content-Type: multipart/mixed; boundary="------------yvnf7yWgKl4sp80mRAJtBgLt";
 protected-headers="v1"; hp="clear"
Message-ID: <1ad0cfad-9ae0-40db-87be-6294726e84fc@suse.com>
Date: Fri, 11 Dec 2026 08:14:55 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Christoph Hellwig <hch@lst.de>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
 <20261211070223.GB27360@lst.de>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261211070223.GB27360@lst.de>

--------------yvnf7yWgKl4sp80mRAJtBgLt
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTEuMTIuMjYgMDg6MDIsIENocmlzdG9waCBIZWxsd2lnIHdyb3RlOg0KPiBPbiBUaHUs
IERlYyAxMCwgMjAyNiBhdCAxMTozODoxMFBNIC0wNTAwLCBDaHJpcyBEb3duIHdyb3RlOg0K
Pj4gYXBwbHlfdG9fcGFnZV9yYW5nZSgpIGxldHMgYSBkcml2ZXIgd3JpdGUgdXNlciBQVEVz
IGRpcmVjdGx5IHdpdGhvdXQgYW55DQo+PiBvZiB0aGUgY2hlY2tzIHdoaWNoIHZtZl9pbnNl
cnRfcGZuKCkgYW5kIGZyaWVuZHMgZG8uIERyaXZlcnMgc2hvdWxkDQo+PiBhYnNvbHV0ZWx5
IG5vdCBiZSAoYWIpdXNpbmcgaXQuDQo+Pg0KPj4gVW5leHBvcnRpbmcgaXQgbmVlZHMgbG9u
Z2VyIHRlcm0gZGlzY3Vzc2lvbiBhYm91dCB3aGF0IHRvIGRvIHdpdGggaTkxNSwNCj4+IGdu
dGRldiwgYW5kIHByaXZjbWQsIGJ1dCBmb3Igbm93IGxldCdzIG1ha2Ugc3VyZSB0aGUgdHVt
b3VyIGNhbm5vdCBncm93DQo+PiBhbnkgZnVydGhlciBpbiB0aGUgaW50ZXJpbS4NCj4gDQo+
IFllYWg6DQo+IA0KPiBSZXZpZXdlZC1ieTogQ2hyaXN0b3BoIEhlbGx3aWcgPGhjaEBsc3Qu
ZGU+DQo+IA0KPiBJSVJDIHdoZW4gSSB0cmllZCB0byByZW1vdmUgaXQgb25seSBpOTE1IHVz
ZWQgaXQsIHNvIHRoZSB0d28gWGVuDQo+IGNhbGxlcnMgYWN0dWFsbHkgc3RhcnRlZCB1c2lu
ZyBpdCBkZXNwaXRlIHRoZSByZW1vdmFsIGF0dGVtcHQuICBTaWdoLg0KPiANCg0KeGVuLWdu
dGRldiBpcyB1c2luZyBpdCBzaW5jZSAyMDExIGFuZCB4ZW4tcHJpdmNtZCBzaW5jZSAyMDEz
Lg0KDQpJdCBzaG91bGQgYmUgcmF0aGVyIGVhc3kgdG8gbW92ZSBib3RoIHVzZSBjYXNlcyBp
bnRvIGJ1aWx0LWluIGNvZGUgaWYNCnRoYXQgaGVscHMuDQoNCg0KSnVlcmdlbg0K

--------------yvnf7yWgKl4sp80mRAJtBgLt--

--------------Zm2XGXq1ZXg099U4h3Znvei4
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsbou8FAwAAAAAACgkQsN6d1ii/Ey/Z
2wf+PyFtW2fx9A8wvke0v5eJwxZ9MaSSezqw8DoYu+Vv/xO48raDOqtSoOUddNyPwidXjVWipIat
po5HIIGpxR1ONeQDI14DmH0G3ecz6h/4jY/FaIwfiDZLRbChAT5JZBr8j9Dl1N1Y5rgEFZWwkVl3
xyTfpO49Cyu7P5C4XSbKUu+bdLAhFgzTjrelSqKvGuAZTkKMMxPqOM7lQ0d+noLL1+lBf07fvH0m
pM59spz2f5fSK1a+7XP2nXgcdRjOvoXSZLub5j5RRywlJjp3JGnLV4GMSclTTk9pmXgIuFJM/tdN
YUVhd3T+JO6ZsVPE6WD1eXVNrB6IC853XvYY7iqiBA==
=QNsn
-----END PGP SIGNATURE-----

--------------Zm2XGXq1ZXg099U4h3Znvei4--
