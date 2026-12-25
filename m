Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BF2606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 25 Dec 2026 12:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aMfGkVPj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aHspJy+P;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FEsaVaqE;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9cXIsKR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=sIUvvAh0y96e4CidesQFLjp+LE79zWxXsGRf1r9I0YM=; b=aMfGkVPjPLeLff+epttumRnwqE
	+6z/dmfCZiIF8GrlQG+fHfqFSZKs5Mmuq48TthIupTyVNKBZjzNtDj6yCIXUBljBw/WKZgiF8YLKv
	/VBiFF46t8ROdma605I2l1BttenAK1xw6wkQTcX9sqLr8nwmeB3Y9VTXczaxLwf5VqO4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xh4Gu-000000001ZY-2ys5;
	Fri, 25 Dec 2026 12:19:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <holyting07@gmail.com>) id 1xh4Gt-000000001ZQ-3YA5
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 12:19:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kzcua8m+0B4RRkLYnocx5w7+fngA/3J4ed7BCgprgLM=; b=aHspJy+PFdQZ/ag8FPw0H4GktZ
 Roh9cr4c8noMkG3mPX7fyrf2SjuLAnIOFoVOACFlCwvAoVF3pIsCxFeOX4RrO9TogFwBiuUeV4Cax
 YHO6dlwAH2GahCir3lUqYUdR4Moebx6T1fXyGR5quT1tjqhVTLSOJ7YzO7/8qu3hye3A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kzcua8m+0B4RRkLYnocx5w7+fngA/3J4ed7BCgprgLM=; b=FEsaVaqEmAsVvPssrK547wOG/a
 L9yWNClPxNelxYFWfYWW71Emvn9BomD8YN0PvDPbtdvOQ8SOqB2hMqA5D+Dlre5NZYhtWgZKhBM99
 CcBlrwu+IYNLCF+5tU7VnyKPgj/PIWirCl6TQVhAy8d9Svr/O04o6UnW4Jx0Eje+SkmE=;
Received: from mail-pf1-f176.google.com ([209.85.210.176])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh4Gt-000000008Gm-0A0S
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 12:19:43 +0000
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8f22638ba4dso2359157b3a.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 04:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798201177; x=1798805977; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kzcua8m+0B4RRkLYnocx5w7+fngA/3J4ed7BCgprgLM=;
 b=V9cXIsKRKn6/pRv1HMqS+bpx0ajMszXyZudQSDQzF3w4+J+6xA2uEMJDhLRfCBVq4N
 eygtFn8qO/ylQN8dnlEVm7LpQGbfaY/YbZo80ufJmBlfoHIKAemP4o4e/VAkuw30Z/M5
 TM28kRMtWgj7b4aIOCi0unZ5e4EO/Kw8rby1Iym1Lothydgwl2j3N/ETOOSyPW6Duub4
 ZqyLBRkfBiEzw/duXX9fXVnGBBrphECc+m19E+yxdzIpGZAvWDRdwWtXVqOA7ItySKli
 FkGPOO/eeujTZDOzsSD+jt8y5/cjJxBktV8pJG5QgQdTdxet+E7e7DET3+FxRENoNv8r
 Ov7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798201177; x=1798805977;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kzcua8m+0B4RRkLYnocx5w7+fngA/3J4ed7BCgprgLM=;
 b=UdahhRJBaH3iuvmSqHK0V99qlBWO6GhehmcCiOeNKREjUFKbAeMNb3jyUHXq4fFYkc
 SJAexeIoVFHkloK6cihHBqdgRzlzcuvf1PQO7B264S7kFai+0EaFKiZC7gJ4EhTPo074
 Y6K3i8FjMJtmg9jQHBCoODZXDP5EUJ5BAhAOIOIww13fmI8DJ4+pXjmH1hHmSrIdLz8z
 AYcaAWgb5JFQ21Ig3gcW2LAMoKUjO3qnW/LZqcVSFEa0Gajjh/osiGTrQtc1f9MtaXVk
 vNAKCVGwE3G5RKaPZe26nqVUYSriXRCH9+flF6QpYdR5cNmB2WP/j0wic84CZ1EuMryv
 /GuQ==
X-Gm-Message-State: AB4q+uFfVxyQsjz0hoJypgIeSwNxDuBLZIis32xyAnbc4P21CZwcJEgC
 +OVYX6sV2b0aPS5Los9SYFRaTfNuoFmw94Vzy/ymSIdD8PKSg2tKI/Cm
X-Gm-Gg: AZFdTZcHp8Fpj2IlVp8siG44PbaWM8ebD2E6gyqyfmhpx/lWldMsJvQ8zSz/WuZxRb3
 9dBdmrea+uG7TaZOiHWvhf8Xc4K1HJ9fREoxaM2zBsQUIlW5vXh/QEK9yOOiX2sJ1Lhv6KFNwPV
 zauDba7G7X/mSWY5ewcW/R8PFxHVJo8lRNJhLfhGGBmfOWJHWEhbSsezmxo/sKU75SmiMuGGcBb
 ZpPk7K912I01vWBNpCH8HWC5yO2Mzhd/4BOGWo5ip6+j3wt4NzEFXZMyccFXCKXR8WVrLFJkg6n
 KEHNC+TubtHJYyC1RuoTJdaoUVU9ndBYwU+jh67Jwbbl4JeJtM8rKaM0deg2/Fw1EoXjyJgTuif
 3IoD0RHXNKy5JCx/kdh7s+uTMRrKyX8DCCppUIls1oWeC372jXsWtOINHQj7EVZSYtpCoNq086A
 HBTCTt2vniwoGLz2cnUcyXpRp2cPQ6zQqYImAAItwUOOLR3EmWZRZipNJXG5Z0YZJyCHKkrZDOw
 MtorMPGY2ziWShmtoX4/E4VLhXNzvKRTW3w8AbAqnSMmPfwKofllwP/n9FMdaXRXd/XsO2dIter
 FJEgtMwptMspZGdGxH5QxKHP1mbjBCb667/twPBI3lViyIXLEzwGBDemHhUHV1bdq7Eeg7bOgFz
 PtBCMy2GQIu+YGi55E55U0eueupdY/5yG84ue6S92
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id
 98e67ed59e1d1-3bbbb7d5402mr7577967a91.54.1798201177194; 
 Fri, 25 Dec 2026 04:19:37 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623b276sm14740529b3a.20.2026.12.25.04.19.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 04:19:36 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Fri, 25 Dec 2026 21:19:31 +0900
Message-ID: <20261225121931.2460982-2-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225121931.2460982-1-holyting07@gmail.com>
References: <20261225121931.2460982-1-holyting07@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xh4Gt-000000008Gm-0A0S
Subject: [f2fs-dev] [PATCH 2/2] f2fs: update blocks in place while direct
 I/O is using them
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Direct I/O looks up the blocks of an extent once, and then uses them for
all of its bios.  If pages in the same range get dirty through a mapping
meanwhile, writeback moves the data to new blocks.  After the next
checkpoint, the old blocks can be used by another file.  But the direct I/O
still uses them: a read returns the data of the other file, a write
overwrites it.

Garbage collection takes i_gc_rwsem and calls inode_dio_wait() to avoid
this.  Writeback can't wait for direct I/O: it holds the folio lock, and
the direct I/O may need the same folio for a page fault.

Update the blocks in place while direct I/O is in progress.  Count it in
the inode before __iomap_dio_rw() is called.  inode->i_dio_count can't be
used for this, it's only incremented after the wait for writeback.

__iomap_dio_rw() waits for writeback in the range before it looks up the
blocks, so the data that writeback has moved without seeing the counter is
written by then.  But the new address may not be set yet, because
f2fs_update_data_blkaddr() is called after the I/O has been submitted.  So
remove the old address from the extent cache before that.  The lookup then
has to wait for the lock of the node block.

This doesn't help with mode=lfs and zoned devices, where blocks can't be
updated in place, and after an error has set SBI_NEED_FSCK.

An AI assistant was used to find the bug and to write the fix.

Fixes: eb47b8009dc9 ("f2fs: add address space operations for data")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
This needs a volume of more than 16 GiB to happen, smaller ones are updated
in place by default.  Tested like patch 1.

I only saw direct reads that find the old address in the extent cache with
a delay added before f2fs_update_data_blkaddr(): 3897 of 15000 without the
change in f2fs_outplace_write_data(), none with it.

This updates the extent cache twice for each block, unless it has been given
up for the file.  60000 random 4 KiB overwrites of a 512 MiB file and the
syncfs() after them took 0.201 s without and 0.209 s with the patches (mean
of four boots, 0.198 to 0.205 s and 0.198 to 0.217 s, without the first boot,
which was slower on both).  Most of this ran after the extent cache had been
given up.

 fs/f2fs/data.c         |  7 +++++++
 fs/f2fs/extent_cache.c | 44 ++++++++++++++++++++++++++++++------------
 fs/f2fs/f2fs.h         |  4 ++++
 fs/f2fs/file.c         | 18 +++++++++++++++--
 fs/f2fs/segment.c      |  6 ++++++
 fs/f2fs/super.c        |  1 +
 6 files changed, 66 insertions(+), 14 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 4862a0cda..7af9f3798 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -3961,6 +3961,13 @@ static inline bool need_inplace_update(struct f2fs_io_info *fio)
 	if (f2fs_should_update_outplace(inode, fio))
 		return false;
 
+	/*
+	 * Direct I/O that is in progress uses the old block.  An out-of-place
+	 * update would free it, and it could end up in another file.
+	 */
+	if (atomic_read(&F2FS_I(inode)->i_dio_inplace))
+		return true;
+
 	return f2fs_should_update_inplace(inode, fio);
 }
 
diff --git a/fs/f2fs/extent_cache.c b/fs/f2fs/extent_cache.c
index 5a944428a..336e0e795 100644
--- a/fs/f2fs/extent_cache.c
+++ b/fs/f2fs/extent_cache.c
@@ -660,8 +660,10 @@ static unsigned int __destroy_extent_node(struct inode *inode,
 	return node_cnt;
 }
 
+/* @moving: the blocks get a new address right after this */
 static void __update_extent_tree_range(struct inode *inode,
-			struct extent_info *tei, enum extent_type type)
+			struct extent_info *tei, enum extent_type type,
+			bool moving)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	struct extent_tree *et = F2FS_I(inode)->extent_tree[type];
@@ -798,15 +800,15 @@ static void __update_extent_tree_range(struct inode *inode,
 		if (!__try_merge_extent_node(sbi, et, &ei, prev_en, next_en))
 			__insert_extent_tree(sbi, et, &ei,
 					insert_p, insert_parent, leftmost);
+	}
 
-		/* give up extent_cache, if split and small updates happen */
-		if (dei.len >= 1 &&
-				prev.len < F2FS_MIN_EXTENT_LEN &&
-				et->largest.len < F2FS_MIN_EXTENT_LEN) {
-			et->largest.len = 0;
-			et->largest_updated = true;
-			set_inode_flag(inode, FI_NO_EXTENT);
-		}
+	/* give up extent_cache, if split and small updates happen */
+	if ((tei->blk || moving) && dei.len >= 1 &&
+			prev.len < F2FS_MIN_EXTENT_LEN &&
+			et->largest.len < F2FS_MIN_EXTENT_LEN) {
+		et->largest.len = 0;
+		et->largest_updated = true;
+		set_inode_flag(inode, FI_NO_EXTENT);
 	}
 
 	if (et->largest_updated) {
@@ -970,7 +972,7 @@ static void __update_extent_cache(struct dnode_of_data *dn, enum extent_type typ
 		if (__get_new_block_age(dn->inode, &ei, dn->data_blkaddr))
 			return;
 	}
-	__update_extent_tree_range(dn->inode, &ei, type);
+	__update_extent_tree_range(dn->inode, &ei, type, false);
 }
 
 static unsigned int __shrink_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink,
@@ -1078,6 +1080,24 @@ void f2fs_update_read_extent_cache(struct dnode_of_data *dn)
 	return __update_extent_cache(dn, EX_READ);
 }
 
+/*
+ * Remove the block of @dn, before f2fs_update_read_extent_cache() is called with
+ * its new address.
+ */
+void f2fs_remove_read_extent_cache(struct dnode_of_data *dn)
+{
+	struct extent_info ei = {
+		.fofs = f2fs_start_bidx_of_node(ofs_of_node(F2FS_I_SB(dn->inode),
+				dn->node_entry), dn->inode) + dn->ofs_in_node,
+		.len = 1,
+	};
+
+	if (!__may_extent_tree(dn->inode, EX_READ))
+		return;
+
+	__update_extent_tree_range(dn->inode, &ei, EX_READ, true);
+}
+
 void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 				pgoff_t fofs, block_t blkaddr, unsigned int len)
 {
@@ -1090,7 +1110,7 @@ void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_READ))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_READ);
+	__update_extent_tree_range(dn->inode, &ei, EX_READ, false);
 }
 
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
@@ -1128,7 +1148,7 @@ void f2fs_update_age_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_BLOCK_AGE))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE);
+	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE, false);
 }
 
 unsigned int f2fs_shrink_age_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 98d789f0c..6f3fb952b 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -1011,6 +1011,9 @@ struct f2fs_inode_info {
 
 	/* avoid racing between foreground op and gc */
 	struct f2fs_rwsem i_gc_rwsem[2];
+
+	/* direct I/O in progress, writeback must not free the old blocks */
+	atomic_t i_dio_inplace;
 	struct f2fs_rwsem i_xattr_sem; /* avoid racing between reading and changing EAs */
 
 	int i_extra_isize;		/* size of extra space located in i_addr */
@@ -4939,6 +4942,7 @@ bool f2fs_lookup_read_extent_cache(struct inode *inode, pgoff_t pgofs,
 bool f2fs_lookup_read_extent_cache_block(struct inode *inode, pgoff_t index,
 			block_t *blkaddr);
 void f2fs_update_read_extent_cache(struct dnode_of_data *dn);
+void f2fs_remove_read_extent_cache(struct dnode_of_data *dn);
 void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 			pgoff_t fofs, block_t blkaddr, unsigned int len);
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi,
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cc8918761..a95eca0fd 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5617,6 +5617,7 @@ static int f2fs_dio_read_end_io(struct kiocb *iocb, ssize_t size, int error,
 	struct f2fs_sb_info *sbi = F2FS_I_SB(file_inode(iocb->ki_filp));
 
 	dec_cache_count(sbi, F2FS_DIO_READ);
+	atomic_dec(&F2FS_I(file_inode(iocb->ki_filp))->i_dio_inplace);
 	if (error)
 		return error;
 	f2fs_update_iostat(sbi, NULL, APP_DIRECT_READ_IO, size);
@@ -5673,14 +5674,21 @@ static ssize_t f2fs_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	 * We have to use __iomap_dio_rw() and iomap_dio_complete() instead of
 	 * the higher-level function iomap_dio_rw() in order to ensure that the
 	 * F2FS_DIO_READ counter will be decremented correctly in all cases.
+	 *
+	 * i_dio_inplace has to be incremented first.  __iomap_dio_rw() then
+	 * waits for writeback, before it looks up the blocks.
 	 */
+	atomic_inc(&fi->i_dio_inplace);
+	smp_mb__after_atomic();	/* see above */
 	inc_cache_count(sbi, F2FS_DIO_READ);
 	dio = __iomap_dio_rw(iocb, to, &f2fs_iomap_ops,
 			     &f2fs_iomap_dio_read_ops, 0, NULL, 0);
 	if (IS_ERR_OR_NULL(dio)) {
 		ret = PTR_ERR_OR_ZERO(dio);
-		if (ret != -EIOCBQUEUED)
+		if (ret != -EIOCBQUEUED) {
 			dec_cache_count(sbi, F2FS_DIO_READ);
+			atomic_dec(&fi->i_dio_inplace);
+		}
 	} else {
 		ret = iomap_dio_complete(dio);
 	}
@@ -5929,6 +5937,7 @@ static int f2fs_dio_write_end_io(struct kiocb *iocb, ssize_t size, int error,
 	loff_t old_size = i_size_read(inode);
 
 	dec_cache_count(sbi, F2FS_DIO_WRITE);
+	atomic_dec(&F2FS_I(inode)->i_dio_inplace);
 	if (error)
 		return error;
 
@@ -6052,7 +6061,10 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 	 * We have to use __iomap_dio_rw() and iomap_dio_complete() instead of
 	 * the higher-level function iomap_dio_rw() in order to ensure that the
 	 * F2FS_DIO_WRITE counter will be decremented correctly in all cases.
+	 * See f2fs_dio_read_iter() for i_dio_inplace.
 	 */
+	atomic_inc(&fi->i_dio_inplace);
+	smp_mb__after_atomic();	/* see above */
 	inc_cache_count(sbi, F2FS_DIO_WRITE);
 	dio_flags = 0;
 	if (pos + count > inode->i_size)
@@ -6063,8 +6075,10 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		ret = PTR_ERR_OR_ZERO(dio);
 		if (ret == -ENOTBLK)
 			ret = 0;
-		if (ret != -EIOCBQUEUED)
+		if (ret != -EIOCBQUEUED) {
 			dec_cache_count(sbi, F2FS_DIO_WRITE);
+			atomic_dec(&fi->i_dio_inplace);
+		}
 	} else {
 		ret = iomap_dio_complete(dio);
 	}
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 6f4bdaec2..5d50f6fbf 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -4277,6 +4277,12 @@ void f2fs_outplace_write_data(struct dnode_of_data *dn,
 	if (fio->io_type == FS_DATA_IO || fio->io_type == FS_CP_DATA_IO)
 		f2fs_update_age_extent_cache(dn);
 	set_summary(&sum, dn->nid, dn->ofs_in_node, fio->version);
+	/*
+	 * The writeback can end before the new address is set below.  Don't let
+	 * direct I/O find the old one in the extent cache.  Without it, the
+	 * lookup waits for the lock of the node block.
+	 */
+	f2fs_remove_read_extent_cache(dn);
 	do_write_block(&sum, fio);
 	f2fs_update_data_blkaddr(dn, fio->new_blkaddr);
 
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c8ed294ed..62ced3c70 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -1865,6 +1865,7 @@ static struct inode *f2fs_alloc_inode(struct super_block *sb)
 	atomic_set(&fi->i_compr_blocks, 0);
 	atomic_set(&fi->open_count, 0);
 	atomic_set(&fi->writeback, 0);
+	atomic_set(&fi->i_dio_inplace, 0);
 	init_f2fs_rwsem(&fi->i_sem);
 	spin_lock_init(&fi->i_size_lock);
 	INIT_LIST_HEAD(&fi->dirty_list);
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
