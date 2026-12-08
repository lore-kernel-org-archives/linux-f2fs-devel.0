Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766EF606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=akZVCdIw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VoxX2MAU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QkjARFkS;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhD62acn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C57H+zzITa91K9nqSAd6cancw97qeIMTpugN0D0cGM4=; b=akZVCdIwTnNdiKm1Sgs+nlo7Kq
	BcYh7R2kCBpYz7hd3Np3cj7TAiFYgTEMxDDyaqbxX0+7NfmbWR39zYm7plMGaXqfoVs2AShHPEW2C
	yERxGh1AF06nb6eL94hXCglbBrlclpnjKQW0UiKotLSuDP6twYv22azk0ch7Ewkgq2m4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xar1u-000000007DT-0pKV;
	Tue, 08 Dec 2026 08:58:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xar1t-000000007CB-2KwM
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bjl54rZI3ctmqgmWa3P/vFxSmqetjE8HfpSkzxmXUEY=; b=VoxX2MAUqYyJ5DFlTWx2BIimN5
 vnlqD0Fp40JMKZhP8bJFdG0btYY8HXiL1FSivhCuBz/wxFiPnRWzdwLvbD/XyKy4Mit6J0gHQg2xK
 bod27CpFtlt/2rOgvi+k0JKPYTVCko3uNLUatCWLwIbQ3NTpB+oCc+xQod2HKgLpDn3I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bjl54rZI3ctmqgmWa3P/vFxSmqetjE8HfpSkzxmXUEY=; b=QkjARFkS7VNRSj7CPH7tmqU0S8
 zayVlLmwpv54NyrbFEyl1iquz+ftwkQWtS2A5K9xUVDklX0eF6DQeGtUroHSxJ4djCBLvN/IiJWZb
 lx+pmljK4FNrjSSo75nXOugbGLcXIX0RCr8PcYcmOLfb7LUmP6k7Y30GvVMyj+A1kGdY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xar1s-0000000051o-0ZVH
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D0C0544772;
 Tue,  8 Dec 2026 08:58:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B28711F00A07;
 Tue,  8 Dec 2026 08:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796720306;
 bh=bjl54rZI3ctmqgmWa3P/vFxSmqetjE8HfpSkzxmXUEY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=AhD62acn+5eDHUTXfNqM8wFNaKJwtfArBnNftrIXeYm4MjkQ9ncD/wM9snQB19SZN
 9UOL4vJgeX6GhfaXK9ZZJ1vnRaKG/WPlwN5Lhl8gZj2jAh114d12MGwczsYTpZohUL
 yEQtUVoi0e7I/GQ6XhuKphu5b1fMN3wIEA9gLGo+dAzzD+teQBO2kQuF0uP53bO1BU
 ExKKWWNzMzsPw7lqtZfKai9nZIE53h2PqT9Fe8VjOqFywdcV3a06bR1cWQFacq4GHx
 vt4I05Sa4Exj8GRo8vR2tS/tyfxCVshSC/JdYy+B1elOuD98CFvz5BR/lAGbDyUslX
 7zlQOe0BBOhnQ==
To: jaegeuk@kernel.org
Date: Tue,  8 Dec 2026 08:58:19 +0000
Message-ID: <20261208085814.1779213-11-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
References: <20261208085814.1779213-7-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xar1s-0000000051o-0ZVH
Subject: [f2fs-dev] [PATCH v2 5/6] f2fs: atomic: fix to keep committed data
 of atomic file in f2fs_write_failed()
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

With F2FS_IOC_START_ATOMIC_REPLACE, i_size of the original inode is set
to zero, and the old i_size is saved in fi->original_i_size. If a later
write past i_size fails in f2fs_write_begin(), f2fs_write_failed() will
truncate blocks of the original inode beyond i_size, i.e. committed data:

f2fs_ioc_start_atomic_write(truncate=true)
 original_i_size = 512KB, i_size = 0
pwrite(0, 100000)
 i_size = 100000, blocks are reserved in COW inode
pwrite(300000, 4096)
 f2fs_write_begin
  f2fs_filemap_get_folio                -ENOMEM
  f2fs_write_failed(inode, 304096)
   f2fs_truncate_blocks(inode, 100000)  frees committed blocks 25..127
f2fs_ioc_abort_atomic_write
 i_size = original_i_size (512KB)

Then, aborting the atomic write, or a crash before commit, leaves holes
in the original file, or loses the whole file if the failing write comes
first, while fsck.f2fs reports nothing.

Reproducer (4KB blocks):
  write 512KB to a file, fsync
  ioctl(fd, F2FS_IOC_START_ATOMIC_REPLACE)
  pwrite(fd, buf, 100000, 0)
  pwrite(fd, buf, 4096, 300000)  -> -ENOMEM w/ FAULT_PAGE_GET injected
  ioctl(fd, F2FS_IOC_ABORT_ATOMIC_WRITE)

Before: 103 of 128 blocks are zeroed, and freed on disk
After:  original data is intact

->write_begin() of an atomic write reserves blocks in the COW inode only,
and w/ commit "f2fs: atomic: fix to avoid preallocating blocks in
original inode for atomic file", f2fs_preallocate_blocks() doesn't
allocate blocks in the original inode either, so a failed atomic write
leaves nothing to truncate in the original inode. Truncating it can only
free committed data or blocks preallocated w/ FALLOC_FL_KEEP_SIZE, or
zero and dirty the partial block, which may hold uncommitted data, via
the original inode, and none of them can be rolled back by aborting the
atomic write.

So let's skip f2fs_truncate_blocks() for an atomic file in
f2fs_write_failed(). Regular files are not affected.

Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@vger.kernel.org
Suggested-by: Daeho Jeong <daehojeong@google.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- skip truncation for atomic file suggested by Daeho.
 fs/f2fs/data.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index aecedd3a4298..1aacf427e15a 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5168,7 +5168,12 @@ void f2fs_write_failed(struct inode *inode, loff_t to)
 		filemap_invalidate_lock(inode->i_mapping);
 
 		truncate_pagecache(inode, i_size);
-		f2fs_truncate_blocks(inode, i_size, true);
+		/*
+		 * Atomic write doesn't allocate blocks in the original inode,
+		 * which holds committed data, so don't truncate it.
+		 */
+		if (!f2fs_is_atomic_file(inode))
+			f2fs_truncate_blocks(inode, i_size, true);
 
 		filemap_invalidate_unlock(inode->i_mapping);
 		f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
