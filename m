Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBD4606A339
	for <intel-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p09hglIC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0055C10F060;
	Mon, 30 Nov 2026 13:59:17 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A45310E459
 for <intel-gfx@lists.freedesktop.org>; Thu, 26 Nov 2026 23:17:21 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo59510255ad.3
 for <intel-gfx@lists.freedesktop.org>; Thu, 26 Nov 2026 15:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795735041; x=1796339841; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sELqHiChtNn7m4IH7Gf25iIdBWe6nyu+Z7VJekXziME=;
 b=p09hglIC0VBaubeqOvy4V+IvBuODtu4SDg2YM/xPa7p0TNfhtyFCi38WowVssgAfGG
 flbDm7FpOxAd7DoZh68kwyiVvSB/v3ds9m5fosIxF9nnixbGGn/LyYHatVYddlhOTE26
 GmqXFq4g86egCrh7eWjGGjQybVGMXN/hLpnTzsR8oGa55q9OWH/YdqGcWWt9XNMNHC2s
 8gfACcn5P8wqRsTflKTDaRGF1Vt5H6kjFOYczZyosvoTClRpxCpv0vjeGIxRpSTUgDWd
 45p1Iqo9kuECX825SRMv7eVU26gWFSE4sY0AxPfk3eXhoXMpgZPUfa7/zohERfj9/dHS
 Oe3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795735041; x=1796339841;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sELqHiChtNn7m4IH7Gf25iIdBWe6nyu+Z7VJekXziME=;
 b=o6bYyCkRPweehBDW2Kv/J5s8+LUvwQym3ffKox2m/FtLQtZis5aqm9oB2k1ZiLPyU6
 vPncAreN9mFwb7duAsUo97E6RaLwasZ+7xZRrqwPPsIOrbSL0D86IQsN+Vx7FBQ2LGHp
 Zuu1pU+uCLjn31uOEiXwMTVi4HFXI1V3ySnO6hgMHl12k9ns5BF7MlO7Y9Rb7r8FH50x
 ZbaqTJODWFo057YxonyxGXJGi66vHAqr3xezpcQdG3NRU7JUIMMCQ2KUp8484JokBXYN
 R5f5phhqG6qxCIfNcblShxX9TfA+Q66yQhl3EB52Ty1Wv/lEMt8R99ipOHI4ZRSfCHWH
 cjYA==
X-Forwarded-Encrypted: i=1;
 AL+hErEts0EHcA6A25RhoUPrLYnDoKJS82ASt4fykKMavEewh6GSqKUIxjnb3XUX2CL+QsPxBvyC0hTEOeU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+hXO2HJve0y/joekkcCOEjGlqbZg6stU8KgkKjYg5Q6iA82LnR
 7+gguE0cwnmhzs7smXiiLq/KyZNtAYRFTO0pZKM2HKbUybFFO4EAMvfh
X-Gm-Gg: AZFdTZcujAx0ZbOENcoI/m3ZSOWIT6CZy3Dhk1RyjeH8c3kU1/p9OcN0YPPuq9teA73
 xJuejW8cT+FPp2xhNmDzw0jWlZkCSmX32V9FteF4H6LXLCLjeBGV+xuHg50IXksQprdEW1S2d0L
 iXrRl9boaMZEXCqsLXnGrYgW/Im8MFEHyL1L1f3OQ9npjVsFlkkS/rnGcuLF0xCWzoyra876qHz
 8SUCgN+cYlPBIqTjJEtDaDSP51G7S/VuvQbEKdejSyjTImNGnvgIZhGjmtyTJkdMycwkuHpjcEk
 UsXf9oplVXGqzQNn1JW/0V3THIDQFlnwAgV/NnCOatSMx5gW0/ru7ztnhx/6mQ4lxc91JuRonyI
 rLYLF3u7ORFh1x1Z7WvkNRu5d+KKgmXTqJOw4WnEfN+L+yO3My6zJ3LsK25ASOxyt9P1gxvPo7V
 0bxmIi57iRFABUSa3dh8lZkovsx2W3SjPxDQnkPYHWNitj6KYeOugD39zJHVzPv+OaJxRKB5MPR
 AvjVe0p+hJNF0ivkSqXhCIICe1xnM1KTgLTyoF1+hOYd+UKDihpQub35DlZl0kKH/mwKNYcNC9K
 DBh6JhBtGqnAeKMzRn9NKn/T8vHU+BYOeBBEC/JXMAMjNF6e3A==
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id
 d9443c01a7336-2f03f1a1aaemr232395345ad.28.1795735040782; 
 Thu, 26 Nov 2026 15:17:20 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f1276c5sm114418555ad.67.2026.11.26.15.17.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Nov 2026 15:17:20 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] drm/i915/selftests: add missing newlines to SLPC errors
Date: Thu, 26 Nov 2026 17:17:18 -0600
Message-ID: <20261126231718.65690-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Terminate SLPC selftest error messages with newline characters
to ensure they are properly formatted in the kernel log.

No functional changes.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 drivers/gpu/drm/i915/gt/selftest_slpc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/selftest_slpc.c b/drivers/gpu/drm/i915/gt/selftest_slpc.c
index c3c918248989..083e472b2338 100644
--- a/drivers/gpu/drm/i915/gt/selftest_slpc.c
+++ b/drivers/gpu/drm/i915/gt/selftest_slpc.c
@@ -57,13 +57,13 @@ static int slpc_set_freq(struct intel_gt *gt, u32 freq)
 
 	err = slpc_set_max_freq(slpc, freq);
 	if (err) {
-		pr_err("Unable to update max freq");
+		pr_err("Unable to update max freq\n");
 		return err;
 	}
 
 	err = slpc_set_min_freq(slpc, freq);
 	if (err) {
-		pr_err("Unable to update min freq");
+		pr_err("Unable to update min freq\n");
 		return err;
 	}
 
@@ -76,19 +76,19 @@ static int slpc_restore_freq(struct intel_guc_slpc *slpc, u32 min, u32 max)
 
 	err = slpc_set_max_freq(slpc, max);
 	if (err) {
-		pr_err("Unable to restore max freq");
+		pr_err("Unable to restore max freq\n");
 		return err;
 	}
 
 	err = slpc_set_min_freq(slpc, min);
 	if (err) {
-		pr_err("Unable to restore min freq");
+		pr_err("Unable to restore min freq\n");
 		return err;
 	}
 
 	err = intel_guc_slpc_set_ignore_eff_freq(slpc, false);
 	if (err) {
-		pr_err("Unable to restore efficient freq");
+		pr_err("Unable to restore efficient freq\n");
 		return err;
 	}
 
@@ -313,7 +313,7 @@ static int run_test(struct intel_gt *gt, int test_type)
 	 */
 	err = slpc_set_min_freq(slpc, slpc->min_freq);
 	if (err) {
-		pr_err("Unable to update min freq!");
+		pr_err("Unable to update min freq!\n");
 		return err;
 	}
 
@@ -322,7 +322,7 @@ static int run_test(struct intel_gt *gt, int test_type)
 	 */
 	err = intel_guc_slpc_set_ignore_eff_freq(slpc, true);
 	if (err) {
-		pr_err("Unable to turn off efficient freq!");
+		pr_err("Unable to turn off efficient freq!\n");
 		return err;
 	}
 
-- 
2.56.1

