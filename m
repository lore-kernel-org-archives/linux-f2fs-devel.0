Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65954606A68F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=d1jLBb9Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kFBuZwLC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EUTIadKq;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LtK7AFyn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=l3ikqlaVa4iOdWS5DzXdBF2TY6OshT+9i15ltfpWUE4=; b=d1jLBb9ZGpM5yfx78qC1OQV3fQ
	rASet2FlueBLsCWgVo7DS2kFSm8fByJ4s4pDNTOihfgTOWCnb/bA37g34WC4t0AfzkRU3tAnqflms
	BcFODwJklmmqFoRAy3Wvo9d+6y3Ob5ePSLKEUzE9zEVCYLhjoSIYEVLP4MMtSva4/F/s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiBN2-000000000iJ-3D4G;
	Mon, 28 Dec 2026 14:06:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <shawnq1@163.com>) id 1xiBN0-000000000iB-36FE
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:06:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kP7OVo8uAgLj08NIutv1bJceY5nQZKkLxfWDG5RBqcg=; b=kFBuZwLCnDHnUN/ux22ylVbO8n
 /GPT6R4G5rvimM+HSc7RfcowX7YZ90iN82vlH4CLy2wM8Yyb0BCuBzE6B8+wL72L0CThz1vypsm45
 yyHTsn1fkySlp0olw5BlVbZPRvqIiZAe663y6bP5/wIcGZOaSqseFtlNPjlAqolLPOio=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kP7OVo8uAgLj08NIutv1bJceY5nQZKkLxfWDG5RBqcg=; b=EUTIadKqLSZ3anFMrqe02+ECds
 jXKKxVyqA2GcTWCU8+oxG0JGcGXCAluTIUcoOFo7KqDA5NvZIR/jeyd1W3r1jIfwAEPBQdeXwKJIt
 lALKOISS6RwVOY0kIZaqt4wIAtq4iOcO9OXCLQUxek9TT9awQGcpx/ptbtsMQ0I7cIZ8=;
Received: from m16.mail.163.com ([220.197.31.2])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiBMz-000000002gL-2hwn
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:06:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=kP
 7OVo8uAgLj08NIutv1bJceY5nQZKkLxfWDG5RBqcg=; b=LtK7AFynccw28Jv0R+
 jE9hdiQjGh1CsExG/3cWBf+RNaD1ib/KWpScTatLOBWFzcDxllX0+2ROONUgalON
 pQUciBT+0N7QxYiYSCeDi0U5ha+8A25ehzjuFF2aQoBYDHR2+Y+hl1MbJumZS4Y/
 TUG2h64q3rBuahSIVVDRz3LLQ=
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD3fyHdbDJrmxu1Rw--.4957S2; 
 Mon, 28 Dec 2026 22:06:21 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Date: Mon, 28 Dec 2026 14:06:21 +0000
Message-Id: <20261228140621.3605754-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3fyHdbDJrmxu1Rw--.4957S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4fAr4kKw17Wr4fZrW7CFg_yoWrXr43pr
 Z8K3W5G395Wry7Wrn5Xa1Uur1Fg3WkG3yUu3929a18Zrn8Wwn3K3W0vFyYgFWUtrWkJw4j
 qr4jkrZrJr1UAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jeZXrUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R65x2sybN6RlgAA39
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xiBMz-000000002gL-2hwn
Subject: [f2fs-dev] [PATCH] f2fs: preserve atomic file blocks on failed
 writes
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Atomic replace sets the visible size of the original inode to zero
while keeping its committed blocks for rollback. Buffered writes use the
COW inode, but write preallocation and failed-write cleanup can still
modify or truncate the original inode. setattr() and non-truncating
fallocate() also bypass the COW path.

Skip write preallocation for atomic files and direct failed-write block
cleanup to the COW inode. Reject size changes and fallocate while atomic
writing is active, so those operations cannot mutate the committed mapping
outside the transaction.

Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/file.o and fs/f2fs/data.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/f2fs/data.c |    5 ++++-
 fs/f2fs/file.c |   16 ++++++++++------
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 7c5aa95b7da85..d76dc6bbfb6e0 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -3883,6 +3883,7 @@ static int f2fs_write_data_pages(struct address_space *mapping,
 
 void f2fs_write_failed(struct inode *inode, loff_t to)
 {
+	struct inode *truncate_inode = inode;
 	loff_t i_size = i_size_read(inode);
 
 	if (IS_NOQUOTA(inode))
@@ -3894,7 +3895,9 @@ void f2fs_write_failed(struct inode *inode, loff_t to)
 		filemap_invalidate_lock(inode->i_mapping);
 
 		truncate_pagecache(inode, i_size);
-		f2fs_truncate_blocks(inode, i_size, true);
+		if (f2fs_is_atomic_file(inode))
+			truncate_inode = F2FS_I(inode)->cow_inode;
+		f2fs_truncate_blocks(truncate_inode, i_size, true);
 
 		filemap_invalidate_unlock(inode->i_mapping);
 		f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad45..b10ab7b6be544 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1154,6 +1154,8 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		return -EPERM;
 
 	if ((attr->ia_valid & ATTR_SIZE)) {
+		if (f2fs_is_atomic_file(inode))
+			return -EOPNOTSUPP;
 		if (mapping_large_folio_support(inode->i_mapping))
 			return -EOPNOTSUPP;
 		if (IS_DEVICE_ALIASING(inode))
@@ -2120,10 +2122,10 @@ static long f2fs_fallocate(struct file *file, int mode,
 	 * can be used by applications. Atomic files should not either, since
 	 * these modify the original inode directly and break atomicity.
 	 */
-	if ((f2fs_compressed_file(inode) || f2fs_is_pinned_file(inode) ||
-	     f2fs_is_atomic_file(inode)) &&
-		(mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_COLLAPSE_RANGE |
-			FALLOC_FL_ZERO_RANGE | FALLOC_FL_INSERT_RANGE))) {
+	if (f2fs_is_atomic_file(inode) ||
+	    ((f2fs_compressed_file(inode) || f2fs_is_pinned_file(inode)) &&
+	     (mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_COLLAPSE_RANGE |
+			FALLOC_FL_ZERO_RANGE | FALLOC_FL_INSERT_RANGE)))) {
 		ret = -EOPNOTSUPP;
 		goto out;
 	}
@@ -5698,7 +5700,8 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	/* Possibly preallocate the blocks for the write. */
 	target_size = iocb->ki_pos + iov_iter_count(from);
-	preallocated = f2fs_preallocate_blocks(iocb, from, dio);
+	preallocated = f2fs_is_atomic_file(inode) ? 0 :
+			f2fs_preallocate_blocks(iocb, from, dio);
 	if (preallocated < 0) {
 		ret = preallocated;
 	} else {
@@ -5715,7 +5718,8 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	/* Don't leave any preallocated blocks around past i_size. */
-	if (preallocated && i_size_read(inode) < target_size) {
+	if (preallocated && !f2fs_is_atomic_file(inode) &&
+	    i_size_read(inode) < target_size) {
 		f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
 		filemap_invalidate_lock(inode->i_mapping);
 		if (!f2fs_truncate(inode))



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
