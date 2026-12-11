Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FC3606A68D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XD05TvVf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ItIfDH3n;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ESga3bpi;
	dkim=neutral header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=HQQM4VWV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=INvv8e0QGhuHCfQxkMsWleh+HqRTkuccOtiLU2Wn11w=; b=XD05TvVfYzcusp0xsHonrjCaNk
	7EZN4CbOqxWW4aAY2ojw/dRAJb3JGuQH9yJhtpvCWuvkan5yyAiAFyU4AkZO6rqpXSMOHVTki0p5L
	iBf3f2tQyXsYvqlpgFI2H3nNe4r3flzj5hUFc14GIgNdNnbIvXUCxIDblZvDoeTtcdtI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbqkd-000000006iO-3kM5;
	Fri, 11 Dec 2026 02:52:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <Zhiguo.Niu@unisoc.com>) id 1xbqkc-000000006iH-2PXL
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 02:52:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Tg1RhaVQcZD4DQHDDpITJ9atBHMV+lAS+IoJAFGpauk=; b=ItIfDH3nzmFqiG/xjas594EKDB
 n5FbgS5Vjmp61SbCom29z6y2y/t8PVgDvpWU9tAzT6mkAhgCMYwQdphv1INQoXaRWWJGVsMpJPB3I
 zVyELyISsjYnwCjJIjxOwMN0xJZRWUof85jlbCxY403uoKxSORTM2B2n9QNqHWkSKAYQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
 Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Tg1RhaVQcZD4DQHDDpITJ9atBHMV+lAS+IoJAFGpauk=; b=ESga3bpikvMrTE0Ohtl4M34+Cb
 A+nj5emAMKK+WFg5WYh7G1YlyDELELNqwen/SB46U89VvHg+j9EOD/jS5d1FvfCXWTnJCs/kvBS0b
 g77jCRbT4SkNbOu990WCX/dR405gwUUkTbXQ3mOGSs8ne3nNmGs27ORFCfvMMA38Pwcg=;
Received: from mx1.unisoc.com ([222.66.158.135] helo=SHSQR01.spreadtrum.com)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbqkb-000000007NV-0wQM
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 02:52:50 +0000
Received: from dlp.unisoc.com ([10.29.3.83])
 by SHSQR01.spreadtrum.com with ESMTPS id 6BB2qBp0032689
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Fri, 11 Dec 2026 10:52:11 +0800 (+08)
 (envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
 by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jlvH33Pgbz1VVX;
 Fri, 11 Dec 2026 10:51:43 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Fri, 11 Dec 2026 10:52:09 +0800
To: <jaegeuk@kernel.org>, <chao@kernel.org>
Date: Fri, 11 Dec 2026 10:51:55 +0800
Message-ID: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: SHCAS03.spreadtrum.com (10.0.1.207) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL: SHSQR01.spreadtrum.com 6BB2qBp0032689
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
 s=default; t=1796957544;
 bh=Tg1RhaVQcZD4DQHDDpITJ9atBHMV+lAS+IoJAFGpauk=;
 h=From:To:CC:Subject:Date;
 b=HQQM4VWVDgM4hNbVHkCf9YEmRI8NtfjyALuEADG9ROEvzgLQTd3YcRaO3eyY8Rwbq
 ugzWKU5X73GSPYCd5hf4WgZNX538BdYiqyT0pcsw830xC1oLa9AQ83nc0rGQ3CPWLM
 m7/JIVlnkG/7rxJ7megv1AkpU1BwEUpye7EwgWDo0sh7Sd8nb4lyiRBaOhR4eaK0wP
 1DcL+M+I4K5v9KGbNN1UgbMUX8LB/phW4M9IH6b1jegeqcSGBnDYiNPydsUZXgHhqO
 /iOnuuJMEHvAtkQWSC/iWsZc6/IxQ5uua4Ygx4iNGBIPebolmooem2Ix/7vgFt1Zss
 cpXLIwRk5F86w==
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbqkb-000000007NV-0wQM
Subject: [f2fs-dev] [PATCH v2 1/3] f2fs: remove unused codes left by cache
 conversion
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Zhiguo Niu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Zhiguo Niu <zhiguo.niu@unisoc.com>
Cc: ke.wang@unisoc.com, zhiguo.niu@unisoc.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cache conversion left three pieces of unused codes:

- The extern declaration of f2fs_compress_aops was added for the
  compress cache, but its only user was removed when the compressed
  inode switched to the cache implementation. No definition exists
  in the tree and nothing references the declaration.

- folio_get_f2fs_data() and folio_set_f2fs_data() are leftovers from
  the old page-private mechanism and are not referenced anywhere.

- iostat_set_post_read_ctx() is never called because the post-read
  context is assigned directly at both call sites.

Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

---
v2: no change
---
 fs/f2fs/f2fs.h   | 20 --------------------
 fs/f2fs/inode.c  |  4 ----
 fs/f2fs/iostat.h | 11 -----------
 3 files changed, 35 deletions(-)

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index e9ef37be869e..e15c2e8b04ef 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -2910,26 +2910,6 @@ F2FS_FOLIO_PRIVATE_CLEAR_FUNC(reference, REF_RESOURCE);
 F2FS_FOLIO_PRIVATE_CLEAR_FUNC(gcing, ONGOING_MIGRATION);
 F2FS_FOLIO_PRIVATE_CLEAR_FUNC(atomic, ATOMIC_WRITE);
 
-static inline unsigned long folio_get_f2fs_data(struct folio *folio)
-{
-	unsigned long data = f2fs_folio_get_private_flags(folio);
-
-	if (!test_bit(F2FS_FOLIO_PRIVATE_NOT_POINTER, &data))
-		return 0;
-	return data >> F2FS_FOLIO_PRIVATE_MAX;
-}
-
-static inline void folio_set_f2fs_data(struct folio *folio, unsigned long data)
-{
-	data = (1UL << F2FS_FOLIO_PRIVATE_NOT_POINTER) |
-	       (data << F2FS_FOLIO_PRIVATE_MAX);
-
-	if (!folio_test_private(folio))
-		folio_attach_private(folio, (void *)data);
-	else
-		folio->private = (void *)((unsigned long)folio->private | data);
-}
-
 static inline void dec_valid_block_count(struct f2fs_sb_info *sbi,
 						struct inode *inode,
 						block_t count)
diff --git a/fs/f2fs/inode.c b/fs/f2fs/inode.c
index 2bc15fa192be..234a29b378e7 100644
--- a/fs/f2fs/inode.c
+++ b/fs/f2fs/inode.c
@@ -21,10 +21,6 @@
 
 #include <trace/events/f2fs.h>
 
-#ifdef CONFIG_F2FS_FS_COMPRESSION
-extern const struct address_space_operations f2fs_compress_aops;
-#endif
-
 #define NUM_PREALLOC_EVICT_INODE_WORK 8
 
 static struct kmem_cache *evict_inode_work_cache;
diff --git a/fs/f2fs/iostat.h b/fs/f2fs/iostat.h
index 61c6bc8e3119..2025225b5bed 100644
--- a/fs/f2fs/iostat.h
+++ b/fs/f2fs/iostat.h
@@ -60,13 +60,6 @@ static inline struct bio_post_read_ctx *get_post_read_ctx(struct bio *bio)
 	return iostat_ctx->post_read_ctx;
 }
 
-static inline void iostat_set_post_read_ctx(struct bio *bio, void *ctx)
-{
-	struct bio_iostat_ctx *iostat_ctx = bio->bi_private;
-
-	iostat_ctx->post_read_ctx = ctx;
-}
-
 extern void iostat_update_and_unbind_ctx(struct bio *bio);
 extern void iostat_alloc_and_bind_ctx(struct f2fs_sb_info *sbi,
 		struct bio *bio, struct bio_post_read_ctx *ctx);
@@ -88,10 +81,6 @@ static inline struct bio_post_read_ctx *get_post_read_ctx(struct bio *bio)
 {
 	return bio->bi_private;
 }
-static inline void iostat_set_post_read_ctx(struct bio *bio, void *ctx)
-{
-	bio->bi_private = ctx;
-}
 static inline int f2fs_init_iostat_processing(void) { return 0; }
 static inline void f2fs_destroy_iostat_processing(void) {}
 static inline int f2fs_init_iostat(struct f2fs_sb_info *sbi) { return 0; }
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
