Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F593606A689
	for <intel-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 14:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=insanityinside.net header.i=@insanityinside.net header.a=rsa-sha256 header.s=google header.b=e6bIbOn8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B50310E100;
	Wed, 30 Dec 2026 14:00:01 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C57D510E100
 for <intel-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 13:59:54 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so66831785e9.1
 for <intel-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 05:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=insanityinside.net; s=google; t=1798639193; x=1799243993;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/kVRhsZYrpBflQ+AugHyq46gNLNBBYWRb/pYwBsl9O4=;
 b=e6bIbOn8gsy55mlCMoiYzyERhE1EtfV7oYxqYKG+whqnNSqw8K4NhQ2/LSDB62ghCG
 uSw7a+SwOLmwbP/RcalEw31E+y++/ae4gtDRKtXw+rVrI882SzUotLBYS+vJbX4HzqLm
 QXkE4Hn+UiKJMlpoMe9aT14ZGVejWhVJF1clk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798639193; x=1799243993;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/kVRhsZYrpBflQ+AugHyq46gNLNBBYWRb/pYwBsl9O4=;
 b=bL7PtX7HnIOSHlI2YAY/M30MiSNp3WVBhr4X2jgEKjhBzvn33K6UFTwlsVHUYdYYoG
 BCri2BuUWAG70zLKt2X8KTvrdHo9Pw7CYBV/bVgsEUaB6Fto2J5TQVIPdQv7aH1Eylx+
 +ZGPPxDIhjT7pTJ+sbeOoR1oK8m57EGo4lSV2Dl3Ghvbf5KaIlEnatJkwQETKkBOdJhD
 lty6bkLaO16HPQqO/z7BTpAINxec7Z5m0s1N65AbrAswiGqIAMzTzEf8WNWPkjCj5bSl
 UU2RIlls8MqrvbGYCRQVvQHigK4DZn/As6CKGtjydW7d6MN1OojCgFHyS3zJ6CwUvfGz
 rUag==
X-Gm-Message-State: AB4q+uEC0KviPHnK5MPE4mhd/Ox75ZfSqb/TmPYYGC2y+zTvdBSH/J+z
 HmwEMZnodxrrtnscy1dQdq00fkFZWL17eTEQQLnxJ4XBQ6ifi5e7dywLsP7tcUoZgfI3ZMYgtIm
 RHT5r6UxVIg==
X-Gm-Gg: AZFdTZdvH9GyzsUHwdDXiGvlRkkskvDwIOzyOb5xFu1zEr2an8ge7e71x7fwipJXmXt
 NHk2SZKByARnc5lvlCB/sHuBvUKebvGA3yGmRBfbSIwwtsFg4wzida9z9EhaGfhDI4kdm22lCSX
 Tr3J1DENRrMnQLCk0Kl9v83Vu1qm+PV4XXM/ixqLz8uqp/0heTABd3cavi5/N+CpyJ8Cc/Ql7w0
 ShRMt8PxPIgXAto3tpzCZp7erqeZiEixSiC/eQyvVu9Mqx8615b154TKkzZkf+0Vh9+3i5mom7G
 t+B7VTGuwhKcm5p96dIwGpqhwMMMYzxBTGe3zYXXNkv0KSZ9i9jr5S+B0wiITWEuWJ7Af9lE1GR
 GLMWKXFxFjEACvy1TvJqyQXHesR9Htdi+hYC6NCM+MOSE18uwebawBkkx7zzUzFReBoffyfA3eq
 oiC4vd5yEYUviQslUOqSWYI6IdZ03mTb6g3AW9UWqlN5G3M2/wRjyVmP7nn9VGo2DCavqXwJPxX
 l6P68i87SHbjKbdoCkZs29WuHUN1QeC4ts57NYQH4iy7LCtE5ptkYVNco7a+b2a6PW8HexG64mx
 8Gu1HDACQT3gLuWQyXSSGs+oi5fuIvwAVpvQR8zFae5oZ3mfhik0+NH8Ikhy6yA/mF5QWmtVJLc
 gq1UCJnF3
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id
 5b1f17b1804b1-4bde32d2e4bmr328444085e9.32.1798639192621; 
 Wed, 30 Dec 2026 05:59:52 -0800 (PST)
Received: from RICK-LEGION.ricknet ([63.135.75.51])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102afe0sm735148545e9.6.2026.12.30.05.59.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:59:52 -0800 (PST)
From: Richard Aspden <rick@insanityinside.net>
To: intel-gfx@lists.freedesktop.org
Cc: joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com, ville.syrjala@linux.intel.com,
 andi.shyti@linux.intel.com
Subject: [PATCH v2] drm/i915/rps: Keep CPUs out of deep C-states while CHV GT
 is unparked
Date: Wed, 30 Dec 2026 13:59:48 +0000
Message-ID: <20261230135949.21780-1-rick@insanityinside.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227133311.10705-1-rick@insanityinside.net>
References: <20261227133311.10705-1-rick@insanityinside.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Braswell/Cherryview the system hard-hangs during GPU activity when
the CPU cores are allowed into C6S or deeper. The hang is total: no
oops, the NMI watchdog stays silent, netconsole output stops, and only
a power cycle recovers the machine. Long-standing reports of random
freezes on these SoCs, commonly worked around with
intel_idle.max_cstate=1 (or =2), match this.

On a Toshiba Satellite L50-C (Pentium N3700, Insyde BIOS 5.40,
2016-03-28) the hang reproduces within minutes with full-screen video
playback, on the Ubuntu 7.0 and 7.3 OEM kernels and on drm-tip.

Testing showed:
 - Hangs need both GT frequency/voltage changes with RC6 enabled and
   CPUs allowed into C6S or C7. Pinning the GT frequency, blocking RC6,
   or disabling C6S/C7/C7S while keeping C1/C6N each prevents them.
 - Applying the VLV-only CPU QoS workaround in __vlv_punit_get() to CHV
   reduces the hang rate ~50x but does not eliminate it, as the Punit
   also commits GT frequency/voltage changes by itself on GT wake.
 - Holding a CPU latency limit while the GT is unparked has no effect
   unless the CPUs are also kicked synchronously: the QoS update wakes
   idle cores but does not wait for them to leave C6S/C7.

Hold a 150us CPU latency QoS request (permitting C1/C6N, excluding C6S
and deeper per the intel_idle CHT table) from GT unpark until after the
idle frequency request at park, and kick all CPUs synchronously when
applying it. The request is added at early RPS init and removed at GT
late release, so it also covers probe and teardown.

Hang rate with full-screen video playback, all C-states enabled, on
drm-tip (v7.4) with the Ubuntu 7.0 config:
  without patch: 8 hangs in 1.0 hours (8/hour, 95% CI 4-16)
  with patch:    0 hangs in 12.0 hours (95% upper bound 0.31/hour)
An earlier version with the same hold while the GT is active ran 0
hangs in 16.7 hours on drm-tip, and 0 in 17.5 hours on Ubuntu
7.0.0-48 against 27/hour without it. No measurable change in package
power at idle or under load (RAPL).

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18138
Signed-off-by: Richard Aspden <rick@insanityinside.net>
---

Notes:
    v2:
     - Add/remove the QoS request in intel_rps_init_early()/new
       intel_rps_fini() instead of driver register/unregister, so it covers
       probe, teardown and probe unwind (Sashiko)
     - Take the hold on every unpark regardless of RPS enable state, and
       release it only on park, covering S3/hibernate resume (Sashiko)
     - Use kick_all_cpus_sync(), and correct the wake-up comment (Sashiko)
     - No GENFREQSTATUS wait before the release in park: tested earlier, the
       Punit acked in 50-190us, with no hangs either way
    
    v1: https://lore.kernel.org/intel-gfx/20261227133311.10705-1-rick@insanityinside.net/
    
    Testing (v2, on drm-tip 4b9c67380a72, Ubuntu config):
     - Soak: 0 hangs in 12.0 h (3 h GT pinned at 700 MHz, 9 h default
       limits); an unpatched control on the same tree hung as expected.
     - S3 suspend/resume cycles, straight into video: no issues.
     - CPU idle residency: C6S/C7 suppressed while the GT is busy, all
       states including C7S resume immediately once it parks, so the hold
       is not leaked. The 150us request shows in the pm_qos_update_request
       tracepoint after an i915 unbind/rebind.
     - Debug build (PROVE_LOCKING, DEBUG_ATOMIC_SLEEP, DEBUG_PREEMPT,
       PROVE_RCU, DEBUG_PAGEALLOC, DRM_I915_DEBUG incl. DEBUG_WAKEREF and
       DEBUG_RUNTIME_PM; booted preempt=full): video, three S3
       suspend/resume cycles, i915 unbind/rebind and module reload, and
       the live_rps_clock_interval selftest, with no warnings. After rebind
       the backlight has to be set again by hand, with or without the patch.
     - checkpatch --strict, W=1 and sparse: no new warnings; builds with
       CONFIG_SMP=n.
     - v1 soak results (drm-tip and Ubuntu 7.0) are in the linked issue.
    
    Not covered by the hold: intel_rc6_unpark() writes RC6 control and
    gt_sanitize() takes forcewake before it is taken. Neither requests a GT
    frequency change, and neither showed up in testing.
    
    Tool use: most of this patch, including the code and the commit message, was
    drafted by an LLM (Claude) over a long interactive session, as were the test
    harness and most of the experiment design. I directed the investigation, ran
    every test on the hardware and fed back the results, reviewed the code, and
    decided what went into the final version. I understand the change and take
    responsibility for it.
    
    Not tested: Cherry Trail (also matched by IS_CHERRYVIEW()), and
    Braswell machines with newer Punit firmware.
    
    Applies unchanged to the base-commit below.

 drivers/gpu/drm/i915/gt/intel_gt.c        |  1 +
 drivers/gpu/drm/i915/gt/intel_rps.c       | 57 +++++++++++++++++++++--
 drivers/gpu/drm/i915/gt/intel_rps.h       |  1 +
 drivers/gpu/drm/i915/gt/intel_rps_types.h |  7 +++
 4 files changed, 63 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_gt.c b/drivers/gpu/drm/i915/gt/intel_gt.c
index 2f0e1cb5578c..62b034a061bb 100644
--- a/drivers/gpu/drm/i915/gt/intel_gt.c
+++ b/drivers/gpu/drm/i915/gt/intel_gt.c
@@ -842,6 +842,7 @@ void intel_gt_driver_late_release_all(struct drm_i915_private *i915)
 	rcu_barrier();
 
 	for_each_gt(gt, i915, id) {
+		intel_rps_fini(&gt->rps);
 		intel_uc_driver_late_release(&gt->uc);
 		intel_gt_fini_requests(gt);
 		intel_gt_fini_reset(gt);
diff --git a/drivers/gpu/drm/i915/gt/intel_rps.c b/drivers/gpu/drm/i915/gt/intel_rps.c
index 0f9b4f1dd3cb..7254fee9ea50 100644
--- a/drivers/gpu/drm/i915/gt/intel_rps.c
+++ b/drivers/gpu/drm/i915/gt/intel_rps.c
@@ -3,6 +3,7 @@
  * Copyright © 2019 Intel Corporation
  */
 
+#include <linux/smp.h>
 #include <linux/string_helpers.h>
 
 #include <drm/intel/display_parent_interface.h>
@@ -863,8 +864,44 @@ static int rps_set(struct intel_rps *rps, u8 val, bool update)
 	return 0;
 }
 
+/*
+ * On CHV, CPU cores entering or leaving C6S or deeper while the Punit
+ * changes GT frequency/voltage (including changes it commits itself as
+ * the GT wakes from RC6) have been observed to hard-hang the SoC. Limit
+ * the CPUs to C1/C6N while the GT is unparked, whether or not RPS is
+ * enabled. The request only exists on CHV, so the helpers below check it
+ * is active. See also __vlv_punit_get().
+ */
+#define CHV_GT_ACTIVE_CPU_LATENCY_US 150
+
+static void chv_cpu_qos_hold(struct intel_rps *rps)
+{
+	if (!cpu_latency_qos_request_active(&rps->chv_cpu_qos))
+		return;
+
+	cpu_latency_qos_update_request(&rps->chv_cpu_qos,
+				       CHV_GT_ACTIVE_CPU_LATENCY_US);
+
+	/*
+	 * The QoS core wakes idle CPUs when the limit changes, but does not
+	 * wait for them. Per the intel_idle CHT table, leaving C6S or deeper
+	 * can take 200us or more, so without a synchronous kick the caller
+	 * could write to the Punit while CPUs are still on their way out.
+	 */
+	kick_all_cpus_sync();
+}
+
+static void chv_cpu_qos_release(struct intel_rps *rps)
+{
+	if (cpu_latency_qos_request_active(&rps->chv_cpu_qos))
+		cpu_latency_qos_update_request(&rps->chv_cpu_qos,
+					       PM_QOS_DEFAULT_VALUE);
+}
+
 void intel_rps_unpark(struct intel_rps *rps)
 {
+	chv_cpu_qos_hold(rps);
+
 	if (!intel_rps_is_enabled(rps))
 		return;
 
@@ -899,10 +936,10 @@ void intel_rps_park(struct intel_rps *rps)
 	int adj;
 
 	if (!intel_rps_is_enabled(rps))
-		return;
+		goto out_release_qos;
 
 	if (!intel_rps_clear_active(rps))
-		return;
+		goto out_release_qos;
 
 	if (intel_rps_uses_timer(rps))
 		rps_stop_timer(rps);
@@ -910,7 +947,7 @@ void intel_rps_park(struct intel_rps *rps)
 		rps_disable_interrupts(rps);
 
 	if (rps->last_freq <= rps->idle_freq)
-		return;
+		goto out_release_qos;
 
 	/*
 	 * The punit delays the write of the frequency and voltage until it
@@ -952,6 +989,9 @@ void intel_rps_park(struct intel_rps *rps)
 	}
 
 	GT_TRACE(rps_to_gt(rps), "park:%x\n", rps->cur_freq);
+
+out_release_qos:
+	chv_cpu_qos_release(rps);
 }
 
 u32 intel_rps_get_boost_frequency(struct intel_rps *rps)
@@ -1999,6 +2039,17 @@ void intel_rps_init_early(struct intel_rps *rps)
 	timer_setup(&rps->timer, rps_timer, 0);
 
 	atomic_set(&rps->num_waiters, 0);
+
+	/* Must exist before the GT can first be unparked */
+	if (IS_CHERRYVIEW(rps_to_i915(rps)))
+		cpu_latency_qos_add_request(&rps->chv_cpu_qos, PM_QOS_DEFAULT_VALUE);
+}
+
+void intel_rps_fini(struct intel_rps *rps)
+{
+	/* Pairs with intel_rps_init_early(), the GT can no longer be unparked */
+	if (cpu_latency_qos_request_active(&rps->chv_cpu_qos))
+		cpu_latency_qos_remove_request(&rps->chv_cpu_qos);
 }
 
 void intel_rps_init(struct intel_rps *rps)
diff --git a/drivers/gpu/drm/i915/gt/intel_rps.h b/drivers/gpu/drm/i915/gt/intel_rps.h
index 5dbcebd7d4a5..d4163b8ec233 100644
--- a/drivers/gpu/drm/i915/gt/intel_rps.h
+++ b/drivers/gpu/drm/i915/gt/intel_rps.h
@@ -17,6 +17,7 @@ struct drm_printer;
 
 void intel_rps_init_early(struct intel_rps *rps);
 void intel_rps_init(struct intel_rps *rps);
+void intel_rps_fini(struct intel_rps *rps);
 void intel_rps_sanitize(struct intel_rps *rps);
 
 void intel_rps_driver_register(struct intel_rps *rps);
diff --git a/drivers/gpu/drm/i915/gt/intel_rps_types.h b/drivers/gpu/drm/i915/gt/intel_rps_types.h
index ece445109305..80293e8d1d73 100644
--- a/drivers/gpu/drm/i915/gt/intel_rps_types.h
+++ b/drivers/gpu/drm/i915/gt/intel_rps_types.h
@@ -9,6 +9,7 @@
 #include <linux/atomic.h>
 #include <linux/ktime.h>
 #include <linux/mutex.h>
+#include <linux/pm_qos.h>
 #include <linux/types.h>
 #include <linux/workqueue.h>
 
@@ -94,6 +95,12 @@ struct intel_rps {
 	u8 rp0_freq;		/* Non-overclocked max frequency. */
 	u16 gpll_ref_freq;	/* vlv/chv GPLL reference frequency */
 
+	/*
+	 * CHV: CPU latency request held while the GT is unparked, keeping the
+	 * CPUs out of C6S and deeper while the Punit changes GT frequency/voltage.
+	 */
+	struct pm_qos_request chv_cpu_qos;
+
 	int last_adj;
 
 	struct {

base-commit: 08cb4d33168dce9d07adbd8244fada307b770585
-- 
2.53.0

