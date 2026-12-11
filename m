Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F172606A335
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 15:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq+FN4kQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B4491134D4;
	Fri, 11 Dec 2026 15:47:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A64D1134D1
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 15:47:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 44B5944DB7;
 Fri, 11 Dec 2026 15:47:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D864E1F01569;
 Fri, 11 Dec 2026 15:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797004025;
 bh=VZvWAvois8CBUgIVcamX2ZHNA+v2R02waCBAlFNS8Mg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Nq+FN4kQrKeIiyZZaQ+rwlEZ8lS5i3wZRhmw2NFlz4+AgzNSb7LNfPaZciTbumo7h
 l5zwmAdcP73J/g1Q1OpWLuRI+8Vt463rBVnNDpnbAx/i8MLz9aiq6vxS30qQvdDMcu
 etumsi1XqhymLhkj5GR0Pnt29KsX6Ly6dSdQTiLCIa6uGGHpKCun1CQh7xADFKVfp/
 PfrFLW0kAYJH1UK8X8DujK50i/dql/QbuI9Dh0HjLlAXL5+qwsA9+gORmoOrsdBT1a
 s7sLvvqq5sWu3qa/RNtuRix43WRXI3Y0cNbcHVlII9Uit68/H/UIzvvE7mrcvE3HPt
 yRIlkqeHb3yTQ==
Date: Fri, 11 Dec 2026 15:46:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
 intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org, 
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
Message-ID: <axwa6R82B4-xK9wZ@gremlin>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
>
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Nice, thanks!

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/memory.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..9abcc4e3a06a 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
>  {
>  	return __apply_to_page_range(mm, addr, size, fn, data, true);
>  }
> -EXPORT_SYMBOL_GPL(apply_to_page_range);
> +EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
>
>  /*
>   * Scan a region of virtual memory, calling a provided function on
>
> base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
> --
> 2.56.1
>

--
Cheers, Lorenzo
