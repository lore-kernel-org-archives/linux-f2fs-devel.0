Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510BC606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iifQPV6y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jBe0w+sm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RF/s9jGB;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kBG5Y6UQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fQYf0CZQDBCtIHcNFtH/pLxjqfTp+ffoQC+QJ9pV2PE=; b=iifQPV6yos9z2KK/A6U2SHQjbX
	lu21NVcgFHbl/KKVzku1nyZFdZQ/icSuISSb/xAUhJd5Wn2gnQnMxyTqj39lbcn/FNH6FTFwoFJws
	537sB6iR7D1GRXjPbqibxoHLQXAewvYgQot/mEpzd+IgQyu70/CxCeYgxmafqKGukxKo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZgv-000000001PB-0BFp;
	Mon, 07 Dec 2026 14:27:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3VMIWawwKAJM6CEHFx7BJF753BB381.zB9@flex--jprusakowski.bounces.google.com>)
 id 1xaZgt-000000001Ow-22uM
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=V9Ui6ciK2igcmykDa6wSyZGGKJeSKK6/MK+L+nCt9cs=; b=j
 Be0w+smt6Ak+XIp6nZU4C/HN5w3kg1Xgw6GXPXr9oQHi5SqP1viiVMjbPrhWkWpoYV77Da3nqw+mI
 LgsDPFuDnMxOyjz3WjWVN7Xkhxly2YDjNsyuC0TGdZyQag0CL5lfueNoNA3wbOhw0k39ok1vaL87Z
 qDuoEczT72H7ajAA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V9Ui6ciK2igcmykDa6wSyZGGKJeSKK6/MK+L+nCt9cs=; b=RF/s9jGBn2/Ebb3rjlep9m3WLi
 oTLaltuzwa5tZPIYGXL+Ag6CXRBs2yQXMYJCWGvgv5OHQdxAZihQESDaDDIPwe8GrxQfwHqbhISDm
 1EavGDcpNCGsr6afsFc6cQAvvZFEshboijelJKA+QWHNIcOxx9Mir6iO14zQDhwZ7T44=;
Received: from mail-ej1-f71.google.com ([209.85.218.71])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZgp-000000002L0-1GaF
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:43 +0000
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-c540ed8974cso167335066b.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653653; x=1797258453;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V9Ui6ciK2igcmykDa6wSyZGGKJeSKK6/MK+L+nCt9cs=;
 b=kBG5Y6UQJkRzk5wRkP/ZleBl2jj1gYzsTyLEB9mLF4GHU8FjunxKm/nSGA6LyKfOAr
 caFIFxHUTiYM99NVj58ey9CKvos+opvNdypbziovhwyEWfhVegz0uFk0rIGGy7WShb8e
 oBpqt39lAWEBG+D+zFkOUH3+dq7asXoYUpZB+dR7dWpjp5xvjGzXFlXeBwlXvplRHt05
 qbaDbzjs4DnWuMtPEpgYH2NuYDb8n4xjYHTlPCVvj+pNulW4OjRpDfxZCq9WlXZT8ARu
 vchFzScxytURa+OKt6kjJReli3iK1We/gFRpyrEOzp7zW0M9X31xaZmR252EI1m/N7Fv
 IJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653653; x=1797258453;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V9Ui6ciK2igcmykDa6wSyZGGKJeSKK6/MK+L+nCt9cs=;
 b=ccKv++gjsIk0qIoTgSj4cvdCrdmoF7cT+y+vh+yc9WGjy7NxXFDCnlLLLK+jfnDatI
 jXvPz9s/sDE/MgrYJxwDmlTa4fIlub5z5VEbsKd/+2FoWksazZydUcHNtAvK+M74E/Ps
 onVJi5eBM0/3IhIf2hu4w1Qk1cxsX080u2Ht9HtgqxcFkQpoM+tsBsAPiB5f1I+pb0dI
 pEZ+UiNoRsLIiaePLL3b2moeSdYs9vckFW4DZGiP5+Dr8VwJ/F04NY0xZq+D65TaArT+
 UH/iur4SoWjjhgXLquT6FPu/Ds5wXVmSWv/q/cTh6Ib9BbBTeF7qDQtQswaAcsa9s1Wl
 wV3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEWYW1cUEXnVm9oAjaLN9LyLckLRpEZxLE4dCrS0lIwl8OcukbOXWmMKqJqyCExDEv4TzXJq+CcDw+hRI3iXVBZ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+ewTDjFAn3rY3OU6vz04Edejk6wzupM9h8pS0lMAc3LA83arJq
 snoCW4ZI0XR4C0urQrP+mdmf5pYO0JscGwiV5+QkYrD4ttYtcgHPFgC+li4c220rbABqEeiUIhC
 uAnqapR71u5oUebRBlc0/iwrRaSXPmw==
X-Received: from ejeck20-n2.prod.google.com
 ([2002:a17:907:e1d4:20b0:c55:7279:ea82])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:a894:b0:c2a:34fe:ea4d with SMTP id
 a640c23a62f3a-c52622084famr634455366b.25.1796653652567; 
 Mon, 07 Dec 2026 06:27:32 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:21 +0000
In-Reply-To: <20261207142723.4099745-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-4-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZgp-000000002L0-1GaF
Subject: [f2fs-dev] [PATCH 3/5] f2fs: commit the blocks that a direct write
 reserved when it completes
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

Prepare for direct writes that only reserve in-flight blocks when the
blocks are mapped, and that update the node blocks once the data was
written.

Such a write keeps the blocks that it reserved in a list of extents,
which is found by its iocb when the I/O has completed.
f2fs_dio_write_end_io() calls f2fs_finish_dio_write() then: under
f2fs_lock_commit(), it makes the node blocks refer to the blocks that
were written, and makes them valid in place of the old blocks. It gives
up the other blocks, and those that were truncated in the meantime.

This sleeps, so it must not run in interrupt context. It doesn't: iomap
completes a write in process context if it failed, and if it got an
unwritten mapping, which is how the reserved blocks are going to be
mapped.

No direct write reserves blocks yet, so nothing changes.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c  | 115 ++++++++++++++++++++++++++++++++++++++++++++++++
 fs/f2fs/f2fs.h  |  26 +++++++++++
 fs/f2fs/file.c  |  18 +++++++-
 fs/f2fs/super.c |   3 ++
 4 files changed, 161 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 6a9d68b7ba7b..12d562cfb5b0 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -1983,6 +1983,121 @@ static int __allocate_data_block(struct dnode_of_data *dn, int seg_type)
 	return 0;
 }
 
+/*
+ * Make the node blocks of @inode refer to the @len in-flight blocks from
+ * @blkaddr on, which were written for the file offset @fofs on, and make them
+ * valid in place of the old blocks. A block that was truncated in the
+ * meantime is given up instead, and so are the remaining blocks if a node
+ * block can't be read. The caller holds f2fs_lock_commit().
+ */
+static int f2fs_commit_inflight_blocks(struct inode *inode, pgoff_t fofs,
+					block_t blkaddr, unsigned int len)
+{
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	struct dnode_of_data dn;
+	unsigned int n, i;
+	int err = 0;
+
+	while (len) {
+		set_new_dnode(&dn, inode, NULL, NULL, 0);
+		err = f2fs_get_dnode_of_data(&dn, fofs, LOOKUP_NODE);
+		if (err == -ENOENT) {
+			pgoff_t next = f2fs_get_next_block_offset(&dn, fofs);
+
+			/* The blocks of the node block were truncated. */
+			n = min_t(pgoff_t, len, next - fofs);
+			for (i = 0; i < n; i++)
+				f2fs_abort_inflight_block(sbi, blkaddr + i);
+			err = 0;
+			goto next;
+		} else if (err) {
+			break;
+		}
+
+		n = min_t(unsigned int, len,
+			ADDRS_PER_PAGE(dn.node_entry, inode) - dn.ofs_in_node);
+
+		for (i = 0; i < n; i++, dn.ofs_in_node++) {
+			block_t old_blkaddr = f2fs_data_blkaddr(&dn);
+
+			if (old_blkaddr == NULL_ADDR) {
+				f2fs_abort_inflight_block(sbi, blkaddr + i);
+				continue;
+			}
+			f2fs_commit_inflight_block(sbi, old_blkaddr,
+								blkaddr + i);
+			f2fs_update_data_blkaddr(&dn, blkaddr + i);
+		}
+		f2fs_put_dnode(&dn);
+next:
+		fofs += n;
+		blkaddr += n;
+		len -= n;
+	}
+
+	for (i = 0; i < len; i++)
+		f2fs_abort_inflight_block(sbi, blkaddr + i);
+
+	return err;
+}
+
+/*
+ * A direct write has completed, @written bytes of it successfully: commit the
+ * blocks it reserved that were written, and give up the others. Their node
+ * blocks either still refer to the old blocks, or to NEW_ADDR.
+ */
+int f2fs_finish_dio_write(struct inode *inode, struct kiocb *iocb,
+							ssize_t written)
+{
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	struct f2fs_dio_write *dw = NULL, *cur;
+	struct f2fs_dio_extent *ext, *tmp;
+	pgoff_t end = 0;
+	bool committed = false;
+	int err = 0;
+
+	spin_lock(&sbi->dio_write_lock);
+	hash_for_each_possible(sbi->dio_writes, cur, node,
+						(unsigned long)iocb) {
+		if (cur->iocb == iocb) {
+			dw = cur;
+			hash_del(&dw->node);
+			break;
+		}
+	}
+	spin_unlock(&sbi->dio_write_lock);
+
+	if (!dw)
+		return 0;
+
+	if (written > 0)
+		end = F2FS_BYTES_TO_BLK(sbi, iocb->ki_pos + written);
+
+	f2fs_lock_commit(sbi);
+	list_for_each_entry_safe(ext, tmp, &dw->extents, list) {
+		unsigned int len = 0, i;
+
+		if (!err && ext->fofs < end) {
+			len = min_t(pgoff_t, ext->len, end - ext->fofs);
+			err = f2fs_commit_inflight_blocks(inode, ext->fofs,
+							ext->blkaddr, len);
+			committed = true;
+		}
+		for (i = len; i < ext->len; i++)
+			f2fs_abort_inflight_block(sbi, ext->blkaddr + i);
+
+		list_del(&ext->list);
+		kfree(ext);
+	}
+	f2fs_unlock_commit(sbi);
+
+	if (committed)
+		set_inode_flag(inode, FI_APPEND_WRITE);
+
+	kfree(dw);
+	return err;
+}
+
 static void f2fs_map_lock(struct f2fs_sb_info *sbi,
 				struct f2fs_lock_context *lc,
 				int flag)
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index db289ff67977..4331d460f475 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -25,6 +25,7 @@
 #include <linux/quotaops.h>
 #include <linux/part_stat.h>
 #include <linux/rw_hint.h>
+#include <linux/hashtable.h>
 
 #include <linux/fscrypt.h>
 #include <linux/fsverity.h>
@@ -830,6 +831,25 @@ struct extent_tree_info {
 #define F2FS_MAP_FLAGS		(F2FS_MAP_NEW | F2FS_MAP_MAPPED |\
 				F2FS_MAP_DELALLOC)
 
+/*
+ * The node blocks don't refer to the blocks allocated by a direct write until
+ * the data was written to them. f2fs_map_blocks() only reserves the blocks,
+ * and keeps them here until f2fs_finish_dio_write() makes those that were
+ * written valid, and gives up the rest, when the I/O has completed.
+ */
+struct f2fs_dio_extent {
+	struct list_head list;
+	pgoff_t fofs;			/* start file offset in blocks */
+	block_t blkaddr;		/* start block address */
+	unsigned int len;		/* number of blocks */
+};
+
+struct f2fs_dio_write {
+	struct hlist_node node;		/* in sbi->dio_writes */
+	struct kiocb *iocb;
+	struct list_head extents;	/* in ascending file offset order */
+};
+
 struct f2fs_map_blocks {
 	struct block_device *m_bdev;	/* for multi-device dio */
 	block_t m_pblk;
@@ -1869,6 +1889,10 @@ struct f2fs_sb_info {
 	spinlock_t inode_lock[NR_INODE_TYPE];	/* for dirty inode list lock */
 	struct mutex flush_lock;		/* for flush exclusion */
 
+	/* direct writes with reserved blocks, see struct f2fs_dio_write */
+	spinlock_t dio_write_lock;
+	DECLARE_HASHTABLE(dio_writes, 6);
+
 	/* for extent tree cache */
 	struct extent_tree_info extent_tree[NR_EXTENT_CACHES];
 	atomic64_t allocated_data_blocks;	/* for block age extent_cache */
@@ -4562,6 +4586,8 @@ void f2fs_write_failed(struct inode *inode, loff_t to);
 void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length);
 bool f2fs_release_folio(struct folio *folio, gfp_t wait);
 bool f2fs_overwrite_io(struct inode *inode, loff_t pos, size_t len);
+int f2fs_finish_dio_write(struct inode *inode, struct kiocb *iocb,
+			ssize_t written);
 void f2fs_clear_page_cache_dirty_tag(struct folio *folio);
 int f2fs_init_post_read_processing(void);
 void f2fs_destroy_post_read_processing(void);
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index d624ed10c464..17749b6c0384 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5842,6 +5842,19 @@ static int f2fs_dio_write_end_io(struct kiocb *iocb, ssize_t size, int error,
 	loff_t end = iocb->ki_pos + size;
 	loff_t old_size = i_size_read(inode);
 
+	/*
+	 * Make the node blocks refer to the blocks that the write reserved, now
+	 * that they were written, or give them up if the write failed. A write
+	 * with reserved blocks is never completed in interrupt context: either
+	 * it failed, or it got an unwritten mapping for them.
+	 */
+	if (error || (flags & IOMAP_DIO_UNWRITTEN)) {
+		int err = f2fs_finish_dio_write(inode, iocb, error ? 0 : size);
+
+		if (!error)
+			error = err;
+	}
+
 	dec_cache_count(sbi, F2FS_DIO_WRITE);
 	if (error)
 		return error;
@@ -5990,8 +6003,11 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		ret = PTR_ERR_OR_ZERO(dio);
 		if (ret == -ENOTBLK)
 			ret = 0;
-		if (ret != -EIOCBQUEUED)
+		if (ret != -EIOCBQUEUED) {
+			/* f2fs_dio_write_end_io() is not called. */
+			f2fs_finish_dio_write(inode, iocb, 0);
 			dec_cache_count(sbi, F2FS_DIO_WRITE);
+		}
 	} else {
 		ret = iomap_dio_complete(dio);
 	}
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 659b646284b9..dba5ee86db4c 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4597,6 +4597,9 @@ static void init_sb_info(struct f2fs_sb_info *sbi)
 	sbi->dirty_device = 0;
 	spin_lock_init(&sbi->dev_lock);
 
+	spin_lock_init(&sbi->dio_write_lock);
+	hash_init(sbi->dio_writes);
+
 	init_f2fs_rwsem(&sbi->sb_lock);
 	init_f2fs_rwsem(&sbi->pin_sem);
 }
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
