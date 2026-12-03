Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DB5606A32C
	for <intel-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 18:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OUEiitdD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8939D10E7EC;
	Thu,  3 Dec 2026 18:27:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1543F10E569
 for <intel-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 18:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796322434; x=1827858434;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=MMkzE3Nm2qhGuGdG0Cq+JGywH3gAYv7Mt8T5LlUdNFA=;
 b=OUEiitdD/WHjlMLgHRiIWsgpo634rixV3K5JNlsKYSHEv5H8L28cmpzu
 Naq05qTpiZMj6sEn8IdRFeOZBbMu1NFGLdp4gqeoogDga33jn/oBgdiNJ
 s8PN4/YgvOT+xR3xuJExuQMXn9IXYlrl08GZuF+TF5CNCG/MO1mknBLOI
 RiE+aeUe3LYkpctSAK2tgSyKZKGyIdHawfDRyF/oOoeXEU6ddBZV7wm55
 N22/B8SaWY7gA1j2/+Z9iBIp+g0LFPcMrWOvqav59drbFq6LN7AlwGzXu
 WMEYWNDPJAFUK4awm5OWOJS+ZsqE2dbk4M9mKmmIO4Fotc3ywMZYrPooF Q==;
X-CSE-ConnectionGUID: KIIkyAbqSr+U+vr5TqvVLg==
X-CSE-MsgGUID: KKIVbTInSey+ZgXHmKl6sQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5304850"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5304850"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:27:13 -0800
X-CSE-ConnectionGUID: gRiQ+QA5QbCQmqljQSf3BQ==
X-CSE-MsgGUID: sXcyQbV8QDWpt/cCE/HWFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13709221"
Received: from rabbit.fm.intel.com ([10.36.54.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:27:13 -0800
From: Jonathan Cavitt <jonathan.cavitt@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: alex.zuo@intel.com, jonathan.cavitt@intel.com,
 joonas.lahtinen@linux.intel.com, krzysztof.karas@intel.com
Subject: [PATCH v4] drm/i915/gem: Explicitly return error value from
 eb_relocate helpers
Date: Fri,  4 Dec 2026 02:27:12 +0800
Message-ID: <20261203182712.2952545-1-jonathan.cavitt@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Static analysis issue:

The current implementations of the eb_relocate_vma and
eb_relocate_vma_slow functions cast the return value of
eb_relocate_entry to a signed long in order to determine if an error has
occurred.  This is because the return value of eb_relocate_entry is a
u64 offset value on a success and a negative error value on a failure.

It is improper to perform a cast like this, so just have
eb_relocate_entry (and, by extension, its helper function
relocate_entry) return the error value, storing the offset separately in
a passed u64 pointer.

Interestingly, this value is only used for non-error-checking purposes
in the eb_relocate_vma case.  We can simplify the eb_relocate_vma_slow
case by allowing the passed u64 pointer to be NULL because of this.

v2:
- Modify commit message (Karas)
- Reorder error and offset cases in eb_relocate_vma, as offset and
  error are now uncorrelated (jcavitt)
- Fix uninitialized read issue (jcavitt)

v3:
- Rebase and fix spelling errors

v4:
- Separate put_user error handling (Sashiko)

Signed-off-by: Jonathan Cavitt <jonathan.cavitt@intel.com>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: Krzysztof Karas <krzysztof.karas@intel.com>
---
 .../gpu/drm/i915/gem/i915_gem_execbuffer.c    | 54 +++++++++----------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c b/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
index 7ed23dc392b8..6ee05869661f 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c
@@ -1377,11 +1377,12 @@ static void clflush_write32(u32 *addr, u32 value, unsigned int flushes)
 	}
 }
 
-static u64
+static int
 relocate_entry(struct i915_vma *vma,
 	       const struct drm_i915_gem_relocation_entry *reloc,
 	       struct i915_execbuffer *eb,
-	       const struct i915_vma *target)
+	       const struct i915_vma *target,
+	       u64 *pin_offset)
 {
 	u64 target_addr = relocation_target(reloc, target);
 	u64 offset = reloc->offset;
@@ -1406,13 +1407,16 @@ relocate_entry(struct i915_vma *vma,
 		goto repeat;
 	}
 
-	return target->node.start | UPDATE;
+	if (pin_offset)
+		*pin_offset = target->node.start | UPDATE;
+	return 0;
 }
 
-static u64
+static int
 eb_relocate_entry(struct i915_execbuffer *eb,
 		  struct eb_vma *ev,
-		  const struct drm_i915_gem_relocation_entry *reloc)
+		  const struct drm_i915_gem_relocation_entry *reloc,
+		  u64 *offset)
 {
 	struct drm_i915_private *i915 = eb->i915;
 	struct eb_vma *target;
@@ -1509,7 +1513,7 @@ eb_relocate_entry(struct i915_execbuffer *eb,
 	ev->flags &= ~EXEC_OBJECT_ASYNC;
 
 	/* and update the user's relocation entry */
-	return relocate_entry(ev->vma, reloc, eb, target->vma);
+	return relocate_entry(ev->vma, reloc, eb, target->vma, offset);
 }
 
 static int eb_relocate_vma(struct i915_execbuffer *eb, struct eb_vma *ev)
@@ -1520,6 +1524,7 @@ static int eb_relocate_vma(struct i915_execbuffer *eb, struct eb_vma *ev)
 	struct drm_i915_gem_relocation_entry __user *urelocs =
 		u64_to_user_ptr(entry->relocs_ptr);
 	unsigned long remain = entry->relocation_count;
+	int err = 0;
 
 	if (unlikely(remain > N_RELOC(INT_MAX)))
 		return -EINVAL;
@@ -1551,22 +1556,21 @@ static int eb_relocate_vma(struct i915_execbuffer *eb, struct eb_vma *ev)
 		copied = __copy_from_user_inatomic(r, urelocs, count * sizeof(r[0]));
 		pagefault_enable();
 		if (unlikely(copied)) {
-			remain = -EFAULT;
+			err = -EFAULT;
 			goto out;
 		}
 
 		remain -= count;
 		do {
-			u64 offset = eb_relocate_entry(eb, ev, r);
-			int err;
+			u64 offset = 0;
+			int put_err;
+
+			err = eb_relocate_entry(eb, ev, r, &offset);
+			if (err)
+				goto out;
 
 			if (likely(offset == 0))
 				continue;
-
-			if ((s64)offset < 0) {
-				remain = (int)offset;
-				goto out;
-			}
 			/*
 			 * Write back the presumed offset. We hold the
 			 * objects' dma_resv locks here, so this must not
@@ -1588,7 +1592,7 @@ static int eb_relocate_vma(struct i915_execbuffer *eb, struct eb_vma *ev)
 			 */
 			offset = gen8_canonical_addr(offset & ~UPDATE);
 			pagefault_disable();
-			err = put_user(offset, &urelocs[r - stack].presumed_offset);
+			put_err = put_user(offset, &urelocs[r - stack].presumed_offset);
 			pagefault_enable();
 
 			/*
@@ -1599,8 +1603,8 @@ static int eb_relocate_vma(struct i915_execbuffer *eb, struct eb_vma *ev)
 			 * want. See commit 97a37c919f62 ("drm/i915/gem: Ignore
 			 * readonly failures when updating relocs")
 			 */
-			if (unlikely(err) && 0) {
-				remain = -EFAULT;
+			if (unlikely(put_err) && 0) {
+				err = -EFAULT;
 				goto out;
 			}
 		} while (r++, --count);
@@ -1608,7 +1612,7 @@ static int eb_relocate_vma(struct i915_execbuffer *eb, struct eb_vma *ev)
 	} while (remain);
 out:
 	reloc_cache_reset(&eb->reloc_cache, eb);
-	return remain;
+	return err;
 }
 
 static int
@@ -1618,18 +1622,14 @@ eb_relocate_vma_slow(struct i915_execbuffer *eb, struct eb_vma *ev)
 	struct drm_i915_gem_relocation_entry *relocs =
 		u64_to_ptr(typeof(*relocs), entry->relocs_ptr);
 	unsigned int i;
-	int err;
+	int err = 0;
 
 	for (i = 0; i < entry->relocation_count; i++) {
-		u64 offset = eb_relocate_entry(eb, ev, &relocs[i]);
-
-		if ((s64)offset < 0) {
-			err = (int)offset;
-			goto err;
-		}
+		err = eb_relocate_entry(eb, ev, &relocs[i], NULL);
+		if (err)
+			break;
 	}
-	err = 0;
-err:
+
 	reloc_cache_reset(&eb->reloc_cache, eb);
 	return err;
 }
-- 
2.43.0

