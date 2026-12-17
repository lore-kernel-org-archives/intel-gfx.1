Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9690D606A323
	for <intel-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUgudtnG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30DDA113052;
	Thu, 17 Dec 2026 13:11:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76418113052
 for <intel-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 13:11:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3C8AC4229E;
 Thu, 17 Dec 2026 13:11:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AAF21F01564;
 Thu, 17 Dec 2026 13:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797513111;
 bh=kIqd9Tt56bvtPzP2azWBXL2VSKXQSA8NtlLczMhWM2g=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=KUgudtnG2P3eBYgmtoLSJeMY8xJl5e0lheOTWzo2lUD+OzaYKCsDxNJfugWz8BF9g
 d3y+z4PNukE6Sw/TcxMM/n00ufg7FakNEGb+Gj97blJuH246iGGHsy+WYdCX49lcin
 KKDK+UA2fASnsM7yEiXXVTLSuZJB/digAdFqRBZJIopncv9FToD9uKRelhP9Hw+2gg
 /usfkSgqCgsFlVNqkoIkjCOsU0NRaxdRBhJ+KxlxSsGGHaPjDwNqP551C31LcrmwBG
 0FIBdwWLzMD3fv6MfcUVxscnEf7pvSkDrkfYkDAQUS6qeQf9jJgWf+Wn9pWKOb5SEt
 umPiLKFXC1h5A==
Date: Thu, 17 Dec 2026 14:11:47 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Krzysztof Karas <krzysztof.karas@intel.com>, intel-gfx@lists.freedesktop.org, 
 Andi Shyti <andi.shyti@linux.intel.com>,
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>, 
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 Krzysztof Niemiec <krzysztof.niemiec@intel.com>
Subject: Re: [PATCH 1/2] drm/i915: Annotate flexible array members that
 require minimal changes
Message-ID: <ayPc2gkkeeF6laMY@zenone.zhora.eu>
References: <20261119143510.2971237-1-krzysztof.karas@intel.com>
 <20261119143510.2971237-2-krzysztof.karas@intel.com>
 <av8LS_GQwNClLaJ0@intel.com> <axF8wAS78LjjX44o@zenone.zhora.eu>
 <axGD1LfzHXu2AjEu@intel.com>
 <79087f83a6f20acb55ed37cbee3bc11876e63a82@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-15
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <79087f83a6f20acb55ed37cbee3bc11876e63a82@intel.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 03, 2026 at 10:17:32PM +0200, Jani Nikula wrote:
> On Thu, 03 Dec 2026, Ville Syrjälä <ville.syrjala@linux.intel.com> wrote:
> > On Thu, Dec 03, 2026 at 03:33:52PM +0100, Andi Shyti wrote:
> >> Hi Ville,
> >> 
> >> > > @@ -492,12 +494,14 @@ init_bdb_block(struct intel_display *display,
> >> > >  	if (section_id == BDB_MIPI_SEQUENCE && *(const u8 *)block >= 3)
> >> > >  		block_size += 5;
> >> > >  
> >> > > -	entry = kzalloc_flex(*entry, data, max(min_size, block_size) + 3);
> >> > > +	data_size = max(min_size, block_size) + 3;
> >> > > +	entry = kzalloc_flex(*entry, data, data_size);
> >> > >  	if (!entry) {
> >> > >  		kfree(temp_block);
> >> > >  		return;
> >> > >  	}
> >> > >  
> >> > > +	entry->data_size = data_size;
> >> > 
> >> > Are we actually going to do something with this, or what's point?
> >> 
> >> if you are referring to the use of the __counted_by() annotation,
> >> the point is that it adds some direction to the compiler for
> >> better and safer bounds checking and that's a more modern way for
> >> handling flexible arrays.
> >> 
> >> Krzysztof's series is just a clean up, there is no functional
> >> change.
> >
> > The commit message explains none of it. And if the compiler does
> > something magical with it then I'd expect to see an asm snippet
> > or something to show it.
> 
> And, looping back to the original comment, there's no point in adding a
> new __counted_by() member to a struct if it's not used for *anything*.

it's a cleanup and a compiler optimization, why not having it?

Perhaps we can improve a little the commit log and explain a bit
better.

Andi
