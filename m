Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCD6606A31A
	for <intel-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oVmphRcT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4981C112EB0;
	Thu, 10 Dec 2026 20:50:00 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15666112EAD
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:49:54 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92106c98714so3976076d6.3
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796935793; x=1797540593;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kl4PKr3C4n+SiUQtYD6NjQ7cHLyU5QnWjbwDnhKxKDM=;
 b=oVmphRcTw+sHQVZ7TDfMpa+OTarbcGmYzpP7XnfgM2eD8m5j9uN3+68RtTGFCcd14+
 kEDRcGru76Kr7HaIK/DBKa+MGDvtUku6O9+mAf/QcCjBD1kyAt7i90sjLHafAtYxG0p3
 zBaskK34eXhjptw3X6iD479kV75fcO53xUzBvHbx2UMUPLtdTVysYyGQ/Xp3uQCe2ZOO
 KIHJgnl0pMoyw9KOUmSLuUdqk1mzFKp+77QuaNUK8KxC2V1ZCSCWMu/9JETSyt+Z0Tq1
 EAcovvPYr8GIWmiCrw8xowfctjJTRvWA1uyh1rxLQg3Tr7m+PYkwJP4ESJi8SG/SPXum
 n2Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796935793; x=1797540593;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kl4PKr3C4n+SiUQtYD6NjQ7cHLyU5QnWjbwDnhKxKDM=;
 b=PzmV3y943AouMfdLrpqjriUYaf1pwD7Jf5PtI6OWwqQQLMP6j2QVdaxUBH48vTy85x
 1N+MGt+uuBlw92xISvSvNUYUk8YMz54TXRfBf7+5YZergtufMoZ8EY5cHe1yORs44qt3
 Y4JuxwKrvyS4GXRzuw5auRC7nkPk6GupCM06akFu2s198FzucYARvR+6jr8BTC9IMiPs
 4x4llsJ1X5R+tUxcvWDVxK/kv+81ku3Uiu8HMLDKK5Ibx2ZAwkltlXSufJJOvzlb+wbs
 9iD/Q1H+sIclRjlzxj+innJ2Z7U3I4nBl6GHZKV6bTz+Zi00lSUFwQ49WyhP+dFGKiaZ
 KlBA==
X-Forwarded-Encrypted: i=1;
 AL+hErFeTDvtcm0b9zAvl1HxcYjMl4sNQj+/umpsUiY7AiWUJj5lZL0ylox+nIAVIeXm2OMq7H55DD/5DT8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFvwcdFii7tp2G4aqL08WZOTY+zqce2zkPWBvZ4RDIiAHUsKjCS
 zuhhodxCAGylczPNKPw26WTQT2iptG8urBPnoU6uyKpl5U0sKxS4DVh/gRSFhdktYrp0YH/40Eq
 bfau8QopqV8D2ZQ==
X-Received: from qvbdm13.prod.google.com ([2002:ad4:4e2d:0:b0:921:dd21:e50f])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:ac2:b0:921:d6f3:2a90 with SMTP id
 6a1803df08f44-923e4933ac7mr5145286d6.2.1796935792742; 
 Thu, 10 Dec 2026 12:49:52 -0800 (PST)
Date: Thu, 10 Dec 2026 15:49:51 -0500
In-Reply-To: <20261210091340.1257377-8-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-8-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210204951.1272104-1-gildekel@google.com>
Subject: Re: [PATCH v1 7/8] drm/i915/color: Mark plane color for update when
 force_black changes
From: Gil Dekel <gildekel@google.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>, 
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Vidya Srinivas <vidya.srinivas@intel.com>, 
 Khaled Almahallawy <khaled.almahallawy@intel.com>,
 Sasha McIntosh <sashamcintosh@google.com>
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

> @@ -839,7 +839,8 @@ static int intel_plane_atomic_calc_changes(const struct intel_crtc_state *old_cr
>  	turn_off = was_visible && (!visible || mode_changed);
>  	turn_on = visible && (!was_visible || mode_changed);
>  
> -	if (visible && !was_visible)
> +	if ((visible && !was_visible) ||
> +	    new_plane_state->force_black != old_plane_state->force_black)
>  		new_plane_state->uapi.color_mgmt_changed = true;

Two small requests for v2:

1. Only set the update flag on the true -> false transition
   (old_plane_state->force_black && !new_plane_state->force_black).
   icl_plane_update_noarm() already calls icl_plane_csc_load_black()
   unconditionally whenever plane_state->force_black is true, so
   triggering on false -> true allocates the 8192-cmd DSB and writes
   all LUT/3D LUT/CTM registers only to overwrite the CSC with zeros
   immediately afterward.

2. Reject force_black transitions in intel_async_flip_check_hw() next
   to the decrypt check. While colorop property changes are already
   rejected in async flips by commit f07e7628efe8 ("drm/atomic: reject
   colorop property changes in async flips") [1], an async flip
   transitioning between an unprotected FB and an invalid-key protected
   FB keeps decrypt == false while toggling force_black. Because async
   flips skip icl_plane_update_noarm() and the next sync flip clears
   color_mgmt_changed, a true -> false transition during an async flip
   would leave a user CTM stuck black.

[1] https://lore.kernel.org/all/20261124183532.1335786-1-mwen@igalia.com/

Assisted-by: Gemini, Claude
