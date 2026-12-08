Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA13B606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 03:12:05 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 477D210E3B5;
	Tue,  8 Dec 2026 03:12:05 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E31410E31A;
 Tue,  8 Dec 2026 03:12:04 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_drm/i915/color=3A_3D_LUT_?=
 =?utf-8?q?fixes_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matthew Schwartz" <matthew.schwartz@linux.dev>
Cc: intel-gfx@lists.freedesktop.org
Date: Tue, 08 Dec 2026 03:12:04 -0000
Message-ID: <179669952464.948.4506150667196412649@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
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
Reply-To: intel-gfx@lists.freedesktop.org
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/i915/color: 3D LUT fixes (rev3)
URL   : https://patchwork.freedesktop.org/series/179091/
State : failure

== Summary ==

Error: patch https://patchwork.freedesktop.org/api/1.0/series/179091/revisions/3/mbox/ not applied
Applying: drm/i915/color: only let the owning plane program the 3D LUT
Applying: drm/i915/color: load the 3D LUT in the order the hardware indexes it
error: sha1 information is lacking or useless (drivers/gpu/drm/i915/display/intel_color.c).
error: could not build fake ancestor
hint: Use 'git am --show-current-patch=diff' to see the failed patch
Patch failed at 0002 drm/i915/color: load the 3D LUT in the order the hardware indexes it
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
Build failed, no error log produced


