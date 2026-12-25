Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEED606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 25 Dec 2026 12:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CBlZVxN4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hFjED1+G;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F48t8rY2;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC00mnP1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=x/T+Kx34WXBf2N/L2ad3C+D+5jn7ufKQhAd80hIPnLk=; b=CBlZVxN4ilbTHt3lHxM9L/isyA
	/cnzQpbfORvlc5gEHMNoivI79Dm8iAUlRiEin0vL6z0ukyY84kTIpdBOSy0Jx7/bi+sY8BKGgE136
	zOn7M3NsvBltK+54Gy3FnB/ao0lpp5cJGjbKjSCdU8vxJzTrTGHwjWBX8Jtm710m9DUk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xh4Gu-000000002tX-01G1;
	Fri, 25 Dec 2026 12:19:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <holyting07@gmail.com>) id 1xh4Gs-000000002tK-3Rx2
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 12:19:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=85/ZLWTI7aAzNTsvm+34HuF4MPTMJViF4TUHYIIStJI=; b=hFjED1+GZUSGDFjz+uzKHRRU1U
 Mix/wTrIUX+aTnEzf8dI3gDTpzGbxalzcEMcPQKRnoKG6nTpesxN1NLjClEPp4iY7ItOBzsv3PUTZ
 w39U+joLWq9oryRt7fZGDmNls2A/igDZDUcoCgs4kPUZlFaimcO7yO31JE68Ikf1qRdg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=85/ZLWTI7aAzNTsvm+34HuF4MPTMJViF4TUHYIIStJI=; b=F48t8rY2ACM+PG5EEPnWP4A1ME
 RGmcRWNQm6yFD7v998YMJZqefbtCSzX1ST6uNUa3MOBPSIAV7oXnKVpLESfKBqwJrNnVO6OX8rTve
 M/lOrF18lB3DqK/NHmquOkS4ZZEIL1x79IhljcgiwCgQ+36ObQ5sFAfJPaWs6t1dkcbE=;
Received: from mail-pj1-f48.google.com ([209.85.216.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh4Gr-000000004HM-1ntI
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 12:19:42 +0000
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3bbeab7f0c3so1025272a91.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 04:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798201176; x=1798805976; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=85/ZLWTI7aAzNTsvm+34HuF4MPTMJViF4TUHYIIStJI=;
 b=RC00mnP1iA/99vUWzKRmD3WrfiM3vpNMsidb6WGm6ZGHF2TlMlYparsRQv/7Hddbst
 m8eolEHpBTvEKUCh5NaLXWwav2DRbFYaSUQHBXKSQahMTTLkPrFgz347SZPHN6u1n/wf
 FIeXCsgBpvTOPDQ/CbFZ8ZEGfwMwfM4/17lQbyljR6QX0Yb+RT5OYKTl4BDwz/lxXzXE
 Y9Hq6EK7YB+r2WhYVO5TtT46BvlKEJI5vp29wAvWVI8xPzXMoCcDk2cButIGwJ2SPNc5
 XvTBm/oroRMJp6BwWMtbe3TzqQPx4A+sEZAcTp8suV2U08jdcYXvEsrA421odVFnf8LO
 vwsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798201176; x=1798805976;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=85/ZLWTI7aAzNTsvm+34HuF4MPTMJViF4TUHYIIStJI=;
 b=KPpeqrcKqJ+AXo3CtVXtsHKcxFglWfMznRaswV/8zVuKijIU+GT5aFN5665sJwB+8m
 OGk3jXtJOCxIX9wIEyP7zH3RWK291AjDemI/gkaqOYWvAr53J09sxjFDKH8CeQhTvc9t
 /+WLr59jJ5B23Ppvo8fT4xQ6vmaIU9HjvTtYsMa90fY7ng1l6gALyC56cNLqOdN1UHZJ
 8I6/aEVxOUP/jyG5Xg1Nh3NLo8BeYbln3q7pBjGrZ7e/VBMJyUxFNF7pBjtBom+Cq7bH
 hT3/Ke0ECBRpIyDJVpwkdp1dbymSsb2kLdZ3d2iKPD/GK8Roa9Y7vkmYhzKv9lIwmtyx
 VmnQ==
X-Gm-Message-State: AB4q+uFF7Tgz+bxv9010lqHx5MyW1i+mC87voFmd5TcGZx81yA/B7V/u
 qCErEhIoZzyp/VruAJkH/PZtwhalzC2N/4G03vH9HMju6NFIWTVayWii
X-Gm-Gg: AZFdTZe8g0OR34uKPCLN/Za0V8JU3xlPN1YbH8/y3Rjt4A8cCxUfzdOdFheQhxSt9Uv
 /Vx6NmEH0eK1DwSAZ9LV2YTmDfqeXP8Lkugzt+SlUuQTIW7drulEoh3uyN9m11wVtGx5v+zC0aZ
 ChUVJHdWku1J19vJWgh+KbN2zyo9u+B4Q44L/Q97mhF+rQ/B4izVIcKgPqc9GcRP7YPwVNn0M0z
 jhGMptFRDJQsPjsFCIiA4w2VzemVNv6luyZVC3tqsE8dWXQzN7v3SNdrF+T4EQjDtgu/LpNffF7
 wmax+jZBHKK+X6HLmO0BuTpiPMvHoJmPuYCI73ctSb0Zg0inw8D+/M+vJ1y+5fcniDeuaGmBKn9
 eKAvDHKuYOy1bcUMYc+p98pj2w08eWtHkCGyR0fo7epQdFQ211Ou/enSutt1DL3vzCBv2BKWKa1
 Tn3ZVk4Sztdr5uQQXMOXS/rElHEUIpF46UJJfmZK9ZznQxmhNnx+BHV2+zzB5ecjVB4Mxrf33VN
 I2CfYae7uAm/ZjFLIuaJB9m51pqyxxhKHfvc1u0B2AN6yKpr02r5QOXDLjPwcNSbcTFmgVNo9Vz
 TzI1lKCg9lQw3meNhFHzjOAiM3ZYcRdxQOE0t2d1cqKXNGdtUDSnxZa618812Z+kuAdE9+kDEQY
 w+50DylEyRxIRFd+Wbc+Z0Ej0Y/drUlyYUgYvQENu
X-Received: by 2002:a17:90b:3b52:b0:3b9:6f50:ab4b with SMTP id
 98e67ed59e1d1-3bbad9d3004mr8506955a91.8.1798201175534; 
 Fri, 25 Dec 2026 04:19:35 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623b276sm14740529b3a.20.2026.12.25.04.19.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 04:19:35 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Fri, 25 Dec 2026 21:19:30 +0900
Message-ID: <20261225121931.2460982-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xh4Gr-000000004HM-1ntI
Subject: [f2fs-dev] [PATCH 1/2] f2fs: keep out direct reads while blocks are
 removed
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

inode_dio_wait() must be called under a lock that keeps new direct I/O from
starting.  Direct writes start under the inode lock, but
f2fs_dio_read_iter() only takes i_gc_rwsem[READ].  So truncate and
fallocate wait for the direct reads in progress, but another one can start
right after that, look up the blocks, and go on using them after they have
been removed.

Other places don't wait for direct reads at all: f2fs_move_file_range(),
f2fs_defragment_range(), f2fs_migrate_blocks(), f2fs_end_enable_verity(),
and f2fs_file_write_iter() and f2fs_write_failed(), when they remove the
blocks of a failed write past the end of the file.
f2fs_ioc_start_atomic_write() takes both i_gc_rwsem, but doesn't wait for
asynchronous direct I/O.  f2fs_insert_range() removes the blocks past the
end of the file before it takes i_gc_rwsem.

After the next checkpoint, the blocks can be used by another file, and the
direct read returns the data of that file.

Take i_gc_rwsem[READ], too, then call inode_dio_wait(), and hold the lock
until the blocks are removed.  Garbage collection does the same.

An AI assistant was used to find the bug and to write the fix.

Fixes: 96cfeb038953 ("f2fs: fix to wait dio completion")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested in VMs with a reproducer that I'll send to the maintainers
privately.  Without the patches, direct reads return blocks of files that
have been written meanwhile.  With them, the reproducer had no effect in 400
attempts.  A stress test with lockdep had no warnings.

With this patch, new direct reads of a file wait until truncate, fallocate,
F2FS_IOC_MOVE_RANGE or defragment are done with it, and also while these
wait for a direct read in progress.  F2FS_IOC_MOVE_RANGE returns -EBUSY if
there is a direct read of the destination file.

f2fs_ioc_release_dev_alias() doesn't wait for direct I/O, either.  It needs
CAP_SYS_ADMIN, so I left it alone.  f2fs_commit_atomic_write() and
finish_preallocate_blocks() don't need it: there is no direct I/O to atomic
files, or before the first open is done.

 fs/f2fs/data.c   |  8 +++---
 fs/f2fs/f2fs.h   | 19 +++++++++++++
 fs/f2fs/file.c   | 69 +++++++++++++++++++++++++-----------------------
 fs/f2fs/verity.c |  5 ++--
 4 files changed, 62 insertions(+), 39 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c952c526a..4862a0cda 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5208,7 +5208,7 @@ void f2fs_write_failed(struct inode *inode, loff_t to)
 
 	/* In the fs-verity case, f2fs_end_enable_verity() does the truncate */
 	if (to > i_size && !f2fs_verity_in_progress(inode)) {
-		f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		f2fs_lock_remove_blocks(inode);
 		filemap_invalidate_lock(inode->i_mapping);
 
 		truncate_pagecache(inode, i_size);
@@ -5220,7 +5220,7 @@ void f2fs_write_failed(struct inode *inode, loff_t to)
 			f2fs_truncate_blocks(inode, i_size, true);
 
 		filemap_invalidate_unlock(inode->i_mapping);
-		f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		f2fs_unlock_remove_blocks(inode);
 	}
 }
 
@@ -6176,7 +6176,7 @@ static int f2fs_migrate_blocks(struct inode *inode, block_t start_blk,
 		return 0;
 	end_sec = end_blk / blk_per_sec;
 
-	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(inode);
 	filemap_invalidate_lock(inode->i_mapping);
 
 	set_inode_flag(inode, FI_ALIGNED_WRITE);
@@ -6230,7 +6230,7 @@ static int f2fs_migrate_blocks(struct inode *inode, block_t start_blk,
 	clear_inode_flag(inode, FI_ALIGNED_WRITE);
 
 	filemap_invalidate_unlock(inode->i_mapping);
-	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 
 	return ret;
 }
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index cdc603ff8..98d789f0c 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -3807,6 +3807,25 @@ static inline int f2fs_has_extra_attr(struct inode *inode)
 	return is_inode_flag_set(inode, FI_EXTRA_ATTR);
 }
 
+/*
+ * Blocks must not be freed or moved while direct I/O is using them.  Direct
+ * writes start under the inode lock, which the callers of this hold, but direct
+ * reads only take i_gc_rwsem[READ].  Take it, too, so that none can start after
+ * inode_dio_wait().
+ */
+static inline void f2fs_lock_remove_blocks(struct inode *inode)
+{
+	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[READ]);
+	inode_dio_wait(inode);
+}
+
+static inline void f2fs_unlock_remove_blocks(struct inode *inode)
+{
+	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[READ]);
+	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+}
+
 static inline int f2fs_has_inline_xattr(struct inode *inode)
 {
 	return is_inode_flag_set(inode, FI_INLINE_XATTR);
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016..cc8918761 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1336,14 +1336,11 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 				return err;
 		}
 
-		/*
-		 * wait for inflight dio, blocks should be removed after
-		 * IO completion.
-		 */
-		if (attr->ia_size < old_size)
-			inode_dio_wait(inode);
-
-		f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
+		/* the same size removes blocks past the end of the file */
+		if (attr->ia_size <= old_size)
+			f2fs_lock_remove_blocks(inode);
+		else
+			f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
 		filemap_invalidate_lock(inode->i_mapping);
 
 		if (attr->ia_size > old_size) {
@@ -1367,7 +1364,10 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 */
 err_out:
 		filemap_invalidate_unlock(inode->i_mapping);
-		f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
+		if (attr->ia_size <= old_size)
+			f2fs_unlock_remove_blocks(inode);
+		else
+			f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
 		if (err)
 			return err;
 
@@ -1565,7 +1565,7 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 			byte_start = F2FS_BLK_TO_BYTES(sbi, blk_start);
 			byte_end = F2FS_BLK_TO_BYTES(sbi, blk_end);
 
-			f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			f2fs_lock_remove_blocks(inode);
 			filemap_invalidate_lock(inode->i_mapping);
 
 			f2fs_truncate_pagecache_range(inode, byte_start, byte_end);
@@ -1575,7 +1575,7 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 			f2fs_unlock_op(sbi, &lc);
 
 			filemap_invalidate_unlock(inode->i_mapping);
-			f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			f2fs_unlock_remove_blocks(inode);
 		}
 	}
 
@@ -1897,7 +1897,7 @@ static int f2fs_collapse_range(struct inode *inode, loff_t offset, loff_t len)
 	 * then, it holds the old data of the source blocks, which neither
 	 * page_mkwrite nor GC may write back.
 	 */
-	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(inode);
 	filemap_invalidate_lock(inode->i_mapping);
 
 	ret = f2fs_do_collapse(inode, offset, len);
@@ -1917,7 +1917,7 @@ static int f2fs_collapse_range(struct inode *inode, loff_t offset, loff_t len)
 		f2fs_i_size_write(inode, new_size);
 out_unlock:
 	filemap_invalidate_unlock(inode->i_mapping);
-	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 	return ret;
 }
 
@@ -2038,7 +2038,7 @@ static int f2fs_zero_range(struct inode *inode, loff_t offset, loff_t len,
 			unsigned int end_offset;
 			pgoff_t end;
 
-			f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			f2fs_lock_remove_blocks(inode);
 			filemap_invalidate_lock(mapping);
 
 			f2fs_truncate_pagecache_range(inode,
@@ -2052,7 +2052,7 @@ static int f2fs_zero_range(struct inode *inode, loff_t offset, loff_t len,
 			if (ret) {
 				f2fs_unlock_op(sbi, &lc);
 				filemap_invalidate_unlock(mapping);
-				f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+				f2fs_unlock_remove_blocks(inode);
 				goto out;
 			}
 
@@ -2064,7 +2064,7 @@ static int f2fs_zero_range(struct inode *inode, loff_t offset, loff_t len,
 
 			f2fs_unlock_op(sbi, &lc);
 			filemap_invalidate_unlock(mapping);
-			f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			f2fs_unlock_remove_blocks(inode);
 
 			f2fs_balance_fs(sbi, dn.node_changed);
 
@@ -2126,21 +2126,19 @@ static int f2fs_insert_range(struct inode *inode, loff_t offset, loff_t len)
 
 	f2fs_balance_fs(sbi, true);
 
-	filemap_invalidate_lock(mapping);
-	ret = f2fs_truncate_blocks(inode, i_size_read(inode), true);
-	filemap_invalidate_unlock(mapping);
-	if (ret)
-		return ret;
-
 	blk_start = F2FS_BYTES_TO_BLK(sbi, offset);
 	blk_end = F2FS_BYTES_TO_BLK(sbi, offset + len);
 	delta = blk_end - blk_start;
 	idx = F2FS_BLK_ALIGN(sbi, i_size_read(inode));
 
 	/* avoid gc operation during block exchange */
-	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(inode);
 	filemap_invalidate_lock(mapping);
 
+	ret = f2fs_truncate_blocks(inode, i_size_read(inode), true);
+	if (ret)
+		goto out_unlock;
+
 	/*
 	 * Write back under invalidate_lock, which blocks page_mkwrite, so
 	 * that truncate_pagecache() below cannot drop a racing mmap store to
@@ -2187,7 +2185,7 @@ static int f2fs_insert_range(struct inode *inode, loff_t offset, loff_t len)
 		f2fs_i_size_write(inode, new_size);
 out_unlock:
 	filemap_invalidate_unlock(mapping);
-	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 	return ret;
 }
 
@@ -2669,8 +2667,7 @@ static int f2fs_ioc_start_atomic_write(struct file *filp, bool truncate)
 	if (ret)
 		goto out;
 
-	f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
-	f2fs_down_write(&fi->i_gc_rwsem[READ]);
+	f2fs_lock_remove_blocks(inode);
 	/* serialize with f2fs_vm_page_mkwrite(), see the comment there */
 	filemap_invalidate_lock(inode->i_mapping);
 
@@ -2729,8 +2726,7 @@ static int f2fs_ioc_start_atomic_write(struct file *filp, bool truncate)
 
 out_unlock:
 	filemap_invalidate_unlock(inode->i_mapping);
-	f2fs_up_write(&fi->i_gc_rwsem[READ]);
-	f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 	if (ret)
 		goto out;
 
@@ -3329,6 +3325,7 @@ static int f2fs_defragment_range(struct f2fs_sb_info *sbi,
 	f2fs_balance_fs(sbi, true);
 
 	inode_lock(inode);
+	f2fs_lock_remove_blocks(inode);
 	pg_start = F2FS_BYTES_TO_BLK(sbi, range->start);
 	pg_end = min_t(pgoff_t,
 				F2FS_BYTES_TO_BLK(sbi, range->start + range->len),
@@ -3472,6 +3469,7 @@ static int f2fs_defragment_range(struct f2fs_sb_info *sbi,
 out:
 	clear_inode_flag(inode, FI_OPU_WRITE);
 unlock_out:
+	f2fs_unlock_remove_blocks(inode);
 	inode_unlock(inode);
 	if (!err) {
 		range->len = F2FS_BLK_TO_BYTES(sbi, total);
@@ -3630,11 +3628,16 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 
 	f2fs_balance_fs(sbi, true);
 
-	f2fs_down_write(&F2FS_I(src)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(src);
 	if (src != dst) {
 		ret = -EBUSY;
 		if (!f2fs_down_write_trylock(&F2FS_I(dst)->i_gc_rwsem[WRITE]))
 			goto out_src;
+		if (!f2fs_down_write_trylock(&F2FS_I(dst)->i_gc_rwsem[READ])) {
+			f2fs_up_write(&F2FS_I(dst)->i_gc_rwsem[WRITE]);
+			goto out_src;
+		}
+		inode_dio_wait(dst);
 	}
 
 	/*
@@ -3709,9 +3712,9 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 	filemap_invalidate_unlock_two(src->i_mapping, dst->i_mapping);
 
 	if (src != dst)
-		f2fs_up_write(&F2FS_I(dst)->i_gc_rwsem[WRITE]);
+		f2fs_unlock_remove_blocks(dst);
 out_src:
-	f2fs_up_write(&F2FS_I(src)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(src);
 	if (ret)
 		goto out_unlock;
 
@@ -6184,12 +6187,12 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	/* Don't leave any preallocated blocks around past i_size. */
 	if (preallocated && i_size_read(inode) < target_size) {
-		f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		f2fs_lock_remove_blocks(inode);
 		filemap_invalidate_lock(inode->i_mapping);
 		if (!f2fs_truncate(inode))
 			file_dont_truncate(inode);
 		filemap_invalidate_unlock(inode->i_mapping);
-		f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		f2fs_unlock_remove_blocks(inode);
 	} else {
 		file_dont_truncate(inode);
 	}
diff --git a/fs/f2fs/verity.c b/fs/f2fs/verity.c
index 5f579d0b9..1409ced3e 100644
--- a/fs/f2fs/verity.c
+++ b/fs/f2fs/verity.c
@@ -171,8 +171,9 @@ static int f2fs_end_enable_verity(struct file *filp, const void *desc,
 	 * Taking i_gc_rwsem[WRITE] is needed to stop f2fs garbage collection
 	 * from re-instantiating cached pages we are truncating (since unlike
 	 * normal file accesses, garbage collection isn't limited by i_size).
+	 * Direct reads aren't either.
 	 */
-	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(inode);
 	truncate_inode_pages(inode->i_mapping, inode->i_size);
 	err2 = f2fs_truncate(inode);
 	if (err2) {
@@ -180,7 +181,7 @@ static int f2fs_end_enable_verity(struct file *filp, const void *desc,
 			 err2);
 		set_sbi_flag(sbi, SBI_NEED_FSCK);
 	}
-	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 	clear_inode_flag(inode, FI_VERITY_IN_PROGRESS);
 	return err ?: err2;
 }

base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
