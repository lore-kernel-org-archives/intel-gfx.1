Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7354A606A6A6
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:28:37 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 175AE10FA5C;
	Mon, 14 Dec 2026 20:28:37 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B1A910FA5C;
 Mon, 14 Dec 2026 20:28:35 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_PCI=3A_Resource_release_f?=
 =?utf-8?q?ixes_and_improvements_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Mon, 14 Dec 2026 20:28:35 -0000
Message-ID: <179728011550.11323.800617783907919218@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
In-Reply-To: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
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

Series: PCI: Resource release fixes and improvements (rev3)
URL   : https://patchwork.freedesktop.org/series/180186/
State : failure

== Summary ==

Error: patch https://patchwork.freedesktop.org/api/1.0/series/180186/revisions/3/mbox/ not applied
Applying: PCI: Disable bridge window that cannot be reclaimed on BAR resize rollback
Applying: PCI: Release all resources before restoring them in BAR resize rollback
Applying: PCI: Set new BAR Size only after releasing the BARs for BAR resize
error: sha1 information is lacking or useless (drivers/pci/setup-bus.c).
error: could not build fake ancestor
hint: Use 'git am --show-current-patch=diff' to see the failed patch
Patch failed at 0003 PCI: Set new BAR Size only after releasing the BARs for BAR resize
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".
Build failed, no error log produced


