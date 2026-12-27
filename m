Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7E5606A31A
	for <intel-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 13:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=insanityinside.net header.i=@insanityinside.net header.a=rsa-sha256 header.s=google header.b=VOq1vsMa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E89E810E00B;
	Sun, 27 Dec 2026 13:33:23 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74FAA10E00B
 for <intel-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 13:33:17 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso41164585e9.3
 for <intel-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 05:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=insanityinside.net; s=google; t=1798378396; x=1798983196;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3wRB5A5UqIAUDfPhnFQI7Tpqc5YTMEiqYSjzprG3ppI=;
 b=VOq1vsMaCMyMUjB7PFx8WwQFJ19U4Owoo37Ror8ozRe/R6ouwsydAmlftlSFTYCmly
 XgactFCZvRqHi+w5KXqXwXbHUdvZwz+aSk2AGJuBpbY+Cr9dIb5g35ni6wCHVpbdXDGv
 IgQbsaStkGwPqA562iIMVDGJ+twI+zJqjjesM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798378396; x=1798983196;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3wRB5A5UqIAUDfPhnFQI7Tpqc5YTMEiqYSjzprG3ppI=;
 b=VcIyFIbxJIpMesBDnQrrxCMA5UL4lBS+z7ZLm3Gx+a5ImTKTgmChanDTHx/a1sd+7T
 pfuT5oMTVXFtV/OZM2kFEV40vhmI0E30IjvtHZpzyEfy1s9kVkRRRZGsljEINIIZjZKG
 cinUdb7KfUOR1MkIIMPJCytdAQS3sJylFNNrnSpY+n/EBinrsJezGKWY5pmlECYsOJRH
 zXn6/RPrSjynbK7PpLweO0MqMYx1h5ncTUbQwHUMQT5U4pHHaK8Fuu4teEm635FI9WQu
 xZs+lbISnXEwWvQ/3YZpTuDI11iky0m7qAyOQOgYLOZGN3EsfB9bkf2zjtJr4MUrWrM9
 MwIQ==
X-Gm-Message-State: AB4q+uFUPBKlSjnvl95CvA0F+fBfXE3sKQtbSKwYDZMCMdiz2v9N3dey
 x0pLZuaUp4wWd6ltD7YKntkBc5nYs3Z/KB9volJq1p8oevGh8rulmJ8MIlvQTVA+e/uOrfA9zWP
 EFODaYpumMA==
X-Gm-Gg: AZFdTZf8e7EvpW3v6kRkVU4n8iR+Z1UpiAtd94ZcDuk5wNwJkDs5Aew0bIwRufmr8dA
 yA5k2fgU7ou2whmvTogLe4OHjpJpKAKQDtvMQno6mKRHPMlycheb3kw65cFALdWfFivvVEDyjHU
 npMd1+rE3uBi890RGcxqxLbl4wwyl0eSFKByUO9zAmfPHK/dXLuUxvztUE0+XhGED7zD+T2eZHo
 xluOlf//8eqhCnhN+hoHZ1l+BKbwShEkifiktGVYp5AyB6ovPNhFoqbsHl7a9aZ26roaB/G+oVe
 UaoE1TcDEPqmN2p/FWILKio7SRe0Mt6E7Wr2KykHCOyjLFK+7QeSymnaWdJKQ5VptkTyh3x/ELp
 uP3LKhUK8eXjmwvWMDiy0Vyy28XeAowjL/qGHxBtcoJTKrydIzrVyOa8L9l/sBAfBgT3sXuellC
 qDf6PcefCwSBgUF7Pc+dTYhGJTGKPcBUV0/q7z8KLYoRY7WosWQdG3RrsF/O7u7Prq453mq5faR
 obWm9oPK3y9GyQjmcop4LE4559mgUrGKeqaj5gumVZDHDhI19F2K0Eds9uLl9k/knRQ9eYocr5O
 OAhg2esCz0UC2LIcXGQ3rRbs7WReVv+RDCCTsSB/OMvnO/Go5o99/VWL/JV1WENwaN3rvb9tSYE
 QlnwA4mOc
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id
 5b1f17b1804b1-4bdcf8c6e6bmr280689945e9.14.1798378395665; 
 Sun, 27 Dec 2026 05:33:15 -0800 (PST)
Received: from RICK-LEGION.ricknet ([63.135.75.51])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm342257825e9.2.2026.12.27.05.33.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 05:33:15 -0800 (PST)
From: Richard Aspden <rick@insanityinside.net>
To: intel-gfx@lists.freedesktop.org
Cc: joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com, ville.syrjala@linux.intel.com,
 andi.shyti@linux.intel.com
Subject: [PATCH] drm/i915/rps: Keep CPUs out of deep C-states while CHV GT is
 unparked
Date: Sun, 27 Dec 2026 13:33:09 +0000
Message-ID: <20261227133311.10705-1-rick@insanityinside.net>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
   unless the CPUs are also kicked: a core already in C6S/C7 is not
   woken by the QoS update alone.

Hold a 150us CPU latency QoS request (permitting C1/C6N, excluding C6S
and deeper per the intel_idle CHT table) from GT unpark until after the
idle frequency request at park, kick all CPUs when applying it, and
drop it when RPS is disabled.

Hang rate with full-screen video playback, all C-states enabled, on
drm-tip (v7.4) with the Ubuntu 7.0 config:
  without patch: 8 hangs in 1.0 hours (8/hour, 95% CI 4-16)
  with patch:    0 hangs in 16.7 hours (95% upper bound 0.22/hour),
                 re-tested clean on a later drm-tip
Ubuntu 7.0.0-48 with the same change: 0 hangs in 17.5 hours, against
27/hour without it. No measurable change in package power at idle or
under load (RAPL).

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18138
Signed-off-by: Richard Aspden <rick@insanityinside.net>
---

Notes:
    Testing:
     - Ubuntu 7.0.0-48 and drm-tip: hang reproduction
       and soak tests via an automated power-cycling harness; raw data and
       method in the issue.
     - drm-tip debug build (PROVE_LOCKING, DEBUG_ATOMIC_SLEEP, DEBUG_PREEMPT,
       DEBUG_MUTEXES, DEBUG_SPINLOCK, PROVE_RCU, DEBUG_OBJECTS_RCU_HEAD,
       SLUB_DEBUG, DEBUG_PAGEALLOC, DRM_I915_DEBUG; booted preempt=full):
       video, idle, suspend/resume and reboot with no warnings.
     - No new allocations, so fault injection is not applicable.
     - checkpatch --strict, W=1 and sparse: no new warnings.
     - Build-tested, and briefly run, with CONFIG_SMP=n.
    
    Soak tested on drm-tip f848bcad7d08; final version re-tested on
    drm-tip 0b89fc9f83f8 (v7.4), and applies unchanged to the base-commit
    below, where it ran 1 h of video and several suspend/resume cycles
    cleanly.
    
    Tool use: most of this patch, including the code and the commit message, was
    drafted by an LLM (Claude) over a long interactive session, as were the test
    harness and most of the experiment design. I directed the investigation, ran
    every test on the hardware and fed back the results, reviewed the code, and
    decided what went into the final version. I understand the change and take
    responsibility for it.
    
    Not tested: Cherry Trail (also matched by IS_CHERRYVIEW()), and
    Braswell machines with newer Punit firmware.

 drivers/gpu/drm/i915/gt/intel_rps.c       | 47 ++++++++++++++++++++++-
 drivers/gpu/drm/i915/gt/intel_rps_types.h |  7 ++++
 2 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_rps.c b/drivers/gpu/drm/i915/gt/intel_rps.c
index 0f9b4f1dd3cb..8ab58b26c188 100644
--- a/drivers/gpu/drm/i915/gt/intel_rps.c
+++ b/drivers/gpu/drm/i915/gt/intel_rps.c
@@ -3,6 +3,7 @@
  * Copyright © 2019 Intel Corporation
  */
 
+#include <linux/smp.h>
 #include <linux/string_helpers.h>
 
 #include <drm/intel/display_parent_interface.h>
@@ -863,11 +864,45 @@ static int rps_set(struct intel_rps *rps, u8 val, bool update)
 	return 0;
 }
 
+/*
+ * On CHV, CPU cores entering or leaving C6S or deeper while the Punit
+ * changes GT frequency/voltage (including changes it commits itself as
+ * the GT wakes from RC6) have been observed to hard-hang the SoC. Limit
+ * the CPUs to C1/C6N while the GT is unparked, and kick them when the
+ * limit is applied: a core already in a deeper state is not woken by the
+ * QoS update alone. The request only exists on CHV, between driver
+ * register and unregister, so the helpers below check it is active.
+ * See also __vlv_punit_get().
+ */
+#define CHV_GT_ACTIVE_CPU_LATENCY_US 150
+
+static void chv_cpu_qos_kick(void *info)
+{
+}
+
+static void chv_cpu_qos_hold(struct intel_rps *rps)
+{
+	if (!cpu_latency_qos_request_active(&rps->chv_cpu_qos))
+		return;
+
+	cpu_latency_qos_update_request(&rps->chv_cpu_qos,
+				       CHV_GT_ACTIVE_CPU_LATENCY_US);
+	on_each_cpu(chv_cpu_qos_kick, NULL, 1);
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
 	if (!intel_rps_is_enabled(rps))
 		return;
 
+	chv_cpu_qos_hold(rps);
 	GT_TRACE(rps_to_gt(rps), "unpark:%x\n", rps->cur_freq);
 
 	/*
@@ -909,8 +944,10 @@ void intel_rps_park(struct intel_rps *rps)
 	if (intel_rps_has_interrupts(rps))
 		rps_disable_interrupts(rps);
 
-	if (rps->last_freq <= rps->idle_freq)
+	if (rps->last_freq <= rps->idle_freq) {
+		chv_cpu_qos_release(rps);
 		return;
+	}
 
 	/*
 	 * The punit delays the write of the frequency and voltage until it
@@ -928,6 +965,7 @@ void intel_rps_park(struct intel_rps *rps)
 	intel_uncore_forcewake_get(rps_to_uncore(rps), FORCEWAKE_MEDIA);
 	rps_set(rps, rps->idle_freq, false);
 	intel_uncore_forcewake_put(rps_to_uncore(rps), FORCEWAKE_MEDIA);
+	chv_cpu_qos_release(rps);
 
 	/*
 	 * Since we will try and restart from the previously requested
@@ -1618,6 +1656,7 @@ void intel_rps_disable(struct intel_rps *rps)
 	intel_rps_clear_enabled(rps);
 	intel_rps_clear_interrupts(rps);
 	intel_rps_clear_timer(rps);
+	chv_cpu_qos_release(rps);
 
 	if (GRAPHICS_VER(i915) >= 6)
 		gen6_rps_disable(rps);
@@ -2754,6 +2793,9 @@ void intel_rps_driver_register(struct intel_rps *rps)
 {
 	struct intel_gt *gt = rps_to_gt(rps);
 
+	if (IS_CHERRYVIEW(rps_to_i915(rps)))
+		cpu_latency_qos_add_request(&rps->chv_cpu_qos, PM_QOS_DEFAULT_VALUE);
+
 	/*
 	 * We only register the i915 ips part with intel-ips once everything is
 	 * set up, to avoid intel-ips sneaking in and reading bogus values.
@@ -2769,6 +2811,9 @@ void intel_rps_driver_unregister(struct intel_rps *rps)
 {
 	if (rcu_access_pointer(ips_mchdev) == rps_to_i915(rps))
 		rcu_assign_pointer(ips_mchdev, NULL);
+
+	if (cpu_latency_qos_request_active(&rps->chv_cpu_qos))
+		cpu_latency_qos_remove_request(&rps->chv_cpu_qos);
 }
 
 static struct drm_i915_private *mchdev_get(void)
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

base-commit: 4b9c67380a7208f3971c49497528f077295fd9e1
-- 
2.53.0

