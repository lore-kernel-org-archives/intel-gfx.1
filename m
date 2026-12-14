Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9992606A6BD
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:27:38 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86A3710EC79;
	Mon, 14 Dec 2026 20:27:38 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08F7010EC79;
 Mon, 14 Dec 2026 20:27:37 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_drm=2C_i915_=26_xe=3A_rem?=
 =?utf-8?q?ove_local_Makefile_header_tests?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Mon, 14 Dec 2026 20:27:37 -0000
Message-ID: <179728005703.11323.13781052497351531215@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <cover.1797275828.git.jani.nikula@intel.com>
In-Reply-To: <cover.1797275828.git.jani.nikula@intel.com>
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

Series: drm, i915 & xe: remove local Makefile header tests
URL   : https://patchwork.freedesktop.org/series/181557/
State : failure

== Summary ==

Error: make failed
  DESCEND objtool
  CC [M]  drivers/gpu/drm/xe/xe_device.o
drivers/gpu/drm/xe/xe_device.c:89:10: fatal error: generated/xe_device_wa_oob.h: No such file or directory
   89 | #include <generated/xe_device_wa_oob.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[6]: *** [scripts/Makefile.build:290: drivers/gpu/drm/xe/xe_device.o] Error 1
make[5]: *** [scripts/Makefile.build:572: drivers/gpu/drm/xe] Error 2
make[4]: *** [scripts/Makefile.build:572: drivers/gpu/drm] Error 2
make[3]: *** [scripts/Makefile.build:572: drivers/gpu] Error 2
make[2]: *** [scripts/Makefile.build:572: drivers] Error 2
make[1]: *** [/home/kbuild/kernel/Makefile:2244: .] Error 2
make: *** [Makefile:248: __sub-make] Error 2
Build failed, no error log produced


