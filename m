Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6D8606A31A
	for <intel-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 10:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=gAUd+d+5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B35510E0CD;
	Sun, 20 Dec 2026 10:59:06 +0000 (UTC)
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69E6C10E0CD
 for <intel-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 10:59:00 +0000 (UTC)
Received: from [192.168.2.219] (p57bd99da.dip0.t-ipconnect.de [87.189.153.218])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id ED47E4C2F4010F;
 Sun, 20 Dec 2026 11:58:44 +0100 (CET)
Message-ID: <51f27001-b8a3-44cf-a79f-0cf768b2ab52@molgen.mpg.de>
Date: Sun, 20 Dec 2026 11:58:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, stable@vger.kernel.org,
 =?UTF-8?Q?Mateusz_Jo=C5=84czyk?= <mat.jonczyk@o2.pl>,
 "Barry K. Nathan" <barryn@pobox.com>, Holger Raschke <hraschke@freenet.de>,
 regressions@lists.linux.dev
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de;
 s=20260906; t=1797764325; 
 h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding;
 bh=3JOdHfp5t1DPUG7+wXKWkF3Pt6OJlpfth+yK2B33kBE=; 
 b=gAUd+d+5JxKDQPGLNaiPnEUl6o5+KenYQo7W0XKKdF6K5qumliBDyby/6a9ol8yTTCOy5XzqEtbb
 b26PL9Sq5K3U+DY//bdhAubYHddPOnU6dD/NZa46bx9kYUnv9ZW7KN4JfsKnjkb1N7TahvpJdM/NJb
 NmVy9gAeT5ZV/x6x8nXxVOMU343hDBRUwGgDkUsSN6Rj4fglJO+G3d4GGuArv/rZ+2xpjTcu3OmX2Q
 EruCP0sBlzIQcWnpTdb70sR3fq5D74nysUlCPWCtI+PIWYPFKTbZQuCj8mwzxcFBZnXHbesOsR1QF4
 eWUAfTMpFpYqa1vZcwZTaZ3yK9JzN+Pw==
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[Cc: +regressions@]

Dear Ville,


Thank you for the patch.

Am 07.12.26 um 20:29 schrieb Ville Syrjala:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Apparently most (all?) SKL/derivative systems come back from
> S3 with DPLL0 enabled and locked but without the override bit
> being set.

Also on the Dell XPS 13 9360 (Kaby Lake, 8086:5916) with system firmware 
2.21.0. With Debian’s 7.4~rc6-1~exp1 the WARN at intel_cdclk.c:1022 
fires on every S3 resume, 23 of 23 in one boot. 
  

  
  

With v7.4-rc6 plus this commit (cherry-picked from drm-intel-next, 
7e04057507ed) there was no WARN in 35 S3 resumes over two boots, one of 
them with `intel_iommu=on,igfx_off`, and the kernel stays untainted. 
  

  
  

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de> # Dell XPS 13 9360

[…]

> Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization")
  
  

As a6e9767ca2e3 reached v7.4-rc4 as 9e7a9295c90e (tagged for stable), 
the WARN is a regression in 7.4. Could this go through drm-intel-fixes 
so that 7.4 does not ship with it?


Kind regards,

Paul
