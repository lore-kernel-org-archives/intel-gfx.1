Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6750606A31F
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:55:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67F7410FA14;
	Mon, 14 Dec 2026 19:55:42 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA76310FA0F;
 Mon, 14 Dec 2026 19:55:41 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7478610308235995628=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_drm/displayid=3A_cleanups?=
 =?utf-8?q?_and_refactors_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Mon, 14 Dec 2026 19:55:41 -0000
Message-ID: <179727814180.10919.17730106008764668034@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <cover.1797270804.git.jani.nikula@intel.com>
In-Reply-To: <cover.1797270804.git.jani.nikula@intel.com>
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

--===============7478610308235995628==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/displayid: cleanups and refactors (rev3)
URL   : https://patchwork.freedesktop.org/series/180179/
State : success

== Summary ==

CI Bug Log - changes from CI_DRM_19739 -> Patchwork_180179v3
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/index.html

Participating hosts (39 -> 38)
------------------------------

  Missing    (1): bat-dg2-13 

Known issues
------------

  Here are the changes found in Patchwork_180179v3 that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@i915_selftest@live@migrate:
    - bat-rpls-4:         [PASS][1] -> [INCOMPLETE][2] ([i915#18012]) +1 other test incomplete
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19739/bat-rpls-4/igt@i915_selftest@live@migrate.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/bat-rpls-4/igt@i915_selftest@live@migrate.html

  * igt@vgem_basic@unload:
    - fi-skl-6600u:       [PASS][3] -> [INCOMPLETE][4] ([i915#18013])
   [3]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19739/fi-skl-6600u/igt@vgem_basic@unload.html
   [4]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/fi-skl-6600u/igt@vgem_basic@unload.html
    - bat-rpls-4:         [PASS][5] -> [DMESG-WARN][6] ([i915#13400])
   [5]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19739/bat-rpls-4/igt@vgem_basic@unload.html
   [6]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/bat-rpls-4/igt@vgem_basic@unload.html

  
  [i915#13400]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400
  [i915#18012]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18012
  [i915#18013]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18013


Build changes
-------------

  * Linux: CI_DRM_19739 -> Patchwork_180179v3

  CI-20190529: 20190529
  CI_DRM_19739: a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9242: 9242
  Patchwork_180179v3: a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/index.html

--===============7478610308235995628==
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
<tr><td><b>Series:</b></td><td>drm/displayid: cleanups and refactors (rev3)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180179/">https://patchwork.freedesktop.org/series/180179/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19739 -&gt; Patchwork_180179v3</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/index.html</p>
<h2>Participating hosts (39 -&gt; 38)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Known issues</h2>
<p>Here are the changes found in Patchwork_180179v3 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>
<p>igt@i915_selftest@live@migrate:</p>
<ul>
<li>bat-rpls-4:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19739/bat-rpls-4/igt@i915_selftest@live@migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/bat-rpls-4/igt@i915_selftest@live@migrate.html">INCOMPLETE</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18012">i915#18012</a>) +1 other test incomplete</li>
</ul>
</li>
<li>
<p>igt@vgem_basic@unload:</p>
<ul>
<li>fi-skl-6600u:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19739/fi-skl-6600u/igt@vgem_basic@unload.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/fi-skl-6600u/igt@vgem_basic@unload.html">INCOMPLETE</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18013">i915#18013</a>)</li>
<li>bat-rpls-4:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19739/bat-rpls-4/igt@vgem_basic@unload.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180179v3/bat-rpls-4/igt@vgem_basic@unload.html">DMESG-WARN</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400">i915#13400</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19739 -&gt; Patchwork_180179v3</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19739: a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9242: 9242<br />
  Patchwork_180179v3: a6bde1ece8b3e9c4adb8e7d7cc79773ea6635f4f @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============7478610308235995628==--
