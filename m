Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004F5606A31A
	for <intel-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 04:35:59 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9369110E56B;
	Wed, 23 Dec 2026 04:35:58 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CD2D10EA7E;
 Wed, 23 Dec 2026 04:35:58 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_drm/i915/dp=3A_Add_UHBR13?=
 =?utf-8?q?=2E5_link_rate_for_NVL+_platforms?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arun R Murthy" <arun.r.murthy@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Wed, 23 Dec 2026 04:35:58 -0000
Message-ID: <179800055817.52214.11725202735156357443@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
In-Reply-To: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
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

Series: drm/i915/dp: Add UHBR13.5 link rate for NVL+ platforms
URL   : https://patchwork.freedesktop.org/series/182534/
State : failure

== Summary ==

Error: patch https://patchwork.freedesktop.org/api/1.0/series/182534/revisions/1/mbox/ not applied
Applying: drm/i915/dp: Apply the VBT data rate override to all DP ports
Applying: drm/i915/dp: Filter UHBR13.5 on Type-C ports
Applying: drm/i915/dp: Add UHBR13.5 to the source rates on display version 35+
error: invalid object 100644 e144b567e6af0648f3c7ae2528fa7a44d34655ed for 'drivers/gpu/drm/i915/display/intel_dp.c'
error: Repository lacks necessary blobs to fall back on 3-way merge.
hint: Use 'git am --show-current-patch=diff' to see the failed patch
Patch failed at 0003 drm/i915/dp: Add UHBR13.5 to the source rates on display version 35+
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
Build failed, no error log produced


