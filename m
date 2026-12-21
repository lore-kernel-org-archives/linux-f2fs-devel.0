Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A544F606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dK60nynu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Wo+EuEbP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iKpFBHyA;
	dkim=neutral header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=K0NimxfH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Mime-Version:References:In-Reply-To:To:
	Message-Id:Date:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5VKENwLo2W8muIOBaO/pLPuIx2qqHEkdL5SA2+hg0eM=; b=dK60nynuXoWIw4
	ig0I0fFNIQdJR7lszRQTUhGCT6sOBOcbzaoiznlZbuHvDlu0087cigQiG+3GBJP+4D8UinmAjrvkw
	++D0bG3dqbAUFjw1DRNNauj+s+GL6VSym5glpyiv0VjCoVuaP7w6WAeIvZRr3brrlJmgEFGX2U3zD
	Scc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfd8L-000000000YW-3Vha;
	Mon, 21 Dec 2026 13:08:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <luojiahao.fs@bytedance.com>)
 id 1xfd8L-000000000YN-16aL
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:08:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Mime-Version:Subject:
 References:From:In-Reply-To:Cc:To:Content-Type:Message-Id:Date:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HGSXv7odIHCB+voQ8gfT4uTUZhId9zDUtedc9F/4k6s=; b=Wo+EuEbP8cPL8+0GFdqFqBjOLe
 A4yzhMo+Xhr/xK6olVesYQW6ELgwo+yD4PaScYr5vwd5R57lHGwXmUYqNlZsCvhjg6xQEnhYFPPgZ
 AqUw9WhuFArh+vgmwG62x/hPzm1o7kN5tlJK+tjzeR7FWXNp6hWKwEo1W8pEIRtzdSds=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Mime-Version:Subject:References:From:
 In-Reply-To:Cc:To:Content-Type:Message-Id:Date:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HGSXv7odIHCB+voQ8gfT4uTUZhId9zDUtedc9F/4k6s=; b=iKpFBHyAvKywES67hKUls4DUi8
 eyIWJQ0q0DigOgy9prJEoN3Y/fvMfPuYTxJTg/XXoD3nIo/voBu74NS8ErXfxyRJMQ/E1uzGdaE31
 AyCjdQXPCsshfl1waeGz27Qjq/ClFV4sBPs00aRZlZREyhKyAaDul0q/s+jwVw+tot6Q=;
Received: from va-1-111.ptr.blmpb.com ([209.127.230.111])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfd8K-000000002bL-14X1
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:08:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797858526; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=HGSXv7odIHCB+voQ8gfT4uTUZhId9zDUtedc9F/4k6s=;
 b=K0NimxfHtsM96z+MRHQB1lkev6sWR3C5oBjuvg2b7e1wb7w/7pG1YQvqHHZ6kYQ5sYHTZ8
 eW4qkB1OWTCthvf6JwvT2MhwMWfK2eDv561r/dLN+V5T0PTAql61wtn4A9qC8jwbZdw0xG
 LPLtq5usMqe8xAJsEGsSiv9WdZpfLzC5m0avDjHGNUOWZmAYju3XzaRyf9aBMztP52ztz+
 eo9pBgvNmMbXOVIQKsGXfJFw49e83yOqSX09wNmckLbE4AZo3hnYIeBpqpBNB5SyCz5ABv
 jZZJaxgNqpBTbULP6FkXcwrZxHSWD+Gp8KDpK02qyyzKKssQY4Q2esKjk7jaIg==
Date: Mon, 21 Dec 2026 21:08:27 +0800
Message-Id: <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
X-Mailer: git-send-email 2.20.1
To: <jaegeuk@kernel.org>, <chao@kernel.org>, 
 <linux-f2fs-devel@lists.sourceforge.net>, <nzzhao.sigma@gmail.com>
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
In-Reply-To: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
X-Lms-Return-Path: <lba+26b2924dc+25b0dc+lists.sourceforge.net+luojiahao.fs@bytedance.com>
References: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfd8K-000000002bL-14X1
Subject: [f2fs-dev] [PATCH v2] f2fs: compress: fix FI_COMPRESS_RELEASED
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
From: Jiahao Luo via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: zhaonanzhe@xiaomi.com, Jiahao Luo <luojiahao.fs@bytedance.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FI_COMPRESS_RELEASED is only meaningful for compressed files, but
several checks test the flag alone.  f2fs_disable_compressed_file()
clears FI_COMPRESSED_FILE without clearing FI_COMPRESS_RELEASED, so an
inode whose compression was disabled can keep the flag and be treated
as a released compressed file: writes fail with -EPERM in
f2fs_write_checks(), mmap writes fail with -EIO in
f2fs_vm_page_mkwrite(), defragmentation fails with -EINVAL, and
f2fs_setattr() rejects non-cluster-aligned truncation.

Add f2fs_is_compress_released() to check f2fs_compressed_file()
together with FI_COMPRESS_RELEASED, and use it in the write, mmap,
truncation, defragmentation and fallocate paths.

This also makes fallocate() reject a released compressed file.  Its
preallocation path reserves every NULL_ADDR block in range, including
those inside the released clusters, without the accounting that the
release and reserve ioctls maintain.  After

    fd = open(file, O_RDWR);
    ioctl(fd, F2FS_IOC_RELEASE_COMPRESS_BLOCKS, &count);
    fallocate(fd, 0, 0, size);
    ioctl(fd, F2FS_IOC_RESERVE_COMPRESS_BLOCKS, &count);

a file of four clusters that saved 12 blocks is left with
i_compr_blocks = 0, the reserve ioctl reports 0 reserved blocks, and a
second release fails with -EPERM, although the clusters are still
compressed.  The counts only recover once every cluster has been
rewritten.

Fixes: c61404153eb6 ("f2fs: introduce FI_COMPRESS_RELEASED instead of using IMMUTABLE bit")
Cc: stable@vger.kernel.org
Suggested-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
---
v2:
- Check f2fs_compressed_file() along with FI_COMPRESS_RELEASED via a
  f2fs_is_compress_released() helper and use it in the affected paths
  (suggested by Nanzhe Zhao).
---
 fs/f2fs/compress.c |  2 +-
 fs/f2fs/f2fs.h     |  6 ++++++
 fs/f2fs/file.c     | 31 ++++++++++++++++++++-----------
 3 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index 84cd5c686d5c..ed7e14de6c9d 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -1019,7 +1019,7 @@ bool f2fs_sanity_check_cluster(struct dnode_of_data *dn)
 	}
 
 	f2fs_bug_on(F2FS_I_SB(dn->inode), count != cluster_size &&
-		!is_inode_flag_set(dn->inode, FI_COMPRESS_RELEASED));
+		!f2fs_is_compress_released(dn->inode));
 
 	return false;
 out:
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index d3a800280c57..d549f335ec10 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -3826,6 +3826,12 @@ static inline int f2fs_compressed_file(struct inode *inode)
 		is_inode_flag_set(inode, FI_COMPRESSED_FILE);
 }
 
+static inline bool f2fs_is_compress_released(struct inode *inode)
+{
+	return f2fs_compressed_file(inode) &&
+		is_inode_flag_set(inode, FI_COMPRESS_RELEASED);
+}
+
 static inline bool f2fs_need_compress_data(struct inode *inode)
 {
 	int compress_mode = F2FS_OPTION(F2FS_I_SB(inode)).compress_mode;
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..c15fd93273f7 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -163,7 +163,7 @@ static vm_fault_t f2fs_vm_page_mkwrite(struct vm_fault *vmf)
 	if (unlikely(IS_IMMUTABLE(inode)))
 		return VM_FAULT_SIGBUS;
 
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+	if (f2fs_is_compress_released(inode)) {
 		err = -EIO;
 		goto out;
 	}
@@ -1063,8 +1063,7 @@ int f2fs_truncate_blocks(struct inode *inode, u64 from, bool lock)
 	 * For compressed file, after release compress blocks, don't allow write
 	 * direct, but we should allow write direct after truncate to zero.
 	 */
-	if (f2fs_compressed_file(inode) && !free_from
-			&& is_inode_flag_set(inode, FI_COMPRESS_RELEASED))
+	if (!free_from && f2fs_is_compress_released(inode))
 		clear_inode_flag(inode, FI_COMPRESS_RELEASED);
 
 	if (from != free_from) {
@@ -1266,9 +1265,9 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			return -EPERM;
 		if (!f2fs_is_compress_backend_ready(inode))
 			return -EOPNOTSUPP;
-		if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED) &&
-			!IS_ALIGNED(attr->ia_size,
-			F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
+		if (f2fs_is_compress_released(inode) &&
+		    !IS_ALIGNED(attr->ia_size,
+				F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
 			return -EINVAL;
 
 		if (f2fs_is_pinned_file(inode)) {
@@ -2368,6 +2367,17 @@ static long f2fs_fallocate(struct file *file, int mode,
 		goto out;
 	}
 
+	/*
+	 * A released compressed file has given up the blocks reserved for its
+	 * clusters.  Preallocating into it reserves blocks in those clusters
+	 * without the accounting F2FS_IOC_RESERVE_COMPRESS_BLOCKS maintains,
+	 * leaving i_compr_blocks stale, so refuse it like a write.
+	 */
+	if (f2fs_is_compress_released(inode)) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	ret = file_modified(file);
 	if (ret)
 		goto out;
@@ -3334,8 +3344,8 @@ static int f2fs_defragment_range(struct f2fs_sb_info *sbi,
 				F2FS_BYTES_TO_BLK(sbi, range->start + range->len),
 				F2FS_BLK_ALIGN(sbi, i_size_read(inode)));
 
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED) ||
-		f2fs_is_atomic_file(inode)) {
+	if (f2fs_is_compress_released(inode) ||
+	    f2fs_is_atomic_file(inode)) {
 		err = -EINVAL;
 		goto unlock_out;
 	}
@@ -4817,8 +4827,7 @@ static int f2fs_reserve_compress_blocks(struct file *filp, unsigned long arg)
 
 	inode_lock(inode);
 
-	if (!f2fs_compressed_file(inode) ||
-		!is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+	if (!f2fs_is_compress_released(inode)) {
 		ret = -EINVAL;
 		goto unlock_inode;
 	}
@@ -5779,7 +5788,7 @@ static ssize_t f2fs_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (IS_IMMUTABLE(inode))
 		return -EPERM;
 
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED))
+	if (f2fs_is_compress_released(inode))
 		return -EPERM;
 
 	count = generic_write_checks(iocb, from);
-- 
2.20.1


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
