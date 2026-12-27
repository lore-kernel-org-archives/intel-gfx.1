Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8704E606A31A
	for <intel-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 13:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGrJ30a8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F92B10E3B0;
	Sun, 27 Dec 2026 13:47:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C95E10E3B0
 for <intel-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 13:47:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4C2DB60267;
 Sun, 27 Dec 2026 13:47:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B981F000DA;
 Sun, 27 Dec 2026 13:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798379237;
 bh=s6FRbtylt/soq8fbpSwqtPT+kuRukjTfC+4FPRs7PCg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MGrJ30a8zLeQwUY+r/MktDuNZZzf7uJ8aLhgZ+nE7+rOrrRLUOCCv7KoFdVZGmhU6
 aY7VKCfmRXhtZbO21PaYX/7+M4gC47T6KBTckph2CPgr0MZhF4dRaQnxdr8D7Wiwd1
 eYpsnnXl53YSJ4zlBNhmnXcqWDLYntBx1pZQJ1ZMlNobWDx2hFOylvIDx+RAaI9D/R
 a/CPR8RxtzLX0tJi6+cGt2Qu4LNkX3Tka6KKPI4BMS/EUZL7S6JzwYe2ow+P3GB7vB
 qCL3wwddmwvgVXKGAYGUbsPdKSQLFMzZUwwNHNWxOMimszhG1ZYE5yEg8ZD+4jx1Sj
 xQEusaIC1V5Xg==
Message-ID: <sashiko-outbox-289592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/rps: Keep CPUs out of deep C-states while CHV
 GT is unparked
To: "Richard Aspden" <rick@insanityinside.net>, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261227133311.10705-1-rick@insanityinside.net>
References: <20261227133311.10705-1-rick@insanityinside.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 13:47:16 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/i915/rps: race and UAF in intel_rps_driver_unregister() on
  chv_cpu_qos
- [Medium] drm/i915/rps: race between intel_rps_driver_register() and
  chv_cpu_qos updates
- [Medium] drm/i915/rps: late chv_cpu_qos registration leaves probe and
  active GT exposed
- [Medium] drm/i915/rps: early chv_cpu_qos removal leaves teardown GT
  writes unprotected
- [Medium] drm/i915/rps: S3 resume and disable/enable bypass chv_cpu_qos
  on Punit writes
- [Medium] drm/i915/rps: intel_rps_park() drops chv_cpu_qos before Punit
  ramp finishes
- [Low] drm/i915/rps: duplicated kick_all_cpus_sync() and inaccurate QoS
  comment
--

commit 05fea8140e95ba19bacaff3f6fa1238ee6ae73e4
Author: Richard Aspden <rick@insanityinside.net>

drm/i915/rps: Keep CPUs out of deep C-states while CHV GT is unparked

This commit adds a Cherryview CPU latency PM QoS request held while the
GT is unparked, kicking all CPUs on unpark and releasing the constraint
on park or RPS disable to prevent SoC hard-hangs during GT
frequency/voltage changes.

> diff --git a/drivers/gpu/drm/i915/gt/intel_rps.c b/drivers/gpu/drm/i915/g=
t/intel_rps.c
> index 0f9b4f1dd3cb6..8ab58b26c188e 100644
> --- a/drivers/gpu/drm/i915/gt/intel_rps.c
> +++ b/drivers/gpu/drm/i915/gt/intel_rps.c

[ ... ]

> @@ -863,11 +864,45 @@ static int rps_set(struct intel_rps *rps, u8 val, b=
ool update)
>  	return 0;
>  }
> =20
> +/*
> + * On CHV, CPU cores entering or leaving C6S or deeper while the Punit
> + * changes GT frequency/voltage (including changes it commits itself as
> + * the GT wakes from RC6) have been observed to hard-hang the SoC. Limit
> + * the CPUs to C1/C6N while the GT is unparked, and kick them when the
> + * limit is applied: a core already in a deeper state is not woken by the
> + * QoS update alone. The request only exists on CHV, between driver
> + * register and unregister, so the helpers below check it is active.
> + * See also __vlv_punit_get().
> + */
> +#define CHV_GT_ACTIVE_CPU_LATENCY_US 150
> +
> +static void chv_cpu_qos_kick(void *info)
> +{
> +}
> +
> +static void chv_cpu_qos_hold(struct intel_rps *rps)
> +{
> +	if (!cpu_latency_qos_request_active(&rps->chv_cpu_qos))
> +		return;
> +
> +	cpu_latency_qos_update_request(&rps->chv_cpu_qos,
> +				       CHV_GT_ACTIVE_CPU_LATENCY_US);
> +	on_each_cpu(chv_cpu_qos_kick, NULL, 1);
> +}

[Severity: Low]
Could chv_cpu_qos_hold() use kick_all_cpus_sync() instead of defining
chv_cpu_qos_kick() and calling on_each_cpu()?  kick_all_cpus_sync()
already sends a synchronous no-op IPI to remote CPUs without disabling
local IRQs to run an empty callback on the current CPU.

Also, the comment and commit message say a core in C6S/C7 is not woken
by the QoS update alone, whereas cpu_latency_qos_update_request() calls
wake_up_all_idle_cpus() asynchronously when the limit changes.  The
synchronous kick is needed to wait until idle CPUs finish leaving C6S/C7.

[ ... ]

>  void intel_rps_unpark(struct intel_rps *rps)
>  {
>  	if (!intel_rps_is_enabled(rps))
>  		return;
> =20
> +	chv_cpu_qos_hold(rps);
>  	GT_TRACE(rps_to_gt(rps), "unpark:%x\n", rps->cur_freq);

[Severity: Medium]
Can S3 or hibernation resume bypass chv_cpu_qos_hold() before Punit
frequency writes?

On non-s2idle suspend, intel_gt_suspend_late() calls intel_rps_disable(),
clearing INTEL_RPS_ENABLED and releasing chv_cpu_qos.  On resume,
intel_gt_resume() calls intel_gt_pm_get() before intel_rps_enable(), so
intel_rps_unpark() returns early without holding chv_cpu_qos.

intel_gt_resume() then runs intel_rps_enable() -> chv_rps_enable() ->
vlv_rps_set() with FORCEWAKE_ALL held and no CPU QoS constraint.  If a
wakeref such as gt->user_wakeref keeps the GT unparked past resume, it
stays active with RC6 enabled and chv_cpu_qos still released.

Separately, intel_rps_disable() releases chv_cpu_qos without clearing
INTEL_RPS_ACTIVE, leaving subsequent intel_rps_set(), chv_rps_enable(),
and intel_rps_park() Punit writes unprotected when RPS is toggled while
unparked (as in live_rps_clock_interval()).

[ ... ]

> @@ -909,8 +944,10 @@ void intel_rps_park(struct intel_rps *rps)
>  	if (intel_rps_has_interrupts(rps))
>  		rps_disable_interrupts(rps);
> =20
> -	if (rps->last_freq <=3D rps->idle_freq)
> +	if (rps->last_freq <=3D rps->idle_freq) {
> +		chv_cpu_qos_release(rps);
>  		return;
> +	}

[ ... ]

> @@ -928,6 +965,7 @@ void intel_rps_park(struct intel_rps *rps)
>  	intel_uncore_forcewake_get(rps_to_uncore(rps), FORCEWAKE_MEDIA);
>  	rps_set(rps, rps->idle_freq, false);
>  	intel_uncore_forcewake_put(rps_to_uncore(rps), FORCEWAKE_MEDIA);
> +	chv_cpu_qos_release(rps);

[Severity: Medium]
Does intel_rps_park() drop FORCEWAKE_MEDIA and release chv_cpu_qos before
the Punit finishes ramping down to idle_freq?

vlv_rps_set() only waits for IOSF sideband doorbell delivery in
vlv_iosf_sb_write(), not for the Punit transition to finish.  Releasing
forcewake and chv_cpu_qos immediately lets CPUs re-enter C6S or deeper
while the idle frequency/voltage ramp is still in flight.

The early return when rps->last_freq <=3D rps->idle_freq has the same
window if a prior transition is still completing.  Polling
PUNIT_REG_GPU_FREQ_STS for GENFREQSTATUS to clear on CHV before dropping
FORCEWAKE_MEDIA and chv_cpu_qos would close this window.

[ ... ]

> @@ -2754,6 +2793,9 @@ void intel_rps_driver_register(struct intel_rps *rp=
s)
>  {
>  	struct intel_gt *gt =3D rps_to_gt(rps);
> =20
> +	if (IS_CHERRYVIEW(rps_to_i915(rps)))
> +		cpu_latency_qos_add_request(&rps->chv_cpu_qos, PM_QOS_DEFAULT_VALUE);
> +

[Severity: Medium]
Can cpu_latency_qos_add_request() here race with concurrent
chv_cpu_qos_hold() or chv_cpu_qos_release() calls?

i915_driver_register() exposes the device via drm_dev_register() before
intel_gt_driver_register() runs, and probe-time work can also leave async
gt->wakeref.work pending.  Without gt->wakeref.mutex, a concurrent unpark
or park can race with cpu_latency_qos_add_request():

CPU0                              CPU1
intel_rps_driver_register()
  cpu_latency_qos_add_request()
    req->qos =3D &cpu_latency_...
                                  intel_rps_unpark()
                                    chv_cpu_qos_hold()
                                      cpu_latency_qos_update_request()
                                        pm_qos_update_target()
                                          plist_del()  <-- near-NULL deref
    cpu_latency_qos_apply(ADD)

req->qos is published before PM_QOS_ADD_REQ initializes req->node under
pm_qos_lock, so plist_del() faults on the zeroed node with IRQs disabled
(or ADD double-inserts it).  Adding chv_cpu_qos during early RPS init
before intel_gt_resume(), like vlv_iosf_sb_init(), avoids this race.

[Severity: Medium]
Does registering chv_cpu_qos only in intel_rps_driver_register() leave
probe-time GT work and early active sessions unprotected?

During i915_driver_probe(), intel_gt_init() enables RPS and RC6 and runs
__engines_record_defaults() and __engines_verify_workarounds() while
chv_cpu_qos is still inactive.

Because drm_dev_register() runs before intel_gt_driver_register(), a
workload that unparks the GT in that window stays unprotected until the
next park/unpark cycle since chv_cpu_qos is added with
PM_QOS_DEFAULT_VALUE.

[ ... ]

> @@ -2769,6 +2811,9 @@ void intel_rps_driver_unregister(struct intel_rps *=
rps)
>  {
>  	if (rcu_access_pointer(ips_mchdev) =3D=3D rps_to_i915(rps))
>  		rcu_assign_pointer(ips_mchdev, NULL);
> +
> +	if (cpu_latency_qos_request_active(&rps->chv_cpu_qos))
> +		cpu_latency_qos_remove_request(&rps->chv_cpu_qos);
>  }

[Severity: High]
Can cpu_latency_qos_remove_request() race with chv_cpu_qos_hold() or
chv_cpu_qos_release() and cause a NULL pointer dereference or
use-after-free?

i915_driver_remove() calls intel_rps_driver_unregister() before
drm_dev_unplug() and before i915_gem_suspend() parks the GT, without
holding gt->wakeref.mutex.  A concurrent execbuffer ioctl or async
gt->wakeref.work park worker can race with removal:

CPU0                              CPU1
intel_rps_driver_unregister()
  cpu_latency_qos_remove_request()
    pm_qos_update_target(REMOVE)
    wake_up_all_idle_cpus()
                                  intel_rps_unpark()
                                    chv_cpu_qos_hold()
                                      cpu_latency_qos_update_request()
                                        pm_qos_update_target(UPDATE)
                                          plist_add(&req->node, ...)
    memset(req, 0, sizeof(*req))  <-- zeroes live plist_node
i915_driver_release()
  drmm frees intel_gt             <-- use-after-free

If CPU1 instead checks req->qos before memset() and reaches
pm_qos_update_target() after memset(), it dereferences NULL under
IRQ-disabled pm_qos_lock.  Removing chv_cpu_qos only after GT wakerefs
and async park work are quiesced (as in vlv_iosf_sb_fini()) avoids this.

[Severity: Medium]
Does removing chv_cpu_qos in intel_rps_driver_unregister() leave teardown
GT transitions unprotected?

i915_driver_remove() calls intel_rps_driver_unregister() before
intel_gt_reset_all_engines() and i915_gem_suspend().  The final GT park
in i915_gem_suspend() therefore writes PUNIT_REG_GPU_FREQ_REQ for
idle_freq with chv_cpu_qos already removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227133311.1070=
5-1-rick@insanityinside.net?part=3D1
