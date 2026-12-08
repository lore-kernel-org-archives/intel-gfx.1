Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DB1606A31D
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 07:28:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95C1310F61C;
	Tue,  8 Dec 2026 07:28:08 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D9CA10F61C;
 Tue,  8 Dec 2026 07:28:07 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2428879987800292843=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_drm/i915/tc=3A_Ignore_a_l?=
 =?utf-8?q?egacy_TC_port_whose_PHY_never_becomes_ready?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Arun R Murthy" <arun.r.murthy@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Tue, 08 Dec 2026 07:28:07 -0000
Message-ID: <179671488737.1876.16658317233291031786@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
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

--===============2428879987800292843==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/tc: Ignore a legacy TC port whose PHY never becomes ready
URL   : https://patchwork.freedesktop.org/series/180765/
State : success

== Summary ==

CI Bug Log - changes from CI_DRM_19687 -> Patchwork_180765v1
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180765v1/index.html

Participating hosts (40 -> 39)
------------------------------

  Missing    (1): bat-dg2-13 


Changes
-------

  No changes found


Build changes
-------------

  * Linux: CI_DRM_19687 -> Patchwork_180765v1

  CI-20190529: 20190529
  CI_DRM_19687: 7564712b474768644ae158b3379cfab6ab376e0e @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9229: 9229
  Patchwork_180765v1: 7564712b474768644ae158b3379cfab6ab376e0e @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180765v1/index.html

--===============2428879987800292843==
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
<tr><td><b>Series:</b></td><td>drm/i915/tc: Ignore a legacy TC port whose PHY never becomes ready</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180765/">https://patchwork.freedesktop.org/series/180765/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180765v1/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180765v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19687 -&gt; Patchwork_180765v1</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_180765v1/index.html</p>
<h2>Participating hosts (40 -&gt; 39)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19687 -&gt; Patchwork_180765v1</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19687: 7564712b474768644ae158b3379cfab6ab376e0e @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9229: 9229<br />
  Patchwork_180765v1: 7564712b474768644ae158b3379cfab6ab376e0e @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============2428879987800292843==--
