Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE7C606A31A
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 13:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PviBmypx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9583810E989;
	Fri, 11 Dec 2026 13:10:50 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FC54112A76
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 07:56:32 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso5039795e9.0
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 23:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796975790; x=1797580590; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
 b=PviBmypxhOjR/7z/cCAWO9SLCOKXPvBBmL58s4qpoN6fS2Wcw60LXEa3YnPnHR9Cq5
 aKmUU5Jl6fcwfNiSAAjpKUPK8lsd804gecI7GVrBZK8HyKBffr4LM+8orW/GsTTpWaMy
 COJB9PgJRXBcZ1SFWTjJ0GO4UZJiivHsHAwHtp4JTjQxkhyM9VEe2XNzCsUaWxy6Eeqj
 r7mZ0DZSh3R2uyHcFbLFfUu+HD/Z08BbUkxPEKjnem5xrS/OBVyGJnhrybD1IqbXIVZm
 RncbcJc9v1uyxPdyIEhZOhq3Y0HUP8yoAR8u9melY87+QjPSHNtOzvcyoz6rYZjwD1uK
 lpug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796975790; x=1797580590;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
 b=j1E85oHRpdsERuw7vh/tHGtA2bHo1M57ck5441zeI2Ni/32RjHHn967pB2aROrYt95
 12fgYicgLQftjgR+lXOA9AJ4l7i2xTPID6ZqYYFAoCveGwLKpnbqVS3AebnRe+MN3+SP
 mneU6hC3sD4nr/W+yGAEnWAnBTqg7y9Fm6tSTIOkqfvOdyVu2kvpaJ9UnVZYhugDCEGs
 Ee8Eqeu4BMY1q8USKqlktJzDJuEr7KwIXmHEIU5IY8GuFGYyMvuUsWjAywjSuBeKTXXT
 YWtAro8dCRH5+nTUiWRYqcSl7noWCPHIUdVWMJP1jI6r/H7FZGn+eihTlSildoGFxTXV
 8Glg==
X-Forwarded-Encrypted: i=1;
 AL+hErFyUKEThixK5sarGR2r/nUqcH9QI2zs+4FMF0IEm54u8tI7b0YAWsT9gseTwrUYSjLm93b1ROXNnmA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/aSvCMTjPNtRv9U6J0VnI63Ix8peiKWDamPgcry4gBLN2gxWdE
 S1h3tIEMqclvoLdqMmLWF5j7LSrXG0plkT7x/0kAALl1iMjhMUqzOZMK
X-Gm-Gg: AZFdTZeoznUcJxVja+dN1Qb5kbf9B9iDuMC0WOvHTsyeXeBez8vpU4HdKEpEHEVPpJy
 uHY9Yro2t/+EAHlcK9/+muRW+9dDhKpWYRBcr356BfY6qkaqSvAhct9WS1FrNZQatY95yaQKSb4
 Q8E+3rq4eogAF7zWJfujt1scTx2YKpjFKZYirJP5GbQaygFEV6qzLvFNyRQeg7D5Ycg1SzvMxQj
 qvTjJvvgusM9n7QMPEf07fn7Azptel34D5sWoZ0f2Yn4TLNj5QHmQIfVEzOCPGAgQ3hp5MUTR1+
 9ujke9WpkBeZb+XC49vpk5nrcNUrnPakDo9TDhmcJh+MGaRxUuU4PwpjYvJs0r5cl+OXMPWk/dP
 gTphBDhhxtn6CGP4qtWW+qZWSA7T6qvrqE+n36ICaHtT1dmS0JSwHQsR2fB/gyguglNBPovDst6
 lzytA4bgwzZYmh6h2XqfhqSoXmXfVAIadv/1NXtsSl+d7bBOxJhHsi6h/wlwj1U8JYRsEvfA/va
 ObZyACr9tY9aHLE96VrtjZ3xwtj84oM2HsrGNITXeKdky1ru0d+rxhYXsTOipvKbXbdVJxsfbS/
 rJ4FGQRNzIfT0qdrr5Lmdr3ltYcRmrs7ywFAfdQGelSABOt/EYYPaElr
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id
 5b1f17b1804b1-4bc27be0f8emr29720895e9.29.1796975790334; 
 Thu, 10 Dec 2026 23:56:30 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a460e3bsm29261055e9.0.2026.12.10.23.56.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 23:56:29 -0800 (PST)
Message-ID: <14c11036-e2c8-4fc4-8e80-eae8ef710511@gmail.com>
Date: Fri, 11 Dec 2026 08:56:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>,
 kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 13:10:49 +0000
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 5:38 AM, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
