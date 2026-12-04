Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C808606A322
	for <intel-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 15:25:40 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8F7B10EBF5;
	Fri,  4 Dec 2026 15:25:39 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24A8110EBF5;
 Fri,  4 Dec 2026 15:25:38 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============8287322983933485478=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_drm/i915/display=3A_Selec?=
 =?utf-8?q?t_AUX_path_before_power-up_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mika Kahola" <mika.kahola@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Fri, 04 Dec 2026 15:25:38 -0000
Message-ID: <179639793814.42897.1402554814992831652@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261204142043.1049728-1-mika.kahola@intel.com>
In-Reply-To: <20261204142043.1049728-1-mika.kahola@intel.com>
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

--===============8287322983933485478==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/display: Select AUX path before power-up (rev2)
URL   : https://patchwork.freedesktop.org/series/180292/
State : success

== Summary ==

CI Bug Log - changes from CI_DRM_19670 -> Patchwork_180292v2
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180292v2/index.html

Participating hosts (40 -> 39)
------------------------------

  Missing    (1): bat-dg2-13 


Changes
-------

  No changes found


Build changes
-------------

  * Linux: CI_DRM_19670 -> Patchwork_180292v2

  CI-20190529: 20190529
  CI_DRM_19670: a6654a9826252d6fb3e62c97eda441704d6591c1 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9227: 9227
  Patchwork_180292v2: a6654a9826252d6fb3e62c97eda441704d6591c1 @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180292v2/index.html

--===============8287322983933485478==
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
<tr><td><b>Series:</b></td><td>drm/i915/display: Select AUX path before power-up (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180292/">https://patchwork.freedesktop.org/series/180292/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180292v2/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180292v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19670 -&gt; Patchwork_180292v2</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180292v2/index.html</p>
<h2>Participating hosts (40 -&gt; 39)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19670 -&gt; Patchwork_180292v2</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19670: a6654a9826252d6fb3e62c97eda441704d6591c1 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9227: 9227<br />
  Patchwork_180292v2: a6654a9826252d6fb3e62c97eda441704d6591c1 @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============8287322983933485478==--
