Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F32606A321
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuyqZihd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25F76112039;
	Tue, 15 Dec 2026 15:25:51 +0000 (UTC)
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com
 [209.85.222.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E150F11204C
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:25:44 +0000 (UTC)
Received: by mail-qk1-f172.google.com with SMTP id
 af79cd13be357-94c649bfee7so70774585a.0
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 07:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797348344; x=1797953144; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gfC4LT9fsLp225wE60OMbVY8Qf3+OFIe4bjWdn3W51c=;
 b=SuyqZihdPOucpM0UZzcW2bVvgovFkefS9wSmm3SGTv1CpY/DVnqCGRffoV4Ol4KgJ7
 xzfpGtWb6lYxr9WcMFH2Ws1R2hkZlRCgjVwf+YVmCQ/XqruNWvDDQMQoAgiNcIqG3S6A
 kxl+3wBU4ZRAIph48d2nsD5N6AwYsjRnNOFyUI8TpUFIKUtT/TvyqsYVoLXUIBHOqEdM
 UWlrdPVvF4igwr+ggWPyrulgzl4GiGKVOOR1iIMPD0WU1cfJnfFoszHtXxrcgaF7d/PG
 +0UuQhvK51DKbvRaX1fb6nVmM3KX09UTSrEG1oZp6O5DsKXQ1TfiFV6ZCzBaFPTI0gIl
 7EGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348344; x=1797953144;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gfC4LT9fsLp225wE60OMbVY8Qf3+OFIe4bjWdn3W51c=;
 b=a7O/Ik5b0Al1XGK7E+tqvR8Ta7+X9sZrJjGYaibife9FPUAFrwQQP6XI3XQJPe7M0r
 W9v4C5rw2YOHa5UWU0m3EFXiF1HqWS1l0yQN4mj8rxTJKXxFsJNg8fAKmNN530oA9ZY+
 LQ1u9uasW9FpKRyX+wUbIvm4rIw4mMpxRfxbvDakkNtNK+IlAYJhNE+G520+0s4NIjmm
 +BAlnNa6EXzNJkGCCOlJrwM/iuIULD560OS5cH2lT8pF0TKFf8zNRxtrs8wWYm3weJfy
 A1DdLO75/29AiuTzWG3TaM5n3S0HI5U49y+4+hAZKJrPeZ+7x+dSbO3Lp253ubrQlGi2
 kAhA==
X-Gm-Message-State: AB4q+uHf2rxf2IVdutJVVFtNKVn7FMS74pCB4GMXQQPifPr78w+9yJAL
 ejFqesg+O7sUQK07oDo8EOb7/88z+YHUo549iMyfSW6jjuM56r23waNtsJ/h5xIu9NY=
X-Gm-Gg: AZFdTZdLyqQg327KFn/tvGshZN6/oKtVCV8OOXiitb9QC1hNIGk2edc+DL3vyTyxzQj
 RD0EEkqUiMPjcbIVPbWKfH47BFZGn4z6XIpcM8RPRxyv1QhVuR8rCh1I1E2J5UArzlemOO/AKjW
 ag7cwxgR5/vw6qoHtl65AkxTKVtOL557eb83H/l33OykQ/1pHtWoSecYhBduVz3+3V4iZKAhq6S
 Dchjdmc7fqLDFiXxSugEmPAOebJ+YlLuf5KpXjISEB34VfsbHgC8EM7dwI55haQJ/m5/ONqVLW6
 3nhrJJcXXbAF63K2ImGhN7GhyQwgM7t6YNAxKE3PE+jz9YmQiJ3hF2RdX5mWXxFbo7oNNEyCXEL
 l7YBQrx8LXuXgt8TS+JVONyTv60gfXkfvnC/mWApyTA+X28sl2Nwgpxca/cTzX/DQ0Gyei3kY6b
 v4Oix5bZ8e/dafH/EE5YoJvl1egdF1XuIz1K6tqOQ4aAaDf1x9y57Xe/tpFHBxLdT2ZYgMldQHr
 QveNSrzjgj/dr3WNbOewdXSNePQTvP+GkdC9YL+i8JYrY5o2wKMN4b6GnkKZS2nE2i3JBabNfui
 jhqOrLnv1eCL8KzAqeigG6s2PjZNW/Omfas50+0aksARhHLWXTRLN99Qcm3RWSM9HFEZl0axdek
 KwFWgWltd5vd+J2MgiFRycTV+6wxp1Ah0H0m7uiySMhq/cbXDDc4I6Nimr0ofHg==
X-Received: by 2002:a05:620a:4096:b0:94c:94f1:8448 with SMTP id
 af79cd13be357-94c94f19757mr1284624385a.19.1797348343779; 
 Tue, 15 Dec 2026 07:25:43 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:25:43 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 3/3] drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc
Date: Tue, 15 Dec 2026 10:25:39 -0500
Message-ID: <20261215152539.1736889-3-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269990@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-4-alexandre.bury@gmail.com>
 <sashiko-outbox-269990@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Is toggling VIDEO_DIP_ENABLE_GCP_HSW on a live transcoder in
> hsw_update_gcp() actually supported at 8 bpc across all HAS_DDI platforms?

I haven't found anything that says so. The VIDEO_DIP_CTL bit 16 text is
the same in the SKL, KBL, ICL, DG1, TGL and ACM PRMs: "GCP is only
supported with HDMI when the bits per color is not equal to 8. GCP must
be enabled prior to enabling TRANS_DDI_FUNC_CTL for HDMI with bits per
color not equal to 8 and disabled after disabling TRANS_DDI_FUNC_CTL".
The BDW PRM limits it to "HDMI 12 BPC mode", and I couldn't find the HSW
one. So the ordering rule doesn't cover 8 bpc, but neither does the
support statement, even though i915 already enables GCP at 8 bpc, with
empty data, on every DDI HDMI modeset. 8fc0aa6eaa56 also reads bit 16
more broadly ("The only requirement by BSpec for setting the HDMI
infoframes is on DDI platforms to do that before enabling the HDMI
transcoder function"), and hsw_set_infoframes() checks that at any
depth. The HDR infoframe and the DP SDPs are already rewritten on a live
transcoder, though.

The ACM PRM (also display 13) marks bit 16 and the GCP data as double
buffered, so if they latch at the delayed vblank like the other
double-buffered registers, they change with the rest of the fastset.
I've only tested the live change on Alder Lake-N.

Not sending GCP at 8 bpc would also work on my machine, where the
firmware leaves it off. It would change what every DDI HDMI output
sends at 8 bpc, and with firmware that does send GCP at 8 bpc the first
commit would stay a full modeset. I can do that instead, limit the live
change to DISPLAY_VER >= 13, or drop patch 3. Patches 1 and 2 don't
depend on it, but without it the boot commit on my machine stays a full
modeset.
