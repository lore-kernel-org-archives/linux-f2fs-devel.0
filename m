Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70733606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fb6L4hs7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L4BYkMg8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZCwgT5J5;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajpOqLuD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9BOBcr36vBAYH2fwsqaFu11bjn5hV8hLcnVvmkV9Y1w=; b=fb6L4hs7cVfq4jMt5yHl3yHxus
	mGVQEVvfyvyeLqwnCGeBswYDenA9mizdDjvwGRYD+CE+tlIbI79hdNz1pdVbeiLVggn24zL8izok8
	PTV1aJbuPQqz1WNuurg8z9Hd4nlrnVHlPAGJRt2naKAWytjgR1Cu790AthW9fa+0Jwlw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZq1-000000004TA-0kpT;
	Mon, 07 Dec 2026 14:37:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3isQWawwKAM028ADBt37FB31z77z4x.v75@flex--jprusakowski.bounces.google.com>)
 id 1xaZpz-000000004T0-3gZ8
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=OA8b+d9zejpD7tt8G1Kb/RpyQ07y7AP3RHiUMssy/y8=; b=L
 4BYkMg8C0jYCclBzM80HhUY0i32PklQKC0WdOKULoY+Fp5mYXT6qNvx+NAXR+DGcdCmWoSYNMpJ9d
 blP+Rt2A8iTVW8VblmuiUstEdiPfijftt5fv81sk8v+CDzKPPG/8iAz1hJvU3oRPKyOsINa2EhXzR
 I6vMlJWwWzgYBKS4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OA8b+d9zejpD7tt8G1Kb/RpyQ07y7AP3RHiUMssy/y8=; b=ZCwgT5J5EXeyJ4qA5TbZfJOr/3
 7in0CmWCLYKad34EHQIGvmuAKVDroQtEy15pW7dB/rBhHjuAjm3+ySmo2s1YFtqyj6odUXL+XT+R3
 tE8P/pzdHdeuKQwNJquHOoXThjRCtUunhsYkkvR2lgSaKUzyPDVELL2CIxnWGTuMcQKQ=;
Received: from mail-ed1-f72.google.com ([209.85.208.72])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZpy-000000005zZ-1Rm0
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:07 +0000
Received: by mail-ed1-f72.google.com with SMTP id
 4fb4d7f45d1cf-6b5654ad27fso2161868a12.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796654218; x=1797259018;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OA8b+d9zejpD7tt8G1Kb/RpyQ07y7AP3RHiUMssy/y8=;
 b=ajpOqLuD4+uRG5NLxhx9IgOB+pQ3tqsxiXGV4h6+j018w5MuopYHjnbmcxke6XqfhR
 tIMTUY5kVdzLXZ+vYQwWBkKf7n0aQJkjYPDIy1wugaobgn2TgQrnt/42HiZOW3F46FQJ
 XW0lbXiEcmFnvmnFH04uSr/sC4O9wXuDyAhoeudevomfjapmdEV9ZwF0SZNnEJYN9+0n
 bNkqCbKe4VXiAGkX+blPdEShzE/YMWD+IBv8cN/dhQ38r3zWAozJ/Rk3t/Ql/vTEO2mq
 oqSzE9KO+k365ZBlmQ2XLok1A/YZvPx7rlYklPsXBINyUL+r2E5D0SPbLxrHLpgQbpH7
 qMpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796654218; x=1797259018;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OA8b+d9zejpD7tt8G1Kb/RpyQ07y7AP3RHiUMssy/y8=;
 b=wop4zl/OWhJ3AuQ/qUT38DkajTASGC40eC60J7US5cwUiuQaZemn+vB+8ju47Sywp+
 iJCnoscl8y0hMTc3h2vOXiJHgCyWzDUl/2g+TfbfJuuZxwlRd9Pz8YkCnivr2DxarSrw
 RAg/CJfyHgSJkQl7m3IXP3Yor/TK7EvXcy31syzxxy0sTU792Eq2Cf69xB3lv/pWZKeE
 h4GCH4PNQ2gWd/YxbS27WoF2FCGWTuPkYsnqke867GiVh5PMjlEz9M3Em2xxv1BVlTDk
 pYk4cwJqLay3GnYGDqsnJOzwoIF+ElRQWNqodCjMdSZhp2WiUlde4/LYO42amH9BzuTF
 x2bg==
X-Forwarded-Encrypted: i=1;
 AL+hErFOvE50aczQqJocRvsFVDtEglTbZp94ImE8cUCj5MafXux6sX6dbpNRYM8cI+eh5WwjYmjtJRJDjae/lI/8TSqx@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFCRx4jLp+pq1bj8hR99knp20d+rF8+/G0fSo2AJaMdRNUm3lsb
 rbou5A0dK/1/do8qp4dAJL35eKXklam8u2JRLifC89WMug3RPWS45lvAMoe3cSAd0wr6h7XrWHz
 8DASLIHREWYzdBDdbEKcDvAjlWvIN9Q==
X-Received: from edql8.prod.google.com ([2002:aa7:c308:0:b0:6b8:8a41:d6eb])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:5018:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6bcc1645d7dmr5947459a12.21.1796654218260; 
 Mon, 07 Dec 2026 06:36:58 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:58 +0000
In-Reply-To: <20261207143458.4107398-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207143458.4107398-6-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZpy-000000005zZ-1Rm0
Subject: [f2fs-dev] [PATCH 5/5] f2fs: compress: update block addresses of a
 cluster at I/O completion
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

A checkpoint waits for the compressed blocks of a cluster, but if one of
them fails to be written, the cluster can't be decompressed anymore,
although only a part of it may have been modified. The buffered fallback
of O_DIRECT writes makes generic/250 and generic/252 fail this way on
compressed files.

Write the compressed blocks to in-flight blocks as well, and commit the
cluster as a whole. Only when the last compressed block has completed,
the node block is made to refer to the compressed cluster, and the old
blocks of the cluster are invalidated. If a block was not written, the
old cluster is left as it was. A checkpoint doesn't have to wait for
these compressed blocks anymore, and it must not: it would wait while it
blocks their completion.

The raw blocks of a compressed file are written to in-flight blocks now
like those of the other files, with one exception: when a compressed
cluster is overwritten with raw data, the node block is still updated
while the folios are submitted under f2fs_lock_op(). Let a checkpoint
wait for all of these folios, not only for those of a cluster that was
overwritten partially.

The writeback of a compressed file finds out whether all pages of a
cluster have to be written from the node block, possibly before the
write that compresses the cluster has completed. Check it again after
waiting for the writeback of a folio, and don't write only a part of a
cluster that turns out to be a compressed one when its folios are
locked: get all of its pages and try again.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/compress.c | 198 ++++++++++++++++++++++++++++++++++++++++++---
 fs/f2fs/data.c     |  70 +++++++++++++---
 fs/f2fs/f2fs.h     |   9 +++
 3 files changed, 258 insertions(+), 19 deletions(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index d7839bfd87fe..b8093373f2aa 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -1169,6 +1169,14 @@ static void cancel_cluster_writeback(struct compress_ctx *cc,
 		while (atomic_read(&cic->pending_blocks) !=
 					(cc->valid_nr_cblocks - failed_blk + 1))
 			f2fs_io_schedule_timeout(DEFAULT_SCHEDULE_TIMEOUT);
+
+		/*
+		 * The cluster is not committed, so give up the in-flight
+		 * blocks that its compressed blocks were written to. The
+		 * caller holds f2fs_lock_op().
+		 */
+		for (i = 0; cic->blkaddrs && i < failed_blk - 1; i++)
+			f2fs_abort_inflight_block(sbi, cic->blkaddrs[i]);
 	}
 
 	/* Cancel writeback and stay locked. */
@@ -1459,6 +1467,14 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 	loff_t psize;
 	int i, err;
 	bool quota_inode = IS_NOQUOTA(inode);
+	/*
+	 * The node block only refers to the new cluster once all of its
+	 * compressed blocks were written, see f2fs_commit_compressed_cluster(),
+	 * so that neither an I/O error nor a sudden power-off can leave a
+	 * cluster behind that can't be decompressed. A checkpoint waits for
+	 * the blocks of a quota file instead.
+	 */
+	bool defer = !quota_inode;
 
 	/* we should bypass data pages to proceed the kworker jobs */
 	if (unlikely(f2fs_cp_error(sbi))) {
@@ -1514,6 +1530,14 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 	cic->nr_cpages = cc->nr_cpages;
 	cc->cpages = NULL;
 
+	if (defer) {
+		cic->blkaddrs = f2fs_kzalloc(sbi, array_size(cc->valid_nr_cblocks,
+					sizeof(block_t)), GFP_NOFS);
+		if (!cic->blkaddrs)
+			goto out_free_page_array;
+		cic->nr_cblocks = cc->valid_nr_cblocks;
+	}
+
 	for (i = 0; i < cic->nr_cpages; i++) {
 		if (!cic->cpages[i])
 			break;
@@ -1535,12 +1559,30 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 	for (i = 0; i < nr_rfolios; i++)
 		cic->rpages[i] = cc->rpages[i];
 
+	/*
+	 * The node block is not needed anymore, and it must not be kept
+	 * locked, see f2fs_outplace_write_inflight(): the old blocks of the
+	 * cluster are looked at when it is committed.
+	 */
+	if (defer) {
+		f2fs_put_dnode(&dn);
+		fio.old_blkaddr = NEW_ADDR;
+		fio.defer = 1;
+	}
+
 	for (i = 0; i < cc->cluster_size; i++, dn.ofs_in_node++) {
 		block_t blkaddr;
 		unsigned int r_idx = i >> F2FS_LOG_BLKS_PER_PAGE(sbi);
 
-		blkaddr = f2fs_data_blkaddr(&dn);
 		fio.folio = page_folio(cc->rpages[r_idx]);
+
+		if (defer) {
+			if (i == 0 || i > cc->valid_nr_cblocks)
+				goto unlock_continue;
+			goto write_cblock;
+		}
+
+		blkaddr = f2fs_data_blkaddr(&dn);
 		fio.old_blkaddr = blkaddr;
 
 		/* cluster header */
@@ -1565,7 +1607,7 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 		}
 
 		f2fs_bug_on(fio.sbi, blkaddr == NULL_ADDR);
-
+write_cblock:
 		blk_idx = f2fs_has_subpage_blocks(sbi) ? i : (i - 1);
 		c_folio_idx = blk_idx >> F2FS_LOG_BLKS_PER_PAGE(sbi);
 		c_folio_ofs = blk_idx % F2FS_BLKS_PER_PAGE(sbi);
@@ -1574,7 +1616,11 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 		fio.folio_offset = c_folio_ofs;
 
 		fio.submitted = 0;
-		f2fs_outplace_write_data(&dn, &fio);
+		if (defer)
+			f2fs_outplace_write_inflight(inode, dn.nid,
+						dn.ofs_in_node, &fio);
+		else
+			f2fs_outplace_write_data(&dn, &fio);
 		if (unlikely(!fio.submitted)) {
 			cancel_cluster_writeback(cc, cic, i);
 			*submitted = 0;
@@ -1591,12 +1637,15 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 	/* count pages like the raw write path */
 	*submitted = DIV_ROUND_UP(*submitted, F2FS_BLKS_PER_PAGE(sbi));
 
-	if (fio.compr_blocks)
-		f2fs_i_compr_blocks_update(inode, fio.compr_blocks - 1, false);
-	f2fs_i_compr_blocks_update(inode, cc->valid_nr_cblocks, true);
-	add_compr_block_stat(inode, cc->valid_nr_cblocks);
+	if (!defer) {
+		if (fio.compr_blocks)
+			f2fs_i_compr_blocks_update(inode, fio.compr_blocks - 1,
+									false);
+		f2fs_i_compr_blocks_update(inode, cc->valid_nr_cblocks, true);
+		add_compr_block_stat(inode, cc->valid_nr_cblocks);
 
-	set_inode_flag(cc->inode, FI_APPEND_WRITE);
+		set_inode_flag(cc->inode, FI_APPEND_WRITE);
+	}
 
 	f2fs_put_dnode(&dn);
 	if (quota_inode)
@@ -1614,6 +1663,7 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 	return 0;
 
 out_free_page_array:
+	kfree(cic->blkaddrs);
 	page_array_free(sbi, cic->rpages, nr_rfolios);
 
 	for (i = 0; i < cic->nr_cpages; i++) {
@@ -1644,22 +1694,129 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 	return -EAGAIN;
 }
 
+/*
+ * Remember the in-flight blocks that compressed blocks were written to until
+ * their cluster is committed: the @nr_blocks blocks from @blkaddr on hold the
+ * data of the bounce @folio from the byte @offset on.
+ */
+void f2fs_compress_set_inflight_blocks(struct folio *folio, size_t offset,
+				block_t blkaddr, unsigned int nr_blocks)
+{
+	struct compress_io_ctx *cic = folio->private;
+	struct f2fs_sb_info *sbi = F2FS_I_SB(cic->inode);
+	pgoff_t start_idx = f2fs_folio_lblk(sbi, page_folio(cic->rpages[0]));
+	/* the first block of the cluster is the one of COMPRESS_ADDR */
+	unsigned int cblk = f2fs_folio_lblk(sbi, folio) +
+			F2FS_BYTES_TO_BLK(sbi, offset) - start_idx - 1;
+	unsigned int i;
+
+	for (i = 0; i < nr_blocks; i++)
+		cic->blkaddrs[cblk + i] = blkaddr + i;
+}
+
+/*
+ * All compressed blocks of the cluster have completed: if they were written,
+ * make the node block refer to the new cluster, and make the in-flight blocks
+ * valid in place of the old blocks of the cluster. Otherwise give the
+ * in-flight blocks up. Either way the node block refers to a whole cluster,
+ * the new one or the old one. The caller holds f2fs_lock_commit().
+ */
+static void f2fs_commit_compressed_cluster(struct compress_io_ctx *cic)
+{
+	struct inode *inode = cic->inode;
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	unsigned int cluster_size = cic->nr_rpages <<
+					F2FS_LOG_BLKS_PER_PAGE(sbi);
+	struct dnode_of_data dn;
+	unsigned int compr_blocks = 0;
+	unsigned int i;
+	int err = 0;
+
+	if (cic->failed)
+		goto abort;
+
+	set_new_dnode(&dn, inode, NULL, NULL, 0);
+	err = f2fs_get_dnode_of_data(&dn,
+			f2fs_folio_lblk(sbi, page_folio(cic->rpages[0])),
+			LOOKUP_NODE);
+	if (err)
+		goto abort;
+
+	/* The folios are under writeback, so nobody should truncate them. */
+	for (i = 0; i < cluster_size; i++) {
+		if (data_blkaddr(dn.inode, dn.node_entry,
+					dn.ofs_in_node + i) == NULL_ADDR) {
+			f2fs_put_dnode(&dn);
+			goto abort;
+		}
+	}
+
+	for (i = 0; i < cluster_size; i++, dn.ofs_in_node++) {
+		block_t blkaddr = f2fs_data_blkaddr(&dn);
+
+		/* cluster header */
+		if (i == 0) {
+			if (blkaddr == COMPRESS_ADDR)
+				compr_blocks++;
+			if (__is_valid_data_blkaddr(blkaddr))
+				f2fs_invalidate_blocks(sbi, blkaddr, 1);
+			f2fs_update_data_blkaddr(&dn, COMPRESS_ADDR);
+			continue;
+		}
+
+		if (compr_blocks && __is_valid_data_blkaddr(blkaddr))
+			compr_blocks++;
+
+		if (i > cic->nr_cblocks) {
+			if (__is_valid_data_blkaddr(blkaddr)) {
+				f2fs_invalidate_blocks(sbi, blkaddr, 1);
+				f2fs_update_data_blkaddr(&dn, NEW_ADDR);
+			}
+			continue;
+		}
+
+		f2fs_commit_inflight_block(sbi, blkaddr, cic->blkaddrs[i - 1]);
+		f2fs_update_data_blkaddr(&dn, cic->blkaddrs[i - 1]);
+	}
+	f2fs_put_dnode(&dn);
+
+	if (compr_blocks)
+		f2fs_i_compr_blocks_update(inode, compr_blocks - 1, false);
+	f2fs_i_compr_blocks_update(inode, cic->nr_cblocks, true);
+	add_compr_block_stat(inode, cic->nr_cblocks);
+
+	set_inode_flag(inode, FI_APPEND_WRITE);
+	return;
+
+abort:
+	if (err)
+		mapping_set_error(inode->i_mapping, err);
+	for (i = 0; i < cic->nr_cblocks; i++)
+		f2fs_abort_inflight_block(sbi, cic->blkaddrs[i]);
+}
+
 void f2fs_compress_write_end_io(struct bio *bio, struct folio *folio,
 				unsigned int nr_blocks)
 {
 	struct f2fs_sb_info *sbi = bio->bi_private;
 	struct compress_io_ctx *cic = folio->private;
-	enum count_type type = WB_DATA_TYPE(folio, true);
+	/* A checkpoint only waits for the clusters that it has to. */
+	enum count_type type = cic->blkaddrs ? F2FS_WB_DATA : F2FS_WB_CP_DATA;
 	int i;
 
-	if (unlikely(bio->bi_status != BLK_STS_OK))
+	if (unlikely(bio->bi_status != BLK_STS_OK)) {
 		mapping_set_error(cic->inode->i_mapping, -EIO);
+		cic->failed = true;
+	}
 
 	if (!atomic_sub_and_test(nr_blocks, &cic->pending_blocks)) {
 		sub_cache_counts(sbi, type, nr_blocks);
 		return;
 	}
 
+	if (cic->blkaddrs)
+		f2fs_commit_compressed_cluster(cic);
+
 	for (i = 0; i < cic->nr_cpages; i++) {
 		if (cic->cpages[i])
 			f2fs_compress_free_page(cic->cpages[i]);
@@ -1676,6 +1833,7 @@ void f2fs_compress_write_end_io(struct bio *bio, struct folio *folio,
 	}
 
 	page_array_free(sbi, cic->rpages, cic->nr_rpages);
+	kfree(cic->blkaddrs);
 	kmem_cache_free(cic_entry_slab, cic);
 
 	/*
@@ -1713,6 +1871,17 @@ static int f2fs_write_raw_pages(struct compress_ctx *cc,
 	if (compr_blocks < 0)
 		return compr_blocks;
 
+	/*
+	 * A compressed cluster can only be replaced as a whole. When the pages
+	 * were collected, the node block may not have referred to the
+	 * compressed cluster yet, as its write was still in flight. It does
+	 * now that these pages are not under writeback anymore, so let the
+	 * caller get the other pages of the cluster, and try again.
+	 */
+	if (compr_blocks > 0 && cc->nr_rpages != nr_folios &&
+					likely(!f2fs_cp_error(sbi)))
+		return -EAGAIN;
+
 	/* overwrite compressed cluster w/ normal cluster */
 	if (compr_blocks > 0)
 		f2fs_lock_op(sbi, &lc);
@@ -1744,6 +1913,15 @@ static int f2fs_write_raw_pages(struct compress_ctx *cc,
 		if (!folio_clear_dirty_for_io(folio))
 			goto continue_unlock;
 
+		/*
+		 * The node block is updated before the raw data was written
+		 * to the new blocks, while the compressed cluster is gone: let
+		 * the checkpoint wait for the data, like when a part of the
+		 * cluster was overwritten, see set_cluster_dirty().
+		 */
+		if (compr_blocks > 0)
+			folio_set_f2fs_gcing(folio);
+
 		submitted = 0;
 		ret = f2fs_write_single_data_page(folio, &submitted,
 						NULL, NULL, wbc, io_type,
diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index bc5156885a58..df775c4449b8 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -476,7 +476,9 @@ static void f2fs_finish_inflight_blocks(struct bio *bio, struct inode *inode,
  * inodes can't go away, and their blocks can't be truncated.
  *
  * The blocks of the bio are contiguous on disk, so only the first block is
- * recorded in it.
+ * recorded in it. The node block of a compressed cluster is updated when the
+ * last compressed block of the cluster has completed, which can be in another
+ * bio.
  */
 static void f2fs_finish_inflight_bio(struct bio *bio)
 {
@@ -493,6 +495,19 @@ static void f2fs_finish_inflight_bio(struct bio *bio)
 		unsigned int nr_blks = F2FS_BYTES_TO_BLK(sbi, fi.length);
 		pgoff_t index;
 
+#ifdef CONFIG_F2FS_FS_COMPRESSION
+		if (f2fs_is_compressed_page(folio)) {
+			/* its blocks are not a part of the blocks before them */
+			if (len)
+				f2fs_finish_inflight_blocks(bio, inode, fofs,
+								start, len);
+			len = 0;
+			f2fs_compress_set_inflight_blocks(folio, fi.offset,
+							blkaddr, nr_blks);
+			blkaddr += nr_blks;
+			continue;
+		}
+#endif
 		index = f2fs_folio_lblk(sbi, folio) +
 					F2FS_BYTES_TO_BLK(sbi, fi.offset);
 
@@ -1468,7 +1483,12 @@ void f2fs_submit_page_write(struct f2fs_io_info *fio)
 	fio_lblk = F2FS_FIO_LBLK(fio);
 	fio_cnt = F2FS_FIO_BLKCNT(fio);
 
-	type = WB_DATA_TYPE(bio_folio, fio->compressed_page);
+	/*
+	 * A checkpoint doesn't have to wait for a compressed block whose
+	 * cluster is only made visible once all of them were written.
+	 */
+	type = WB_DATA_TYPE(bio_folio,
+				(fio->compressed_page && !fio->defer));
 	for (unsigned int i = 0; i < fio_cnt; i++)
 		inc_cache_count(sbi, type);
 
@@ -2253,7 +2273,9 @@ static int f2fs_commit_inflight_blocks(struct inode *inode, pgoff_t fofs,
 		for (i = 0; i < n; i++, dn.ofs_in_node++) {
 			block_t old_blkaddr = f2fs_data_blkaddr(&dn);
 
-			if (old_blkaddr == NULL_ADDR) {
+			/* A compressed cluster is only replaced as a whole. */
+			if (old_blkaddr == NULL_ADDR ||
+			    WARN_ON_ONCE(old_blkaddr == COMPRESS_ADDR)) {
 				f2fs_abort_inflight_block(sbi, blkaddr + i);
 				continue;
 			}
@@ -4290,7 +4312,8 @@ static inline bool need_inplace_update(struct f2fs_io_info *fio)
  * This is not done for the data that a checkpoint waits for, and for the
  * writes that expect the block addresses to be updated when they return.
  */
-static bool f2fs_defer_blkaddr_update(struct inode *inode, struct folio *folio)
+static bool f2fs_defer_blkaddr_update(struct inode *inode, struct folio *folio,
+							int compr_blocks)
 {
 	if (!S_ISREG(inode->i_mode) || f2fs_is_cp_guaranteed(folio))
 		return false;
@@ -4299,8 +4322,8 @@ static bool f2fs_defer_blkaddr_update(struct inode *inode, struct folio *folio)
 	/* the swap file is mapped right after its blocks were migrated */
 	if (is_inode_flag_set(inode, FI_ALIGNED_WRITE))
 		return false;
-	/* a compressed cluster has to be replaced as a whole */
-	if (f2fs_compressed_file(inode))
+	/* a compressed cluster is overwritten w/ raw data under one lock */
+	if (compr_blocks)
 		return false;
 	return true;
 }
@@ -4416,7 +4439,7 @@ int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 	}
 
 	/* LFS mode write path */
-	fio->defer = f2fs_defer_blkaddr_update(inode, folio);
+	fio->defer = f2fs_defer_blkaddr_update(inode, folio, fio->compr_blocks);
 	f2fs_outplace_write_data(&dn, fio);
 	if (fio->compr_blocks && fio->old_blkaddr == COMPRESS_ADDR &&
 	    likely(fio->submitted))
@@ -4576,7 +4599,9 @@ static int f2fs_write_folio_dirty_range(struct folio *folio, int *submitted,
 
 		fio.version = ni.version;
 
-		fio.defer = f2fs_defer_blkaddr_update(inode, folio);
+		/* only the first block of the folio has fio.compr_blocks */
+		fio.defer = f2fs_defer_blkaddr_update(inode, folio,
+							compr_blocks);
 		f2fs_outplace_write_data(&dn, &fio);
 		f2fs_put_dnode(&dn);
 		/* The outplace write path failed to submit this block. */
@@ -5018,6 +5043,16 @@ static int f2fs_write_cache_pages(struct address_space *mapping,
 						&submitted, wbc, io_type);
 					if (!ret)
 						need_readd = true;
+					if (ret == -EAGAIN) {
+						/*
+						 * The cluster turned out to
+						 * be a compressed one: all of
+						 * its pages are needed.
+						 */
+						ret = 0;
+						retry = 1;
+						break;
+					}
 					goto result;
 				}
 
@@ -5077,6 +5112,19 @@ static int f2fs_write_cache_pages(struct address_space *mapping,
 				if (wbc->sync_mode == WB_SYNC_NONE)
 					goto continue_unlock;
 				f2fs_folio_wait_writeback(folio, true, true);
+#ifdef CONFIG_F2FS_FS_COMPRESSION
+				/*
+				 * The write that was in flight may have been
+				 * the one of a compressed cluster, which the
+				 * node block only refers to now: check again
+				 * whether the whole cluster must be written.
+				 */
+				if (f2fs_compressed_file(inode) &&
+				    f2fs_cluster_is_empty(&cc)) {
+					folio_unlock(folio);
+					goto readd;
+				}
+#endif
 			}
 
 			if (!folio_clear_dirty_for_io(folio))
@@ -5139,7 +5187,11 @@ static int f2fs_write_cache_pages(struct address_space *mapping,
 		ret = f2fs_write_multi_pages(&cc, &submitted, wbc, io_type);
 		nwritten += submitted;
 		wbc->nr_to_write -= submitted;
-		if (ret) {
+		if (ret == -EAGAIN) {
+			/* all pages of the compressed cluster are needed */
+			ret = 0;
+			retry = 1;
+		} else if (ret) {
 			done = 1;
 			retry = 0;
 		}
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index a77c1dbe0769..f06fc1106b0c 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -1743,6 +1743,13 @@ struct compress_io_ctx {
 	atomic_t pending_blocks;	/* in-flight compressed block count */
 	struct page **cpages;		/* bounce pages store compressed data */
 	unsigned int nr_cpages;		/* total page number in cpages */
+	/*
+	 * If the node block is only updated once the compressed blocks were
+	 * written: the in-flight blocks that they are written to.
+	 */
+	block_t *blkaddrs;
+	unsigned int nr_cblocks;	/* total number of compressed blocks */
+	bool failed;			/* a compressed block was not written */
 };
 
 /* Context for decompressing one cluster on the read IO path */
@@ -5054,6 +5061,8 @@ bool f2fs_compress_write_end(struct inode *inode, void *fsdata,
 int f2fs_truncate_partial_cluster(struct inode *inode, u64 from, bool lock);
 void f2fs_compress_write_end_io(struct bio *bio, struct folio *folio,
 				unsigned int nr_blocks);
+void f2fs_compress_set_inflight_blocks(struct folio *folio, size_t offset,
+				block_t blkaddr, unsigned int nr_blocks);
 bool f2fs_is_compress_backend_ready(struct inode *inode);
 bool f2fs_is_compress_level_valid(int alg, int lvl);
 int __init f2fs_init_compress_mempool(void);
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
