Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFCB606A31C
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 12:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhcuKVhH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E85F10EF47;
	Mon, 30 Nov 2026 12:08:41 +0000 (UTC)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com
 [209.85.208.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8352210EF47
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 12:08:35 +0000 (UTC)
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6b87408c797so5610953a12.1
 for <intel-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 04:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796040514; cv=none;
 d=google.com; s=arc-20260327;
 b=cGOcqHP2K2oEQJztD7njDC/SFR8SciDpb2RGQjQif9h+4XYokevv6jyBHWy3nIwZMJ
 5MbwgYi3toDl2Nr5jAxPFaZUfSeDRzQ8whE6xLXLiZW9ckcutWj1Z/2iTlKg5PEIkRR3
 sjPBI0zWM+g1FJaNT7mjT6yd3g4DdTOtg+dxzTrsbuswgCI5NoP0mST6xkP62pe1BBqg
 hPSqVvVphmgYNrcRSoaAiTbn/lRSQN7M178QbrCAspNSkKJ23mRkmA6EiEaBjR98wboe
 alfscQEF+I+t78WXC0tzs4qBJjVjfowuHla+azgjxUuBcWA3+QWeU4bhugwOGtWl49Xo
 0ikw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=PjKxXcqsAvVPaGs5mj7qrFIuyXa8PB+QGoxts8oMJ/Y=;
 fh=u0WzWsSLN+fOJ7BLnkG7JYiVefpn6uQx5tDD3c3FpmE=;
 b=ZA+YrIBR8j3OEyvCWwxZ5XCwstBDFRl5quWm1uZfpgfpQ2+PS8xIJaFZ8uIm42Fs/0
 i6z/d7FgFsoRWhf/z21NZuwGfT63+fqueG2D2jgrEe0fVs8fHgu+ynZhNJRanhrO/4CF
 ggAB4BAqq6YAF93KZINIIA1xSez5GDM094mehZzJpK5tOe+pZBpuu+E6XFEgeFPlC0k3
 XkjDRcDGrr0wW1BieKz1jNHOYAKS1BZgV9IjivkeQCz3KWjQTjy7FkEaI8gd/dDbPK6N
 AHbaczgGH9GU8KHipTQO5wFnfu5xEzmP6mHz2kSvRMS6s8lfdnN0QecTXlR4BtD84MDi
 ueKg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796040514; x=1796645314; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PjKxXcqsAvVPaGs5mj7qrFIuyXa8PB+QGoxts8oMJ/Y=;
 b=RhcuKVhHgLk4/ql8FkIm6ySUkY3maNTxcm07neTSJ8vQ593ZYFREKuevvj2uXL91Iz
 +yZ+KfYxHS+sXAlqB7mGPLwYs9x42L8Q8Fz1g+1GbnoiYYVRnq/c2sRbY0w4ywRxp5Xa
 fOxpgd1JHjOtI01fqGymCl1lDxV8rjfeqXMTRup9ENzS9m5VQgMQERKBLqhfU4FyymfI
 zFYPtvDsY6UMQtNUBP0fEONJoYD5t3Y27S+dsXINI4rAl6s2PxOSd3YzIZCzOGqWs7Z1
 m5t27d1xbrZyUDS25kX0k+0/Qfb8P1gri1Sw7pckK+I5oSnQSj3FrclPcNoynQbRl262
 Ijqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040514; x=1796645314;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=PjKxXcqsAvVPaGs5mj7qrFIuyXa8PB+QGoxts8oMJ/Y=;
 b=BGt4MaqMAdEZ4SNGY1RYwJRy8z9qKw8rBmHDIr5jjslq4hO26bMpdPUK9jrqXlOdld
 DZLKt/kvn2WBqu+2N/BN2di30sVIRxc6gNtQxf/k82sll3WYDc3F2ubh5yshLmZ6n1MS
 TGXhi1ylx748y6vAPXpmIeH5cD/0wnCyy1SOiRnLMsuggStusZsTe4HTHiaL5Oj2rC4J
 kOIr3oAS6SgEpephWuvtnl4jEDOV4e0i2tOLgv84fnmFrG4bANzRJipnLQh0qqhd/LEw
 f4EzJAwMTDyVBK6j+29F4bBZWh2c4ogwgXANKMmvz0gXqc2VTE4CBDW5UOHjNq6qKwxw
 KDhg==
X-Gm-Message-State: APuU4Z9Fb7KJTU8cqVWW8ibIP7NuNRLOhACR+Fq4Mr4tHE224znjYITo
 nOPvEdKK05fKE8MJ0EwnEaMtPrZgn1tXr+z7kfWeKCmf8tY7jxZeXc4Cwlqq7Q4hAxmUbYJcxGf
 whvVUj0LvXCEgSp6vwfMh6HEMqdv4fbJTbkRA0LI=
X-Gm-Gg: AZFdTZdTYLOEu38PIxBPu/rhD9dh6+rVvCXOfnTK78HhD03z19MOuyyLKDHME4Wc3Xd
 srmB8JJnlZdfvFMVjGy+F/KT+m0AgBbCFhu8RiRoNev7dqZ68IeoElJdb7HoU9XbOUq7xWukJwg
 5iXIXtQ+XXYZau7464vHxS3ds13BDXWbCqtjn1eBJ2LAtBSlDpTr/zqUjMleMF+UjI3XWoHWwr0
 Au3ZogD4Q6UGeBeivTsOe7tXh/8Yz0lvXF3we4/DUpgZEkJ5dXybG7BW+1/JEEUGn2p2julOT7x
 2fEbhxNxH3FwzlXSsZeCDsQRY76+3KXlw3DL1P5L3G6iFboCdc+ga4J+DioiU4jjSqhXAU/8vNt
 8ym0J5amStLvyHqKeU9p+92A0W3Nxo3DpNqCJ9UM3EBi7vfYk5ZRexi6i7qwDOd/QLa88iQ==
X-Received: by 2002:a05:6402:3222:b0:6b8:7e86:3e90 with SMTP id
 4fb4d7f45d1cf-6ba654bcff6mr22879878a12.38.1796040513764; Mon, 30 Nov 2026
 04:08:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119145709.6735-1-javiermv@gmail.com>
In-Reply-To: <20261119145709.6735-1-javiermv@gmail.com>
From: Javier MV <javiermv@gmail.com>
Date: Mon, 30 Nov 2026 09:07:55 -0300
X-Gm-Features: Aa3M54qbsmtqPxUgEVPl4Gb157ilH3WGd_jjPwn8jxv-miFArXNTD4_ZbTpspWI
Message-ID: <CAG6q6aVe7=t0NPckgsq4UuvxXzHejyxKHu0m0Cw5pkZAoKLXzg@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] drm/i915/guc: Fix requests of a banned context
 never completing
To: intel-gfx@lists.freedesktop.org
Cc: Javier MV <javiermv@duck.com>, jani.nikula@linux.intel.com, 
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com, tursulin@ursulin.net, 
 matthew.brost@intel.com, daniele.ceraolospurio@intel.com, 
 umesh.nerlige.ramappa@intel.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Gentle ping on this series. It still applies unchanged to drm-tip. The
Patchwork CI run only failed the sender allowlist check, so the series
hasn't been tested yet. Could someone trigger a CI run?

Thanks,
--
Javier MV
