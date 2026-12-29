Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805C0606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DKlf4rVu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=nBAxoFEB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eJnYL4/K;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJSjkAnE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZkVhqcbZJnDblGUur8iMm/RAYYm5kmZNRReAbViPADM=; b=DKlf4rVuel0OD7IAowHuG/Lpsd
	UL0JtyrbVSTrp+4DlbMjkdAP21msMWmfxT6om93Aa350ANBk21Jmpgq0joP3q3NPPdJ93ydP71OJW
	HDHWoOkZKGXLALDd/l/osFd20EhFsSze4g+sr7C6BkFJvo97Rwbil7cnHHNHcYzxssEo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiN07-000000007Nh-10fF;
	Tue, 29 Dec 2026 02:31:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xiN05-000000007NY-2pzM
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 02:31:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rPsczjuTZG+YZXFH9gccE4SyvS2eiTp/lykRaSzTQ4k=; b=nBAxoFEBsXuJ88mwADqiiErXHB
 +VuVQHsQ6w1RISL4uIQwvx6YOqUSQEVRLLRp6HCQM+beBzmLxS/jbDQZ+D9JdkLpAw4OTfhy8z4+6
 vCh80sF6pkBEQZdwg0T+xHrC47JCqMGI0LpeX3HIuRH+yqapRy2J9lg+9PjC21aiPEa0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rPsczjuTZG+YZXFH9gccE4SyvS2eiTp/lykRaSzTQ4k=; b=eJnYL4/Kg5t8LXI89jTQY6Hrq+
 LXB0riJ0ZE8HK9RjUlXOGPXCloBjRSQWk4PHbB1mcvV8GZHYa5jvjRZmvgCQKNDDNf47sLbEnaDmw
 67EzozBme8Q0bTyRd1e6DrTxPuHw0lZjO1fIKR7qKb0t47YIqG1e/r0Yha368e1Qxcj0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiN04-000000002ul-3uAW
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 02:31:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A2F9D43200;
 Tue, 29 Dec 2026 02:31:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BF71F000DD;
 Tue, 29 Dec 2026 02:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798511499;
 bh=rPsczjuTZG+YZXFH9gccE4SyvS2eiTp/lykRaSzTQ4k=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ZJSjkAnECbk4C4/3TXJZGATFvI0D432GtnzWqH9LOh+M/d7NSrnWTkAtYc3pPKWlR
 ANtcJhAZ/V/swG36PRpKBeSNUb8Lig/WbPADOX9cyNii//f8AN1eBXPF9uuc98mweD
 y/dqVommXQ3ekSROiCoiv0gDsFd1bH9Hm8lyAMQ5KwGy9n4JCQjkb0O94gX+iMUr7T
 QgyhNouGoOeKdaDMSoZMYbNk5pBG98ga6uiIt+WTeRSUiBCzA0G0qbMaOfsBKb9Eyi
 T9FW7/xB3b7t7bGyT/kftY9kzrtt+cHzLyUDe4TQEhMUqWlf25z1HcVPBi8OZDGaAp
 q/AjhPANhaSnw==
To: jaegeuk@kernel.org
Date: Tue, 29 Dec 2026 02:31:33 +0000
Message-ID: <20261229023131.2696015-8-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229023131.2696015-7-chao@kernel.org>
References: <20261229023131.2696015-7-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiN04-000000002ul-3uAW
Subject: [f2fs-dev] [PATCH v2 2/6] f2fs: fix to do sanity check on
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
MAX_DIR_HASH_DEPTH in sanity_check_inode() with -EFSCORRUPTED, and don't
update i_current_depth in __f2fs_find_entry(), so a read-only lookup path
never dirties an inode.

i_current_depth shares a union with i_gc_failures, so on a crafted image it
can still be changed after sanity_check_inode(), e.g. by recover_inode() or
by GC on a directory tagged w/ F2FS_PIN_FILE. Keep limiting the local
max_depth in __f2fs_find_entry(), and check current_depth w/ ">=" in
f2fs_add_regular_entry().

Reported-by: syzbot+5c81eb8c0a380fa578b5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5c81eb8c0a380fa578b5
Fixes: 1f6fa26199bb ("f2fs: remove f2fs_bug_on in terms of max_depth")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- keep limiting max_depth locally in __f2fs_find_entry(), update Fixes tag.

 fs/f2fs/dir.c   | 12 ++++--------
 fs/f2fs/inode.c |  8 ++++++++
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/fs/f2fs/dir.c b/fs/f2fs/dir.c
index 243bb5112c8a..7868701c751a 100644
--- a/fs/f2fs/dir.c
+++ b/fs/f2fs/dir.c
@@ -398,13 +398,9 @@ struct f2fs_dir_entry *__f2fs_find_entry(struct inode *dir,
 	if (nblocks == 0)
 		goto out;
 
-	max_depth = F2FS_I(dir)->i_current_depth;
-	if (unlikely(max_depth > MAX_DIR_HASH_DEPTH)) {
-		f2fs_warn(F2FS_I_SB(dir), "Corrupted max_depth of %llu: %u",
-			  dir->i_ino, max_depth);
-		max_depth = MAX_DIR_HASH_DEPTH;
-		f2fs_i_depth_write(dir, max_depth);
-	}
+	/* do not trust i_current_depth, it shares space w/ i_gc_failures */
+	max_depth = min_t(unsigned int, F2FS_I(dir)->i_current_depth,
+						MAX_DIR_HASH_DEPTH);
 
 	for (level = 0; level < max_depth; level++) {
 		de = find_in_level(dir, level, fname, dentry_block, use_hash);
@@ -746,7 +742,7 @@ int f2fs_add_regular_entry(struct inode *dir, const struct f2fs_filename *fname,
 	if (time_to_inject(F2FS_I_SB(dir), FAULT_DIR_DEPTH))
 		return -ENOSPC;
 
-	if (unlikely(current_depth == MAX_DIR_HASH_DEPTH))
+	if (unlikely(current_depth >= MAX_DIR_HASH_DEPTH))
 		return -ENOSPC;
 
 	/* Increase the depth, if required */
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
