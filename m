Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6E8606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 06:33:27 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F81710F6CF;
	Tue, 15 Dec 2026 06:33:27 +0000 (UTC)
Received: from 795f4a84a88a (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCD7710F698;
 Tue, 15 Dec 2026 06:33:26 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1935539233633179972=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_drm/i915/userptr=3A_Fix_s?=
 =?utf-8?q?g_table_size_for_objects_of_4_GiB_or_more?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Anh Nguyen Hoang via B4 Relay" <devnull+anhnh.4work.gmail.com@kernel.org>
Cc: intel-gfx@lists.freedesktop.org
Date: Tue, 15 Dec 2026 06:33:26 -0000
Message-ID: <179731640689.1827.17714858936302413633@795f4a84a88a>
X-Patchwork-Hint: ignore
References: <20261215-kbug-l3171-v1-1-b76978276693@gmail.com>
In-Reply-To: <20261215-kbug-l3171-v1-1-b76978276693@gmail.com>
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

--===============1935539233633179972==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/userptr: Fix sg table size for objects of 4 GiB or more
URL   : https://patchwork.freedesktop.org/series/181598/
State : success

== Summary ==

CI Bug Log - changes from CI_DRM_19743 -> Patchwork_181598v1
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181598v1/index.html

Participating hosts (39 -> 36)
------------------------------

  Missing    (3): bat-dg2-13 fi-glk-j4005 fi-skl-6600u 

Known issues
------------

  Here are the changes found in Patchwork_181598v1 that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@vgem_basic@unload:
    - bat-rpls-4:         [PASS][1] -> [DMESG-WARN][2] ([i915#13400])
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19743/bat-rpls-4/igt@vgem_basic@unload.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181598v1/bat-rpls-4/igt@vgem_basic@unload.html

  
  [i915#13400]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400


Build changes
-------------

  * Linux: CI_DRM_19743 -> Patchwork_181598v1

  CI-20190529: 20190529
  CI_DRM_19743: 2adb902e67553993bad547b974bdb8c868554055 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9243: 9243
  Patchwork_181598v1: 2adb902e67553993bad547b974bdb8c868554055 @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181598v1/index.html

--===============1935539233633179972==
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
<tr><td><b>Series:</b></td><td>drm/i915/userptr: Fix sg table size for objects of 4 GiB or more</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181598/">https://patchwork.freedesktop.org/series/181598/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181598v1/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181598v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19743 -&gt; Patchwork_181598v1</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181598v1/index.html</p>
<h2>Participating hosts (39 -&gt; 36)</h2>
<p>Missing    (3): bat-dg2-13 fi-glk-j4005 fi-skl-6600u </p>
<h2>Known issues</h2>
<p>Here are the changes found in Patchwork_181598v1 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>igt@vgem_basic@unload:<ul>
<li>bat-rpls-4:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19743/bat-rpls-4/igt@vgem_basic@unload.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181598v1/bat-rpls-4/igt@vgem_basic@unload.html">DMESG-WARN</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400">i915#13400</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19743 -&gt; Patchwork_181598v1</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19743: 2adb902e67553993bad547b974bdb8c868554055 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9243: 9243<br />
  Patchwork_181598v1: 2adb902e67553993bad547b974bdb8c868554055 @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============1935539233633179972==--
