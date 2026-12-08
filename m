Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28AF606A33C
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RBAxQRaG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CyLkHRZL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Hy87v5Ig;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1POLymo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/pL0UINdVGWx2+s+mkBvhlkj7Iqd+FbVMLMao4q9P3M=; b=RBAxQRaG9Xweno7lOyU45XnzED
	nTYPN3wEsrisYI0oz6wYtJgSZq4emk/FnW8eDwZ1Zf+QsUXQE4fsL3+12WwWsqSm0/m+N4gRjADzt
	tOf0F+taI8zmul/HF5ginl7bmC9BltCHLliePyApERG6SCkp3uRcgfLxntgtQVvLkJd4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xar1s-0000000033L-1nsL;
	Tue, 08 Dec 2026 08:58:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xar1r-00000000334-1ACs
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AivY+jH7IsmQH057Q/kmSdopR8B09bcy+akaQiDO/yA=; b=CyLkHRZLd5KjYQduDbOL1nGzW5
 irq1eqlhEDe1YmSsUwaa9z3GXJS5eJXoBLfWVPY3DUy0JvMI1BQI2U4hVQilbuU+4irOJAsE36GWe
 PkfjmVl2M9nzpyKg7Xte8AmvDB3gOxmHuR1YQjffZRIAosdgB7T9AiyxUnj3wsx29eD8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AivY+jH7IsmQH057Q/kmSdopR8B09bcy+akaQiDO/yA=; b=Hy87v5Ig/MIktw9QKAJ/yfnesV
 KhhArXCLi0vcNzFL4HTrtNZ/EuLOMAdCyrUjvcP92sRU/aiQRl0Za/u7AP3mGWjZCG2SbANwncj+3
 qc5RxWprFMzxHtbqSlDMvIXlW2DrwuEaezJXNE989jozw8316gOv7mYp9r2MR7LM84qA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xar1q-000000000ul-3A2v
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7723A41AD8;
 Tue,  8 Dec 2026 08:58:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 560F81F00A06;
 Tue,  8 Dec 2026 08:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796720305;
 bh=AivY+jH7IsmQH057Q/kmSdopR8B09bcy+akaQiDO/yA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=i1POLymojyRF+EGbR/D+5htscnYKiu8EtPFGahOlYx8cjZbhfLzH+TSWwVrV5V48k
 SqQFF7uGYZJfPDGfCExsdDfHVMsj9Q6j4WYtVL4FbXZtDM1R+zbelxX2l7rqwJUgkb
 DwnDRW4thudg16CWO5pjZTrnqbgy3KShxqEQgLHNW5O1FbSvxhsQtGri1OU80JntC6
 BnjztAazxtWsE1Mc29Tizav8ILbDFAz8UB4lWZwZ5M32VIrQAbGEociCb3TgwfC94q
 e1+trmfAPHqgQBkPP58WPoNvWYT57G5G5N1snfjKOAXfNnGwjTRx13UYeZPDI6e78a
 6sbqON1sSm6+Q==
To: jaegeuk@kernel.org
Date: Tue,  8 Dec 2026 08:58:18 +0000
Message-ID: <20261208085814.1779213-10-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
References: <20261208085814.1779213-7-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xar1q-000000000ul-3A2v
Subject: [f2fs-dev] [PATCH v2 4/6] f2fs: atomic: fix to avoid preallocating
 blocks in original inode for atomic file
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

f2fs_file_write_iter() preallocates blocks in the original inode via
f2fs_preallocate_blocks(), and calls f2fs_truncate() to free blocks beyond
i_size if the write fails or is short. However, blocks of an atomic write
are reserved in the COW inode in ->write_begin(), so preallocating blocks
in the original inode is useless, and causes two bugs:

1. In atomic replace mode, i_size of the original inode is reset to zero,
   so f2fs_truncate() after a failed write frees committed data, e.g. w/
   4KB blocks:

   write 512KB, fsync                     committed blocks 0..127
   f2fs_ioc_start_atomic_write(truncate=true)
    original_i_size = 512KB, i_size = 0
   pwrite(0, 100000)                      written to COW inode
   pwrite(600000, 8192)
    f2fs_file_write_iter
     f2fs_preallocate_blocks              preallocated > 0
     f2fs_buffered_write_iter
      f2fs_write_begin                    -ENOMEM (FAULT_PAGE_GET)
     f2fs_truncate(inode)
      f2fs_truncate_blocks(inode, 100000) frees committed blocks 25..127
   f2fs_ioc_abort_atomic_write
    i_size = original_i_size (512KB)

   After the abort, 103 of 128 blocks of the original file are zeroes.
   f2fs_write_failed() truncates the original inode as well, which will
   be fixed separately.

2. In non-replace mode, blocks preallocated by a write beyond EOF are left
   in the original inode after the atomic write is aborted:

   write 64KB, fsync
   ioctl(F2FS_IOC_START_ATOMIC_WRITE)
   pwrite(65536, 32768)
   ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)

   st_blocks of the file grows from 128 to 192, w/ 4KB or 16KB blocks.

Fix it by skipping f2fs_preallocate_blocks() for atomic files, then
f2fs_truncate() is not called after the failed write in 1., and st_blocks
stays 128 in 2.

Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@vger.kernel.org
Reviewed-by: Daeho Jeong <daehojeong@google.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- add RVB tag of Daeho.
 fs/f2fs/file.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 10c198117f57..5ad772a41f9b 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5747,6 +5747,10 @@ static int f2fs_preallocate_blocks(struct kiocb *iocb, struct iov_iter *iter,
 	int flag;
 	int ret;
 
+	/* atomic write reserves blocks in COW inode in ->write_begin() */
+	if (f2fs_is_atomic_file(inode))
+		return 0;
+
 	/* If it will be an out-of-place direct write, don't bother. */
 	if (dio && f2fs_lfs_mode(sbi))
 		return 0;
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
