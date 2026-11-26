Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6579606A339
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjygbcGP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 005B610F089;
	Mon, 30 Nov 2026 13:59:18 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81F8510EA76
 for <intel-gfx@lists.freedesktop.org>; Thu, 26 Nov 2026 06:08:26 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so2214551a91.1
 for <intel-gfx@lists.freedesktop.org>; Wed, 25 Nov 2026 22:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795673306; x=1796278106; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2yyDoeUfOAGstlBUWiMGIeqYp1mC1ESfIoYKc0SeXTw=;
 b=yjygbcGPPm9Y4y3XRhKEjrd69DwNnq8dVS/XqHHum6AQCRkSA2rEZR3AuAefjnmKoo
 duaeYc7yiR7zbpD4oY3X9CuMBDr9LJFfyUFJdajW2qWoWP9Tqy5OIaVdmpTYuvyPtAls
 91bqYXH7NUI3AOCuH20ULHFhF8N6iymAZToqORCs+8cXX6GcM5+KQ5cOO/Cushay+G2u
 4kX65vlbF1406C4h+ylxr5BSGL+Ta4xGQH/nowe2tXFJ/K3JGS//wOl+H0fAZ6fymbNw
 DsEbVHJoBGvkzJZjuOPEjHLU545DnVKem1BQioP7ubT45TEtzLG1gki8fsO3yZjp41wI
 GOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795673306; x=1796278106;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2yyDoeUfOAGstlBUWiMGIeqYp1mC1ESfIoYKc0SeXTw=;
 b=PzukpBW+IPMhB5hmbxYL2+moPz46num6IAfPuEnhnskRQH8ubyLMLkiDwIIAWCGSDt
 xHZnnrdUCfrRoDTlddeCo4DCNmM0IlgXDRVc9Jnte22xdQy8WRJRr7b9sRqzYnboiSuW
 130knC8LFnSY5pBgLzLcntLLXNK9HOGZa7al/kDArvjOQ/K24uuf/1Qu/bzYqlQqmxvV
 vY132amIEIPyY9kyciXsuXQwmuiFLLfTJAVTIgOnORscBHsQ7+xWcaCAcXJTzqpo9ric
 PW3ryLou1A1+O14R2JlwJBBxg99HxGWdbUx6gN+ArXDg373UR66JFzIN0HhlTgPn2Aee
 Fd8Q==
X-Gm-Message-State: APuU4Z/JbHbwq4Zi7c887VqKXPqM8bKPWlYGLsy/OonOQvJ5WGQpoSiV
 aBWY+c6pTGharrgd75xrNDWv1xMk3PQlJxdN6m5uQOmP0O7aREntIe0O
X-Gm-Gg: AZFdTZfw/77Rhqf/pvSHsEF2/q6Q/eGP/vfsP1l3wR5AT516ujYwDmR06NmoBsqjowx
 k7KC0ZYZSJCr/6L6ruIGVDA86SmPSwm9+1louIqrVlBvLzbVTR5RAALL35qNudN57FejYogxw6W
 wXzUTVCAaum2qa/vcJ0w1t/yrNeLEkPzJU4/YNcOr7xaHTP3RsIsSdXZPzuPkQGGQ5kPhN4H8Br
 iRt8QftbxLd+WYoUeC+XQcnE3V+SPiBZit0dEC3BGU55Ebo7yZzf9LeVm9YXrvJsovoAgc3vCak
 qpBArV+ll3CJ/vBVy7omMT6Q4nKc9DnaHg8Tj9I4i1o8++sOqa44/y1losBxE0TnA8Forxd7do4
 YHPmVKXf7RqKcYbJ8pMQIMIkImtOnxs6UX8TqUut+e8EVcD0FPmZhdPABFbwnTzq314uORBn35x
 ZvXEBqeKLYAWblPizuVRstMznglQoVh9QokChx7JK/ECGx8mNI5JBl74trjWr7GLgnbeHFxDAC9
 lhEiQVz6ev2gIfuGtHNaFjHWCTOuPzD1VkMmccU9D/dzqm87tDhUhKt6F500l4SfUAEWhXuFXR4
 QzCKZq5A2eReUCc1YfLfr/queC6Exwim3bZ+VxP8dizYF/U2bL7JTBOE8kmr190R2o39A2vMnSi
 MR8lrP0t07Vglv0jsRYf4aIRe852qJzEhYuHJ7bjLn0o/54ghMrkVacRwCf2WLAHNFCJKs/myYq
 eK0WbI5NCb/Zyi3LRcexGyJ+m270Vmdabo0VXgkEEysg==
X-Received: by 2002:a17:90b:2ecb:b0:3ac:8446:c1a5 with SMTP id
 98e67ed59e1d1-3b41c988620mr17565188a91.48.1795673305926; 
 Wed, 25 Nov 2026 22:08:25 -0800 (PST)
Received: from LAPTOP-3B99V33A
 (ec2-3-38-183-164.ap-northeast-2.compute.amazonaws.com. [3.38.183.164])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad92c07sm31324076a91.13.2026.11.25.22.08.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Nov 2026 22:08:25 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)"
 <luob87709@gmail.com>
To: jani.nikula@linux.intel.com,
	rodrigo.vivi@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/i915/display: hold frontbuffer ref across dirtyfb fence
 callback
Date: Thu, 26 Nov 2026 14:08:18 +0800
Message-ID: <20261126060818.1654-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:58:59 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_user_framebuffer_dirty() stores the raw intel_frontbuffer pointer
in frontbuffer_fence_cb without taking a frontbuffer reference. If the
framebuffer is destroyed and its owner frontbuffer reference is dropped
before the reservation dma_fence signals,
intel_user_framebuffer_fence_wake() passes a freed intel_frontbuffer
pointer to intel_frontbuffer_queue_flush(), causing a use-after-free.

Take a frontbuffer reference via intel_parent_frontbuffer_ref() before
registering the fence callback, and release it via
intel_parent_frontbuffer_put() in intel_user_framebuffer_fence_wake()
after queuing the flush.

Fixes: 1bb2af547a4b ("drm/i915: Handle dma fences in dirtyfb callback")
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Found by code inspection. Compile-tested on x86_64 with W=1 and KASAN
for both i915 (drivers/gpu/drm/i915/display/intel_fb.o) and xe
(drivers/gpu/drm/xe/i915-display/intel_fb.o); not runtime-tested on
Intel display hardware.

 drivers/gpu/drm/i915/display/intel_fb.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_fb.c b/drivers/gpu/drm/i915/display/intel_fb.c
index 9d71f59..3bbbedc 100644
--- a/drivers/gpu/drm/i915/display/intel_fb.c
+++ b/drivers/gpu/drm/i915/display/intel_fb.c
@@ -2148,8 +2148,10 @@ static void intel_user_framebuffer_fence_wake(struct dma_fence *dma,
 					      struct dma_fence_cb *data)
 {
 	struct frontbuffer_fence_cb *cb = container_of(data, typeof(*cb), base);
+	struct intel_frontbuffer *front = cb->front;
 
-	intel_frontbuffer_queue_flush(cb->front);
+	intel_frontbuffer_queue_flush(front);
+	intel_parent_frontbuffer_put(front->display, front);
 	kfree(cb);
 	dma_fence_put(dma);
 }
@@ -2160,6 +2162,7 @@ static int intel_user_framebuffer_dirty(struct drm_framebuffer *fb,
 					struct drm_clip_rect *clips,
 					unsigned int num_clips)
 {
+	struct intel_display *display = to_intel_display(fb->dev);
 	struct drm_gem_object *obj = intel_fb_bo(fb);
 	struct intel_frontbuffer *front = to_intel_frontbuffer(fb);
 	struct dma_fence *fence;
@@ -2185,6 +2188,7 @@ static int intel_user_framebuffer_dirty(struct drm_framebuffer *fb,
 	}
 
 	cb->front = front;
+	intel_parent_frontbuffer_ref(display, front);
 
 	intel_frontbuffer_invalidate(front, ORIGIN_DIRTYFB);
 
-- 
2.43.0

