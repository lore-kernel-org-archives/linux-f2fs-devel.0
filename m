Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57621606A33B
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=l57Uju+T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VSHRl876;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ObYvFa6Q;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyOX7W9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c+Tw6XwMQCxTn2aJtF+rkCM9sA2K7Qki1FY2lvFM4Vw=; b=l57Uju+TueBKoIJyRGzyPvNL0F
	mtlctEMdQZ+4+V9TKoYgHVxLFyMHfbOnb4DGY8wSD54FpxaWAPLS1xet8rCFlV0S0Iulfi2cB5wfQ
	lldt7AouQvj+Hgowc7jmuxN6bmRnWw7Bhb3Cs4KFut6WDcED1xFXJ+VLQnVRI6NQaB5s=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgJnL-000000005ll-0Lxn;
	Wed, 23 Dec 2026 10:42:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgJnJ-000000005lf-20bM
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q5m9wAuywGFe2IX34JSGSBLgoWXcmQ+TqaDQ0mGT20I=; b=VSHRl8769hQ0TbiRnCavDkuN6n
 Z4dAOn+cuMmO+97FgCiwYRoSobymGPcBhTyDNyCJUFMKx14eED/jb6iyl2i/X5VyXEPbCy/jKd0rG
 mUgCZmu7PqMLj5aa7ka5TfQRsqzpFFkiKKMFNaSw9Rr7quehLm97mMloRy0jtH2dodIQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q5m9wAuywGFe2IX34JSGSBLgoWXcmQ+TqaDQ0mGT20I=; b=ObYvFa6QUG+oYtOLkico9ZOIqj
 U9qpNiQXjS0CaNPwdEBnQZ8EIBtnQqmxN/7FB+iLQQbamvyXfJYfKAdDEdmDwevgjEFAf6KpvSMRL
 ZePmlA/O7xvPvHvWnK65ahp8Txe36MChN1PqVhodlx3JDBAnuVXASMXmmqwqF08h6Us4=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgJnH-000000000Ok-3eQz
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E1D044F03
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 10:41:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CFE1F008B4;
 Wed, 23 Dec 2026 10:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798022518;
 bh=q5m9wAuywGFe2IX34JSGSBLgoWXcmQ+TqaDQ0mGT20I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=hyOX7W9vozvx7tUL2eWe2sYj6ZvqpT1eaVr7AMOQS5xyl4AYu1bHfCVGdi/m0AraO
 OhbEbVsI7cbrfdJYAnMPt4HF3o1i8fxDv5qUkhIVnhXHS0DDRIFLtUm35WB4OAcCSj
 B5J4ozIGT46wMUXICL8jSrMvbInWu3mHZoY0tcEywx8dLtw+oeOGXRB08r4fneHFrG
 1CJ2sA36AYK72DIGVvZKCN22Mc6vddYmfcTX4PYViuSwufTU2KihGX9a9cL15tEE+5
 Iin2mVnvP+lFlGHImTHn35dz/R+vrxoHyVxqARQUc1aimRCeLGHVrFlBZwyk/hk+XN
 uiZv9KjKkEIkg==
To: jaegeuk@kernel.org
Date: Wed, 23 Dec 2026 18:41:39 +0800
Message-ID: <20261223104141.1472321-4-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223104141.1472321-1-chao@kernel.org>
References: <20261223104141.1472321-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xgJnH-000000000Ok-3eQz
Subject: [f2fs-dev] [PATCH 4/6] f2fs: fix to protect try_to_fix_pino()
 against remount-ro and fsfreeze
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
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

f2fs_do_sync_file() calls try_to_fix_pino() after f2fs_sync_fs() when a
checkpoint was triggered, and try_to_fix_pino() modifies i_pino and calls
f2fs_mark_inode_dirty_sync() without write protection from VFS, then
f2fs_do_sync_file() returns immediately via goto out without flushing the
newly dirtied inode.

Because sys_fsync() can be invoked on an O_RDONLY file descriptor without
holding mnt_want_write(), sb_prepare_remount_readonly() does not block it
during RW -> RO remount:

  Thread A (remount RO)            Thread B (fsync on O_RDONLY fd)
  ---------------------            -------------------------------
  reconfigure_super()
   sb_prepare_remount_readonly()
    // s_readonly_remount = 1
    // SB_RDONLY is NOT set yet
   __f2fs_remount()
    sync_inodes_sb(sb)
    f2fs_sync_fs(sb, 1)
     // writes CP w/ CP_UMOUNT_FLAG
                                   f2fs_sync_file()
                                    f2fs_do_sync_file()
                                     // f2fs_readonly(sb) is false
                                     f2fs_sync_fs(sb, 1)
                                     try_to_fix_pino()
                                      f2fs_i_pino_write()
                                       f2fs_mark_inode_dirty_sync()
                                        // f2fs_readonly(sb) is false
                                        f2fs_inode_dirtied()
                                     goto out
   __f2fs_remount() returns 0
   WRITE_ONCE(sb->s_flags, ...|RO)

Without this patch, FI_DIRTY_INODE is left set on a read-only superblock
after remount completes. When the filesystem is later unmounted
(sync_filesystem() is skipped because sb_rdonly(sb) is true) or the inode
is evicted under memory pressure (kswapd / drop_caches),
f2fs_post_evict_inode() hits f2fs_bug_on(sbi, FI_DIRTY_INODE):
- with CONFIG_F2FS_CHECK_FS=y, this triggers a kernel BUG/panic:

  ------------[ cut here ]------------
  kernel BUG at fs/f2fs/inode.c:1010!
  Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
  CPU: 0 UID: 0 PID: 330 Comm: fsync_pino_remo Not tainted 7.4.0-rc1+ #46
  RIP: 0010:f2fs_evict_inode+0x14bf/0x1f20
  Call Trace:
   <TASK>
   evict+0x354/0x900
   dispose_list+0xeb/0x1d0
   evict_inodes+0x397/0x600
   generic_shutdown_super+0xc2/0x330
   kill_block_super+0x43/0x130
   kill_f2fs_super+0x2a4/0x450
   </TASK>

- with CONFIG_F2FS_CHECK_FS=n, this triggers WARN_ON(1) and falsely marks
  a healthy filesystem with SBI_NEED_FSCK.

Similarly, fsync() is not blocked by fsfreeze:
- if it dirties an inode after sync_filesystem() in freeze_super(),
  f2fs_freeze() sees SBI_IS_DIRTY and FIFREEZE fails with -EINVAL;
- if it runs on a frozen filesystem, the inode dirtied by one fsync()
  makes the checkpoint of the next fsync() write to the frozen device.

We cannot use mnt_want_write_file() directly here because
f2fs_do_sync_file() is also called from O_SYNC writes (vfs_write() ->
file_start_write() -> generic_write_sync()), where sb_start_write() is
already held and nesting another sb_start_write() would deadlock with
fsfreeze.

Follow VFS touch_atime() and guard try_to_fix_pino() with
sb_start_write_trylock() and mnt_get_write_access(), skipping the
best-effort pino update when the filesystem is freezing, read-only, or
remounting read-only.

Skipping try_to_fix_pino() is completely safe: it only misses one
opportunity to update i_pino and clear FADVISE_LOST_PINO_BIT. Because
FADVISE_LOST_PINO_BIT remains set, any subsequent fsync() on this file
while the filesystem is writable will still safely trigger a checkpoint
(CP_WRONG_PINO) and clear the flag via try_to_fix_pino().

Fixes: 51455b19384d ("f2fs: cleanup path to need cp at fsync")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..62930ffea7eb 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -385,11 +385,17 @@ static bool need_inode_page_update(struct f2fs_sb_info *sbi, nid_t ino)
 	return ret;
 }
 
-static void try_to_fix_pino(struct inode *inode)
+static void try_to_fix_pino(struct file *file)
 {
+	struct inode *inode = file->f_mapping->host;
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	nid_t pino;
 
+	if (!sb_start_write_trylock(inode->i_sb))
+		return;
+	if (mnt_get_write_access(file->f_path.mnt))
+		goto out_sb;
+
 	f2fs_down_write(&fi->i_sem);
 	if (file_wrong_pino(inode) && inode->i_nlink == 1 &&
 			get_parent_ino(inode, &pino)) {
@@ -397,6 +403,10 @@ static void try_to_fix_pino(struct inode *inode)
 		file_got_pino(inode);
 	}
 	f2fs_up_write(&fi->i_sem);
+
+	mnt_put_write_access(file->f_path.mnt);
+out_sb:
+	sb_end_write(inode->i_sb);
 }
 
 static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
@@ -483,7 +493,7 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 		 * We've secured consistency through sync_fs. Following pino
 		 * will be used only for fsynced inodes after checkpoint.
 		 */
-		try_to_fix_pino(inode);
+		try_to_fix_pino(file);
 		clear_inode_flag(inode, FI_APPEND_WRITE);
 		clear_inode_flag(inode, FI_UPDATE_WRITE);
 		goto out;
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
