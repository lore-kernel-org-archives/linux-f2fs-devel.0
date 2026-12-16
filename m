Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06190606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YmkG0Ywl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mBcgnvTC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lCX7+83b;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwxrKGtT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=foxwd00zL44xrskyaBp0isC66n2yb5hGKtq6fCObJZs=; b=YmkG0Ywlv3lT/UMc9Pk9v9sSmh
	k0rTxt30aqfjQFgsnGGTL27vQwnjOP09uS/ow12exo2B6GOXASoavqXot+mbTFPFuq+txMIc7cTIH
	Fl57PiKYoacZZtWMo9rAz+zwSj8I9vtCXHsLdMqYvd5GE4uivA1qvHhlb13pAv54aJt4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdf7L-000000005UU-3Y2e;
	Wed, 16 Dec 2026 02:51:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdf78-000000005UG-2cgT
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 02:51:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tvIhkfdyag7NeTiSNqdoa3QayulhtYlHsrzBP/R77/E=; b=mBcgnvTC6/f6lnohq0iNIlYa9a
 SzsiTwnIVOAPmUdH5sDpVb+DWTKoxa62d3CH6PqzUZpTjDDkDhMSPmd8qe5ONyG3gERhyslsffZTu
 CoQMF7jh17neBpknbVZ2qTWn8++bgMnHXRvngSH4RHKt02LvO6EM9VddhlEowkgQ257c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tvIhkfdyag7NeTiSNqdoa3QayulhtYlHsrzBP/R77/E=; b=lCX7+83bXmYmodh0iBg62fjEgo
 tLXqIC6uFq+zrT3169xLXLTPCmI7K6bIXrdbmRWzhNQFkE9bG6SECp6rQ3ZGtci8SmUb2wHFqSyF1
 t4KbxIgpTLSVxhWBD8or+5O4rQ6wyaz8Ofgc8m11e81/gmmASEGkrb1M2DOBSP2VwAVQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdf78-000000006DN-03ul
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 02:51:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 76DEE451EE;
 Wed, 16 Dec 2026 02:51:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73E141F00936;
 Wed, 16 Dec 2026 02:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797389488;
 bh=tvIhkfdyag7NeTiSNqdoa3QayulhtYlHsrzBP/R77/E=;
 h=From:To:Cc:Subject:Date;
 b=YwxrKGtTloxhE91WwmmH+zR9BDTZ+OBZj2DQ7GBZstA+uf0gRCKVYcRtByoV6mtt2
 cAaRRZBO/O5qXc1ZF26KmSAtCl9HrwiHIJQlARvNcarXUCwcUzbiX8JPxWXrAriIL3
 fKcfoKwHpLkTiQptCfy79ZNkSTv4LW7ejHjicd9GBK7mcKwG1F6sdKgYEDk/gv/1Po
 ByYViBdcl/mSKcmz8kCmisTaUshLLyXKSgaykiBNxVKEir+6xUR8jxJVKvkevCZbGt
 5XvmKQEERyKdhXGDl/VSzuqJfsgNYfEDSYfSK6mPSRQIM/1ZlsCeAgaseDO+AmKFR9
 Cw3DmRptCns1Q==
To: jaegeuk@kernel.org
Date: Wed, 16 Dec 2026 02:51:22 +0000
Message-ID: <20261216025121.2720621-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdf78-000000006DN-03ul
Subject: [f2fs-dev] [PATCH v2] f2fs: cache: use refcount_t for
 f2fs_cached_block.refcount
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: kernel test robot <lkp@intel.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

Kernel test robot reports a coccinelle warning:

  fs/f2fs/cache.c:147:5-24: WARNING: atomic_dec_and_test variation before object free at line 148.

Convert f2fs_cached_block->refcount from atomic_t to refcount_t and
initialize the radix tree reference with refcount_set(&e->refcount, 1)
upon insertion in f2fs_insert_cache(), so that refcount_inc()/
refcount_add()/refcount_dec()/refcount_dec_and_test()/
refcount_sub_and_test() can be used for reference counting and
saturation protection.

Fixes: 4e80250bcfbc ("f2fs: cache: implement metadata cache")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261212215246.InZo46N3-lkp@intel.com/
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- relocate f2fs_bug_on() before refcount_dec() to check refcount correctly
  in f2fs_do_truncate_cache()
 fs/f2fs/cache.c | 26 +++++++++++---------------
 fs/f2fs/cache.h |  3 ++-
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/fs/f2fs/cache.c b/fs/f2fs/cache.c
index 55837b7fd75c..5804691e3192 100644
--- a/fs/f2fs/cache.c
+++ b/fs/f2fs/cache.c
@@ -127,15 +127,12 @@ void f2fs_start_cache_writeback(struct f2fs_cached_block *entry)
 
 static void f2fs_cache_pin(struct f2fs_cached_block *entry)
 {
-	atomic_add(F2FS_CACHE_PIN_BIAS, &entry->refcount);
+	refcount_add(F2FS_CACHE_PIN_BIAS, &entry->refcount);
 }
 
 static void f2fs_cache_unpin(struct f2fs_cached_block *entry)
 {
-	int ref = atomic_sub_return(F2FS_CACHE_PIN_BIAS, &entry->refcount);
-
-	WARN_ON_ONCE(ref < 0);
-	if (!ref)
+	if (refcount_sub_and_test(F2FS_CACHE_PIN_BIAS, &entry->refcount))
 		f2fs_free_cache(entry);
 }
 
@@ -158,13 +155,13 @@ void f2fs_end_cache_writeback(struct f2fs_cached_block *entry)
 	f2fs_cache_unpin(entry);
 }
 
-static int f2fs_cache_refcount(struct f2fs_cached_block *entry)
+static unsigned int f2fs_cache_refcount(struct f2fs_cached_block *entry)
 {
-	return atomic_read(&entry->refcount);
+	return refcount_read(&entry->refcount);
 }
 
 /* the number of regular references, excluding the temporary ones */
-static int f2fs_cache_users(struct f2fs_cached_block *entry)
+static unsigned int f2fs_cache_users(struct f2fs_cached_block *entry)
 {
 	return f2fs_cache_refcount(entry) & (F2FS_CACHE_PIN_BIAS - 1);
 }
@@ -184,13 +181,12 @@ static void f2fs_free_cache(struct f2fs_cached_block *entry)
 
 void f2fs_cache_get(struct f2fs_cached_block *entry)
 {
-	atomic_inc(&entry->refcount);
+	refcount_inc(&entry->refcount);
 }
 
 static bool f2fs_cache_put(struct f2fs_cached_block *entry)
 {
-	WARN_ON_ONCE(!f2fs_cache_refcount(entry));
-	if (atomic_dec_and_test(&entry->refcount)) {
+	if (refcount_dec_and_test(&entry->refcount)) {
 		f2fs_free_cache(entry);
 		return true;
 	}
@@ -225,7 +221,7 @@ static struct f2fs_cached_block *f2fs_create_cache(
 	}
 	entry->index = index;
 
-	atomic_set(&entry->refcount, 0);
+	refcount_set(&entry->refcount, 0);
 	if (!IS_COMPRESS_CACHE(cache))
 		entry->next_entry = NULL;
 	else
@@ -260,7 +256,7 @@ static struct f2fs_cached_block *f2fs_insert_cache(
 		f2fs_bug_on(cache->sbi, ret);
 
 		/* radix tree referenced cache entry */
-		f2fs_cache_get(e);
+		refcount_set(&e->refcount, 1);
 		f2fs_bug_on(cache->sbi, !list_empty(&e->list));
 		list_add_tail(&e->list, &cache->lru_list);
 		cache->num_entries++;
@@ -488,8 +484,8 @@ static void f2fs_do_truncate_cache(struct f2fs_cached_block *entry,
 	entry->cache = NULL;
 	cache->num_entries--;
 
-	atomic_dec(&entry->refcount);
-	f2fs_bug_on(cache->sbi, !f2fs_cache_refcount(entry));
+	f2fs_bug_on(cache->sbi, f2fs_cache_refcount(entry) <= 1);
+	refcount_dec(&entry->refcount);
 
 	f2fs_bug_on(cache->sbi, list_empty(&entry->list));
 	list_del_init(&entry->list);
diff --git a/fs/f2fs/cache.h b/fs/f2fs/cache.h
index cd017c1b188f..5f5e1612ffd0 100644
--- a/fs/f2fs/cache.h
+++ b/fs/f2fs/cache.h
@@ -13,6 +13,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 #include <linux/types.h>
+#include <linux/refcount.h>
 
 struct f2fs_rwsem;
 struct f2fs_io_info;
@@ -29,7 +30,7 @@ struct f2fs_cached_block {
 	unsigned long index;		/* key in radix tree, (meta/compress: pba, node: nid) */
 	unsigned long state;		/* cache entry state (e.g., Dirty, UpToDate) */
 	void *data;			/* blocksize-aligned memory (4KB or 16KB) */
-	atomic_t refcount;		/* reference count */
+	refcount_t refcount;		/* reference count */
 };
 
 struct f2fs_sb_info;
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
