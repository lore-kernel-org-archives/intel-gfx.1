Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DFD606A69A
	for <intel-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:35 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1499310E8EF;
	Sun, 20 Dec 2026 17:27:35 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B101110E0BE;
 Sun, 20 Dec 2026 17:27:34 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_drm=3A_add_a_generic_dev?=
 =?utf-8?q?=5Ftype_sysfs_attribute_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Sun, 20 Dec 2026 17:27:34 -0000
Message-ID: <179778765471.39188.5463049247756287114@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
In-Reply-To: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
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

Series: drm: add a generic dev_type sysfs attribute (rev3)
URL   : https://patchwork.freedesktop.org/series/181170/
State : failure

== Summary ==

Error: patch https://patchwork.freedesktop.org/api/1.0/series/181170/revisions/3/mbox/ not applied
Applying: drm/sysfs: add a dev_type attribute
Applying: drm/amdgpu: report the device type
Applying: drm/i915: report the device type
Applying: drm/xe: report the device type
Applying: drm/radeon: report the device type
Applying: drm/nouveau: report the device type
Applying: drm/vmwgfx: report the device type
Applying: drm/virtio: report the device type
Applying: drm/qxl: report the device type
Applying: drm/vkms: report the device type
Applying: accel/amdxdna: report the device type
Applying: rust: drm: add DeviceType and pass it to UnregisteredDevice::new()
Using index info to reconstruct a base tree...
M	drivers/gpu/drm/nova/driver.rs
M	drivers/gpu/drm/tyr/driver.rs
M	rust/helpers/drm.c
M	rust/kernel/drm/device.rs
M	rust/kernel/drm/gem/shmem.rs
M	rust/kernel/drm/mod.rs
Falling back to patching base and 3-way merge...
Auto-merging rust/kernel/drm/mod.rs
CONFLICT (content): Merge conflict in rust/kernel/drm/mod.rs
Auto-merging rust/kernel/drm/gem/shmem.rs
CONFLICT (content): Merge conflict in rust/kernel/drm/gem/shmem.rs
Auto-merging rust/kernel/drm/device.rs
CONFLICT (content): Merge conflict in rust/kernel/drm/device.rs
Auto-merging rust/helpers/drm.c
Auto-merging drivers/gpu/drm/tyr/driver.rs
CONFLICT (content): Merge conflict in drivers/gpu/drm/tyr/driver.rs
Auto-merging drivers/gpu/drm/nova/driver.rs
CONFLICT (content): Merge conflict in drivers/gpu/drm/nova/driver.rs
error: Failed to merge in the changes.
hint: Use 'git am --show-current-patch=diff' to see the failed patch
Patch failed at 0012 rust: drm: add DeviceType and pass it to UnregisteredDevice::new()
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
Build failed, no error log produced


