Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECDC606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X5ade8Jq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TDENRiKt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ixegHBo7;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLvNnJNO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sIQ5BGACvEXwiTqlEVgDjtRJyJSGnpmV0nNdwYu+nKk=; b=X5ade8Jqsu2VFVvRw5ZRylIlxp
	RhQKOpNz6j/VrJy52ukDlBCEz/cjLeaNrnZyA8LwX6tg5TamXME0OFFAwhYZTG5JHyEYQ/9bwiVG1
	l1ISYOThp65UxS1hYG+GYlDwkQCiFBoxBEBoBuTRLGnF9oFJRI7DL7mIyo9qTgO6patc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj4Lq-000000005FP-32zJ;
	Thu, 31 Dec 2026 00:49:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xj4Lp-000000005FJ-2WXk
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 00:49:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MBbg3vOSU1zrUHlcx9sYz3Agjfc4qXnaZQuzQNmy93g=; b=TDENRiKtrIy1YShp9SGfYnWmbU
 oSldY/YpV/e31oG4EVwXM5chiABbeHsH9+BrNr7LwFv9J68kMKqu50vuy+3GZ7o7aRl7Rp8BZew6j
 YB5qUPi2OT2oP0918egPRV9uZiwLUim5jGtEHPUheIdH9mXBFkuDrkrz+KqbkCMs25Pg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MBbg3vOSU1zrUHlcx9sYz3Agjfc4qXnaZQuzQNmy93g=; b=ixegHBo7MG/W2pHA0ejUS8b1ZF
 klO36pqSPYI8XHHsCpM2ax6DX3fri0ix8IM4ZoQNpVPbFM1+NgXTLhTRu6P4XM9BF8ORNqJL9Sh5e
 Oa/BF5ue11Jl9YMGb3XPP5og6RUNyGpoK57Do+BUyTvHK1AdQ+EBfgyglwHcVhbS0cgw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj4Lo-000000000FA-3an3
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 00:49:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 35E5F601FA
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 00:48:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB2F51F000DA;
 Thu, 31 Dec 2026 00:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798678138;
 bh=MBbg3vOSU1zrUHlcx9sYz3Agjfc4qXnaZQuzQNmy93g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=DLvNnJNO2tijVAkpiO90jU5bi3PmKwDbg6OjuhmdEW3DNmnajZRtLr8QBSrGvIkqT
 05FfBAR4T1x7ZB3d1iur8mmrlQC4xltIcXYEsQqLK45wo79c5Li3ki2zhGrHc7Qfyj
 U2UxPq+VnO/w24CNR7Oqva4y+e6lEuVupTX5D5xs5GB0fJy8Y/srZc3j66uUicherr
 g9A2+E4iNdreUH+k/LMDKFFxdzJEUuyh86MlioF0/OTXGfNyyD7Gd9JTfHOJEBcOnf
 KPgYTCyvUzwWATF9boQ/+MDUpBpSSLVN+vlHDCwNXmc8L1LO4uNxpGUlB9JdFiBT6q
 IwHci3rA/3NWw==
To: linux-f2fs-devel@lists.sourceforge.net
Date: Thu, 31 Dec 2026 00:48:58 +0000
Message-ID: <20261231004858.171215-1-jaegeuk@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230192004.2433114-1-jaegeuk@kernel.org>
References: <20261230192004.2433114-1-jaegeuk@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xj4Lo-000000000FA-3an3
Subject: [f2fs-dev] [PATCH v2] f2fs: unify bio crypt context setup and merge
 checks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, f2fs_set_bio_crypt_ctx() is duplicated right after every
__bio_alloc() call in the page I/O paths (f2fs_submit_page_bio(),
f2fs_merge_page_bio(), and f2fs_submit_page_write()), while
f2fs_crypt_mergeable_bio() is checked alongside io_is_mergeable() in
f2fs_submit_page_write(). Meanwhile, the cache I/O paths
(f2fs_submit_cache_read() and f2fs_submit_cache_write()) bypass both
helpers even for GC data I/O where fio->folio is populated.

Move f2fs_set_bio_crypt_ctx() into __bio_alloc() and
f2fs_crypt_mergeable_bio() into io_is_mergeable(), guarded by
fio->folio so that metadata and node cache I/O are unaffected while
all folio-backed I/O (including cache-based GC data I/O) goes through
the same crypto context and mergeability helpers.

No functional change.

Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
---
 fs/f2fs/data.c | 79 +++++++++++++++++++++++---------------------------
 1 file changed, 36 insertions(+), 43 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c5957a149cfd..5ef0a20c0b6f 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -624,6 +624,21 @@ static blk_opf_t f2fs_io_flags(struct f2fs_io_info *fio)
 	return op_flags;
 }
 
+static void f2fs_set_bio_crypt_ctx(struct bio *bio, const struct inode *inode,
+				  pgoff_t first_idx,
+				  const struct f2fs_io_info *fio,
+				  gfp_t gfp_mask)
+{
+	/*
+	 * The f2fs garbage collector sets ->encrypted_page or ->is_cache
+	 * when it wants to read/write raw data without encryption.
+	 */
+	if (!fio || (!fio->encrypted_page && !fio->is_cache))
+		fscrypt_set_bio_crypt_ctx(bio, inode,
+				(loff_t)first_idx << inode->i_blkbits,
+				gfp_mask);
+}
+
 static struct bio *__bio_alloc(struct f2fs_io_info *fio, int npages)
 {
 	struct f2fs_sb_info *sbi = fio->sbi;
@@ -661,33 +676,22 @@ static struct bio *__bio_alloc(struct f2fs_io_info *fio, int npages)
 	if (fio->io_wbc)
 		wbc_init_bio(fio->io_wbc, bio);
 
+	if (fio->folio)
+		f2fs_set_bio_crypt_ctx(bio, fio_inode(fio),
+			fio->is_cache ? 0 : F2FS_FIO_LBLK(fio),
+			fio, GFP_NOIO);
 	return bio;
 }
 
-static void f2fs_set_bio_crypt_ctx(struct bio *bio, const struct inode *inode,
-				  pgoff_t first_idx,
-				  const struct f2fs_io_info *fio,
-				  gfp_t gfp_mask)
-{
-	/*
-	 * The f2fs garbage collector sets ->encrypted_page when it wants to
-	 * read/write raw data without encryption.
-	 */
-	if (!fio || (!fio->encrypted_page && !fio->is_cache))
-		fscrypt_set_bio_crypt_ctx(bio, inode,
-				(loff_t)first_idx << inode->i_blkbits,
-				gfp_mask);
-}
-
 static bool f2fs_crypt_mergeable_bio(struct bio *bio, const struct inode *inode,
 				     pgoff_t next_idx,
 				     const struct f2fs_io_info *fio)
 {
 	/*
-	 * The f2fs garbage collector sets ->encrypted_page when it wants to
-	 * read/write raw data without encryption.
+	 * The f2fs garbage collector sets ->encrypted_page or ->is_cache
+	 * when it wants to read/write raw data without encryption.
 	 */
-	if (fio && fio->encrypted_page)
+	if (fio && (fio->encrypted_page || fio->is_cache))
 		return !bio_has_crypt_ctx(bio);
 
 	return fscrypt_mergeable_bio(bio, inode,
@@ -952,7 +956,6 @@ int f2fs_submit_page_bio(struct f2fs_io_info *fio)
 	struct folio *fio_folio = fio->folio;
 	struct folio *data_folio = fio->encrypted_page ?
 			page_folio(fio->encrypted_page) : fio_folio;
-	pgoff_t fio_lblk = F2FS_FIO_LBLK(fio);
 	size_t bio_offset;
 	size_t bio_len;
 
@@ -969,9 +972,6 @@ int f2fs_submit_page_bio(struct f2fs_io_info *fio)
 
 	/* Allocate a new bio */
 	bio = __bio_alloc(fio, 1);
-
-	f2fs_set_bio_crypt_ctx(bio, fio_folio->mapping->host,
-			fio_lblk, fio, GFP_NOIO);
 	bio_add_folio_nofail(bio, data_folio, bio_len, bio_offset);
 
 	if (!is_read_io(fio->op))
@@ -1025,15 +1025,21 @@ static bool io_type_is_mergeable(struct f2fs_bio_info *io,
 	return (io->fio.op_flags & mask) == (fio->op_flags & mask);
 }
 
-static bool io_is_mergeable(struct f2fs_sb_info *sbi, struct bio *bio,
+static bool io_is_mergeable(struct f2fs_sb_info *sbi,
 					struct f2fs_bio_info *io,
 					struct f2fs_io_info *fio,
 					block_t last_blkaddr,
 					block_t cur_blkaddr)
 {
-	if (!page_is_mergeable(sbi, bio, last_blkaddr, cur_blkaddr))
+	if (!page_is_mergeable(sbi, io->bio, last_blkaddr, cur_blkaddr))
+		return false;
+	if (!io_type_is_mergeable(io, fio))
 		return false;
-	return io_type_is_mergeable(io, fio);
+	if (fio->folio &&
+	    !f2fs_crypt_mergeable_bio(io->bio, fio_inode(fio),
+			fio->is_cache ? 0 : F2FS_FIO_LBLK(fio), fio))
+		return false;
+	return true;
 }
 
 static void add_bio_entry(struct f2fs_sb_info *sbi, struct bio *bio,
@@ -1093,8 +1099,7 @@ static int add_ipu_page(struct f2fs_io_info *fio, struct bio **bio,
 							    *fio->last_block,
 							    fio->new_blkaddr));
 			if (f2fs_crypt_mergeable_bio(*bio,
-					fio_folio->mapping->host,
-					fio_lblk, fio) &&
+					fio_inode(fio), fio_lblk, fio) &&
 			    bio_add_folio(*bio, folio, bio_len, bio_offset)) {
 				F2FS_BIO(*bio)->entry_cnt++;
 				ret = 0;
@@ -1251,7 +1256,6 @@ int f2fs_merge_page_bio(struct f2fs_io_info *fio)
 	struct folio *data_folio = fio->encrypted_page ?
 			page_folio(fio->encrypted_page) : fio->folio;
 	struct folio *folio = fio->folio;
-	pgoff_t fio_lblk = F2FS_FIO_LBLK(fio);
 	unsigned int fio_cnt = F2FS_FIO_BLKCNT(fio);
 	size_t bio_offset;
 	size_t bio_len;
@@ -1272,9 +1276,6 @@ int f2fs_merge_page_bio(struct f2fs_io_info *fio)
 alloc_new:
 	if (!bio) {
 		bio = __bio_alloc(fio, BIO_MAX_VECS);
-		f2fs_set_bio_crypt_ctx(bio, folio->mapping->host,
-				fio_lblk, fio, GFP_NOIO);
-
 		add_bio_entry(fio->sbi, bio, data_folio, bio_len,
 			     bio_offset, fio->temp);
 	} else {
@@ -1350,7 +1351,6 @@ void f2fs_submit_page_write(struct f2fs_io_info *fio)
 	struct folio *bio_folio;
 	struct f2fs_lock_context lc;
 	enum count_type type;
-	pgoff_t fio_lblk;
 	unsigned int fio_cnt;
 	size_t bio_offset;
 	size_t bio_len;
@@ -1386,24 +1386,18 @@ void f2fs_submit_page_write(struct f2fs_io_info *fio)
 	/* set submitted = true as a return value */
 	fio->submitted = 1;
 
-	fio_lblk = F2FS_FIO_LBLK(fio);
 	fio_cnt = F2FS_FIO_BLKCNT(fio);
 
 	type = WB_DATA_TYPE(bio_folio, fio->compressed_page);
 	for (unsigned int i = 0; i < fio_cnt; i++)
 		inc_cache_count(sbi, type);
 
-	if (io->bio &&
-	    (!io_is_mergeable(sbi, io->bio, io, fio, io->last_block_in_bio,
-			      fio->new_blkaddr) ||
-	     !f2fs_crypt_mergeable_bio(io->bio, fio_inode(fio),
-				fio_lblk, fio)))
+	if (io->bio && !io_is_mergeable(sbi, io, fio, io->last_block_in_bio,
+					fio->new_blkaddr))
 		__submit_merged_bio(io);
 alloc_new:
 	if (io->bio == NULL) {
 		io->bio = __bio_alloc(fio, BIO_MAX_VECS);
-		f2fs_set_bio_crypt_ctx(io->bio, fio_inode(fio),
-				fio_lblk, fio, GFP_NOIO);
 		io->fio = *fio;
 	}
 
@@ -1507,9 +1501,8 @@ void f2fs_submit_cache_write(struct f2fs_io_info *fio)
 	fio->submitted = 1;
 	inc_cache_count(sbi, F2FS_WB_CP_DATA);
 
-	if (io->bio &&
-	    (!io_is_mergeable(sbi, io->bio, io, fio, io->last_block_in_bio,
-			      fio->new_blkaddr)))
+	if (io->bio && !io_is_mergeable(sbi, io, fio, io->last_block_in_bio,
+					fio->new_blkaddr))
 		__submit_merged_bio(io);
 alloc_new:
 	if (io->bio == NULL) {
-- 
2.53.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
