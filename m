Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1794D606A31D
	for <intel-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 13:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fFCxoH91
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EB3510ED58;
	Fri, 11 Dec 2026 13:10:50 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 228A310E146
 for <intel-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 04:38:14 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b4e04eda5aso1802417b3.1
 for <intel-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chrisdown.name; s=google; t=1796963893; x=1797568693;
 darn=lists.freedesktop.org; 
 h=user-agent:content-disposition:content-type:mime-version:cc:to
 :subject:from:message-id:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
 b=fFCxoH91yvr6HHKylY9bw42ChDwhc+qcWm9PA3lmlrAiOFm/AdLrz71GSDsKYfqNmp
 y3GRtcQpwBI4ij77Khj3Kv1ZuG9N6bKI9zHWQaXjnHzJa+qSQUpZAbkpAyH7OKOZplnJ
 qP2VRqDX1yp01f7dcJISEQhAXQqgvR9436h4I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796963893; x=1797568693;
 h=user-agent:content-disposition:content-type:mime-version:cc:to
 :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vos+WnXsukE9aC+4j+CvivqbCdhGR/773tE/nClVDwc=;
 b=gDNsp4tpLhe2bmO8gzXUAwF5gfickB19sP+ovSOvs5J+HYYYw3VUZAKI+EzB2VbpRR
 2zpO0kdyjoewBtYxtmVFWxTRzya56KaVHD5d7tiQS+g6KMBnNWcotJx+j7PL5VqYlQZ+
 Go+QOgqVuakFmIRX8JVxnDnWQhT6P5Mjtu13hFEJ+XbGOZGf+qUTpQD+YNpQk/9HHw4D
 dkrgj4y9NveUC2AE3hyMF8eyK9tZ9nebKJ050lHni/J+WwfxWG2k2zCiQdD0Y1VxGjq6
 d4HhgCSTcmNu9oud0RKQVvaB7kK9U8nkXMhEpwgVwfU/lm9IITOHKCF0Rcr4LF0MuEqI
 0Aag==
X-Forwarded-Encrypted: i=1;
 AL+hErF0CIRw8FV5G7dcyVvhLijW2cH+LuN66B8cIci211leeT2CUvdvQw6mKbXpas7WL6sCMsXrh720Ty0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9pbwuZ+4ijcbbk78UlOVmLcFeu3KY/IpXy7zPrqu38pUpNPIz5
 pZYZdDPPc9x/t7Be9og10F6dl0K/xB5G1c3Qn+4NqsjIJr2KnKttAaHVe7il7ZyfdrE=
X-Gm-Gg: AZFdTZd632crVNDPeCN5SS/ZpfQeSiwDK5WHF8kMfd0WkT50LZm1UNJ4DIIcFqJbg9f
 N8lSkJKLrt4tFurfMu/ECOF9l9Z2F3JdOicQU5Dy4iIy+8z9E1MmhyClTZeO/A41s2m24jiOu+F
 AKIMERlfTUEUaw0a23BC1tqTuqCj0b4hGhwZ2CC4C1hzFD527pLfP3Y6YDxIwIBLSYWuwCd+KaM
 rRTKcM6lIGsrUaNdOp7JT4SEerikC1pdTm5MV0FEsQSXwcuMhn568QjjrHmy1e3FQyX7vLGZGn7
 XlswClWKzARjgvmp12MScE/oRhkzKbR2YEvd49mxRCbjpCz6m4vwziTGKGt7PAOLYNKW+I9vpIA
 Np0pq6p542ggk4gUDoooPHbIATTVLyzcoXYl8IWKcPFI+4+g3zCMa29g/e2D+c0kcz/tYAz5TH4
 XoVn3PISJGmbjfaJFbUl7s6QVMYk7KFBSHB1g+t6iYQzWfqrkyz1ccG6Imq6/vGaft8wihchSPx
 9PUD3BSIzvFC6aLZGW9Keb8q1Vt5vr9RJmJWhze3LL5BujKxYGeX7meSMIXV/UIwUNRyOzIF30i
 iiYUS/1nzaIEmrYIjExiO7HBT8DX9I72lGYZFhER4iqAQOsQU//OJ8CzYHDlX722V/Z6GmW2EEU
 F3LWbUgd5uQD2f4aruOKW7apDVsk3wl7ipb6sl6s3ob91CR+MwZQ5i1SbOQvMgD81Lq+uxwR+Ux
 gkLh9nNBvOhhAemFPZW07/bsNj0UpMcSiqCzyEqudxTVB6cykwc62GqSYmAxqcKswgb8bmQBw0S
 Lp+LqE1/rrKLG5Ocrc=
X-Received: by 2002:a05:690c:102:b0:8b5:6339:20d9 with SMTP id
 00721157ae682-8b75eaefd94mr7356297b3.40.1796963893017; 
 Thu, 10 Dec 2026 20:38:13 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ebd31fbsm5720777b3.30.2026.12.10.20.38.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 20:38:12 -0800 (PST)
Date: Thu, 10 Dec 2026 23:38:10 -0500
Message-ID: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm/memory: don't let apply_to_page_range() get any more users
To: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Juergen Gross <jgross@suse.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 xen-devel@lists.xenproject.org, Peter Zijlstra <peterz@infradead.org>,
 Christoph Hellwig <hch@lst.de>, kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Mailman-Approved-At: Fri, 11 Dec 2026 13:10:49 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

apply_to_page_range() lets a driver write user PTEs directly without any
of the checks which vmf_insert_pfn() and friends do. Drivers should
absolutely not be (ab)using it.

Unexporting it needs longer term discussion about what to do with i915,
gntdev, and privcmd, but for now let's make sure the tumour cannot grow
any further in the interim.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memory.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..9abcc4e3a06a 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
 {
 	return __apply_to_page_range(mm, addr, size, fn, data, true);
 }
-EXPORT_SYMBOL_GPL(apply_to_page_range);
+EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
 
 /*
  * Scan a region of virtual memory, calling a provided function on

base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
-- 
2.56.1

