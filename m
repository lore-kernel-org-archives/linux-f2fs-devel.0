Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560C6606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kHMMquDI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=C+5Zu5nK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ikMOmtu6;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gv0IhVOH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iXHoNzeYRDNHZSuvg6N5LL5f41SXAirxUKaqiX8LFZc=; b=kHMMquDIbphAUB0BI6Vj7lrZ1a
	KCbpGOadUrtcM35lGjpFxbs80GcmxbcQzDvhSuGbPTM1BnCKEVX1sC3kfR4lF4+denFdjrg5TJlgx
	+f2jRZ1JQlBhIOjMupPAPyHq/UDapx94q/zSGvIn+RU7T1NKyjyBRNwNXfCwaegowkVA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZq0-00000000299-0ITl;
	Mon, 07 Dec 2026 14:37:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3hMQWawwKAMcw2475nx195xvt11tyr.p1z@flex--jprusakowski.bounces.google.com>)
 id 1xaZpx-0000000028g-3Qax
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=ZrImH9euLnIrJwgCz/p0gLTbPuZfZGT0UWHgDnEGlyY=; b=C
 +5Zu5nKu9VcfOA8Gy5JukbCErEwGFtHNfEqG3lgFct8qmYEfofXeVKTMfBo33bWLeHJh/96VYalEk
 3h3dQPjdmFR2e38bIEdfXyMGt3yZuS4DZ11Yp3Kg9wgvifcr7lxGyhCjkIdUHPwsYbwGLo1+ZlzZp
 2kbXu7Fweha3P0/o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZrImH9euLnIrJwgCz/p0gLTbPuZfZGT0UWHgDnEGlyY=; b=ikMOmtu622PZkK7ivQtpzGFdhp
 u53UCHt/CIsyFjb00eNCdEWluRWGNS8dY4x+CaTtubunWlAyBMRve3ON2Ljxhmxp1jOgtOHZNwcCN
 1DcMaBmo4R1yeW6L95QRLshhoTcjtM6JwsIMArbvPK00vtQqlYN6nIe/zL/Iw+KdKO3U=;
Received: from mail-ej1-f70.google.com ([209.85.218.70])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZpw-000000005zT-1d2D
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:05 +0000
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-c505ee61160so56893866b.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796654217; x=1797259017;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZrImH9euLnIrJwgCz/p0gLTbPuZfZGT0UWHgDnEGlyY=;
 b=Gv0IhVOHAM3rhCb1CGkOJN3J2QQ6qnGVKZlirtgEbndfkAapDHNsa8v9yWPyE7Q/oS
 bQXsqX3+HtQO2ogx+IDUB4BvQB9vrWf67m6LlMODwOWl0KC2/seu5zvuv+r8mb5h6We3
 7pG7mMI6SoTX5JyjxeEjTG3C+vvNBHn+H2GiJ3LSv2TJp/ZL4Ik6pj476IzHVJLC6cSR
 L/miJ+NLQ8C4mnKhUjmkuEhn+uOlPVv8sgIEGgPZJ+a1hkMTeKKBAfppRl8P+wuLCdg5
 UeBiOzw+109DEHxA4pV+b8fUB7CjpYOz1Z4hXRWXvet28j6UCeEUwTtOiOhay+Zt1M56
 x4wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796654217; x=1797259017;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZrImH9euLnIrJwgCz/p0gLTbPuZfZGT0UWHgDnEGlyY=;
 b=tc1cqRYWTaWsVrzXbcRTVM6AHnZL1EjywAeDW9LTDyZ3Ly6c/AhpgcjOh2udtkJva4
 wFr1EH/H1V3SPDRFmKW4WKKZUhsbBz8RZRyDinKS4RlD9XkblSeZsmXLZX3Zt95hjTK1
 HtQ3Zap/i9eQTfSYkRyQFpL88a3XGbnIkOqrKNgOR0N9hG85i/6PeNqIXwjzZNniRc9P
 JLT1Nf3AvB/34eta9ZjrV+QQw4eY+DNlr6Vc4z4EP8bruNSmXb92klZN3dNduTrcolvK
 3PhRQFoNHzBJ1s1XqCL1+dJnKLdePr2TZMWhLZqAvHj5LU2TIcpZw2L3aX92a9/InB0Y
 Rz/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEf4FuX5D5225ezyeAnlKk6yW5Rz8y9wgM7B8qjUcID9MN9SYvRGA+AM1pK0GenpBrXBCuKElYBL8WEv+YSStFJ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9C9lZVfElajZTOYW/59Tqe+vJV8jh2joGIHMHGEagSHGm0Ppr2
 W7bjgnQyxpqOU8DqUA4bqluDBpTacNW7uydI2127HFEdrBVr05lpEOC8ezolWPG6fdjDnt75mlZ
 m7VzSCl8r9pdGb/LsjY28BPubMZ6rFA==
X-Received: from ejys24.prod.google.com ([2002:a17:906:a198:b0:c49:8ffd:7c4b])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:4784:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c52625456f6mr667290666b.18.1796654212694; 
 Mon, 07 Dec 2026 06:36:52 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:55 +0000
In-Reply-To: <20261207143458.4107398-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207143458.4107398-3-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZpw-000000005zT-1d2D
Subject: [f2fs-dev] [PATCH 2/5] f2fs: let do_write_block() write to an
 in-flight block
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

Prepare for buffered writes that update the node block when the write has
completed.

do_write_block() reserves an in-flight block for a write that asks for it
with fio->defer, and leaves the old block alone. Such a write can't go to
the ATGC log, which is ordered by the age of the old block. The node
block is not updated, and f2fs_outplace_write_data() releases it before
it submits the data with f2fs_outplace_write_inflight(): the I/O
completion of the data that was submitted before is going to lock it,
and this write may have to wait for the bio of that data.

The blocks of a bio are contiguous on disk, so a bio only has to remember
its first block to tell which blocks were written. For that, a bio either
only has in-flight blocks or none: writes of the two kinds are not
merged.

Nothing sets fio->defer yet.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c    |  5 +++++
 fs/f2fs/f2fs.h    |  8 ++++++++
 fs/f2fs/segment.c | 52 +++++++++++++++++++++++++++++++++++++++++++----
 fs/f2fs/segment.h |  4 +++-
 4 files changed, 64 insertions(+), 5 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c9117ade6a54..ad5114e49ab5 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -655,6 +655,8 @@ static struct bio *__bio_alloc(struct f2fs_io_info *fio, int npages)
 		bio->bi_write_stream = f2fs_io_type_to_write_stream(bdev, fio->type,
 								    fio->temp);
 		F2FS_BIO(bio)->entry_cnt = 0;
+		F2FS_BIO(bio)->inflight_blkaddr = fio->defer ?
+						fio->new_blkaddr : NULL_ADDR;
 	}
 	iostat_alloc_and_bind_ctx(sbi, bio, NULL);
 
@@ -1022,6 +1024,9 @@ static bool io_type_is_mergeable(struct f2fs_bio_info *io,
 		return false;
 	if (io->fio.is_cache != fio->is_cache)
 		return false;
+	/* the block addresses of a bio are updated all at the same time */
+	if (io->fio.defer != fio->defer)
+		return false;
 	return (io->fio.op_flags & mask) == (fio->op_flags & mask);
 }
 
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index f3f1621a8d42..7b01f61d3b37 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -1391,6 +1391,7 @@ struct f2fs_io_info {
 	unsigned int is_por:1;		/* indicate IO is from recovery or not */
 	unsigned int meta_gc:1;		/* require meta inode GC */
 	unsigned int is_cache:1;	/* indicate IO is from internal cache */
+	unsigned int defer:1;		/* update node block after the write */
 	enum iostat_type io_type;	/* io type */
 	struct writeback_control *io_wbc; /* writeback control */
 	struct f2fs_cached_block *cache_entry;
@@ -1833,6 +1834,11 @@ struct f2fs_bio {
 	struct work_struct work;
 	struct f2fs_cached_block *entry;
 	unsigned int entry_cnt;
+	/*
+	 * The first block of a write whose blocks are in-flight until it has
+	 * completed, see f2fs_reserve_data_block(), or NULL_ADDR.
+	 */
+	block_t inflight_blkaddr;
 	struct bio bio;
 };
 
@@ -4376,6 +4382,8 @@ void f2fs_do_write_meta_cache(struct f2fs_sb_info *sbi,
 			struct f2fs_cached_block *entry,
 			enum iostat_type io_type);
 void f2fs_do_write_node_cache(unsigned int nid, struct f2fs_io_info *fio);
+void f2fs_outplace_write_inflight(struct inode *inode, nid_t nid,
+			unsigned int ofs_in_node, struct f2fs_io_info *fio);
 void f2fs_outplace_write_data(struct dnode_of_data *dn,
 			struct f2fs_io_info *fio);
 int f2fs_inplace_write_data(struct f2fs_io_info *fio);
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 0c35b24ceda7..49778933d3e2 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -4385,8 +4385,22 @@ static void do_write_block(struct f2fs_summary *sum, struct f2fs_io_info *fio)
 	if (keep_order)
 		f2fs_down_read(&fio->sbi->io_order_lock);
 
-	err = f2fs_allocate_data_block(fio->sbi, fio->old_blkaddr,
-			&fio->new_blkaddr, sum, type, fio);
+	/*
+	 * If the node block is only updated once the data was written, the
+	 * new block is an in-flight block, and the old block is left alone,
+	 * until then. It can't go to the ATGC log then, which is ordered by
+	 * the age of the old block, like a compressed page may want to if a
+	 * page of its cluster was migrated.
+	 */
+	if (fio->defer) {
+		if (type == CURSEG_ALL_DATA_ATGC)
+			type = CURSEG_COLD_DATA;
+		err = f2fs_reserve_data_block(fio->sbi, &fio->new_blkaddr,
+							sum, type, fio);
+	} else {
+		err = f2fs_allocate_data_block(fio->sbi, fio->old_blkaddr,
+				&fio->new_blkaddr, sum, type, fio);
+	}
 	if (unlikely(err)) {
 		if (fio->is_cache) {
 			f2fs_err_ratelimited(fio->sbi,
@@ -4415,9 +4429,10 @@ static void do_write_block(struct f2fs_summary *sum, struct f2fs_io_info *fio)
 	}
 
 	f2fs_bug_on(fio->sbi, !f2fs_is_valid_blkaddr_raw(fio->sbi,
-				fio->new_blkaddr, DATA_GENERIC_ENHANCE));
+				fio->new_blkaddr, fio->defer ?
+				DATA_GENERIC : DATA_GENERIC_ENHANCE));
 
-	if (GET_SEGNO(fio->sbi, fio->old_blkaddr) != NULL_SEGNO)
+	if (!fio->defer && GET_SEGNO(fio->sbi, fio->old_blkaddr) != NULL_SEGNO)
 		f2fs_invalidate_internal_cache(fio->sbi, fio->old_blkaddr, 1);
 
 	/* writeout dirty page into bdev */
@@ -4474,6 +4489,26 @@ void f2fs_do_write_node_cache(unsigned int nid, struct f2fs_io_info *fio)
 					F2FS_BLKSIZE(fio->sbi));
 }
 
+/*
+ * Write the data out-of-place to an in-flight block, see
+ * f2fs_reserve_data_block(): the node block @nid, which refers to the data at
+ * @ofs_in_node, is only updated once the data was written. The caller must
+ * not keep it locked: the I/O completion of the data that was submitted before
+ * has to lock it, and this write may have to wait for the bio of that data to
+ * be freed.
+ */
+void f2fs_outplace_write_inflight(struct inode *inode, nid_t nid,
+			unsigned int ofs_in_node, struct f2fs_io_info *fio)
+{
+	struct f2fs_summary sum;
+
+	set_summary(&sum, nid, ofs_in_node, fio->version);
+	do_write_block(&sum, fio);
+
+	f2fs_update_iostat(fio->sbi, inode, fio->io_type,
+					F2FS_BLKSIZE(fio->sbi));
+}
+
 void f2fs_outplace_write_data(struct dnode_of_data *dn,
 					struct f2fs_io_info *fio)
 {
@@ -4483,6 +4518,15 @@ void f2fs_outplace_write_data(struct dnode_of_data *dn,
 	f2fs_bug_on(sbi, dn->data_blkaddr == NULL_ADDR);
 	if (fio->io_type == FS_DATA_IO || fio->io_type == FS_CP_DATA_IO)
 		f2fs_update_age_extent_cache(dn);
+
+	/* The node block is updated once the data was written. */
+	if (fio->defer) {
+		f2fs_put_dnode(dn);
+		f2fs_outplace_write_inflight(dn->inode, dn->nid,
+						dn->ofs_in_node, fio);
+		return;
+	}
+
 	set_summary(&sum, dn->nid, dn->ofs_in_node, fio->version);
 	do_write_block(&sum, fio);
 	/*
diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index a491e8e42599..4981b6adafd1 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -863,8 +863,10 @@ static inline void verify_fio_blkaddr(struct f2fs_io_info *fio)
 	if (__is_valid_data_blkaddr(fio->old_blkaddr))
 		verify_blkaddr(sbi, fio->old_blkaddr, __is_meta_io(fio) ?
 					META_GENERIC : DATA_GENERIC);
+	/* an in-flight block is not valid in SIT yet */
 	verify_blkaddr(sbi, fio->new_blkaddr, __is_meta_io(fio) ?
-					META_GENERIC : DATA_GENERIC_ENHANCE);
+			META_GENERIC : (fio->defer ? DATA_GENERIC :
+						DATA_GENERIC_ENHANCE));
 }
 
 /*
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
