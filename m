Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F601606A325
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 05:36:45 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A55410E091;
	Fri, 11 Dec 2026 05:36:45 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F49010E091;
 Fri, 11 Dec 2026 05:36:44 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7831035772849158997=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_drm/xe=3A_Fix_issues_foun?=
 =?utf-8?q?d_by_syzkaller_in_VM_bind?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Baoli Zhang" <baoli.zhang@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org
Date: Fri, 11 Dec 2026 05:36:44 -0000
Message-ID: <179696740425.5819.8028607941204387163@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
In-Reply-To: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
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

--===============7831035772849158997==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Fix issues found by syzkaller in VM bind
URL   : https://patchwork.freedesktop.org/series/181198/
State : success

== Summary ==

CI Bug Log - changes from CI_DRM_19717 -> Patchwork_181198v1
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/index.html

Participating hosts (40 -> 39)
------------------------------

  Missing    (1): bat-dg2-13 

Known issues
------------

  Here are the changes found in Patchwork_181198v1 that come from known issues:

### IGT changes ###

#### Possible fixes ####

  * igt@i915_selftest@live:
    - fi-bsw-n3050:       [ABORT][1] ([i915#17765]) -> [PASS][2] +1 other test pass
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19717/fi-bsw-n3050/igt@i915_selftest@live.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/fi-bsw-n3050/igt@i915_selftest@live.html

  * igt@kms_cursor_legacy@basic-flip-after-cursor-varying-size:
    - fi-skl-6600u:       [DMESG-WARN][3] -> [PASS][4]
   [3]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19717/fi-skl-6600u/igt@kms_cursor_legacy@basic-flip-after-cursor-varying-size.html
   [4]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/fi-skl-6600u/igt@kms_cursor_legacy@basic-flip-after-cursor-varying-size.html

  
  [i915#17765]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17765


Build changes
-------------

  * Linux: CI_DRM_19717 -> Patchwork_181198v1

  CI-20190529: 20190529
  CI_DRM_19717: efceb9cfb46e9c81496af606e636d61be5e827a5 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGT_9235: 9235
  Patchwork_181198v1: efceb9cfb46e9c81496af606e636d61be5e827a5 @ git://anongit.freedesktop.org/gfx-ci/linux

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/index.html

--===============7831035772849158997==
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
<tr><td><b>Series:</b></td><td>drm/xe: Fix issues found by syzkaller in VM bind</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181198/">https://patchwork.freedesktop.org/series/181198/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from CI_DRM_19717 -&gt; Patchwork_181198v1</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/index.html</p>
<h2>Participating hosts (40 -&gt; 39)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Known issues</h2>
<p>Here are the changes found in Patchwork_181198v1 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Possible fixes</h4>
<ul>
<li>
<p>igt@i915_selftest@live:</p>
<ul>
<li>fi-bsw-n3050:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19717/fi-bsw-n3050/igt@i915_selftest@live.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17765">i915#17765</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/fi-bsw-n3050/igt@i915_selftest@live.html">PASS</a> +1 other test pass</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@basic-flip-after-cursor-varying-size:</p>
<ul>
<li>fi-skl-6600u:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19717/fi-skl-6600u/igt@kms_cursor_legacy@basic-flip-after-cursor-varying-size.html">DMESG-WARN</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_181198v1/fi-skl-6600u/igt@kms_cursor_legacy@basic-flip-after-cursor-varying-size.html">PASS</a></li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>Linux: CI_DRM_19717 -&gt; Patchwork_181198v1</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19717: efceb9cfb46e9c81496af606e636d61be5e827a5 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGT_9235: 9235<br />
  Patchwork_181198v1: efceb9cfb46e9c81496af606e636d61be5e827a5 @ git://anongit.freedesktop.org/gfx-ci/linux</p>

</body>
</html>

--===============7831035772849158997==--
