Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332BA606A31F
	for <intel-gfx@archiver.kernel.org>; Thu, 24 Dec 2026 08:36:39 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C362310E621;
	Thu, 24 Dec 2026 08:36:38 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B4A610E826;
 Thu, 24 Dec 2026 08:36:38 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1171828099315505669=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_drm/client=3A_Step_down_w?=
 =?utf-8?q?hen_the_driver_rejects_the_configuration?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Kandpal, Suraj" <suraj.kandpal@intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Thu, 24 Dec 2026 08:36:38 -0000
Message-ID: <179810139810.57141.11106508331337952133@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261224075133.3183419-1-suraj.kandpal@intel.com>
In-Reply-To: <20261224075133.3183419-1-suraj.kandpal@intel.com>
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

--===============1171828099315505669==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/client: Step down when the driver rejects the configuration
URL   : https://patchwork.freedesktop.org/series/182616/
State : success

== Summary ==

CI Bug Log - changes from CI_DRM_19812 -> Patchwork_182616v1
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_182616v1/index.html

Participating hosts (40 -> 38)
------------------------------

  Missing    (2): bat-dg2-13 fi-glk-j4005 


Changes
-------

  No changes found


Build changes
-------------

  * Linux: CI_DRM_19812 -> Patchwork_182616v1

  CI-20190529: 20190529
  CI_DRM_19812: 93af8c8d341bdfb08d720c08c30929639d3ae3ce @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9262: 9262
  Patchwork_182616v1: 93af8c8d341bdfb08d720c08c30929639d3ae3ce @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_182616v1/index.html

--===============1171828099315505669==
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
<tr><td><b>Series:</b></td><td>drm/client: Step down when the driver rejects the configuration</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182616/">https://patchwork.freedesktop.org/series/182616/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_182616v1/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_182616v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19812 -&gt; Patchwork_182616v1</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_182616v1/index.html</p>
<h2>Participating hosts (40 -&gt; 38)</h2>
<p>Missing    (2): bat-dg2-13 fi-glk-j4005 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19812 -&gt; Patchwork_182616v1</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19812: 93af8c8d341bdfb08d720c08c30929639d3ae3ce @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9262: 9262<br />
  Patchwork_182616v1: 93af8c8d341bdfb08d720c08c30929639d3ae3ce @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============1171828099315505669==--
