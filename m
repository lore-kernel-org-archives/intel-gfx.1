Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C867606A31D
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 05:50:25 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BFCC10E711;
	Mon, 14 Dec 2026 05:50:24 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC4D810E711;
 Mon, 14 Dec 2026 05:50:23 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4938483080223772171=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_drm/i915/display=3A_Sync_?=
 =?utf-8?q?tiled_displays_with_pipelock_=28rev9=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Suraj Kandpal" <suraj.kandpal@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Mon, 14 Dec 2026 05:50:23 -0000
Message-ID: <179722742376.4684.13563357236183366187@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
In-Reply-To: <20261214050503.1231136-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4938483080223772171==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/display: Sync tiled displays with pipelock (rev9)
URL   : https://patchwork.freedesktop.org/series/179689/
State : success

== Summary ==

CI Bug Log - changes from CI_DRM_19730 -> Patchwork_179689v9
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179689v9/index.html

Participating hosts (39 -> 36)
------------------------------

  Missing    (3): bat-dg2-13 bat-rpls-4 bat-adls-6 

Known issues
------------

  Here are the changes found in Patchwork_179689v9 that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@i915_selftest@live:
    - fi-bsw-nick:        [PASS][1] -> [ABORT][2] ([i915#17881] / [i915#18069]) +1 other test abort
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19730/fi-bsw-nick/igt@i915_selftest@live.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179689v9/fi-bsw-nick/igt@i915_selftest@live.html

  
  [i915#17881]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17881
  [i915#18069]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18069


Build changes
-------------

  * Linux: CI_DRM_19730 -> Patchwork_179689v9

  CI-20190529: 20190529
  CI_DRM_19730: 3a454572bff94eafc06b0d9969dac9f244d2001f @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9239: 9239
  Patchwork_179689v9: 3a454572bff94eafc06b0d9969dac9f244d2001f @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179689v9/index.html

--===============4938483080223772171==
Content-Type: text/html; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
  <title>Project List - Patchwork</title>
  <style id="css-table-select" type="text/css">
   td { padding: 2pt; }
  </style>
</head>
<body>


<b>Patch Details</b>
<table>
<tr><td><b>Series:</b></td><td>drm/i915/display: Sync tiled displays with pipelock (rev9)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/179689/">https://patchwork.freedesktop.org/series/179689/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179689v9/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179689v9/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19730 -&gt; Patchwork_179689v9</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179689v9/index.html</p>
<h2>Participating hosts (39 -&gt; 36)</h2>
<p>Missing    (3): bat-dg2-13 bat-rpls-4 bat-adls-6 </p>
<h2>Known issues</h2>
<p>Here are the changes found in Patchwork_179689v9 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>igt@i915_selftest@live:<ul>
<li>fi-bsw-nick:        <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19730/fi-bsw-nick/igt@i915_selftest@live.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179689v9/fi-bsw-nick/igt@i915_selftest@live.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17881">i915#17881</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18069">i915#18069</a>) +1 other test abort</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19730 -&gt; Patchwork_179689v9</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19730: 3a454572bff94eafc06b0d9969dac9f244d2001f @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9239: 9239<br />
  Patchwork_179689v9: 3a454572bff94eafc06b0d9969dac9f244d2001f @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============4938483080223772171==--
