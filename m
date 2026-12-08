Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383F6606A335
	for <intel-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 13:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSuHAidZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0EAD10E6FA;
	Tue,  8 Dec 2026 13:41:10 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0141C10E53C
 for <intel-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 10:24:22 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso430465f8f.1
 for <intel-gfx@lists.freedesktop.org>; Tue, 08 Dec 2026 02:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796725461; x=1797330261; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ye+nTJVyL9ByUUCQIRErWaXdFszm8dzDLCpFr8xWG0I=;
 b=lSuHAidZiEMuuKBlBYgX5edBVfs7zPSipQpsbY0ULkl6U5Kz0edSBS0LCw7wVHmIOf
 t79HPaTC/Z7C6kOzt7flPwyFrdgrOWgEAtm7/TyfLmkFluNCe7h3kENKsB651NRlvOr2
 VrFWBFWlLnl5IPLsyzBYawBBr7y0adC9MACI8121gmWWcVCt0DRUSxkVsv+ZYBaidkmH
 r8lg5EJjzivg1dHqu/MVvlwnKkmtSjnf0DUXkWOd2YfmqnV5UgwUoajxKluCS5Wusdvo
 aDejNJfGLbJBkpU2dIiRbGbs7fdZEalQTWgRH8+BF5dmo9Chc6jkKYPtpeZ8UDWBCbEB
 nBgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796725461; x=1797330261;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ye+nTJVyL9ByUUCQIRErWaXdFszm8dzDLCpFr8xWG0I=;
 b=zNDc/jhQVenezs9hzpzMPThUDKLCZtT0tq+KlyKT6IUcwRiQhT9Flz6T2r5ZHVc8UQ
 EAa8BwI7GtyE4c3JWGOsQewQEgPlhVP/joPkKEy1997wjgSfw/HiRBFBq0tt9CncQT0b
 4p7pSRbJ+w9J1uVf88P13RIxv3BewbXb3lqYZQfXiDeZkDX1IEKNzQ6cISmrVzvU59CE
 BtpQTgJV0+vcmy5ySPqKeskloXAtVVx2DTYag2PcCx7mt57vHDPJObuQfMnc45zK7x4Q
 O2ucRf4nEgDT0yY1ad0ofjDxj7+s5ESWE9qb0zp2/5b7THwKSvUOF9gLd+hGyBUBjFyS
 qZLg==
X-Gm-Message-State: APuU4Z+HYNn58iM6393IvgKsWPJ4QPkGGotqk5EcX9ZvbxtTyeAZvrCu
 dyUSDeh6yZzi+abSqCkAr3DAw1JF0DWN6rW2jcd1wxBNPQUHgqF6WYMvXxcWwlaoMB0oEg==
X-Gm-Gg: AZFdTZcKmpEDBbDDZrrVg9nTCCH4W7HrpijVpdPDN6XO6jLnLn6qFCDUlOe+murVME/
 7umW9IGniuFU++jWtnmwqAmdAcu7VII7Mo1C3+1xFi/lrJLWtMT9YvVirUj+yXEWAOh8NwxNb8N
 o8/XN0tpC2ujK/+hUOjtAKKaRHytzAZnga3f3L+mSBTX0Gx8G5TU21I2VEAA6C2mgToZbggkLFl
 NFxoI5uDrJlC/jpkD/LeVwQM9xQeOWKIx/TIle1ofS0lr+C89Exxb1ORJYOcRbBbk0ExIheHTdf
 QZKH6lmlLTnh2ntpyiutmgv3H3iH3DR0CZWD4gB82ZSL1VnT6Dgv+1F6iGeGWvrQgqjoarBzQfi
 p4vviwRXXagVLsb1VXHUZroWeiby7z0pBuDUOv2GIpVtfh/hr1pMUeSPtPNbvuJQYc/YEZOdvM5
 /uM73BCT5yOsLbkdcH5gCqQ4JKv2ns3RsZDMkIbOxQozsfpqKu+U+S14so0Te09EscYy7NKq5s9
 Gc9XSBybPhyatH2IDZ21YI9q5ePwb6JvfhsX92Qllbxjjj3eKeAohNTyUG8/xRxd5wrL1CGdmDb
 0DvaiMJ0k3L0APO+GrLnTudZpRpscpVZcpk0kxm7J+wUR+eJh8Q9F5WJtdxm
X-Received: by 2002:a05:600c:4848:b0:4bb:7f4a:63eb with SMTP id
 5b1f17b1804b1-4bc06d7f306mr30757685e9.9.1796725461055; 
 Tue, 08 Dec 2026 02:24:21 -0800 (PST)
Received: from SheldonCooper ([185.4.35.110]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d6asm30668196f8f.25.2026.12.08.02.24.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:24:20 -0800 (PST)
From: Victor Carreras <vicajilau@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Arun R Murthy <arun.r.murthy@intel.com>,
 Uma Shankar <uma.shankar@intel.com>, imre.deak@intel.com
Subject: Re: [PATCH 0/3] drm/i915/tc: Ignore a legacy TC port whose PHY never
 becomes ready
Date: Tue,  8 Dec 2026 11:24:18 +0100
Message-ID: <20261208102418.14235-1-vicajilau@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:41:07 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:44:49AM +0530, Arun R Murthy wrote:
> This series marks such a port as having an unavailable PHY, so it is
> reported as disconnected and no further connect attempts are made:

Tested the whole series on the MSI Prestige 16 Studio A13VE (RPL-P) from
the issue, on a 7.3.0 tree with only i915.ko rebuilt, booted with
drm.debug=0xe and two s2idle suspend/resume cycles:

- At boot, a single "Port G/TC#4: legacy PHY never became ready,
  ignoring the port (wrong VBT?)" at info level, and no *ERROR*.
- On each resume, only the debug "timeout waiting for legacy PHY ready".
- No WARNING, no unclaimed register access, no AUX_USBC4 power well
  timeout and no TC#4 mode resets.
- card1-DP-2 stays disconnected.
- An external monitor on Port D/TC#1 (1920x1200) keeps working across
  both resumes.

Tested-by: Victor Carreras <vicajilau@gmail.com>

Thanks,
Victor
