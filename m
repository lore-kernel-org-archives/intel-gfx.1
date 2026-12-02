Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F34606A31A
	for <intel-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bodbz29Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4889D112397;
	Wed,  2 Dec 2026 15:54:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8F771123AF
 for <intel-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:54:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81AAC451A5;
 Wed,  2 Dec 2026 15:54:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6F5A1F00919;
 Wed,  2 Dec 2026 15:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796226889;
 bh=kKjW6lz7nbpuA6wopNebFvFniZGWLC5KHTwICxg28oQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bodbz29Qwyo/69jH3yYe3HULyXz4wVZNfwISyNLXy8ILrRnWjmX0Jdx7bysLWHmul
 59P+y/vk6a4HQ47ZBKAv84I+YOqA1s3IvdSHvdZzcutak5tYhy8446hnmxSL7tF90w
 +jRnpcXYDo2ckGCcCFxIyvs1ahYPqhO3IFn2kqJX9e78fn5v90rNhvnmLb9Jjayxpk
 Bd7LEfoYT1FrKK1myltiEhwXHvZ6q5sqOMeoEdIKjrNt87c7pjbiCfXxU/rFIFLVK8
 3kq8IKi00cQnGwJ8xZx2eVBhozvF0VOxwwu3CYJMXxul+k1dBZ63pp1dTCqzvFhGBk
 gPrJBvhH0ObfQ==
Date: Wed, 2 Dec 2026 16:54:46 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Cc: intel-gfx@lists.freedesktop.org, andi.shyti@linux.intel.com, 
 chris.p.wilson@intel.com, krzysztof.karas@intel.com,
 krzysztof.niemiec@intel.com
Subject: Re: [PATCH v6 0/3] drm/i915/selftests: fix stolen reset test races
Message-ID: <axA_ElRpyzQbQLNs@zenone.zhora.eu>
References: <cover.1795006734.git.sebastian.brzezinka@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1795006734.git.sebastian.brzezinka@intel.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

> Sebastian Brzezinka (3):
>   drm/i915/selftests: Fix unlocked mm.stolen in reset selftest
>   drm/i915/selftests: Limit stolen reset test to usable stolen
>   drm/i915/selftests: take error_mutex in stolen reset test

pushed to drm-intel-gt-next.

Thanks,
Andi
