Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C419606A330
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SeHhnDwy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GU6MEvk2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NrEVGdEr;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gXykqDVK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8T/4kVcSfrnCi8j7ZaZiimOxYyFrEmjuS7clYKNoNQ0=; b=SeHhnDwy8rlTxcB2hWSvsuBD92
	hBXkupV4YDd5hfJ+VTdMt04bQ83z/u9bR7L14LrGblvHmQyPEhCXu/GLdNSF3tVF2otk6mk4pShyE
	hRy7TMUnY8wEdPgyycFnUcSuh4L9fYMp+KHja6vwzydOMxOOKGc8Zwm6rvS649Qmd8zk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZpz-000000000nh-1D6V;
	Mon, 07 Dec 2026 14:37:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3iMQWawwKAMs068B9r15D91zx55x2v.t53@flex--jprusakowski.bounces.google.com>)
 id 1xaZpw-000000000nS-0qcJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=9nQ53Kr5CYeec1gqGtIPGZPe9Y/+n0+rh+fE3S7tF/I=; b=G
 U6MEvk23O+X7/25plb9skOZVKXfKE/q/bdh8GBlZ9r4qJ+DoNkg2xorx1E9DoBdE5/0zFi0mBA4aZ
 ndIBwGV/4vlUQjsjDbSSmJxRcHpC89iUIQcayVLWMqjgyY/8t99yTHWUMEBoqRbIbVMQg2pZyABQn
 NgfyW40QcbGPvrgo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9nQ53Kr5CYeec1gqGtIPGZPe9Y/+n0+rh+fE3S7tF/I=; b=NrEVGdEra0m9SrRRqn72LHH3kJ
 XLlLOUV70Andd4exB2G4gZB0WgI48iGEjolnavdhRsvbV2xSjZi7uIeZsuCesQAIJ/G8rcoYJRdor
 Dg8+aRSREhwtMt+pAPdCw6zpDSKjmYu64Cf8bLQRWcxrAPhgzOk1dr6rmZA9o9KrzNkU=;
Received: from mail-ej1-f71.google.com ([209.85.218.71])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZpv-000000002bZ-1oFX
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:04 +0000
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-c5499e2b4a4so132482266b.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796654217; x=1797259017;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9nQ53Kr5CYeec1gqGtIPGZPe9Y/+n0+rh+fE3S7tF/I=;
 b=gXykqDVK+yCYh7fGz2vzOOWuHpbEswBw1ir0pj8b7H9NQa29RCp2PzklZyLmIwcCk5
 vaGsf/bGH/F1dpbt/2xANr/MvBnIyWqE8WIWjjOIqWUClU1+97SAfRSSrmXnfd6I1yTR
 NnpWNJB4jPdTwCeZQKelhQiyjbXdpDtXpjq5CrVH5ciNL3wBCIPZR1YoVvw1VTrkSYL1
 J12PbVpwSj72OggSGW7sgbdn/NG8Gnn5KdKL0jErTXYNi/d3a0ZrYN00VY6tvRdGrcS1
 a3fBDNWB7kycpIrr9Fh0f5AAWx0M5pIsegwPM/YLtzc29Q6viBPiwHzP+Ozba6MKFVp3
 FGuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796654217; x=1797259017;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9nQ53Kr5CYeec1gqGtIPGZPe9Y/+n0+rh+fE3S7tF/I=;
 b=as2zwcW/55AasztwmHOPsjf3zFF94FMajCW3KBFAWjeK6KyPAM9eFhcIU2SsI5n1u7
 +uQ4m8uXed2s3RMwueuAfcSKmsQ4ExejYwsvwXH64UX2pRItR1sovvLvn6QIxB5nOMpG
 tof28hUAvrH0WMDFL3pDxpshh10WfMVqVkyuqTSVKms3vklXlJASthf/94iujbv1xfoO
 PcmgU5Kwcie6L4M8l8XJCm1zVpDj4qSYzL7fGOX8DNrjL1jWm4KZZcSWJgyqgHPIoOmk
 YKbMRYkGfAybAyupl70AmLKcm+UR6XznyRZlO+k2g9CC41D23BNBoFUWAPQ/FD1D5Hc0
 R7sw==
X-Forwarded-Encrypted: i=1;
 AL+hErFVjGeAht8p7FnfzRFZaMU400s4Y14mshnv9KitRBYEosrhenFcQmUlczidunbC2t7+kDp7tBqxofe8U8FgKXeI@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/YM30S7sKtg6pHaD4r320KLbWJ9J2iJPBhYfyxKAlw+FFwD9gn
 P8GhBZjhUoTao8FYyOxtQnZvmregq7ez1S4iHGgaJk4HN9jusM+QW/qVJMA/hISVyAXbaL6FFki
 xEkYDi/vFjSZdKDReyMI2O+3y0iriqw==
X-Received: from ejcom2.prod.google.com ([2002:a17:907:a182:b0:c32:b659:5925])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:73c6:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c5261b39698mr638604366b.4.1796654216461; 
 Mon, 07 Dec 2026 06:36:56 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:56 +0000
In-Reply-To: <20261207143458.4107398-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207143458.4107398-4-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZpv-000000002bZ-1oFX
Subject: [f2fs-dev] [PATCH 3/5] f2fs: commit the in-flight blocks of a bio
 when it has completed
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: Christoph Hellwig <hch@infradead.org>,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Eric Biggers <ebiggers@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a bio that was written to in-flight blocks has completed, make the
node blocks refer to the blocks that were written, or give the blocks up
if the write failed, before the writeback of its folios ends. The folios
are still under writeback then, so their inodes can't go away and their
blocks can't be truncated, and they tell which file offsets the blocks
belong to.

This sleeps, so such a bio is always completed by a workqueue, which
umount flushes, as the last work may still be running after the last
writeback has ended. It also locks the node blocks, and it may have to
read them first. So that these bios are always freed eventually, they
are allocated from a bio set of their own: the I/O that is submitted
with a node block locked, and the read of a node block, don't have to
wait for a bio that is only freed once a node block was updated.

No bio is written to in-flight blocks yet.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c  | 135 ++++++++++++++++++++++++++++++++++++++++++++++--
 fs/f2fs/f2fs.h  |   1 +
 fs/f2fs/super.c |   6 +++
 3 files changed, 138 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index ad5114e49ab5..9c82367ac470 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -34,6 +34,12 @@ static struct kmem_cache *bio_post_read_ctx_cache;
 static struct kmem_cache *bio_entry_slab;
 static mempool_t *bio_post_read_ctx_pool;
 static struct bio_set f2fs_bioset;
+/*
+ * For the writes to in-flight blocks: their bios are only freed once the I/O
+ * completion has updated the node blocks, which it may have to read first, and
+ * which it has to lock. The other I/O must not wait for that.
+ */
+static struct bio_set f2fs_inflight_bioset;
 
 static unsigned int max_write_bio_folio_cnt = UINT_MAX;
 module_param(max_write_bio_folio_cnt, uint, 0444);
@@ -49,12 +55,23 @@ MODULE_PARM_DESC(max_write_bio_entry_cnt,
 
 int __init f2fs_init_bioset(void)
 {
-	return bioset_init(&f2fs_bioset, F2FS_BIO_POOL_SIZE,
-			   offsetof(struct f2fs_bio, bio), BIOSET_NEED_BVECS);
+	int err;
+
+	err = bioset_init(&f2fs_bioset, F2FS_BIO_POOL_SIZE,
+			  offsetof(struct f2fs_bio, bio), BIOSET_NEED_BVECS);
+	if (err)
+		return err;
+
+	err = bioset_init(&f2fs_inflight_bioset, F2FS_BIO_POOL_SIZE,
+			  offsetof(struct f2fs_bio, bio), BIOSET_NEED_BVECS);
+	if (err)
+		bioset_exit(&f2fs_bioset);
+	return err;
 }
 
 void f2fs_destroy_bioset(void)
 {
+	bioset_exit(&f2fs_inflight_bioset);
 	bioset_exit(&f2fs_bioset);
 }
 
@@ -424,9 +441,85 @@ void f2fs_ffs_put_write_pending(struct folio *folio, unsigned int nr)
 	if (folio_test_writeback(folio))
 		folio_end_writeback(folio);
 }
+
+static int f2fs_commit_inflight_blocks(struct inode *inode, pgoff_t fofs,
+					block_t blkaddr, unsigned int len);
+
+/*
+ * The write to the @len in-flight blocks from @blkaddr on, for the file offset
+ * @fofs on, has completed: make the node blocks refer to them if they were
+ * written, and give them up otherwise.
+ */
+static void f2fs_finish_inflight_blocks(struct bio *bio, struct inode *inode,
+			pgoff_t fofs, block_t blkaddr, unsigned int len)
+{
+	unsigned int i;
+	int err;
+
+	if (unlikely(bio->bi_status != BLK_STS_OK)) {
+		for (i = 0; i < len; i++)
+			f2fs_abort_inflight_block(F2FS_I_SB(inode),
+							blkaddr + i);
+		return;
+	}
+
+	err = f2fs_commit_inflight_blocks(inode, fofs, blkaddr, len);
+	if (unlikely(err))
+		mapping_set_error(inode->i_mapping, err);
+	set_inode_flag(inode, FI_APPEND_WRITE);
+}
+
+/*
+ * The blocks that the bio was written to are in-flight blocks: the node
+ * blocks don't refer to them, and they are not valid in SIT, until now that
+ * the write has completed. The folios are still under writeback, so their
+ * inodes can't go away, and their blocks can't be truncated.
+ *
+ * The blocks of the bio are contiguous on disk, so only the first block is
+ * recorded in it.
+ */
+static void f2fs_finish_inflight_bio(struct bio *bio)
+{
+	struct f2fs_sb_info *sbi = bio->bi_private;
+	block_t blkaddr = F2FS_BIO(bio)->inflight_blkaddr;
+	struct inode *inode = NULL;
+	struct folio_iter fi;
+	pgoff_t fofs = 0;
+	block_t start = 0;
+	unsigned int len = 0;
+
+	bio_for_each_folio_all(fi, bio) {
+		struct folio *folio = fi.folio;
+		unsigned int nr_blks = F2FS_BYTES_TO_BLK(sbi, fi.length);
+		pgoff_t index;
+
+		index = f2fs_folio_lblk(sbi, folio) +
+					F2FS_BYTES_TO_BLK(sbi, fi.offset);
+
+		if (len && (folio->mapping->host != inode ||
+				index != fofs + len || blkaddr != start + len)) {
+			f2fs_finish_inflight_blocks(bio, inode, fofs, start,
+									len);
+			len = 0;
+		}
+		if (!len) {
+			inode = folio->mapping->host;
+			fofs = index;
+			start = blkaddr;
+		}
+		len += nr_blks;
+		blkaddr += nr_blks;
+	}
+
+	if (len)
+		f2fs_finish_inflight_blocks(bio, inode, fofs, start, len);
+}
+
 static void f2fs_write_end_bio(struct bio *bio)
 {
 	struct f2fs_sb_info *sbi = bio->bi_private;
+	bool inflight = F2FS_BIO(bio)->inflight_blkaddr != NULL_ADDR;
+	unsigned int nofs_flags = 0;
 	struct folio_iter fi;
 
 	if (time_to_inject(sbi, FAULT_WRITE_IO))
@@ -437,6 +530,13 @@ static void f2fs_write_end_bio(struct bio *bio)
 		return;
 	}
 
+	if (inflight) {
+		/* The writeback of the folios must not wait for itself. */
+		nofs_flags = memalloc_nofs_save();
+		f2fs_lock_commit(sbi);
+		f2fs_finish_inflight_bio(bio);
+	}
+
 	bio_for_each_folio_all(fi, bio) {
 		struct folio *folio = fi.folio;
 		unsigned int nr_blocks = F2FS_BYTES_TO_BLK(sbi, fi.length);
@@ -472,6 +572,11 @@ static void f2fs_write_end_bio(struct bio *bio)
 		f2fs_ffs_put_write_pending(folio, nr_blocks);
 	}
 
+	if (inflight) {
+		f2fs_unlock_commit(sbi);
+		memalloc_nofs_restore(nofs_flags);
+	}
+
 	bio_put(bio);
 }
 
@@ -496,7 +601,16 @@ static void f2fs_write_end_io(struct bio *bio)
 
 	sbi = bio->bi_private;
 
-	if (bio_in_atomic() &&
+	if (F2FS_BIO(bio)->inflight_blkaddr != NULL_ADDR) {
+		struct work_struct *w = &F2FS_BIO(bio)->work;
+
+		/*
+		 * The node blocks are updated in process context, and not in
+		 * the context of the submitter, which may hold their locks.
+		 */
+		INIT_WORK(w, f2fs_write_end_io_work);
+		queue_work(sbi->commit_wq, w);
+	} else if (bio_in_atomic() &&
 		F2FS_BIO(bio)->entry_cnt > f2fs_max_write_bio_cnt(bio)) {
 		struct work_struct *w;
 
@@ -638,7 +752,8 @@ static struct bio *__bio_alloc(struct f2fs_io_info *fio, int npages)
 		npages = min_t(int, npages, bdev_max_segments(bdev));
 	bio = bio_alloc_bioset(bdev, npages,
 				fio->op | fio->op_flags | f2fs_io_flags(fio),
-				GFP_NOIO, &f2fs_bioset);
+				GFP_NOIO, fio->defer ? &f2fs_inflight_bioset :
+							&f2fs_bioset);
 	bio->bi_iter.bi_sector = sector;
 	F2FS_BIO(bio)->entry = NULL;
 	bio->bi_private = NULL;
@@ -6724,6 +6839,16 @@ int f2fs_init_wq(struct f2fs_sb_info *sbi)
 		destroy_workqueue(sbi->wq);
 		return -ENOMEM;
 	}
+
+	/* the writeback of a folio only ends once its work was done */
+	sbi->commit_wq = alloc_workqueue("f2fs_commit_wq",
+			WQ_UNBOUND | WQ_HIGHPRI | WQ_MEM_RECLAIM,
+			num_online_cpus());
+	if (!sbi->commit_wq) {
+		destroy_workqueue(sbi->evict_wq);
+		destroy_workqueue(sbi->wq);
+		return -ENOMEM;
+	}
 	return 0;
 }
 
@@ -6733,6 +6858,8 @@ void f2fs_destroy_wq(struct f2fs_sb_info *sbi)
 		destroy_workqueue(sbi->wq);
 	if (sbi->evict_wq)
 		destroy_workqueue(sbi->evict_wq);
+	if (sbi->commit_wq)
+		destroy_workqueue(sbi->commit_wq);
 }
 
 int __init f2fs_init_bio_entry_cache(void)
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 7b01f61d3b37..a77c1dbe0769 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -2086,6 +2086,7 @@ struct f2fs_sb_info {
 	__u32 s_chksum_seed;
 
 	struct workqueue_struct *wq;		/* bio completion workqueue */
+	struct workqueue_struct *commit_wq;	/* for writes w/ in-flight blocks */
 
 	struct workqueue_struct *evict_wq;	/* inode eviction workqueue */
 
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index dba5ee86db4c..bb34a26bdfe4 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -2020,6 +2020,12 @@ static void f2fs_put_super(struct super_block *sb)
 	/* unregister procfs/sysfs entries in advance to avoid race case */
 	f2fs_unregister_sysfs(sbi);
 
+	/*
+	 * No folio is under writeback anymore, but the work that ended the
+	 * last writeback may not be done yet with its bio.
+	 */
+	flush_workqueue(sbi->commit_wq);
+
 	f2fs_quota_off_umount(sb);
 
 	/* prevent remaining shrinker jobs */
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
