Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D20B606A31D
	for <intel-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 10:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EQha3wJe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13DD510F4B3;
	Mon, 14 Dec 2026 10:28:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7D0310F4B3
 for <intel-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 10:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797244113; x=1828780113;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=KR/zLbjhOWV+01WE2286CV8vkp3qONAzOx2r0DiPqPg=;
 b=EQha3wJeDu2yWiq3+Hlx0dA0XoKWbxGZ2syEUq1VEMDYR72NznFS8elx
 4h2xBLiqixuDYwlkjwAzfyXJouojTd7kdRNVZVjVuXqlkqjRbndh9yV1E
 VEGBFK7g6vsSADZWYW3zdwIXRCGjsDPT+VOCVYfXRkjFxT+9pyQi76lv4
 UdIsiLyYLu14ruZwVhtIaVwZhm6m8oESuPPb/vGRT37i8BaqoVHr6TwX1
 fy3klsQZwkBn70oCdi6Xbe8381cfjv2vzBlQ3p6PpDmoNPs9gxFSqAzC0
 OM4HiQCxZHCfVHYgDjWZ0mkaaboeMVCRo90W6wJfiMRZgoreojLRve2u3 w==;
X-CSE-ConnectionGUID: n7M3D0KtSlWRRtexgKyEjQ==
X-CSE-MsgGUID: +PZm4OpLS5aqOTqqLAQ+Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6278387"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6278387"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:28:33 -0800
X-CSE-ConnectionGUID: OqmRYNP7QMqXHA0Jy44BeA==
X-CSE-MsgGUID: T1pZ7icrRZOt2avnbny8Gw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16807229"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.198])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:28:31 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: =?utf-8?Q?Manuel_J=2E_L=C3=B3pez?= <sabale140621@gmail.com>,
 intel-gfx@lists.freedesktop.org
Cc: Uma Shankar <uma.shankar@intel.com>
Subject: Re: [BUG] drm/i915/aux: Ivy Bridge AUX transfers use the full 10 ms
 timeout during early boot
In-Reply-To: <6b844c19-5c1a-44eb-99dc-d4d31d4a4997@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <6b844c19-5c1a-44eb-99dc-d4d31d4a4997@gmail.com>
Date: Mon, 14 Dec 2026 12:28:28 +0200
Message-ID: <ec677c459d1fb8523a9724db930d9a89159823ed@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026, Manuel J. L=C3=B3pez <sabale140621@gmail.com> wrote:
> I am reporting a boot-time problem in i915 on Ivy Bridge (8086:0162) with
> Linux 7.0.14 (Ubuntu 7.0.0-44). Kernel 6.17 does not show it on the same
> machine.

Please file a bug as described at [1].

Thanks,
Jani.

[1] https://drm.pages.freedesktop.org/intel-docs/how-to-file-i915-bugs.html


--=20
Jani Nikula, Intel
