Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68F1606A31A
	for <intel-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 00:20:32 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C6A210EAA7;
	Sat, 12 Dec 2026 00:20:32 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DD3E10E5B1;
 Sat, 12 Dec 2026 00:20:31 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_series_starting_with_=5Bv?=
 =?utf-8?q?5=2C1/5=5D_drm/i915/dp=3A_Drop_LSPCON_check_from_intel=5Fdp=5Fhas?=
 =?utf-8?q?=5Fgamut=5Fmetadata=5Fdip=28=29_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Yitian Shao" <fighters390@qq.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Sat, 12 Dec 2026 00:20:31 -0000
Message-ID: <179703483105.11830.2631241293054195596@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211151717.178036-1-fighters390@qq.com>
In-Reply-To: <20261211151717.178036-1-fighters390@qq.com>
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

Series: series starting with [v5,1/5] drm/i915/dp: Drop LSPCON check from intel_dp_has_gamut_metadata_dip() (rev2)
URL   : https://patchwork.freedesktop.org/series/181263/
State : failure

== Summary ==

Error: patch https://patchwork.freedesktop.org/api/1.0/series/181263/revisions/2/mbox/ not applied
Applying: drm/i915/dp: Drop LSPCON check from intel_dp_has_gamut_metadata_dip()
Applying: drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support
error: sha1 information is lacking or useless (drivers/gpu/drm/i915/display/intel_dp.c).
error: could not build fake ancestor
hint: Use 'git am --show-current-patch=diff' to see the failed patch
Patch failed at 0002 drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
Build failed, no error log produced


