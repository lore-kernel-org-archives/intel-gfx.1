Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ACC606A31F
	for <intel-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 14:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJKKQ547
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4292B10E12B;
	Wed, 30 Dec 2026 14:13:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0637C10E12B
 for <intel-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 14:13:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B6BD540F5F;
 Wed, 30 Dec 2026 14:13:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855081F000DA;
 Wed, 30 Dec 2026 14:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798640004;
 bh=bPRsv+/Q6GB1APHEE/a/rsJc8SR9Q7zhPu8dPtopIoY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iJKKQ547vlDOlFQNkyZarpHVCsZC5XgmOATEtoAsuxNO29lmHXmDrDdoK+FULYTtM
 287zOCdNgq71tlzqyMUdINcBeWxFzz1fEYRoj6KGSZF5EmpAwcC3gjF9iK4gQ//Das
 05bgxbBsGd+xrgTIYpx/rIC0UEjKwB2KOS5w+J35R9jltBJk7/NGTTSGNXgozMbLeX
 bS4m8w7ZG3zWFBpKaj3HwoYbMnozhKjQpOQkrPSM+ZGva8FE7kqUfLNFdAdGCvrq/h
 jIWwlKbtX+stftQ6h8IiLPLEHK8ISIwrt57cNuBBEB4mzEFVi0iG3Fzu9fjWHyWB/c
 9IZFHCB5pMQkQ==
Message-ID: <sashiko-outbox-292917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/i915/rps: Keep CPUs out of deep C-states while
 CHV GT is unparked
To: "Richard Aspden" <rick@insanityinside.net>, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261230135949.21780-1-rick@insanityinside.net>
References: <20261227133311.10705-1-rick@insanityinside.net>
 <20261230135949.21780-1-rick@insanityinside.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 14:13:24 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/i915: intel_rps_park() drops CHV QoS with deferred Punit
  freq pending
- [Medium] drm/i915: intel_rps_park() drops CHV QoS without rps->lock vs
  sysfs set
- [Medium] drm/i915: CHV unpark runs kick_all_cpus_sync() with
  zero-hysteresis park
- [Medium] drm/i915/rps: intel_rps_park() releases chv_cpu_qos before
  Punit ramp finishes
- [Low] drm/i915/rps: hardcoded 150us CHV QoS limit assumes intel_idle
  cht_cstates
--

commit 30e4c1c51ff979deeb5600380cd00afc847fd83d
Author: Richard Aspden <rick@insanityinside.net>

drm/i915/rps: Keep CPUs out of deep C-states while CHV GT is unparked

This commit adds a Cherryview CPU latency PM QoS request held while the GT
is unparked, kicking all CPUs synchronously on unpark and releasing the
request at park.  The QoS request is registered during early RPS init and
removed in a new intel_rps_fini() called at GT late release.

> diff --git a/drivers/gpu/drm/i915/gt/intel_rps.c b/drivers/gpu/drm/i915/g=
t/intel_rps.c
> index 0f9b4f1dd3cb6..7254fee9ea50b 100644
> --- a/drivers/gpu/drm/i915/gt/intel_rps.c
> +++ b/drivers/gpu/drm/i915/gt/intel_rps.c

[ ... ]

> @@ -863,8 +864,44 @@ static int rps_set(struct intel_rps *rps, u8 val, bo=
ol update)
>  	return 0;
>  }
> =20
> +/*
> + * On CHV, CPU cores entering or leaving C6S or deeper while the Punit
> + * changes GT frequency/voltage (including changes it commits itself as
> + * the GT wakes from RC6) have been observed to hard-hang the SoC. Limit
> + * the CPUs to C1/C6N while the GT is unparked, whether or not RPS is
> + * enabled. The request only exists on CHV, so the helpers below check it
> + * is active. See also __vlv_punit_get().
> + */
> +#define CHV_GT_ACTIVE_CPU_LATENCY_US 150

[Severity: Low]
Can the hardcoded 150 us latency limit miss C6S or deeper states when
intel_idle's native cht_cstates table is not in use?

The 150 us threshold relies on cht_cstates[] reporting 80 us for C6N and
200 us for C6S.  Under acpi_idle (CONFIG_INTEL_IDLE=3Dn or
intel_idle.max_cstate=3D0) or ACPI _CST latencies, cpuidle populates
exit_latency from firmware tables, so any deep C-state advertising
<=3D 150 us remains eligible while the GT is unparked.

> +
> +static void chv_cpu_qos_hold(struct intel_rps *rps)
> +{
> +	if (!cpu_latency_qos_request_active(&rps->chv_cpu_qos))
> +		return;
> +
> +	cpu_latency_qos_update_request(&rps->chv_cpu_qos,
> +				       CHV_GT_ACTIVE_CPU_LATENCY_US);
> +
> +	/*
> +	 * The QoS core wakes idle CPUs when the limit changes, but does not
> +	 * wait for them. Per the intel_idle CHT table, leaving C6S or deeper
> +	 * can take 200us or more, so without a synchronous kick the caller
> +	 * could write to the Punit while CPUs are still on their way out.
> +	 */
> +	kick_all_cpus_sync();
> +}

[Severity: Medium]
Will calling kick_all_cpus_sync() on every unpark with zero-hysteresis
release at park cause repeated submission stalls on bursty workloads?

intel_rps_unpark() runs under gt->wakeref.mutex on synchronous submission
paths such as eb_select_engine() -> intel_gt_pm_get(), and
intel_rps_park() drops chv_cpu_qos immediately whenever an engine parks.
On a 60 Hz compositor with ~13-15 ms inter-frame idle gaps, CPUs can
enter C6S/C7/C7S between frames (200 us to 10 ms exit latency per
cht_cstates[]), forcing the next frame's unpark to stall under
gt->wakeref.mutex waiting on a broadcast IPI.

Deferring chv_cpu_qos_release() with a short hysteresis delay, similar to
how __gt_park() defers POWER_DOMAIN_GT_IRQ, would avoid thrashing across
short idle gaps.

[ ... ]

> @@ -910,7 +947,7 @@ void intel_rps_park(struct intel_rps *rps)
>  		rps_disable_interrupts(rps);
> =20
>  	if (rps->last_freq <=3D rps->idle_freq)
> -		return;
> +		goto out_release_qos;

[Severity: Medium]
Does taking this early exit drop chv_cpu_qos while a deferred Punit
transition to idle_freq is still uncommitted?

On CHV, intel_rps_uses_timer() is true and rps_work() can lower the
frequency to min_freq (which equals idle_freq) while the GT is unparked
but idle in automatic RC6.  vlv_rps_set() writes PUNIT_REG_GPU_FREQ_REQ
over IOSF sideband without taking forcewake, so the Punit defers
committing that change until the GT next wakes from RC6.

Skipping the FORCEWAKE_MEDIA wake here leaves that transition pending
after chv_cpu_qos_release() lets CPUs back into C6S/C7/C7S.  A later
parked forcewake, such as intel_gt_suspend_late() calling
intel_rc6_disable() or gt_sanitize() during S3 suspend, then wakes the GT
and commits the deferred transition without the QoS held, re-exposing the
hard-hang.

[ ... ]

> @@ -952,6 +989,9 @@ void intel_rps_park(struct intel_rps *rps)
>  	}
> =20
>  	GT_TRACE(rps_to_gt(rps), "park:%x\n", rps->cur_freq);
> +
> +out_release_qos:
> +	chv_cpu_qos_release(rps);
>  }

[Severity: Medium]
Can chv_cpu_qos_release() allow CPUs back into deep C-states before the
Punit finishes the idle frequency/voltage transition?

vlv_rps_set() only waits for IOSF_SB_BUSY in vlv_sideband_rw() (mailbox
delivery), not for PUNIT_REG_GPU_FREQ_STS GENFREQSTATUS to clear.
intel_rps_park() immediately drops FORCEWAKE_MEDIA without delay and
calls chv_cpu_qos_release(), which wakes idle CPUs via
wake_up_all_idle_cpus() so they can enter C6S/C7/C7S while the Punit ramp
is still in flight (or if the GT re-enters RC6 before commit).

Polling GENFREQSTATUS on CHV while FORCEWAKE_MEDIA and chv_cpu_qos are
still held would close this window.

[Severity: Medium]
Can a concurrent sysfs frequency write still be inside vlv_rps_set()
after intel_rps_park() calls chv_cpu_qos_release()?

Sysfs writers such as set_max_freq() hold only rps->lock with no GT
wakeref, while intel_rps_park() runs under gt->wakeref.mutex without
taking rps->lock:

CPU0                              CPU1
set_max_freq()
  mutex_lock(&rps->lock)
  intel_rps_set()
    intel_rps_is_active() =3D=3D true
                                  __gt_park()
                                    intel_rps_park()
                                      intel_rps_clear_active()
                                      ...
                                      chv_cpu_qos_release()
    vlv_rps_set()                 <-- Punit write without QoS held

Because __vlv_punit_get() only applies per-access QoS on VLV and not CHV,
the sysfs Punit write runs with CPUs allowed into C6S/C7/C7S, re-exposing
the hard-hang.  Acquiring rps->lock in intel_rps_park() (matching the
gt->wakeref.mutex -> rps->lock order in intel_rps_unpark()) before
chv_cpu_qos_release() would drain any in-flight intel_rps_set().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230135949.2178=
0-1-rick@insanityinside.net?part=3D1
