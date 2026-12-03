Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D03D606A330
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpUL/Vlk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A226C112952;
	Thu,  3 Dec 2026 14:34:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78C91112958
 for <intel-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 14:33:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 340364543F;
 Thu,  3 Dec 2026 14:33:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324621F000C1;
 Thu,  3 Dec 2026 14:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796308436;
 bh=kS1fsBpQvQl4MO4zEXh/s+buGb9HDP3YIeRaiCR1Wlk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=WpUL/VlkBGCthfq+5CruTb2ApV4m89uF6jyhImrODeYT5/D8a8E/Nnfs3h/EbjXY/
 J9DiCMSRGmX9cMP2pf1DXeGb53mczDSoF2y/KxjKLAfN6piCnaVqhvLdn2JlgOhC+g
 lt4semuPSSldElWzZ8jGiobbEtYGUGd3bWbrwAk80O3LvQuzmQfdqfVWPdIHxJBqLp
 UKx2wsmmdb//l+bC7Q3rRyitSuyyX1vWChdPYvQOUWcWEROwoHOfU6lGKeLqOuC7Hr
 cd9zTi3OoIbcQ7wTaSohXEQgrFTcJYQsG6F/UPFoHar08vV+7j0bwAJfLbQeDIzLBR
 rlYls7DpzkhOw==
Date: Thu, 3 Dec 2026 15:33:52 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: Krzysztof Karas <krzysztof.karas@intel.com>, 
 intel-gfx@lists.freedesktop.org, Andi Shyti <andi.shyti@linux.intel.com>, 
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>, 
 Krzysztof Niemiec <krzysztof.niemiec@intel.com>
Subject: Re: [PATCH 1/2] drm/i915: Annotate flexible array members that
 require minimal changes
Message-ID: <axF8wAS78LjjX44o@zenone.zhora.eu>
References: <20261119143510.2971237-1-krzysztof.karas@intel.com>
 <20261119143510.2971237-2-krzysztof.karas@intel.com>
 <av8LS_GQwNClLaJ0@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <av8LS_GQwNClLaJ0@intel.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ville,

> > @@ -492,12 +494,14 @@ init_bdb_block(struct intel_display *display,
> >  	if (section_id == BDB_MIPI_SEQUENCE && *(const u8 *)block >= 3)
> >  		block_size += 5;
> >  
> > -	entry = kzalloc_flex(*entry, data, max(min_size, block_size) + 3);
> > +	data_size = max(min_size, block_size) + 3;
> > +	entry = kzalloc_flex(*entry, data, data_size);
> >  	if (!entry) {
> >  		kfree(temp_block);
> >  		return;
> >  	}
> >  
> > +	entry->data_size = data_size;
> 
> Are we actually going to do something with this, or what's point?

if you are referring to the use of the __counted_by() annotation,
the point is that it adds some direction to the compiler for
better and safer bounds checking and that's a more modern way for
handling flexible arrays.

Krzysztof's series is just a clean up, there is no functional
change.

Andi
