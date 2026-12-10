Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ABE606A68A
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=G6q4c1nY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E7D910FDD3;
	Thu, 10 Dec 2026 13:34:53 +0000 (UTC)
X-Greylist: delayed 360 seconds by postgrey-1.36 at gabe;
 Thu, 10 Dec 2026 10:56:57 UTC
Received: from mout.freenet.de (mout.freenet.de [194.97.204.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0CD410E27F
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 10:56:57 +0000 (UTC)
Received: from [2001:748:400:3319::5] (helo=sub9.mail.fnrz.de)
 by mout5.mail.fnrz.de with esmtpa (ID hraschke@freenet.de) (port 25) (Exim
 4.98.2 #2) id 1xbbjh-00000003Lmo-2jaP;
 Thu, 10 Dec 2026 11:50:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=freenet.de; 
 s=mjaymdexmjqk;
 h=Content-Type:In-Reply-To:From:References:Cc:To:Subject:
 Reply-To:MIME-Version:Date:Message-ID:Sender:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID;
 bh=7Rka/9qjg6WpWyT300iyuc9f6aWh+QouaHIABWcEecY=; b=G6q4c1nY6W4SVzr2SZYHb8ylQb
 jZG0c479nD9I5dCbSJbhsRrxOncRs3WNv5lJQiyqo1oSQeaxibZexa17YtA5uwGrWFkszHU0vcDea
 9dplt5Qc7eAdPRpSBy7MAtdQ3L/XAqA/bdfqJ68nsSAlgu49f9ZgMTGqpGvsXB/Bk5IAz2xPEGiti
 NK+NOxZN11hJ++XOrzc/b2TCaYiqwAZ/nwgBYNm0n5n8tkTY740/Fe9eAHdkEfH2WJSRiMESUQNjm
 Ls70YY8QcX8pIRSaMpwvveaB0yM5xw151HsDn9orNidgBG9JVskQ5Re0GWU4h8VQrtw1z+85qUSt0
 WGPqfE2g==;
Authentication-Results: freenet.de;
 iprev=fail smtp.remote-ip=2a00:20:6424:54e6:34c4:6fc5:dd27:4999;
 auth=pass (PLAIN) smtp.auth=hraschke@freenet.de
Received: from [2a00:20:6424:54e6:34c4:6fc5:dd27:4999] (port=50170)
 by sub9.mail.fnrz.de with esmtpsa (ID hraschke@freenet.de)
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (port 587) (Exim
 4.98.2 #2) id 1xbbjh-0000000DfMm-1sQe;
 Thu, 10 Dec 2026 11:50:53 +0100
Message-ID: <ab272a79-ecf3-4fce-8b90-593dac4c4639@freenet.de>
Date: Thu, 10 Dec 2026 11:50:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
To: "Barry K. Nathan" <barryn@pobox.com>,
 Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org, =?UTF-8?Q?Mateusz_Jo=C5=84czyk?=
 <mat.jonczyk@o2.pl>
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
 <45b69d05-80ca-4981-9e09-254eee5c9e68@pobox.com>
Content-Language: de-DE
From: "h.raschke" <hraschke@freenet.de>
Autocrypt: addr=hraschke@freenet.de; keydata=
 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
 enBkuYbi4WcN/fiwEsdKKQ==
In-Reply-To: <45b69d05-80ca-4981-9e09-254eee5c9e68@pobox.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------sGGvla8KpJxiF4YHK0n3VQhw"
X-FN-MUUID: 17968998534A06A31AD920O
X-Scan-TS: Thu, 10 Dec 2026 11:50:53 +0100
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:34:52 +0000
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
Reply-To: hrprv@freenet.de
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------sGGvla8KpJxiF4YHK0n3VQhw
Content-Type: multipart/mixed; boundary="------------yCaGJUW0za6E7IU509IBd0sR";
 protected-headers="v1"; hp="clear"
Message-ID: <ab272a79-ecf3-4fce-8b90-593dac4c4639@freenet.de>
Date: Thu, 10 Dec 2026 11:50:49 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: hrprv@freenet.de
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
To: "Barry K. Nathan" <barryn@pobox.com>,
 Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org, =?UTF-8?Q?Mateusz_Jo=C5=84czyk?=
 <mat.jonczyk@o2.pl>
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
 <45b69d05-80ca-4981-9e09-254eee5c9e68@pobox.com>
Content-Language: de-DE
From: "h.raschke" <hraschke@freenet.de>
Autocrypt: addr=hraschke@freenet.de; keydata=
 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
 enBkuYbi4WcN/fiwEsdKKQ==
In-Reply-To: <45b69d05-80ca-4981-9e09-254eee5c9e68@pobox.com>

--------------yCaGJUW0za6E7IU509IBd0sR
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SSBidWlsdCBteSA3LjMuOCAibW9ub2xpdGgiIHdpdGggcGF0Y2ggdjIgYW5kIGl0DQpmaXhl
ZCB0aGUgc3BsYXQgZm9yIG1lIG9uIGJvdGggREVMTDc0ODAgYW5kIDcyODAgKFNLTCkNCg0K
VGVzdGVkLWJ5OiBIb2xnZXIgUmFzY2hrZSA8aHJhc2Noa2VAZnJlZW5ldC5kZT4NCg0KQW0g
MTAuMTIuMjYgdW0gMDk6Mzkgc2NocmllYiBCYXJyeSBLLiBOYXRoYW46DQo+IE9uIDEyLzcv
MjYgMTE6MjkgQU0sIFZpbGxlIFN5cmphbGEgd3JvdGU6DQo+PiBGcm9tOiBWaWxsZSBTeXJq
w6Rsw6QgPHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0KPj4NCj4+IEFwcGFyZW50
bHkgbW9zdCAoYWxsPykgU0tML2Rlcml2YXRpdmUgc3lzdGVtcyBjb21lIGJhY2sgZnJvbQ0K
Pj4gUzMgd2l0aCBEUExMMCBlbmFibGVkIGFuZCBsb2NrZWQgYnV0IHdpdGhvdXQgdGhlIG92
ZXJyaWRlIGJpdA0KPj4gYmVpbmcgc2V0Lg0KPj4NCj4+IFN1cHByZXNzIHRoZSBXQVJOIGZv
ciB0aGUgbWlzc2luZyBvdmVycmlkZSBiaXQgYnV0IHByb2NlZWQgdG8NCj4+IHNhbml0aXpl
IERQTEwwIHRvIG1ha2Ugc3VyZSBpdCdzIGluIGEgc3RhdGUgd2Ugd2FudC4gRHVyaW5nDQo+
PiBib290IHRoZSBHT1AgZG9lcyBzZXQgdGhlIG92ZXJyaWRlIGJpdCBjb3JyZWN0bHksIHNv
IHRoZQ0KPj4gc2FuaXRpemF0aW9uIGRvZXNuJ3Qga2ljayBpbiB0aGVyZS4NCj4+DQo+PiBT
byBmYXIgdGhpcyBiZWhhdmlvciBoYXMgYmVlbiBvYnNlcnZlZCBvbiBIUCAxNy1ieTAwMDFu
dywNCj4+IERlbGwgTGF0aXR1ZGUgNzQ4MC83NDkwLCBMZW5vdm8gVGhpbmtQYWQgVDE0IEdl
biAxLCBhbmQNCj4+IE5VQzdpNUJOSC4NCj4+DQo+PiB2MjogT25seSBzdXBwcmVzcyB0aGUg
V0FSTiwgbm90IHRoZSBzYW5pdGl6YXRpb24NCj4+DQo+PiBDYzogc3RhYmxlQHZnZXIua2Vy
bmVsLm9yZw0KPj4gUmVwb3J0ZWQtYnk6IE1hdGV1c3ogSm/FhGN6eWsgPG1hdC5qb25jenlr
QG8yLnBsPg0KPj4gUmVwb3J0ZWQtYnk6IEJhcnJ5IEsuIE5hdGhhbiA8YmFycnluQHBvYm94
LmNvbT4NCj4+IFJlcG9ydGVkLWJ5OiBIb2xnZXIgUmFzY2hrZSA8aHJhc2Noa2VAZnJlZW5l
dC5kZT4NCj4+IENsb3NlczogDQo+PiBodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcv
ZHJtL2k5MTUva2VybmVsLy0vd29ya19pdGVtcy8xNzk5Nw0KPj4gRml4ZXM6IGE2ZTk3Njdj
YTJlMyAoImRybS9pOTE1L2NkY2xrOiBJZ25vcmUgU1dGMTggaW4gU0tMIENEQ0xLIA0KPj4g
c2FuaXRpemF0aW9uIikNCj4+IFNpZ25lZC1vZmYtYnk6IFZpbGxlIFN5cmrDpGzDpCA8dmls
bGUuc3lyamFsYUBsaW51eC5pbnRlbC5jb20+DQo+PiAtLS0NCj4+IEkgZGVjaWRlZCB0aGF0
IHNpbmNlIHRoaXMgb25seSBoYXBwZW5zIGR1cmluZyBTMyByZXN1bWUgdGhhdCBpdCdzDQo+
PiBwcm9iYWJseSBiZXR0ZXIgdG8ga2VlcCB0aGUgc2FuaXRpemF0aW9uIGFuZCBqdXN0IHNr
aXAgdGhlIFdBUk4uDQo+Pg0KPj4gSXQgYWxzbyBsb29rcyBsaWtlIHRoaXMgbWlnaHQgYmUg
aG93IGl0IHdvcmtzIG9uIGFsbCBTS0wvZGVyaXZhdGl2ZQ0KPj4gc3lzdGVtcy4gSW4gYWRk
aXRpb24gdG8gdGhlIGFscmVhZHkgcmVwb3J0ZWQgbWFjaGluZXMgSSBkdWcgdXAgYQ0KPj4g
ZmV3IEtCTHMgbG9jYWxseSBhbmQgYWxzbyBzYXcgdGhlIHByb2JsZW0gdGhlcmUuIFNhZGx5
IHNvbWVvbmUgaGFzDQo+PiByZW1vdmVkIGFsbCBzdXNwZW5kIHRlc3RzIGZyb20gdGhlIENJ
IEJBVCBydW5zIHNvIHdlJ3JlIG5vdA0KPj4gY2F0Y2hpbmcgYW55IG9mIHRoaXMgaW4gQ0kg
OigNCj4+DQo+PiDCoCBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2NkY2xr
LmMgfCAxNiArKysrKysrKysrKystLS0tDQo+PiDCoCAxIGZpbGUgY2hhbmdlZCwgMTIgaW5z
ZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkNCj4+DQo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9jZGNsay5jIA0KPj4gYi9kcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2NkY2xrLmMNCj4+IGluZGV4IDVkNTBmMGUzYjBk
Zi4uOWU5NjlhYzljN2ZjIDEwMDY0NA0KPj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUv
ZGlzcGxheS9pbnRlbF9jZGNsay5jDQo+PiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX2NkY2xrLmMNCj4+IEBAIC0xMDIwLDEyICsxMDIwLDIwIEBAIHN0YXRp
YyB2b2lkIHNrbF9kcGxsMF91cGRhdGUoc3RydWN0IA0KPj4gaW50ZWxfZGlzcGxheSAqZGlz
cGxheSwNCj4+IMKgwqDCoMKgwqAgdmFsID0gaW50ZWxfZGVfcmVhZChkaXNwbGF5LCBEUExM
X0NUUkwxKTsNCj4+IMKgIMKgwqDCoMKgwqAgaWYgKGRybV9XQVJOX09OKGRpc3BsYXktPmRy
bSwNCj4+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgICh2YWwgJiAoRFBMTF9DVFJMMV9IRE1J
X01PREUoU0tMX0RQTEwwKSB8DQo+PiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
IERQTExfQ1RSTDFfU1NDKFNLTF9EUExMMCkgfA0KPj4gLcKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCBEUExMX0NUUkwxX09WRVJSSURFKFNLTF9EUExMMCkpKSAhPQ0KPj4gLcKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgRFBMTF9DVFJMMV9PVkVSUklERShTS0xfRFBMTDApKSkN
Cj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHZhbCAmIChEUExMX0NUUkwxX0hETUlfTU9E
RShTS0xfRFBMTDApIHwNCj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgRFBMTF9DVFJMMV9TU0MoU0tMX0RQTEwwKSkpKQ0KPj4gwqDCoMKgwqDCoMKgwqDCoMKg
IHJldHVybjsNCj4+IMKgICvCoMKgwqAgLyoNCj4+ICvCoMKgwqDCoCAqIE9uIG1vc3QgKGFs
bD8pIHN5c3RlbXMgRFBMTDAgZ2V0cyBlbmFibGVkIHdpdGhvdXQNCj4+ICvCoMKgwqDCoCAq
IERQTExfQ1RSTDFfT1ZFUlJJREUgYmVpbmcgc2V0IGR1cmluZyBTMyByZXN1bWUuDQo+PiAr
wqDCoMKgwqAgKiBEb24ndCBXQVJOIGFib3V0IGEgRFBMTF9DVFJMMV9PVkVSUklERSBtaXNt
YXRjaC4NCj4+ICvCoMKgwqDCoCAqLw0KPj4gK8KgwqDCoCBpZiAoKHZhbCAmIERQTExfQ1RS
TDFfT1ZFUlJJREUoU0tMX0RQTEwwKSkgPT0gMCkgew0KPj4gK8KgwqDCoMKgwqDCoMKgIGRy
bV9kYmdfa21zKGRpc3BsYXktPmRybSwgIkRQTEwwIG92ZXJyaWRlIGJpdCBub3Qgc2V0XG4i
KTsNCj4+ICvCoMKgwqDCoMKgwqDCoCByZXR1cm47DQo+PiArwqDCoMKgIH0NCj4+ICsNCj4+
IMKgwqDCoMKgwqAgc3dpdGNoICh2YWwgJiBEUExMX0NUUkwxX0xJTktfUkFURV9NQVNLKFNL
TF9EUExMMCkpIHsNCj4+IMKgwqDCoMKgwqAgY2FzZSBEUExMX0NUUkwxX0xJTktfUkFURShE
UExMX0NUUkwxX0xJTktfUkFURV84MTAsIFNLTF9EUExMMCk6DQo+PiDCoMKgwqDCoMKgIGNh
c2UgRFBMTF9DVFJMMV9MSU5LX1JBVEUoRFBMTF9DVFJMMV9MSU5LX1JBVEVfMTM1MCwgU0tM
X0RQTEwwKToNCj4NCj4gSSB0ZXN0ZWQgdGhpcyB2MiBwYXRjaCBhZ2FpbnN0IGJvdGggNy4z
LjggYW5kIDcuNC1yYzYsIGFuZCBpdCBhbHNvDQo+IGZpeGVzIHRoZSB3YXJuaW5nIG9uIG15
IFRoaW5rUGFkIFQxNCBHZW4gMSwganVzdCBsaWtlIHYxIGRpZC4NCj4NCj4gVGVzdGVkLWJ5
OiBCYXJyeSBLLiBOYXRoYW4gPGJhcnJ5bkBwb2JveC5jb20+DQo+DQoNCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCg0KRGllc2UgRW1haWwg
aXN0IE9wZW5QR1Agc2lnbmllcnQuDQoNCg0KDQo=

--------------yCaGJUW0za6E7IU509IBd0sR--

--------------sGGvla8KpJxiF4YHK0n3VQhw
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEzSQbz8nCL+9z+wbykx40uCg/nzUFAmsahAoFAwAAAAAACgkQkx40uCg/nzUE
iwv+KSwCll3DS3/ACfHn9FfdBtbVEyYpCkYnJ9/AUsApSg7uByurSTLEnQEbJKgr/Ab7FnUVPJQZ
VgnlKg1g9m9/aQjA2xUQ7ziLuTgR9xWvnlqa202aPpLpbPKVBMra9Z4BVJYVrAI3My8Ta2evNo+y
DSEkmy4Ev/G8ETiDbpXCnLC8Rm19J0d5H185CFqsxyCFRRTNOCMIhi+Lfc3sSu++YQmpEU/KFOA5
Lm2UPfKRzCjHI077gZdtRofo+Mug3CppwllVtkBxqOFjiaaIV66f/GDHOLHNLbw0EXgZQjR0To8W
yjVcqFBkKqSOhpgs/h3wkDuLBLZk0GHaAHlivTlkBSyQO8YfaRp4KWChF0MDkGrsKe/ka2lyx089
ykE1U7fLeaw9zbXRpHC95sZc+NtU6EbIiazWeMHLx5xqoDZa/2qScNlTSoOBirzsn2GvoKQdJ5aF
DpNv6vryYkHw/FTy3taSeqTxfTTMT+yg5uOueruvjt0wpWZiYEHzrFwBGYc5
=FCFr
-----END PGP SIGNATURE-----

--------------sGGvla8KpJxiF4YHK0n3VQhw--
