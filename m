Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8236606A31D
	for <intel-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 11:31:26 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87BD510E00E;
	Thu, 17 Dec 2026 11:31:26 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E88510E4BD;
 Thu, 17 Dec 2026 11:31:24 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1101126189419969427=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=97_i915=2ECI=2EBAT=3A_failure_for_series_starting_with_=5Bv?=
 =?utf-8?q?3=2C1/2=5D_gpu/buddy=3A_track_the_dirty_ranges_of_partially_clear?=
 =?utf-8?q?_blocks?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arunpravin Paneer Selvam" <arunpravin.paneerselvam@amd.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Thu, 17 Dec 2026 11:31:24 -0000
Message-ID: <179750708457.20651.2309043857098430891@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217101736.2110845-1-Arunpravin.PaneerSelvam@amd.com>
In-Reply-To: <20261217101736.2110845-1-Arunpravin.PaneerSelvam@amd.com>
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

--===============1101126189419969427==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: series starting with [v3,1/2] gpu/buddy: track the dirty ranges of partially clear blocks
URL   : https://patchwork.freedesktop.org/series/181989/
State : failure

== Summary ==

CI Bug Log - changes from CI_DRM_19769 -> Patchwork_181989v1
====================================================

Summary
-------

  **FAILURE**

  Serious unknown changes coming with Patchwork_181989v1 absolutely need to be
  verified manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in Patchwork_181989v1, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181989v1/index.html

Participating hosts (40 -> 38)
------------------------------

  Missing    (2): bat-dg2-13 bat-adls-6 

Possible new issues
-------------------

  Here are the unknown changes that may have been introduced in Patchwork_181989v1:

### IGT changes ###

#### Possible regressions ####

  * igt@gem_busy@busy:
    - fi-bsw-nick:        [PASS][1] -> [SKIP][2]
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19769/fi-bsw-nick/igt@gem_busy@busy.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181989v1/fi-bsw-nick/igt@gem_busy@busy.html

  


Build changes
-------------

  * Linux: CI_DRM_19769 -> Patchwork_181989v1

  CI-20190529: 20190529
  CI_DRM_19769: be513b0023ecc95c7444fce833860e7ff68927f7 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9248: 9248
  Patchwork_181989v1: be513b0023ecc95c7444fce833860e7ff68927f7 @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181989v1/index.html

--===============1101126189419969427==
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
<tr><td><b>Series:</b></td><td>series starting with [v3,1/2] gpu/buddy: track the dirty ranges of partially clear blocks</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181989/">https://patchwork.freedesktop.org/series/181989/</a></td></tr>
<tr><td><b>State:</b></td><td>failure</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181989v1/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181989v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19769 -&gt; Patchwork_181989v1</h1>
<h2>Summary</h2>
<p><strong>FAILURE</strong></p>
<p>Serious unknown changes coming with Patchwork_181989v1 absolutely need to be<br />
  verified manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br />
  introduced in Patchwork_181989v1, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in CI.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181989v1/index.html</p>
<h2>Participating hosts (40 -&gt; 38)</h2>
<p>Missing    (2): bat-dg2-13 bat-adls-6 </p>
<h2>Possible new issues</h2>
<p>Here are the unknown changes that may have been introduced in Patchwork_181989v1:</p>
<h3>IGT changes</h3>
<h4>Possible regressions</h4>
<ul>
<li>igt@gem_busy@busy:<ul>
<li>fi-bsw-nick:        <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19769/fi-bsw-nick/igt@gem_busy@busy.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181989v1/fi-bsw-nick/igt@gem_busy@busy.html">SKIP</a></li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19769 -&gt; Patchwork_181989v1</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19769: be513b0023ecc95c7444fce833860e7ff68927f7 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9248: 9248<br />
  Patchwork_181989v1: be513b0023ecc95c7444fce833860e7ff68927f7 @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============1101126189419969427==--
