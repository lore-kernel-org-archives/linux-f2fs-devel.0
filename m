Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBA7606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Mryl/MNf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=D8CKD64x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RhmtRC2b;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cr4KaXFW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BD/Tz9DuoDIrgjiBvZG+La6L6t55VeJ2NunJnymGpLU=; b=Mryl/MNf9npa3Uhv6QkKemq+6q
	MOLIw6ORMdAqX7MUhL04FVByl9bqFDV6GxAZIwX6xSm7uHTK8KGPson2s3yKLJ+aAg0zmTY0Equ/C
	G4JDW5y099YezJ90y0FV4Ojrkn62r9oarD+p3MAX6l2cyQHGhS9hsB0hfq8n8sXrgveU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZgs-000000000XJ-1125;
	Mon, 07 Dec 2026 14:27:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3U8IWawwKAJI5BDGEw6AIE642AA270.yA8@flex--jprusakowski.bounces.google.com>)
 id 1xaZgq-000000000XB-06zZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=jvUwa/IbH7VZ8Pycvd3WVbTlvnQ+d8ipuAWck+speCU=; b=D
 8CKD64xYnC//f0hDu1w/2CqIyAqQJ5kWYZcy8T/NIkMZ/kSQdsgMz19RJyOoq+im1cCrTN/94sLmo
 S1+9qefk8u0AFIaIx1YhDN+sYOjgj7xmp15+iRDx2A5UcOJJquTrM4haOfLZaBuGD4D+nuZXNpD6k
 CkN8AreO2E4xJn5M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jvUwa/IbH7VZ8Pycvd3WVbTlvnQ+d8ipuAWck+speCU=; b=RhmtRC2bK/s/r3TcpmaFxbgBYt
 ahJW+x3abvHZu1famQ10ILLI8jCp0Ao/1EdgIbz7IkXcpiVlh7GrCFqqWbHm1Gtq/VYJp0jjtHRf+
 0jir61O9yNHLzu+Gmg8wDPVB/PAeUsrZleF7Zr06zKQ3EGTczw+TngJfRzT8gRRN4jBE=;
Received: from mail-ed1-f69.google.com ([209.85.208.69])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZgn-000000005jW-419M
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:39 +0000
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-6b763d2c2cdso2703067a12.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653651; x=1797258451;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jvUwa/IbH7VZ8Pycvd3WVbTlvnQ+d8ipuAWck+speCU=;
 b=Cr4KaXFWkvc8OfpdWirH5XRWT3iKG7sIfddKs8MSNCBiu4YZIkx+6Vp8XVh8SFcjKS
 ML7jkc1EGDz8GYuECSGQ1qGYeFJfYeqF6vgnomAApdmjq/9bOqNzmDD+LiXsxvtKUkIX
 tHO4PHr8nNfb910YtDV0WdLudYLGjGdsLdXrDaFmRtNO3KJi8V1JuV03wZpIKPfq+tak
 AkVdoP8uRcn2jurruVyxFotem+aACQuQdpI4BjlxuH+K3gn9tQYA5HtTnnfl+rdk1vKm
 bDY/V+IzcPgMd7FiWhJY96DtWvJ2cNB/RhdCsLrLAO5ePowdLD84yzkIMJgRd6RTWvi0
 W8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653651; x=1797258451;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jvUwa/IbH7VZ8Pycvd3WVbTlvnQ+d8ipuAWck+speCU=;
 b=mWEBeHEt/0mU8i7SD9sN954x7v6ulTu/kEyDqy7BBvp1VrDNPecLI84gUGwF/Uwdv7
 81vPXiwwMMeZPbfdDp36GKNzjKgsUSO7//wJRw7wyfRpW8f9dv+3HxrZO0NfJe7UMQz/
 hpL8H7Ox/YPYr/VBAOXLSt/nZMQFDdR8cpkBzJ529YfyasRyYOz3yfoiZBvQIxucmvVe
 KOvrFgFAmt4pQmEcSO4Pi5Mhx+duMwsPjCaTzlhKGIoeLKsOnuvOkGpdT1fPOhsOECnG
 mriHA4J6LdwOci/sjyTnVu66TiDkAu3CeB/gJmyCc6XGlsLkMBtH0zN6jDiasXhmH7iC
 +OsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHY5U1e8qkTwpKDumSi/EqhCeSZhDwffZ99y2nrxBlX+rQAMwz+9W6g61DxXaFn6bUETSSZMhQUmVcwj9rs/0eV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF4T/9417cfcQImxA7Q5AMyHZGznpRsbrIg2oGQd5WPLunmRfcT
 KBN0/WdwPj6hdbjynwURvH9Pfcfvq3yL5/jTgsmR0z8NItwvNOSCp0WdQ1O6K+CNpICNAa9kTOI
 RoSY0rZB+AOJumHbpsUPZKi+sJdj5Ag==
X-Received: from edcps7.prod.google.com ([2002:a05:6402:c207:b0:6b8:91b6:d640])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:4594:b0:6bb:579a:c53f with SMTP id
 4fb4d7f45d1cf-6bcc1641b23mr4990288a12.18.1796653651199; 
 Mon, 07 Dec 2026 06:27:31 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:19 +0000
In-Reply-To: <20261207142723.4099745-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-2-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZgn-000000005jW-419M
Subject: [f2fs-dev] [PATCH 1/5] f2fs: add in-flight blocks to the segment
 manager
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

When data is written out of place, f2fs_allocate_data_block() makes the
new block valid in SIT and invalidates the old one, and the caller makes
the node block refer to the new block, all before the data is written. If
the write then fails, or if a checkpoint is written and the system goes
down before the data reached the device, the file refers to a block that
was never written, and exposes its stale content.

To be able to update the node block only once the data was written, add
in-flight blocks. f2fs_reserve_data_block() allocates a block in a
current segment like f2fs_allocate_data_block() does, but it doesn't
update SIT, and it doesn't invalidate the old block. The block is only
tracked in memory, in a bitmap per segment that keeps SSR and the discard
away from it. Once the data was written, f2fs_commit_inflight_block()
makes the block valid in place of the old block. Otherwise
f2fs_abort_inflight_block() gives it up. A checkpoint doesn't know about
the in-flight blocks, so after a sudden power-off they are simply free
blocks.

A block is reserved under f2fs_lock_op(). It can't be committed under it
when the I/O has completed, though: a task may wait for I/O while it
holds f2fs_lock_op(), so a checkpoint that waits for this task would
block the I/O completion, and with it the task, forever. Add
f2fs_lock_commit() for that. It takes node_change and node_write for
read, like the block reservation of buffered writes and the quota writes
do, which excludes the commit from the point where the checkpoint makes
sure that no inode metadata, and no node block, is dirty anymore.

Nothing uses the in-flight blocks yet, and the next patch keeps the
segments that have them from being freed.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/checkpoint.c |  21 +++++
 fs/f2fs/f2fs.h       |   8 ++
 fs/f2fs/segment.c    | 197 ++++++++++++++++++++++++++++++++++++++++++-
 fs/f2fs/segment.h    |  27 ++++++
 4 files changed, 250 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index a8c98a2acc53..42c70b0c8d06 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -218,6 +218,27 @@ void f2fs_unlock_op(struct f2fs_sb_info *sbi, struct f2fs_lock_context *lc)
 	f2fs_up_read_trace(&sbi->cp_rwsem, lc);
 }
 
+/*
+ * A block address that is updated when the I/O to the new block has completed
+ * can't be updated under f2fs_lock_op(): a task may hold it while it waits for
+ * that I/O, e.g. for the writeback of a folio, and a checkpoint that waits for
+ * this task then blocks f2fs_lock_op() in the I/O completion. Such updates are
+ * excluded from the checkpoint like quota writes and the block reservation of
+ * buffered writes are instead: from the point where block_operations() makes
+ * sure that no inode metadata, and then no node block, is dirty anymore.
+ */
+void f2fs_lock_commit(struct f2fs_sb_info *sbi)
+{
+	f2fs_down_read(&sbi->node_change);
+	f2fs_down_read(&sbi->node_write);
+}
+
+void f2fs_unlock_commit(struct f2fs_sb_info *sbi)
+{
+	f2fs_up_read(&sbi->node_write);
+	f2fs_up_read(&sbi->node_change);
+}
+
 static inline void f2fs_lock_all(struct f2fs_sb_info *sbi)
 {
 	f2fs_down_write(&sbi->cp_rwsem);
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index e9ef37be869e..66d448627cb3 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4363,6 +4363,12 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 			block_t old_blkaddr, block_t *new_blkaddr,
 			struct f2fs_summary *sum, int type,
 			struct f2fs_io_info *fio);
+int f2fs_reserve_data_block(struct f2fs_sb_info *sbi, block_t *new_blkaddr,
+			struct f2fs_summary *sum, int type,
+			struct f2fs_io_info *fio);
+void f2fs_commit_inflight_block(struct f2fs_sb_info *sbi, block_t old_blkaddr,
+			block_t new_blkaddr);
+void f2fs_abort_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr);
 void f2fs_update_device_state(struct f2fs_sb_info *sbi, nid_t ino,
 					block_t blkaddr, unsigned int blkcnt);
 void f2fs_folio_wait_writeback(struct folio *folio, bool ordered, bool locked);
@@ -4428,6 +4434,8 @@ static inline bool f2fs_need_rand_seg_blk(struct f2fs_sb_info *sbi,
 void f2fs_lock_op(struct f2fs_sb_info *sbi, struct f2fs_lock_context *lc);
 int f2fs_trylock_op(struct f2fs_sb_info *sbi, struct f2fs_lock_context *lc);
 void f2fs_unlock_op(struct f2fs_sb_info *sbi, struct f2fs_lock_context *lc);
+void f2fs_lock_commit(struct f2fs_sb_info *sbi);
+void f2fs_unlock_commit(struct f2fs_sb_info *sbi);
 void f2fs_stop_checkpoint(struct f2fs_sb_info *sbi, bool end_io,
 							unsigned char reason);
 void f2fs_flush_ckpt_thread(struct f2fs_sb_info *sbi);
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 60b5316d40e2..f967947568e9 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -2744,6 +2744,125 @@ void f2fs_invalidate_blocks(struct f2fs_sb_info *sbi, block_t addr,
 	up_write(&sit_i->sentry_lock);
 }
 
+/*
+ * In-flight blocks: blocks that were allocated in a current segment to write
+ * data to, but that only become valid once the write has completed, so that a
+ * node block never refers to a block that was not written. Until then, they
+ * are only tracked in memory: a checkpoint doesn't know about them, so they
+ * are just free blocks after a sudden power-off.
+ *
+ * They are protected by sentry_lock. They are allocated with f2fs_lock_op()
+ * held, and become valid or are given up with f2fs_lock_op() or
+ * f2fs_lock_commit() held, so that they don't change while a checkpoint
+ * flushes SIT and frees the segments without valid blocks.
+ */
+static void __set_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr,
+					struct f2fs_inflight_seg **new)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+	unsigned int segno = GET_SEGNO(sbi, blkaddr);
+	unsigned int offset = GET_BLKOFF_FROM_SEG0(sbi, blkaddr);
+	struct seg_entry *se = get_seg_entry(sbi, segno);
+	struct f2fs_inflight_seg *ifs;
+
+	ifs = xa_load(&sit_i->inflight_segs, segno);
+	if (!ifs) {
+		/* It is only missing if the current segment just changed. */
+		ifs = *new;
+		if (!ifs)
+			ifs = kzalloc_obj(*ifs, GFP_NOFS | __GFP_NOFAIL);
+		*new = NULL;
+		xa_store(&sit_i->inflight_segs, segno, ifs,
+					GFP_NOFS | __GFP_NOFAIL);
+	}
+
+	if (unlikely(f2fs_test_and_set_bit(offset, (char *)ifs->map))) {
+		f2fs_err(sbi, "In-flight bitmap was wrongly set, blk:%u",
+								blkaddr);
+		f2fs_bug_on(sbi, 1);
+		return;
+	}
+	ifs->count++;
+
+	/* Don't discard the block while it is being written. */
+	if (f2fs_block_unit_discard(sbi) &&
+			!f2fs_test_and_set_bit(offset, se->discard_map))
+		sbi->discard_blks--;
+}
+
+static void __clear_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr,
+								bool valid)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+	unsigned int segno = GET_SEGNO(sbi, blkaddr);
+	unsigned int offset = GET_BLKOFF_FROM_SEG0(sbi, blkaddr);
+	struct seg_entry *se = get_seg_entry(sbi, segno);
+	struct f2fs_inflight_seg *ifs;
+
+	ifs = xa_load(&sit_i->inflight_segs, segno);
+	if (unlikely(!ifs ||
+			!f2fs_test_and_clear_bit(offset, (char *)ifs->map))) {
+		f2fs_err(sbi, "In-flight bitmap was wrongly cleared, blk:%u",
+								blkaddr);
+		f2fs_bug_on(sbi, 1);
+		return;
+	}
+
+	if (!--ifs->count) {
+		xa_erase(&sit_i->inflight_segs, segno);
+		kfree_rcu(ifs, rcu);
+	}
+
+	/* The block is free again, and it may have been written. */
+	if (!valid && f2fs_block_unit_discard(sbi) &&
+			f2fs_test_and_clear_bit(offset, se->discard_map))
+		sbi->discard_blks++;
+}
+
+/*
+ * The in-flight block @new_blkaddr was written: make it valid in place of
+ * @old_blkaddr. The caller holds f2fs_lock_commit() or f2fs_lock_op(), and
+ * updates the node block.
+ */
+void f2fs_commit_inflight_block(struct f2fs_sb_info *sbi, block_t old_blkaddr,
+							block_t new_blkaddr)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+
+	if (GET_SEGNO(sbi, old_blkaddr) != NULL_SEGNO)
+		f2fs_invalidate_internal_cache(sbi, old_blkaddr, 1);
+
+	down_write(&sit_i->sentry_lock);
+
+	__clear_inflight_block(sbi, new_blkaddr, true);
+
+	update_segment_mtime(sbi, old_blkaddr, 0);
+	update_segment_mtime(sbi, new_blkaddr, 0);
+
+	update_sit_entry(sbi, new_blkaddr, 1);
+	update_sit_entry(sbi, old_blkaddr, -1);
+
+	locate_dirty_segment(sbi, GET_SEGNO(sbi, old_blkaddr));
+	locate_dirty_segment(sbi, GET_SEGNO(sbi, new_blkaddr));
+
+	up_write(&sit_i->sentry_lock);
+}
+
+/*
+ * Give up the in-flight block @blkaddr, e.g. because it failed to be written.
+ * No node block refers to it, so it is simply free again. The caller holds
+ * f2fs_lock_commit() or f2fs_lock_op().
+ */
+void f2fs_abort_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+
+	down_write(&sit_i->sentry_lock);
+	__clear_inflight_block(sbi, blkaddr, false);
+	locate_dirty_segment(sbi, GET_SEGNO(sbi, blkaddr));
+	up_write(&sit_i->sentry_lock);
+}
+
 void f2fs_reserve_device_alias(struct f2fs_sb_info *sbi, block_t addr,
 				unsigned int len)
 {
@@ -3199,10 +3318,16 @@ static int __next_free_blkoff(struct f2fs_sb_info *sbi,
 	unsigned long *target_map = SIT_I(sbi)->tmp_map;
 	unsigned long *ckpt_map = (unsigned long *)se->ckpt_valid_map;
 	unsigned long *cur_map = (unsigned long *)se->cur_valid_map;
+	struct f2fs_inflight_seg *ifs;
 	int i;
 
-	for (i = 0; i < entries; i++)
+	ifs = xa_load(&SIT_I(sbi)->inflight_segs, segno);
+
+	for (i = 0; i < entries; i++) {
 		target_map[i] = ckpt_map[i] | cur_map[i];
+		if (ifs)
+			target_map[i] |= ifs->map[i];
+	}
 
 	return __find_rev_next_zero_bit(target_map, BLKS_PER_SEG(sbi), start);
 }
@@ -3977,19 +4102,28 @@ static void f2fs_randomize_chunk(struct f2fs_sb_info *sbi,
 		get_random_u32_inclusive(1, sbi->max_fragment_hole);
 }
 
-int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
+static int __f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 		block_t old_blkaddr, block_t *new_blkaddr,
 		struct f2fs_summary *sum, int type,
-		struct f2fs_io_info *fio)
+		struct f2fs_io_info *fio, bool inflight)
 {
 	struct sit_info *sit_i = SIT_I(sbi);
 	struct curseg_info *curseg = CURSEG_I(sbi, type);
 	unsigned long long old_mtime;
 	bool from_gc = (type == CURSEG_ALL_DATA_ATGC);
 	struct seg_entry *se = NULL;
+	struct f2fs_inflight_seg *new_ifs = NULL;
+	block_t inflight_blkaddr = NULL_ADDR;
 	bool segment_full = false;
 	int ret = 0;
 
+	/*
+	 * Don't fail the write for it, and preferably don't allocate it with
+	 * the locks held: do it here if the current segment needs it.
+	 */
+	if (inflight && !f2fs_inflight_blocks(sbi, READ_ONCE(curseg->segno)))
+		new_ifs = kzalloc_obj(*new_ifs, GFP_NOFS | __GFP_NOFAIL);
+
 	f2fs_down_read(&SM_I(sbi)->curseg_lock);
 
 	mutex_lock(&curseg->curseg_mutex);
@@ -4024,6 +4158,16 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 		segment_full = true;
 	stat_inc_block_count(sbi, curseg);
 
+	if (inflight) {
+		/*
+		 * SIT is updated by f2fs_commit_inflight_block() once the
+		 * block was written. SSR must not reuse it until then.
+		 */
+		__set_inflight_block(sbi, *new_blkaddr, &new_ifs);
+		inflight_blkaddr = *new_blkaddr;
+		goto skip_sit_update;
+	}
+
 	if (from_gc) {
 		old_mtime = get_segment_mtime(sbi, old_blkaddr);
 	} else {
@@ -4039,6 +4183,8 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 	update_sit_entry(sbi, *new_blkaddr, 1);
 	update_sit_entry(sbi, old_blkaddr, -1);
 
+skip_sit_update:
+
 	/*
 	 * If the current segment is full, flush it out and replace it with a
 	 * new segment.
@@ -4104,16 +4250,46 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 
 	mutex_unlock(&curseg->curseg_mutex);
 	f2fs_up_read(&SM_I(sbi)->curseg_lock);
+	kfree(new_ifs);
 	return 0;
 
 out_err:
+	/* The block is not returned, so nobody would commit or abort it. */
+	if (inflight_blkaddr != NULL_ADDR) {
+		__clear_inflight_block(sbi, inflight_blkaddr, false);
+		locate_dirty_segment(sbi, GET_SEGNO(sbi, inflight_blkaddr));
+	}
 	*new_blkaddr = NULL_ADDR;
 	up_write(&sit_i->sentry_lock);
 	mutex_unlock(&curseg->curseg_mutex);
 	f2fs_up_read(&SM_I(sbi)->curseg_lock);
+	kfree(new_ifs);
 	return ret;
 }
 
+int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
+		block_t old_blkaddr, block_t *new_blkaddr,
+		struct f2fs_summary *sum, int type,
+		struct f2fs_io_info *fio)
+{
+	return __f2fs_allocate_data_block(sbi, old_blkaddr, new_blkaddr,
+						sum, type, fio, false);
+}
+
+/*
+ * Allocate a block to write data to, like f2fs_allocate_data_block(), but
+ * only as an in-flight block: SIT is not updated, and the old block, if any,
+ * stays valid. Once the block was written, it is either made valid with
+ * f2fs_commit_inflight_block(), and the node block is updated, or it is given
+ * up with f2fs_abort_inflight_block(). The caller holds f2fs_lock_op().
+ */
+int f2fs_reserve_data_block(struct f2fs_sb_info *sbi, block_t *new_blkaddr,
+		struct f2fs_summary *sum, int type, struct f2fs_io_info *fio)
+{
+	return __f2fs_allocate_data_block(sbi, NULL_ADDR, new_blkaddr,
+						sum, type, fio, true);
+}
+
 void f2fs_update_device_state(struct f2fs_sb_info *sbi, nid_t ino,
 					block_t blkaddr, unsigned int blkcnt)
 {
@@ -5122,6 +5298,7 @@ static int build_sit_info(struct f2fs_sb_info *sbi)
 	sit_i->elapsed_time = le64_to_cpu(sbi->ckpt->elapsed_time);
 	sit_i->mounted_time = ktime_get_boottime_seconds();
 	init_rwsem(&sit_i->sentry_lock);
+	xa_init(&sit_i->inflight_segs);
 	return 0;
 }
 
@@ -6056,6 +6233,20 @@ static void destroy_sit_info(struct f2fs_sb_info *sbi)
 	if (!sit_i)
 		return;
 
+	/* All writes have completed, so no block should be in-flight. */
+	if (!xa_empty(&sit_i->inflight_segs)) {
+		struct f2fs_inflight_seg *ifs;
+		unsigned long segno;
+
+		xa_for_each(&sit_i->inflight_segs, segno, ifs) {
+			f2fs_err(sbi, "segment %lu still has %u in-flight blocks",
+							segno, ifs->count);
+			kfree(ifs);
+		}
+		xa_destroy(&sit_i->inflight_segs);
+		f2fs_bug_on(sbi, 1);
+	}
+
 	if (sit_i->sentries)
 		kvfree(sit_i->bitmap);
 	kfree(sit_i->tmp_map);
diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index 918bc4452ad0..c33e420f3ff0 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -208,6 +208,17 @@ struct sec_entry {
 	unsigned int ckpt_valid_blocks; /* # of valid blocks last cp in a section */
 };
 
+/*
+ * Blocks of a segment that are being written, but that are not valid yet:
+ * they are not referenced by a node block and not valid in SIT until the
+ * write has completed, see f2fs_reserve_data_block().
+ */
+struct f2fs_inflight_seg {
+	struct rcu_head rcu;
+	unsigned int count;		/* # of in-flight blocks */
+	unsigned long map[SIT_VBLOCK_MAP_SIZE / sizeof(unsigned long)];
+};
+
 #define MAX_SKIP_GC_COUNT			16
 
 struct revoke_entry {
@@ -235,6 +246,7 @@ struct sit_info {
 	struct rw_semaphore sentry_lock;	/* to protect SIT cache */
 	struct seg_entry *sentries;		/* SIT segment-level cache */
 	struct sec_entry *sec_entries;		/* SIT section-level cache */
+	struct xarray inflight_segs;		/* segments w/ in-flight blocks */
 
 	/* for cost-benefit algorithm in cleaning procedure */
 	unsigned long long elapsed_time;	/* elapsed time after mount */
@@ -368,6 +380,21 @@ static inline unsigned int get_ckpt_valid_blocks(struct f2fs_sb_info *sbi,
 		return get_seg_entry(sbi, segno)->ckpt_valid_blocks;
 }
 
+/* # of blocks of the segment that are being written */
+static inline unsigned int f2fs_inflight_blocks(struct f2fs_sb_info *sbi,
+						unsigned int segno)
+{
+	struct f2fs_inflight_seg *ifs;
+	unsigned int count;
+
+	rcu_read_lock();
+	ifs = xa_load(&SIT_I(sbi)->inflight_segs, segno);
+	count = ifs ? READ_ONCE(ifs->count) : 0;
+	rcu_read_unlock();
+
+	return count;
+}
+
 static inline void set_ckpt_valid_blocks(struct f2fs_sb_info *sbi,
 		unsigned int segno)
 {
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
