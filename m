Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2307606A33C
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 13:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xu7/ToIB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1FC510E74E;
	Tue,  8 Dec 2026 13:41:08 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE15F10E628
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 10:50:04 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so5856065e9.1
 for <intel-gfx@lists.freedesktop.org>; Tue, 08 Dec 2026 02:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796727003; x=1797331803; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:subject:references:cc:to:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1+NQ/rGWMiTdExNIhHH6U4Y694MuUW+3gV6UoIQlYEs=;
 b=Xu7/ToIByv3adGbiqwVybUwkgV7c+ztS6souOWUlZMWTPHrdxxD1m2Qn+soYLK3Hk4
 nEA7idkxmPHkYw712JoTQeMjWTnol8wHW2jIC8Yn2wb1NCSzF5ztnY5mdpeuRjYfZ0wJ
 XvrFvr7vvy8phmULKY2Ig1RC58jTslV2C/8Qw6gK4rUk9AuOIQZrlhlOKcyE/njLcTH6
 6bvb/ZuYwx3q7+OcFLNGfOqmEuKJI/qTW1dzGWUhlrD7uqypm11HuS74MHlg9J3Ov6p9
 BEVSVB4TGa5VdhJX/U6Km2NsmFx0Efr0gETcskrNMQgnX4G9luXQsFD2hb5JOE5L6eTw
 5fww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727003; x=1797331803;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:subject:references:cc:to:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1+NQ/rGWMiTdExNIhHH6U4Y694MuUW+3gV6UoIQlYEs=;
 b=02oodA+2c//5h/Qg1NOHFl985qbDZYzwTmjBKZ29G8IJ1GE0qk/U1j37iVou+qgLUw
 59WiCWF/SAS7686Yz7zbr2PHoL9dN53/iaIH5wBGEersxqm2yOqr8AOQMy6fC6XOHokg
 5S8p/GLRetvOt3Z2ZIzxLn3uzb4Y75KfUdx+C2Nv+o1Vd/iGTuworLJPDgsewSvJBgcf
 GnNLl8rpcX6O/zOcCqgsqpTkAsxeOqbUHtF5PFTPxxoaDNKsC996fmUMKmqYES5yJEJc
 gLN9hYPG/YslzV3dqTf1Hah44Sh0gOaH5beXiAUI6s5g5uI3AmMbwcvm4FHnkfRANZDB
 BJ5w==
X-Gm-Message-State: APuU4Z+EzJANpSkObrF+yoeGPUeTK/PvsvN4OZoF5K1OlJDXXhCqoWZz
 YyvMWdaZJ20gqTy4nvFNzp7mNdeYFTb0mzmx6E8cTX++1688+y2nn17/
X-Gm-Gg: AZFdTZeDD5z6MHAxJ2p0+4cCq8VKNXeSY3aVfCln5mY9NzhT1zUiUVWHljyDxezJMtK
 a3VssvXuRGjUzBvJbcSTYqk4WxjqXXknyyOKDXlM31RF85OTOsXKaZRP3n/5tPYFR7pZI7PNFZP
 GrlVR156KuYvh5iT5clphx84RGcHmRhBgT3WzjOFdwoG8ryblyOlMPnzWwOxFElXJunpM0tuxKm
 Vw+dNo8n1gUd/NaQO/KlNqm9qDMZhAHmCR/D90saJNbC+EhmiC7jTI0tTOWOS3n59Fr5Ep/v6aC
 KTLmVHIdk+1pc5UHnk7DjhYg9OhybeMZ5nxcJJsy1oFKh4FvO+nBAaeH/iIgksMPv+puzt1wiAr
 FuGBdLNpzefAfaJUjZhCyOFxtRyQ3EyGp7plZYaMJZf27AV1mztbAXjYiAHXxsSrkIxshTpnZwA
 3Tl/P8/g4fAwTdsDLZMAS8/B7YmWHzArq7tIHsBCQjoYf5c5q7wYrnDATSz1oq8tZ2qj52eJKvL
 2ZT5xtpBJ7Bz5K+o9tPucdEquXOLU45QF0h3FDods20XYRxRTAc4dNmCgM0k6Ds0RAR/31WuSHl
 RTldEeGffqcr/nYiLaAU8Ikfvcl8JnuM+cQNX4yzTF1OO8eK4A==
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bbeb8d0de5mr250691995e9.28.1796727003078; 
 Tue, 08 Dec 2026 02:50:03 -0800 (PST)
Received: from [10.21.229.134] ([57.133.151.69])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm29195239f8f.16.2026.12.08.02.50.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 02:50:02 -0800 (PST)
Message-ID: <591ab5a5-53e1-4ece-a470-a7b578214cb0@gmail.com>
Date: Tue, 8 Dec 2026 11:50:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: xiaolu.xie@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, jani.nikula@linux.intel.com,
 ville.syrjala@linux.intel.com, imre.deak@intel.com,
 Marco Nenciarini <mnencia@kcore.it>
References: <20261020021714.62573-1-xiaolu.xie@intel.com>
 <20261020110418.1272170-1-xiaolu.xie@intel.com>
 <20261020110418.1272170-1-xiaolu.xie@intel.com>
Subject: Re: [PATCH v3] drm/i915/dp: clear and restore MSTM_CTRL around MST
 DPMS off/on
From: Janick Martinez Esturo <janick.martinez.esturo@gmail.com>
Content-Language: en-US
In-Reply-To: <20261020110418.1272170-1-xiaolu.xie@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:41:07 +0000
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested v3 on a Dell Pro Precision 7 16 (Panther Lake, xe) with a Dell
Pro Thunderbolt 4 Smart Dock SD25TB4 (Synaptics VMM9430 MST hub, branch
OUI 90:cc:24, dock firmware 01.01.17.01, MST 09.04.03), three monitors
behind the hub (Dell P2722H 1920x1080@60, Lenovo LT2452pwC 1920x1200@60,
iiyama PL2770QS 2560x1440@165). Kernel 7.3.6 (xanmod) with v3 applied.
The only change needed for 7.3.6 was the context of the
intel_dp_mst_verify_dpcd_state() hunk, which still uses
drm_dp_dpcd_readb().

Without the patch all three monitors stay black after a 15 s DPMS off,
on both the old (01.01.04.01) and the current dock firmware; only
replugging the dock's Thunderbolt cable recovers them. With v3, 15 s and
60 s DPMS off both recover all three monitors. The log shows
0x111 <- 04 after the last stream is disabled, and 0x111 <- 07,
POWER_UP_PHY and a LINK_ADDRESS re-probe on wake, with no link retrains.

Details and logs: 
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9915

Tested-by: Janick Martinez Esturo <janick.martinez.esturo@gmail.com>
