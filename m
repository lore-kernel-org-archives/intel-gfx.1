Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C208B606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:54:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C9C710ED92;
	Tue, 15 Dec 2026 19:54:53 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60D0510ED92;
 Tue, 15 Dec 2026 19:54:52 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1033029531061106834=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_series_starting_with_=5Bv?=
 =?utf-8?q?2=2C1/2=5D_drm/i915/huc=3A_Validate_the_CPD_entry_offset_before_m?=
 =?utf-8?q?anifest_read_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Narvaez, Jesus" <jesus.narvaez@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Tue, 15 Dec 2026 19:54:52 -0000
Message-ID: <179736449238.4513.16531440161072565128@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20260916172615.681135-3-jesus.narvaez@intel.com>
In-Reply-To: <20260916172615.681135-3-jesus.narvaez@intel.com>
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

--===============1033029531061106834==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: series starting with [v2,1/2] drm/i915/huc: Validate the CPD entry offset before manifest read (rev2)
URL   : https://patchwork.freedesktop.org/series/174318/
State : success

== Summary ==

CI Bug Log - changes from CI_DRM_19746 -> Patchwork_174318v2
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/index.html

Participating hosts (40 -> 39)
------------------------------

  Missing    (1): bat-dg2-13 

Known issues
------------

  Here are the changes found in Patchwork_174318v2 that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@i915_selftest@live@perf:
    - bat-rpls-4:         [PASS][1] -> [INCOMPLETE][2] ([i915#18012]) +1 other test incomplete
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19746/bat-rpls-4/igt@i915_selftest@live@perf.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/bat-rpls-4/igt@i915_selftest@live@perf.html

  * igt@vgem_basic@unload:
    - bat-rpls-4:         [PASS][3] -> [DMESG-WARN][4] ([i915#13400])
   [3]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19746/bat-rpls-4/igt@vgem_basic@unload.html
   [4]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/bat-rpls-4/igt@vgem_basic@unload.html

  
  [i915#13400]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400
  [i915#18012]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18012


Build changes
-------------

  * Linux: CI_DRM_19746 -> Patchwork_174318v2

  CI-20190529: 20190529
  CI_DRM_19746: 36501da5bce428233429f709d91f50cff1ff2a0e @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9245: 9245
  Patchwork_174318v2: 36501da5bce428233429f709d91f50cff1ff2a0e @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/index.html

--===============1033029531061106834==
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
<tr><td><b>Series:</b></td><td>series starting with [v2,1/2] drm/i915/huc: Validate the CPD entry offset before manifest read (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/174318/">https://patchwork.freedesktop.org/series/174318/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19746 -&gt; Patchwork_174318v2</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/index.html</p>
<h2>Participating hosts (40 -&gt; 39)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Known issues</h2>
<p>Here are the changes found in Patchwork_174318v2 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>
<p>igt@i915_selftest@live@perf:</p>
<ul>
<li>bat-rpls-4:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19746/bat-rpls-4/igt@i915_selftest@live@perf.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/bat-rpls-4/igt@i915_selftest@live@perf.html">INCOMPLETE</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18012">i915#18012</a>) +1 other test incomplete</li>
</ul>
</li>
<li>
<p>igt@vgem_basic@unload:</p>
<ul>
<li>bat-rpls-4:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19746/bat-rpls-4/igt@vgem_basic@unload.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_174318v2/bat-rpls-4/igt@vgem_basic@unload.html">DMESG-WARN</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400">i915#13400</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19746 -&gt; Patchwork_174318v2</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19746: 36501da5bce428233429f709d91f50cff1ff2a0e @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9245: 9245<br />
  Patchwork_174318v2: 36501da5bce428233429f709d91f50cff1ff2a0e @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============1033029531061106834==--
