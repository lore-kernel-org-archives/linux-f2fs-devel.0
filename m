Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CDC606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HqS44i0C;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RN5kxvLy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CIHnTLTa;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kINrN5F7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cqlMkjaV21j5OMf1aP3F3vetOdisTUTkWNqaxPc0GoQ=; b=HqS44i0COH2tYA1zKuybsXCEfE
	sSpBY4YrITZYV6H2cqqC7FKIMQsLGaQn6OgGioSKjdV9vJj/k15h8eWy3IpjK3EuEUaMSQvQS1KNp
	tuVcEWiOBRBi5kApyqYmYv/NtB3vDvj1NZfGaORWAxpeMeQz8fMsiAwihNUAl8Vp+DFc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgJnI-000000006U1-0JLM;
	Wed, 23 Dec 2026 10:42:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgJnG-000000006To-1Fzv
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8FJsShhraezk589aJcTJhCRFb0W2c+5pLFp/OuZubig=; b=RN5kxvLyNDzd2AQFX4/Wcu4229
 rlsQrUiDiqVVZ4nft1PLFpQUwg9zRp1/PTC7nDrmbeshOQNaLvwOdb7WGob87LStnT2mzB3mtSNCB
 SLz0DNRR3fDr0TBB0PvPed5UKwyxZ1JpqHdYONQwVK8HEizDM9MWpPaQiN487AvLKBOU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8FJsShhraezk589aJcTJhCRFb0W2c+5pLFp/OuZubig=; b=CIHnTLTawEvzLPDvJliJR8Ezrq
 Mc3pDw2fzZ+4w3UtUy/VV0d+JrtziwW00eXaeBI4F/Oz/WuHau9qqMp/WMvkgTqv/XLPCyLcBeoWi
 4hXBiIcW9iIffGbr1ByTTDdO+yUE4dQ1tda4LG6laQ1lVouPi3GN33BcocrC6hStMiPk=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgJnE-000000002eY-2WRT
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4BAE145056;
 Wed, 23 Dec 2026 10:41:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD1C1F000DE;
 Wed, 23 Dec 2026 10:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798022515;
 bh=8FJsShhraezk589aJcTJhCRFb0W2c+5pLFp/OuZubig=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=kINrN5F741C+SDfP0QfJ1Yte6aheIVC/Nf4Z08Pw7CebkI3lu+L20mQonDuQfUVGN
 +FRfVajSgq7mMaS7/FCuGC4zwhoYeXIQzDcgTse8g70ipK8vSgnTRWdhW+PwVcXhgp
 BtzUQxBckeKiWKp/MRfwCKj6Wqb/l+vYRuvlWBCfbHuXdRj+QZwU92OtbcRoKU6pGz
 eVIABbePyR19DfcupD6x3xtSF/2GrTjoMCcoubPjOUOIoPxiEFJRwnH4/I4d9RWhOp
 MVUuIFMPboSvgSjtLUNC7YEBHUcdb8zDQ5YE5QeW3NqVs0OAOyAPaX4St+3ahlQvB4
 xDVMwb2KBBYhA==
To: jaegeuk@kernel.org
Date: Wed, 23 Dec 2026 18:41:37 +0800
Message-ID: <20261223104141.1472321-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223104141.1472321-1-chao@kernel.org>
References: <20261223104141.1472321-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xgJnE-000000002eY-2WRT
Subject: [f2fs-dev] [PATCH 2/6] f2fs: fix to do sanity check on
 i_current_depth in sanity_check_inode()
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
Cc: syzbot+5c81eb8c0a380fa578b5@syzkaller.appspotmail.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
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

syzbot reported a kernel BUG in f2fs_evict_inode():

  ------------[ cut here ]------------
  kernel BUG at fs/f2fs/inode.c:1002!
  Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
  CPU: 1 UID: 0 PID: 330 Comm: repro_clean Not tainted 7.4.0-rc1+ #2 PREEMPT(full)
  RIP: 0010:f2fs_evict_inode+0x14bf/0x1f20
  Call Trace:
   <TASK>
   evict+0x354/0x900
   dispose_list+0xeb/0x1d0
   evict_inodes+0x397/0x600
   generic_shutdown_super+0xc2/0x330
   kill_block_super+0x43/0x130
   kill_f2fs_super+0x2a4/0x450
   deactivate_locked_super+0x9c/0xf0
   cleanup_mnt+0x9f/0x130
   task_work_run+0x116/0x200
   exit_to_user_mode_loop+0x1e7/0x5a0
   do_syscall_64+0x2e8/0x660
   </TASK>

On a crafted image whose directory inode has i_current_depth exceeding
MAX_DIR_HASH_DEPTH (e.g. 4294967295 on root inode 3), sanity_check_inode()
does not validate i_current_depth, so the inode is loaded as valid.
Later, a read-only path lookup (__f2fs_find_entry()) sees max_depth >
MAX_DIR_HASH_DEPTH and calls f2fs_i_depth_write() ->
f2fs_mark_inode_dirty_sync(), which dirties the inode without holding
mnt_want_write().

This races with RW -> RO remount:

  Thread A (remount RO)                  Thread B (path lookup on dir)
  ---------------------                  -----------------------------
  reconfigure_super()
   sb_prepare_remount_readonly(sb)
    // sets sb->s_readonly_remount = 1
    // SB_RDONLY is NOT set yet
   __f2fs_remount()
    sync_inodes_sb(sb)
    f2fs_sync_fs(sb, 1)
     // writes CP w/ CP_UMOUNT_FLAG
                                         f2fs_lookup()
                                          __f2fs_find_entry()
                                           max_depth > MAX_DIR_HASH_DEPTH
                                           f2fs_i_depth_write()
                                            f2fs_mark_inode_dirty_sync()
                                             // f2fs_readonly(sb) is false
                                             f2fs_inode_dirtied()
   __f2fs_remount() returns 0
   WRITE_ONCE(sb->s_flags, ...|SB_RDONLY)

When the read-only filesystem is later unmounted (or the inode is
reclaimed), sync_filesystem() is skipped because sb_rdonly(sb) is true,
and f2fs_post_evict_inode() hits f2fs_bug_on(sbi, FI_DIRTY_INODE).

Fix this by rejecting directory inodes with i_current_depth >
MAX_DIR_HASH_DEPTH in sanity_check_inode() with -EFSCORRUPTED, and remove
the obsolete max_depth workaround in __f2fs_find_entry() so a read-only
lookup path never dirties an inode.

Reported-by: syzbot+5c81eb8c0a380fa578b5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5c81eb8c0a380fa578b5
Fixes: 205b98221cdf ("f2fs: call mark_inode_dirty_sync for i_field changes")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/dir.c   | 6 ------
 fs/f2fs/inode.c | 8 ++++++++
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/f2fs/dir.c b/fs/f2fs/dir.c
index 243bb5112c8a..717cd39e4f25 100644
--- a/fs/f2fs/dir.c
+++ b/fs/f2fs/dir.c
@@ -399,12 +399,6 @@ struct f2fs_dir_entry *__f2fs_find_entry(struct inode *dir,
 		goto out;
 
 	max_depth = F2FS_I(dir)->i_current_depth;
-	if (unlikely(max_depth > MAX_DIR_HASH_DEPTH)) {
-		f2fs_warn(F2FS_I_SB(dir), "Corrupted max_depth of %llu: %u",
-			  dir->i_ino, max_depth);
-		max_depth = MAX_DIR_HASH_DEPTH;
-		f2fs_i_depth_write(dir, max_depth);
-	}
 
 	for (level = 0; level < max_depth; level++) {
 		de = find_in_level(dir, level, fname, dentry_block, use_hash);
diff --git a/fs/f2fs/inode.c b/fs/f2fs/inode.c
index ec34da863202..5eb6495e04a5 100644
--- a/fs/f2fs/inode.c
+++ b/fs/f2fs/inode.c
@@ -307,6 +307,14 @@ static bool sanity_check_inode(struct inode *inode,
 		return false;
 	}
 
+	if (S_ISDIR(inode->i_mode) &&
+	    unlikely(fi->i_current_depth > MAX_DIR_HASH_DEPTH)) {
+		f2fs_warn(sbi, "%s: directory inode (ino=%llx) has corrupted i_current_depth: %u, max: %u",
+			  __func__, inode->i_ino, fi->i_current_depth,
+			  MAX_DIR_HASH_DEPTH);
+		return false;
+	}
+
 	if (f2fs_has_extra_attr(inode)) {
 		if (!f2fs_sb_has_extra_attr(sbi)) {
 			f2fs_warn(sbi, "%s: inode (ino=%llx) is with extra_attr, but extra_attr feature is off",
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
