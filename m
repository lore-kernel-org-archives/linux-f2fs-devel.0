Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB76E606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XaFPoHrr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fHrFrCKJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Kmt+rbQI;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PdufeNiP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X8R9gSoY5qdWHY/TsFRXRYGSEr1cSfgkwR//tHM71Tk=; b=XaFPoHrre0ZbkwNNsAE97LiXrH
	tSNpP8L3pbc4k/i/Q/NUQmMk8UYwg/QFhEETorjri8KzcYumenOy05mVrmLRCPGY3fFAt+hz4uENN
	DIQRwmkbHxi9CPb1KQmG+sBfh1hQlzfjwjcT2Yx/aSJBLFxo9QDNGHX4QCNIPlooerKI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZgw-000000000Y1-1jlb;
	Mon, 07 Dec 2026 14:27:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3VsIWawwKAJU8EGJHz9DLH975DD5A3.1DB@flex--jprusakowski.bounces.google.com>)
 id 1xaZgu-000000000Xm-3dlX
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=qDSSSOqPEJWEQK9ltCC6prvlvSOKMv320zAgWxMkShU=; b=f
 HrFrCKJtovbIgHWNRY/VmBZmsVgZZ/+umhIaR0DX2prp3uU5Tt1yiPnBhEfA2fS7LAMRshXRjp8Yd
 3s9WvhBQaoon+y8G++odGcBgHvX8sJHhMW89kO0eEKMlivAEwKlaIeo0zxCM6SyR4AgJrCOOwxPGQ
 vXU8klQgCNFJSGyI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qDSSSOqPEJWEQK9ltCC6prvlvSOKMv320zAgWxMkShU=; b=Kmt+rbQIttT+/RZ7rmVb0amn02
 EbCQCdqAJyhaHzMxBx/MnSZHNerfr6B1xk7WjszyL/QSdXhLqTPsOfGJmF83VUQmfB78HMtcJiujA
 7ij26SzJqAFy+i+qmpk1jgMc1LOQhR+a46iAYB2xZJskT/4rwqzl2OWcrZCskGOy5/wI=;
Received: from mail-wr1-f70.google.com ([209.85.221.70])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZgr-000000005ja-3dQQ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:44 +0000
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4915ba023d4so2202926f8f.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653655; x=1797258455;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qDSSSOqPEJWEQK9ltCC6prvlvSOKMv320zAgWxMkShU=;
 b=PdufeNiPZpRPYD0UC6NeYzjBPFoA/otCofgNDGw/WEI6HKdbh4PzuXJYEk8oz62Ctd
 g1agx0MKCu9wHWtwkcQ6t8LdvrzxJjJWVAqrr4HZ/QD2XV+dclp9kSvAhdqh+RggSILD
 EDSbuJNYaQh0ofBJincaHgfU7wxapHzQFfU9SVKjDIuAWb4J2TKNTOV6vzVB4Bn+Xftg
 DTlHOQhrRTbgMQlwGTeT18M9mB+SSRU2O/eJ7EacQufpQ8v/7dtfB3yATUiq5xYUD8Ak
 aE91xZHUAfxIGE1oYiXmmHctG7Mh0901zRmx2cMzNzINj7ajuJbwKs0FxL7H9OC9EMKA
 ZU3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653655; x=1797258455;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qDSSSOqPEJWEQK9ltCC6prvlvSOKMv320zAgWxMkShU=;
 b=dT8/abWB9xEPke7aM+e/zT9i2EhvnMkosltcVOmPrVJhJbxvFvUChoSR9If2sJEDqV
 uiMmZAkwxtn1clwatuUHDQR8YvaU50ZCMZTd2yGgAKzgbcSnL1fVdFSBNRBlt9kSGJYr
 1C9U2rgC6a4z3kX2bklAQZjZj8ehVqnMi9LxwKuCPR1gTbfbSE4yMS+FowmC2yDHKsqa
 zHCGfWZJ1L4BVKRMADrxIoGIUNrlsjcacPTNJtPPMqXCaddehXfSfsdfbkpft+Xk0Cj5
 gHJ395zrefs2V6/QEp/Z5c/kUBNP9n8XN2p/qdMOyAnEqrFHYv7HvboDSuD2qDQ8xElH
 8xaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFTmIa2XXCZal1wU9EZO4zqu0AAiZ2C+vtupYetR6IDv4ZBvKQrFRYId+lsqNgGs8s6t6q9scq5BzUu5YguE/Dx@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFejllO3aG5um5bWbQCC0pENasMFFXOtXwdnkCp3hs26Q8AjUg6
 mr5RU1Bs/PbDIJz0n38ghc3Uujw1vc6kao1OQ71O4FDsaEJN+DuoZwi66gifAFjMS3vsmefk7HX
 JhNhR5+ICOpyUI3lwN7hdwBwGWUAl8A==
X-Received: from wrpq18.prod.google.com ([2002:adf:f792:0:b0:4b8:5e5b:92ea])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4804:b0:4a9:cbb5:803f with SMTP id
 ffacd0b85a97d-4d1e9d09d09mr18228265f8f.37.1796653654939; 
 Mon, 07 Dec 2026 06:27:34 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:23 +0000
In-Reply-To: <20261207142723.4099745-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-6-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZgr-000000005ja-3dQQ
Subject: [f2fs-dev] [PATCH 5/5] f2fs: update block addresses of direct
 writes at I/O completion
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

A direct write that allocates blocks, i.e. one that fills a hole, extends
the file, or writes out of place in LFS mode, makes the node blocks refer
to the new blocks in f2fs_map_blocks(), before the data is written. If
the write then fails, e.g. with an I/O error, or if the system goes down
after a checkpoint was written but before the data reached the device,
the file refers to blocks that were never written and exposes their stale
content. generic/250 and generic/252 detect the former.

Undoing the block address updates when the write fails can't help with
the latter. Don't let the node blocks refer to a block before it was
written instead, like the file systems that have unwritten extents do.

Let f2fs_map_blocks() only reserve in-flight blocks for a direct write,
and remember them for the write. A hole becomes NEW_ADDR first, which
reads as zeroes like the blocks that fallocate() reserves, so that
nothing new is needed on disk for a block that was not written yet.
Such a mapping is passed to iomap as IOMAP_UNWRITTEN, which makes iomap
complete the write in process context, and f2fs_dio_write_end_io() then
makes the node blocks refer to the blocks that were written, and gives
up the others. A failed write thus leaves the old data, or blocks that
read as zeroes, behind. As before, the blocks that it reserved past EOF
are truncated.

A mapping can end before the last block that was reserved for it, if
that block is not contiguous with the blocks before it. The next mapping
finds it in the blocks that the write remembers. This replaces
m_last_pblk, which commit f0a7adfedcc8 ("f2fs: don't break allocation
when crossing contiguous sections") added for the out-of-place writes in
LFS mode.

As a reader can't see the blocks of a direct write before they were
written anymore, f2fs_file_read_iter() doesn't have to wait for the
direct writes in LFS mode, which commit 0cac51185e65 ("f2fs: fix to avoid
racing in between read and OPU dio write") added for the writes that it
could cover.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c | 179 ++++++++++++++++++++++++++++++++++++++++++-------
 fs/f2fs/f2fs.h |   8 ++-
 fs/f2fs/file.c |  15 ++---
 3 files changed, 168 insertions(+), 34 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 12d562cfb5b0..c9117ade6a54 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -1983,6 +1983,119 @@ static int __allocate_data_block(struct dnode_of_data *dn, int seg_type)
 	return 0;
 }
 
+/*
+ * Return the block that the direct write already reserved for @fofs, if any:
+ * a mapping can end before the last block that was reserved for it.
+ */
+static block_t f2fs_dio_reserved_blkaddr(struct f2fs_dio_ctx *dio, pgoff_t fofs)
+{
+	struct f2fs_dio_extent *ext;
+
+	if (!dio || !dio->dw)
+		return NULL_ADDR;
+
+	/* A write only moves forward, so such blocks are in the last extents. */
+	list_for_each_entry_reverse(ext, &dio->dw->extents, list) {
+		if (fofs >= ext->fofs + ext->len)
+			break;
+		if (fofs >= ext->fofs)
+			return ext->blkaddr + (fofs - ext->fofs);
+	}
+	return NULL_ADDR;
+}
+
+/*
+ * Reserve a block for a direct write to the file offset @fofs, without making
+ * the node block refer to it: a hole becomes NEW_ADDR, which reads as zeroes
+ * like the blocks reserved by fallocate(), and the block to write to is only
+ * an in-flight one. f2fs_finish_dio_write() commits it once it was written.
+ */
+static int f2fs_reserve_dio_block(struct dnode_of_data *dn,
+				struct f2fs_map_blocks *map, pgoff_t fofs)
+{
+	struct inode *inode = dn->inode;
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	struct f2fs_dio_ctx *dio = map->m_dio;
+	struct f2fs_dio_write *dw;
+	struct f2fs_dio_extent *ext, *last;
+	struct f2fs_summary sum;
+	struct node_info ni;
+	block_t blkaddr;
+	int err;
+
+	if (WARN_ON_ONCE(!dio))
+		return -EIO;
+
+	if (unlikely(is_inode_flag_set(inode, FI_NO_ALLOC)))
+		return -EPERM;
+
+	err = f2fs_get_node_info(sbi, dn->nid, &ni, false);
+	if (err)
+		return err;
+
+	ext = kmalloc_obj(*ext, GFP_NOFS);
+	if (!ext)
+		return -ENOMEM;
+
+	dw = dio->dw;
+	if (!dw) {
+		dw = kmalloc_obj(*dw, GFP_NOFS);
+		if (!dw) {
+			err = -ENOMEM;
+			goto out_free;
+		}
+		dw->iocb = dio->iocb;
+		INIT_LIST_HEAD(&dw->extents);
+
+		spin_lock(&sbi->dio_write_lock);
+		hash_add(sbi->dio_writes, &dw->node,
+					(unsigned long)dw->iocb);
+		spin_unlock(&sbi->dio_write_lock);
+		dio->dw = dw;
+	}
+
+	if (f2fs_data_blkaddr(dn) == NULL_ADDR) {
+		err = f2fs_reserve_new_block(dn);
+		if (err)
+			goto out_free;
+		/*
+		 * If the write doesn't reach it, a block reserved past EOF
+		 * is truncated, unless that would also drop the blocks that
+		 * fallocate() reserved there.
+		 */
+		if (!file_keep_isize(inode) &&
+		    fofs >= F2FS_BLK_ALIGN(sbi, i_size_read(inode)))
+			file_need_truncate(inode);
+	}
+
+	set_summary(&sum, dn->nid, dn->ofs_in_node, ni.version);
+	err = f2fs_reserve_data_block(sbi, &blkaddr, &sum, map->m_seg_type,
+									NULL);
+	if (err)
+		goto out_free;
+
+	last = list_last_entry_or_null(&dw->extents, struct f2fs_dio_extent,
+									list);
+	if (last && last->fofs + last->len == fofs &&
+	    last->blkaddr + last->len == blkaddr) {
+		last->len++;
+		kfree(ext);
+	} else {
+		ext->fofs = fofs;
+		ext->blkaddr = blkaddr;
+		ext->len = 1;
+		list_add_tail(&ext->list, &dw->extents);
+	}
+
+	/* The address to map, the node block is not changed. */
+	dn->data_blkaddr = blkaddr;
+	return 0;
+
+out_free:
+	kfree(ext);
+	return err;
+}
+
 /*
  * Make the node blocks of @inode refer to the @len in-flight blocks from
  * @blkaddr on, which were written for the file offset @fofs on, and make them
@@ -2230,14 +2343,10 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 	unsigned int start_pgofs;
 	int bidx = 0;
 	bool is_hole;
-	bool lfs_dio_write;
 
 	if (!maxblocks)
 		return 0;
 
-	lfs_dio_write = (flag == F2FS_GET_BLOCK_DIO && f2fs_lfs_mode(sbi) &&
-				map->m_may_create);
-
 	if (!map->m_may_create && f2fs_map_blocks_cached(inode, map, flag)) {
 		struct extent_info ei;
 
@@ -2306,10 +2415,25 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 		goto sync_out;
 	}
 
+	/*
+	 * The direct write may already have reserved the block, for a previous
+	 * mapping that ended before it.
+	 */
+	if (flag == F2FS_GET_BLOCK_DIO && map->m_may_create) {
+		block_t reserved = f2fs_dio_reserved_blkaddr(map->m_dio, pgofs);
+
+		if (reserved != NULL_ADDR) {
+			blkaddr = reserved;
+			is_hole = false;
+			map->m_flags |= F2FS_MAP_NEW;
+			goto map_block;
+		}
+	}
+
 	/* use out-place-update for direct IO under LFS mode */
 	if (map->m_may_create && (is_hole ||
 		(flag == F2FS_GET_BLOCK_DIO && f2fs_lfs_mode(sbi) &&
-		!f2fs_is_pinned_file(inode) && map->m_last_pblk != blkaddr))) {
+		!f2fs_is_pinned_file(inode)))) {
 		if (unlikely(f2fs_cp_error(sbi))) {
 			err = -EIO;
 			goto sync_out;
@@ -2323,14 +2447,18 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 			}
 			break;
 		case F2FS_GET_BLOCK_PRE_DIO:
-		case F2FS_GET_BLOCK_DIO:
 			err = __allocate_data_block(&dn, map->m_seg_type);
 			if (err)
 				goto sync_out;
-			if (flag == F2FS_GET_BLOCK_PRE_DIO)
-				file_need_truncate(inode);
+			file_need_truncate(inode);
 			set_inode_flag(inode, FI_APPEND_WRITE);
 			break;
+		case F2FS_GET_BLOCK_DIO:
+			/* The node block is updated after the write. */
+			err = f2fs_reserve_dio_block(&dn, map, pgofs);
+			if (err)
+				goto sync_out;
+			break;
 		default:
 			WARN_ON_ONCE(1);
 			err = -EIO;
@@ -2338,7 +2466,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 		}
 
 		blkaddr = dn.data_blkaddr;
-		if (is_hole)
+		if (is_hole || flag == F2FS_GET_BLOCK_DIO)
 			map->m_flags |= F2FS_MAP_NEW;
 	} else if (is_hole) {
 		if (f2fs_compressed_file(inode) &&
@@ -2375,6 +2503,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 		}
 	}
 
+map_block:
 	if (flag == F2FS_GET_BLOCK_PRE_AIO)
 		goto skip;
 
@@ -2394,15 +2523,10 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 
 		if (map->m_multidev_dio)
 			map->m_bdev = FDEV(bidx).bdev;
-
-		if (lfs_dio_write)
-			map->m_last_pblk = NULL_ADDR;
 	} else if (map_is_mergeable(sbi, map, blkaddr, flag, bidx, ofs)) {
 		ofs++;
 		map->m_len++;
 	} else {
-		if (lfs_dio_write && !f2fs_is_pinned_file(inode))
-			map->m_last_pblk = blkaddr;
 		goto sync_out;
 	}
 
@@ -6637,17 +6761,19 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 	map.m_next_blkofs = &next_blkofs;
 	map.m_seg_type = f2fs_rw_hint_to_seg_type(F2FS_I_SB(inode),
 						inode->i_write_hint);
-	if (flags & IOMAP_WRITE && iomap->private) {
-		map.m_last_pblk = (unsigned long)iomap->private;
-		iomap->private = NULL;
-	}
+	if (flags & IOMAP_WRITE)
+		map.m_dio = container_of(iomap, struct iomap_iter,
+							iomap)->private;
 
 	/*
 	 * If the blocks being overwritten are already allocated,
-	 * f2fs_map_lock and f2fs_balance_fs are not necessary.
+	 * f2fs_map_lock and f2fs_balance_fs are not necessary. A block that
+	 * the write already reserved, for a mapping that ended before it, is
+	 * not: the node block doesn't refer to it yet.
 	 */
 	if ((flags & IOMAP_WRITE) &&
-		!__f2fs_overwrite_io(inode, offset, length, true))
+	    (f2fs_dio_reserved_blkaddr(map.m_dio, map.m_lblk) != NULL_ADDR ||
+	     !__f2fs_overwrite_io(inode, offset, length, true)))
 		map.m_may_create = true;
 
 	err = f2fs_map_blocks(inode, &map, F2FS_GET_BLOCK_DIO);
@@ -6675,13 +6801,18 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 			return -EINVAL;
 
 		iomap->length = F2FS_BLK_TO_BYTES(sbi, map.m_len);
-		iomap->type = IOMAP_MAPPED;
+		/*
+		 * The blocks reserved for a direct write are unwritten: the
+		 * node blocks don't refer to them, and reads don't see them,
+		 * until f2fs_dio_write_end_io() has committed them.
+		 */
+		if (map.m_flags & F2FS_MAP_NEW)
+			iomap->type = IOMAP_UNWRITTEN;
+		else
+			iomap->type = IOMAP_MAPPED;
 		iomap->flags |= IOMAP_F_MERGED;
 		iomap->bdev = map.m_bdev;
 		iomap->addr = F2FS_BLK_TO_BYTES(sbi, map.m_pblk);
-
-		if (flags & IOMAP_WRITE && map.m_last_pblk)
-			iomap->private = (void *)map.m_last_pblk;
 	} else {
 		if (flags & IOMAP_WRITE)
 			return -ENOTBLK;
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 4331d460f475..f3f1621a8d42 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -850,13 +850,19 @@ struct f2fs_dio_write {
 	struct list_head extents;	/* in ascending file offset order */
 };
 
+/* passed by f2fs_dio_write_iter() to f2fs_iomap_begin() */
+struct f2fs_dio_ctx {
+	struct kiocb *iocb;
+	struct f2fs_dio_write *dw;	/* allocated with the first extent */
+};
+
 struct f2fs_map_blocks {
 	struct block_device *m_bdev;	/* for multi-device dio */
 	block_t m_pblk;
 	block_t m_lblk;
 	unsigned int m_len;
 	unsigned int m_flags;
-	unsigned long m_last_pblk;	/* last allocated block, only used for DIO in LFS mode */
+	struct f2fs_dio_ctx *m_dio;	/* direct write to reserve blocks for */
 	pgoff_t *m_next_blkofs;		/* point next possible non-hole blkofs */
 	pgoff_t *m_next_extent;		/* point to next possible extent */
 	int m_seg_type;
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 813601e25f9a..e03bdfe649b9 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5658,12 +5658,6 @@ static ssize_t f2fs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 
 	dio = f2fs_should_use_dio(inode, iocb, to);
 
-	/* In LFS mode, if there is inflight dio, wait for its completion */
-	if (f2fs_lfs_mode(F2FS_I_SB(inode)) &&
-	    get_nr_caches(F2FS_I_SB(inode), F2FS_DIO_WRITE) &&
-		(!f2fs_is_pinned_file(inode) || !dio))
-		inode_dio_wait(inode);
-
 	if (dio) {
 		ret = f2fs_dio_read_iter(iocb, to);
 	} else {
@@ -5895,7 +5889,8 @@ static void f2fs_dio_write_submit_io(const struct iomap_iter *iter,
 {
 	struct inode *inode = iter->inode;
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
-	struct kiocb *iocb = iter->private;
+	struct f2fs_dio_ctx *dio_ctx = iter->private;
+	struct kiocb *iocb = dio_ctx->iocb;
 	enum log_type type = f2fs_rw_hint_to_seg_type(sbi, inode->i_write_hint);
 	enum temp_type temp = f2fs_get_segment_temp(sbi, type);
 
@@ -5950,6 +5945,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 	const bool do_opu = f2fs_lfs_mode(sbi);
 	const loff_t pos = iocb->ki_pos;
 	const ssize_t count = iov_iter_count(from);
+	struct f2fs_dio_ctx dio_ctx = { .iocb = iocb };
 	unsigned int dio_flags;
 	struct iomap_dio *dio;
 	ssize_t ret;
@@ -5998,7 +5994,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 	if (pos + count > inode->i_size)
 		dio_flags |= IOMAP_DIO_FORCE_WAIT;
 	dio = __iomap_dio_rw(iocb, from, &f2fs_iomap_ops,
-			     &f2fs_iomap_dio_write_ops, dio_flags, iocb, 0);
+			     &f2fs_iomap_dio_write_ops, dio_flags, &dio_ctx, 0);
 	if (IS_ERR_OR_NULL(dio)) {
 		ret = PTR_ERR_OR_ZERO(dio);
 		if (ret == -ENOTBLK)
@@ -6167,7 +6163,8 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	/* Don't leave any preallocated blocks around past i_size. */
-	if (preallocated && i_size_read(inode) < target_size) {
+	if ((preallocated || file_should_truncate(inode)) &&
+	    i_size_read(inode) < target_size) {
 		f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
 		filemap_invalidate_lock(inode->i_mapping);
 		if (!f2fs_truncate(inode))
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
