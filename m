Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB433606A32F
	for <intel-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=HNmayltE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C31410E7A5;
	Sun, 13 Dec 2026 17:33:25 +0000 (UTC)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12EDD10E6EF
 for <intel-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 03:23:46 +0000 (UTC)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8e647b688a3so960564b3a.0
 for <intel-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=markrose.ca; s=google; t=1797132225; x=1797737025; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d9574ajJUtm8DQtABCw1ESeRSWJ2aztASLkP9eVtDag=;
 b=HNmayltEGB8Zj52g8TAZPizBNcGjvDU/xXTuRSEQ6Q5bDALRbfcQl+69NqYVzt7p9R
 JMqfAPbmjORoSaZzEYMEtn+BXM6Pla2qf6zeyJ0S3jIaJtlCn7gYb8h/ct4DEL4hR5xz
 E+JgOWsslHqabW0NXJnCk0iLavG6H+a+BbAHU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797132225; x=1797737025;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d9574ajJUtm8DQtABCw1ESeRSWJ2aztASLkP9eVtDag=;
 b=ck75huTL6zWjq2y1jLK4KZOgORWXrpO++IcwfdJbhHEmrO6UKvKz6ij2loPwRgGTAK
 yAXivzvGJ8/OpHD+k5pTPltju+L7hyEQj9gpfV/8Dz2CdQziwPJ7AG2/6SKQj5IeC83R
 iTYCyhV65E92BExAI3i8JD67wxUWoPOBjZxmbB+uEV7K9ykhV8muAGrJvDRKMZorkwJa
 hs297/JRSIdeulWbs//q46Sw8nQFY9wYJoiurMSlYl5sy+ZgSb2E9VfeVamqY90Qe+Xu
 gO9gx49Ddft4ghbfjB06IsRtdv9pPabe5Hnj7qPVsRBXx/0KAvDSRrP12RqTQl9f2gzs
 Vkfw==
X-Gm-Message-State: AB4q+uEbMSby0/XXXWI1a7GVF+UAZgLL4jJ9bh+oG65Mg0e70FV4EBX6
 9ABEIA9kcGS/DYeUX9V/fTSYfYvz1z20l8acjLsA5jsBK3YaOH2zRO3QJx9v6U4vGMk=
X-Gm-Gg: AZFdTZc/QhorsgI7MS2b7ynpUaWcBo7m16CvpN6dEoYOE4usPFNtkX1GNtj68NDWaaX
 YlcEhYF/yH6o6gLrEWFn90v6mBjuWK9ukw3liFP2mCUr0F8V+xHrAAdNpBzonmYA7JUcv46phXQ
 2N9ZE/8P0a7eOycWIolEkjOOlu2u9H44ICQ7833WzyBfgZtmx++gZVvMSE1OkVC2AyuZ0qIdYb8
 oBgOFVMf+iedOVGxNx5BXKoLiuzx5a/f5fHOHG3iPq0Al1kfUmhpecKOXt25VNH4kx4ayg2IS40
 r5TLwyGsH4FNV6XcRlkncJyhjzFfWslG6cKMZRtWMpfq5e+7tDGikyMosp46U6NpNm8Ofqsv8TB
 Ztq8ci+gkIy/gvLnzx8x+CEzjDOcr1lg6dWFg2TfyV4uKkGOUmcvtIL6vILlMGrQNz97jCvQ7Ja
 R/GE1GZqt7PDNfmiv2sYNL0PjL6nZDmCmP1XhSHv3JMb4By7hm2aEl9wNbTrhbu82BqbHYuWcdm
 AWuYeGk7SpmowBzzcj1la+5YsBZLf/8RLX6iqKirojjPNfMKrkqs2Qdd+ah20kNdmzL+PufQwwp
 XgN26DSBXfMdsrSbRK/ehrva+wt3uRua8EOwh6qdn2fYlLQcVL0lFVE=
X-Received: by 2002:a17:90b:17cb:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3b8dd8d3c47mr1981371a91.41.1797132225442; 
 Sat, 12 Dec 2026 19:23:45 -0800 (PST)
Received: from mark-precision7750.localdomain ([44.32.181.45])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf05b3edsm10210194a91.7.2026.12.12.19.23.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 19:23:44 -0800 (PST)
From: Mark Rose <markrose@markrose.ca>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maarten Lankhorst <dev@lankhorst.se>
Subject: Re: [PATCH 1/4] drm/i915/display: stop using the configurable fence
 timeout
Date: Sat, 12 Dec 2026 21:23:43 -0600
Message-ID: <20261213032343.9789-1-markrose@markrose.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1880e49c9270049d5dfd944a1cbf712d664d02aa.1789069102.git.jani.nikula@intel.com>
References: <1880e49c9270049d5dfd944a1cbf712d664d02aa.1789069102.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 13 Dec 2026 17:33:15 +0000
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jani,

Since this went into v7.4-rc1, intel_atomic_commit_fence_wait() waits
for each plane fence with dma_fence_wait(fence, false), and nothing else
bounds that wait. The full wedge on display reset from 3aef9c94c02b
signals every i915 fence, but it can't signal a fence from another
driver: with a PRIME/dma-buf framebuffer whose exporter never signals,
the commit now waits forever. In 7.3 it went ahead after
i915_fence_timeout(), whose Kconfig entry describes it as the "Timeout
for unsignaled foreign fences".

The wait is in commit_tail, uninterruptible. A stuck flip freezes that
CRTC. A stuck nonblocking modeset holds the ordered i915_modeset
workqueue, and every later blocking modeset waits for it in
flush_workqueue(), including the one from drm_atomic_helper_suspend(),
so suspend hangs too.

I see the aim is to match xe, which runs this same code and has always
waited without a limit, so xe has the same exposure, and
drm_atomic_helper_wait_for_fences() doesn't bound the wait either. Was
that intended for foreign fences? If not, the options I see are to keep
a timeout for foreign fences in both drivers, to time out and wedge, or
to make the wait interruptible so the commit can be abandoned. I'm happy
to test a patch on a Comet Lake laptop.

Thanks,
Mark

---
This was found by an AI-assisted review (Claude) of the i915 driver,
from the code; I have not reproduced a stuck fence on hardware yet.
