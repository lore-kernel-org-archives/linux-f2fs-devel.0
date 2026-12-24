Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3673B606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G6Nz65dp;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lcZ219rX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BlxxsZwF;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ww14QB4b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=qo9A/xTzBY6GhzEl35TBP6dZ4us3DdsPjbUr59pkK1k=; b=G6Nz65dpBzwJkPmVHqR1F/Y8Hd
	FaBDfiSZVvowk8VKiYdUAAOVNalC1iiuYkXRxL19F2l1JkVZFTHBAC1BpeHzE6/M7vr7lksq7o4i9
	fs8eUD+uLZI+/qWgCPSPb/XrfCFNZGFqqPpq10iiN8ohgt5qdooFNek4FO51jPf7m2x4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgnbQ-0000000070q-1nEl;
	Thu, 24 Dec 2026 18:31:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <foresthhys@163.com>) id 1xgnbL-0000000070h-2Ia4
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:31:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rU3bMHcCqp8/xlDU/Fy7+PR/iZnbzdK3/f2llmuUzuk=; b=lcZ219rXqWw0oDhg05QhMkHFRz
 tnGbRgn645UntTyPgUl/M0I6f6CjcPIxpnAfeuMF9dnZL44DEY2rlTgUBH93TqNLsTZ+/c1vH86Cp
 DQjeqQCQFvmCfH/WhnfL9HZQFDc061VjZ2+EiIkoA1ASTyBQXWzsHHnb7DS9JjrS/cG8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rU3bMHcCqp8/xlDU/Fy7+PR/iZnbzdK3/f2llmuUzuk=; b=BlxxsZwFCI4sY5O9YgClhfdhYY
 6PuxViIIMdCASX9X4KOsBV7kqbImiFz0p/29L7w2qgRkE8aS+kCunQuSNOe0j4f0R6qBd+rE7YeS4
 hiVGk4sWDrPuCU5pQ7caOxPe1vLHExr1LLDKyBTLp923A4tLclbcAfl1/ss0hFhXjXgA=;
Received: from m16.mail.163.com ([117.135.210.4])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgnbK-000000004Sf-1V0T
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:31:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rU
 3bMHcCqp8/xlDU/Fy7+PR/iZnbzdK3/f2llmuUzuk=; b=Ww14QB4bgDKwnJ4gAN
 XMEN7Ix3arAjTO3yd/0U/JKRwQRd2PN1S94e3SfD5P1Dwzeexih7Lm3O1EZxuB6p
 asdQU4zTKXdAbr/QUTcDVm2f3V6auxmCTJgI+tctplFAr3P8tqWBPXqSeQSGctUt
 bj+A5/29XwL0zeKwOUWlpcwII=
Received: from user-ThinkStation-P920.. (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgCX+TX2ZC1rl2aeNw--.52634S2;
 Fri, 25 Dec 2026 02:31:19 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri, 25 Dec 2026 02:30:44 +0800
Message-ID: <20261224183118.3349094-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgCX+TX2ZC1rl2aeNw--.52634S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF48Ww45GFy3tFy8Gr45Wrg_yoW5AFW8pr
 yYga15trs5K3y8Wwn7Ka18W3WFgFn7JrW7XrZ8X3WkZw1qv3WFqF1IyFyYvF45Jr93Xw1Y
 qr4v9as5u3yDZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bOVysUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8hd8g2stZPeeMAAA3h
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgnbK-000000004Sf-1V0T
Subject: [f2fs-dev] [PATCH] f2fs: update inode size before syncing direct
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
Cc: linux-f2fs-devel@lists.sourceforge.net, stable@vger.kernel.org,
 Eric Biggers <ebiggers@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_dio_write_iter() updates i_size and sets FI_UPDATE_WRITE only
after calling iomap_dio_complete().  However, iomap_dio_complete()
invokes the filesystem end_io callback and then runs
generic_write_sync() for writes that need synchronous completion.

For an extending O_DIRECT write, the sync path can therefore write the
old i_size to the inode before f2fs_dio_write_iter() publishes the new
size.  The same ordering leaves FI_UPDATE_WRITE clear for an in-place
O_DSYNC overwrite, which can cause f2fs_do_sync_file() to skip the
flush needed on devices without FUA.

Update the inode size and FI_UPDATE_WRITE in the end_io callback after
checking for I/O errors and before iomap calls generic_write_sync().
Retaining the existing non-OPU condition preserves when F2FS marks this
inode for update.  This also makes the metadata state available to the
existing synchronous write path without changing its ordering or
completion rules.

Fixes: a1e09b03e6f5 ("f2fs: use iomap for direct I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing and validation:
- Unmodified kernel: After an extending O_DIRECT|O_SYNC write, fstat()
  reported size 4096 while both matching raw F2FS inode nodes still
  had i_size 0.
- Patched kernel: The raw-node scan found the updated candidate at
  size 4096 and did not reproduce the all-stale-size condition.
- git apply --check: PASS.
- checkpatch --strict: 0 code errors. The only warning is that
  the local shallow tree cannot resolve the Fixes commit id.
- Existing single-pass verification: KVM regression PASS.

Reproducer and logs:
https://gist.github.com/ForestHYS/5084b8c72cd46d0dd9f5c925b203e008

 fs/f2fs/file.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5467,11 +5467,16 @@
 static int f2fs_dio_write_end_io(struct kiocb *iocb, ssize_t size, int error,
 				 unsigned int flags)
 {
-	struct f2fs_sb_info *sbi = F2FS_I_SB(file_inode(iocb->ki_filp));
+	struct inode *inode = file_inode(iocb->ki_filp);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 
 	dec_cache_count(sbi, F2FS_DIO_WRITE);
 	if (error)
 		return error;
+	if (iocb->ki_pos + size > inode->i_size)
+		f2fs_i_size_write(inode, iocb->ki_pos + size);
+	if (!f2fs_lfs_mode(sbi))
+		set_inode_flag(inode, FI_UPDATE_WRITE);
 	f2fs_update_time(sbi, REQ_TIME);
 	f2fs_update_iostat(sbi, NULL, APP_DIRECT_IO, size);
 	return 0;
@@ -5602,10 +5607,6 @@
 
 	if (ret < 0)
 		goto out;
-	if (pos + ret > inode->i_size)
-		f2fs_i_size_write(inode, pos + ret);
-	if (!do_opu)
-		set_inode_flag(inode, FI_UPDATE_WRITE);
 
 	if (iov_iter_count(from)) {
 		ssize_t ret2;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
