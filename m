Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EA7606A337
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 26 Dec 2026 08:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EXijshP0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HFWK413U;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TscBpKoY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=1q3ZU7JXijFuUSLuKN46OjGcwASuf7WVnyj/q7P9NwA=; b=EXijshP0lWxOs+mvWFS/mIoBKh
	iVwS7yzK56NtoEeGtv5UsLuno3QErAUtSM7+eW2hddM0JVim44lHgSDZ1ZFNp6WtdRumHrqlcUrw7
	mjxQ8zL6jDbcTB4mPKIk6rps0szth6rV1+VusWZBH70YYGIKhVnAjpGDIusmZlJ9HG2E=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhNVY-000000001uU-28n1;
	Sat, 26 Dec 2026 08:52:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xhNVX-000000001uO-0Mcq
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 08:52:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XurKa17qvqOWUmDEQ3novjWf4u35zWu3cFSiZxDLILM=; b=HFWK413UAHJnF683ApF+NnOweG
 nPKsYTR1ezLUaDUPoMS0DAJCN9R2trPVKCmYCKs3I42H2AI23U3w8xIrvpbWufjpXTvVP0YjfORd3
 aIvd7AF46CllsLxVhQluefcbUus6knWzWNjhdEkI5IvNIcydnjanPNXdQTBDm7ooxGcU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
 Subject:Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XurKa17qvqOWUmDEQ3novjWf4u35zWu3cFSiZxDLILM=; b=TscBpKoYSYkkdFa1alqKwuOROs
 D/Ia5VgjJRKfMSt2fIDbyuxribRupk1FrCYqvm3TNWqw8mxdGXW9tg3ApWtimWXH6mtH2qdPHHW2n
 A721SPSBQnMcyxi2fvaN8M6VT4QYkF9seyV2ZvL8UMAxGGwQNyNFidpQHo/A66M7Rcto=;
Received: from mail-dy2-f5.google.com ([74.125.229.5])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhNVW-000000007ps-1PRq
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 08:52:06 +0000
Received: by mail-dy2-f5.google.com with SMTP id
 5a478bee46e88-38ac0bf9bbfso2424889eec.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 00:52:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798275121; x=1798879921;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XurKa17qvqOWUmDEQ3novjWf4u35zWu3cFSiZxDLILM=;
 b=09kbOQsIIYXOpP1L/wnwpTSR1llSD2UPADdfx5S1WJ8IYrn6G4W+Tc3D0upn7PCOX5
 W14i6rdrPWfaDqG+l24GaJeVaGTp+usacFN0CpzHereEtolM0SW9yVwJ0vp+KS78P1V4
 l6WVMhyv/Pf5yJbwNgSs047Rvl40GxRwGEa3M3g1tUBQCTsicvv/ED4Ej3/dPuzBrcUQ
 ehWjs7lwGCCY7ev8WRUjTrGnxIIVk1FHipQyN5gHGChC+5lHK4Q9MzOWM/bKGElD+e8J
 bwszXTOv6Vw04VE7b36ebr00TmPfUcpCkaofciqu2JXbsDgXEpyGglhVfio6yEScXqHi
 yizg==
X-Gm-Message-State: AB4q+uHsUn63lsI11mhEqRvnEUv2iiR74ItTTZeBUO0EbNRoI1WWUWks
 Gj2iZJ49OwL/Fty0HS3sfaN/eBOgiJ5arRMQ9mrsAwvlmJAMYECTSACw
X-Gm-Gg: AZFdTZcoZNE4Bo5F38lSjk9jVMH9NAbz1KLX2lhubNJAQPxFQfSUrjEtbnwubTcauTR
 epN1HCrXiBEoMEwO5p6twOztctBtX64L0seXEbh2lAr8tCuG/fi6NsnM6xFdZCyE7ZZWo2wBs8M
 pjGpn9gS3F5mp6nrqpvWQVoYfQJooQvbSJZrnxSAh4Dp0uzYb+ni/f/QSeI8Cf1+kHLA21dEEzD
 FBQbHnzqv3Ob0yYVaYi8ZEb2tID5xMWTw1+ZTAsUUkG5NXVe/gFfRlOOdA8JYb+kt2RlK3N8j3g
 R8p0xynEa8lWgO6MttdqfuktuBfgazkZNC0g9SPzGQacly2LZMkLAdVPNac0iQXSO8DhmXdFesL
 vDLNG8o0qAsXQy1GiUqQ0Fd5VoGCsx8LCqpFdMY/sO/8RGg4OYDq6h7ZK2Oq3ZdVFo2/OiTXJjq
 SIgfr95zYWib8LX2xpIUXkdiJ7lUkLda1Fd8m3FuucoXhoceTdI/3Q+w+B9EKDceovyHbWXqaaa
 V2/fxfb2XphsjDom28XpqvfhEtv2pm0I7tbEmxd7kwfgZiB65+AJx7F5kZ6Sj0Ux9EYbv5Rwqez
 xrfdXyGCyYsfFxN3ByogcuHIigNO841EURdYO7crN1LYJ6SoNXU=
X-Received: by 2002:a05:7300:d0c:b0:38a:59bd:592d with SMTP id
 5a478bee46e88-38b1429a18emr21372377eec.0.1798275120595; 
 Sat, 26 Dec 2026 00:52:00 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24cecsm7202543eec.10.2026.12.26.00.51.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 00:52:00 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
Date: Sat, 26 Dec 2026 16:51:56 +0800
Message-ID: <20261226085156.2926933-1-yifeichu24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.5 (+)
X-Headers-End: 1xhNVW-000000007ps-1PRq
Subject: [f2fs-dev] [PATCH] f2fs: fix casefolding of long filenames
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_init_casefolded_name() allocates a F2FS_NAME_LEN-byte buffer and
passes that size to utf8_casefold().  The Unicode helper needs room for
a trailing NUL as well as the folded name, so it rejects names whose
folded representation is at least F2FS_NAME_LEN bytes.  This includes
valid 255-byte ASCII names and shorter UTF-8 names that expand during
normalization.

In strict-encoding mode, this makes otherwise valid names unusable.  In
non-strict mode, F2FS falls back to hashing the unfolded name, and
f2fs_match_name() performs a case-sensitive comparison.  The VFS
casefolded dentry operations still consider equivalent names identical,
so the filesystem and dcache can disagree about which file a name
references.

Use a PATH_MAX-sized cache object for the temporary folded name, as
ext4 does when hashing casefolded names.  This leaves the on-disk
F2FS_NAME_LEN limit unchanged while allowing the normalized form and its
terminator to fit.  Also use generic_ci_match() for casefolded
directories when the encryption key is available, even if no folded
name was cached.

For names that previously failed to fold, the on-disk directory hash
was computed from the original spelling.  Since the corrected code uses
the folded spelling, a hash-only search would miss those existing
entries.  Retry such lookups linearly when the folded name is at least
F2FS_NAME_LEN bytes, including in LOOKUP_PERF mode.  This is limited to
the names affected by the old buffer limit and preserves access across
upgrades without changing directory entries or the on-disk format.

Fixes: 950d47f23352 ("f2fs: optimize case-insensitive lookups")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/f2fs/dir.c   | 10 ++++++----
 fs/f2fs/super.c | 2 +-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/f2fs/dir.c b/fs/f2fs/dir.c
--- a/fs/f2fs/dir.c
+++ b/fs/f2fs/dir.c
@@ -76,7 +76,7 @@
 			return -ENOMEM;
 
 		len = utf8_casefold(sb->s_encoding, fname->usr_fname,
-				    buf, F2FS_NAME_LEN);
+				    buf, PATH_MAX);
 		if (len <= 0) {
 			kmem_cache_free(f2fs_cf_name_slab, buf);
 			if (sb_has_strict_encoding(sb))
@@ -211,7 +211,8 @@
 	struct fscrypt_name f;
 
 #if IS_ENABLED(CONFIG_UNICODE)
-	if (fname->cf_name.name)
+	if (IS_CASEFOLDED(dir) &&
+	    (!IS_ENCRYPTED(dir) || fscrypt_has_encryption_key(dir)))
 		return generic_ci_match(dir, fname->usr_fname,
 					&fname->cf_name,
 					de_name, de_name_len);
@@ -389,8 +390,9 @@
 
 out:
 #if IS_ENABLED(CONFIG_UNICODE)
-	if (f2fs_should_fallback_to_linear(dir) &&
-		IS_CASEFOLDED(dir) && !de && use_hash) {
+	if ((f2fs_should_fallback_to_linear(dir) ||
+	     fname->cf_name.len >= F2FS_NAME_LEN) &&
+	    IS_CASEFOLDED(dir) && !de && use_hash) {
 		use_hash = false;
 		goto start_find_entry;
 	}
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -505,7 +505,7 @@
 static int __init f2fs_create_casefold_cache(void)
 {
 	f2fs_cf_name_slab = f2fs_kmem_cache_create("f2fs_casefolded_name",
-						   F2FS_NAME_LEN);
+						   PATH_MAX);
 	return f2fs_cf_name_slab ? 0 : -ENOMEM;
 }
 
-- 
2.47.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
