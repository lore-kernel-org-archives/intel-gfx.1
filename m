Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FAD606A32D
	for <intel-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 10:15:22 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59F7610E00B;
	Thu, 17 Dec 2026 10:15:22 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68D5410E00B;
 Thu, 17 Dec 2026 10:15:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_drm/ci=3A_remove_rk3399_j?=
 =?utf-8?q?obs_and_uprev_mesa?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Vignesh Raman" <vignesh.raman@collabora.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Thu, 17 Dec 2026 10:15:21 -0000
Message-ID: <179750252142.20184.17779131302031926502@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217094916.3260449-1-vignesh.raman@collabora.com>
In-Reply-To: <20261217094916.3260449-1-vignesh.raman@collabora.com>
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

Series: drm/ci: remove rk3399 jobs and uprev mesa
URL   : https://patchwork.freedesktop.org/series/181982/
State : failure

== Summary ==

Error: patch https://patchwork.freedesktop.org/api/1.0/series/181982/revisions/1/mbox/ not applied
Applying: drm/ci: Remove rk3399 jobs
Applying: drm/ci: uprev mesa
Using index info to reconstruct a base tree...
M	drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
Falling back to patching base and 3-way merge...
Auto-merging drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
CONFLICT (content): Merge conflict in drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
error: Failed to merge in the changes.
hint: Use 'git am --show-current-patch=diff' to see the failed patch
Patch failed at 0002 drm/ci: uprev mesa
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
Build failed, no error log produced


