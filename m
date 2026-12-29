Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B94606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Zk/LK+U8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=T+66CSB6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CZ1U6kx6;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJVPwt5V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+fgoW6gzRx+basz8VubPtMi/GuhwVOeRlbbueXA5KEI=; b=Zk/LK+U8HLawrJ4C3Y4T3KyCnK
	XRgcL2IVZZNwhpN8xX9hW4Vr+4ox1Cuz+FdOQyoKv5shK9T828YujN6FErD6WfEzlenktPlR0wH2/
	/C2P4DPC0KKQybZI/PRP/ZOuHVll2TPfXRJEbwdDACkMd4ZBjQpRQdc1pq8LGo5ebqAI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiWIm-000000001iS-1YeV;
	Tue, 29 Dec 2026 12:27:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xiWIk-000000001iM-2py8
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 12:27:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vVKClbOXjW+5Tw//TcVTdCrwubmQukTYmklpr+wX96s=; b=T+66CSB6exUV2m9F7ozZN+z3bE
 4rPBuABDYi6oiSF7G9EdcR946J1Pvf+9Z1wevE87HV7kMzY9jReuZJpzJ8DB/WJ9vLCorRQVJZrU2
 4446Gj5TeHkoTLtmm+GFZsGhL+StPEWt6Lw4iIeJEH6NFW3/RRwdDmkBcWFSdsUKzHzU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vVKClbOXjW+5Tw//TcVTdCrwubmQukTYmklpr+wX96s=; b=CZ1U6kx6R7Pesgv1SbWVBrWXAa
 ZJs/cqGtskQmhGxAe/xkE7UVw0JMC8EfAztp1jnlsk4+lDtk1NmyuVO4PnBkyoAPIELfiECapwz8f
 pZtQKWpFQZLksv95DnsRVI2Lf++HZwSmW3N8S5qQDDoZ6uDjQgiz7z85zRQO/nm39yhA=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiWIi-000000000tf-3bUL
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 12:27:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6F6D560A81;
 Tue, 29 Dec 2026 12:27:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257121F000DB;
 Tue, 29 Dec 2026 12:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798547249;
 bh=vVKClbOXjW+5Tw//TcVTdCrwubmQukTYmklpr+wX96s=;
 h=From:To:Cc:Subject:Date;
 b=EJVPwt5VF8H2KqtNU+tKxpwaRrve9LXLAOAcBI+VjbUiraKte7fk7JDB8V1DKIIbc
 luoM/QrDATQUNPpkg61z8SfHf6CY1Ztpw1PvxsWw/lMwdF6ORHRR85sc/wSYi3rWNW
 OXrbUkmkCYAcB/Y8MtXD076Mhf8STPs567MxhYBOqlNTqCswbfyhLCua56z9BwnBEt
 pLto2ZMrJ0jPoiTZF6BNHizBx/bzDWZKUkRsnRQ3/QjcMFjs7WfmyW2xT5Psfw5gDc
 ox5yJl4tmmJ1U0XU3PTU7IQYrnMDvqWNkxbzZx+ehzgBFeizVov5b8L8r9CJASyLXx
 Trk3pNkXs5/1w==
To: jaegeuk@kernel.org
Date: Tue, 29 Dec 2026 12:27:06 +0000
Message-ID: <20261229122705.1615894-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiWIi-000000000tf-3bUL
Subject: [f2fs-dev] [PATCH v2] f2fs: fix to drop stale dentries when dirsync
 checkpoint fails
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
Cc: Hengyu Liang <hengyul@cs.unc.edu>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

Since commit dafb84f092a6 ("f2fs: fix to propagate error from
f2fs_sync_fs()"), link, unlink, rmdir and rename on a dirsync directory
return the checkpoint error after the directory has been changed. The VFS
takes an error to mean that nothing happened, and skips d_delete(),
d_move(), d_exchange(), S_DEAD, shrink_dcache_parent(), dont_mount(),
detach_mounts() and clearing I_LINKABLE, so the VFS state no longer
matches the directory: e.g. a failed rename() leaves new_dentry pointing
to the overwritten inode whose link count has already been dropped, a
removed directory can still get new entries via its cwd/fd, and linking
an O_TMPFILE leaves I_LINKABLE set so a later-unlinked inode can be
re-linked.

Keep returning the error, since the caller asked for a durable change and
it is not, but update the VFS state to match the completed directory
change while the VFS still holds the directory and child locks:

- For f2fs_link(), clear I_LINKABLE on the linked inode if set, matching
  vfs_link().
- For removed or overwritten entries (unlink, rmdir, and overwritten
  new_dentry in f2fs_rename()), mark a removed directory S_DEAD, call
  dont_mount(), and invalidate the dentry with d_invalidate() so cached
  negative children are shrunk and mounts in other mount namespaces are
  lazily detached without clearing dentry->d_inode before VFS unlocks it.
- For f2fs_rename() and f2fs_cross_rename(), call d_move() and
  d_exchange() so moved directories update d_parent and preserve any
  submounts, avoiding stale cross-parent aliases (-ESTALE in
  __d_unalias() and broken lock_two_directories() ancestor checks).

The create family doesn't need this: the dentry has been instantiated
already, and the VFS doesn't undo that on error.

Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
Cc: stable@vger.kernel.org
Reported-by: Hengyu Liang <hengyul@cs.unc.edu>
Closes: https://lore.kernel.org/linux-f2fs-devel/20261030091524.292463-1-hengyul@cs.unc.edu
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- Use d_move() / d_exchange() instead of d_drop() for moved dentries in
  f2fs_rename() and f2fs_cross_rename() to keep d_parent in sync and
  preserve submounts.
- Use dont_mount() and d_invalidate() instead of d_drop() for removed or
  overwritten dentries to shrink cached children and detach mounts in
  other mount namespaces.
- Clear I_LINKABLE in f2fs_link() when f2fs_sync_fs() fails.
 fs/f2fs/namei.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 1c0911fffc77..4a8170c7572b 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -461,8 +461,14 @@ static int f2fs_link(struct dentry *old_dentry, struct inode *dir,
 
 	if (IS_DIRSYNC(dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			if (inode_state_read_once(inode) & I_LINKABLE) {
+				spin_lock(&inode->i_lock);
+				inode_state_clear(inode, I_LINKABLE);
+				spin_unlock(&inode->i_lock);
+			}
 			return err;
+		}
 	}
 	return 0;
 out:
@@ -624,6 +630,26 @@ static int __do_unlink(struct inode *dir, struct inode *inode,
 	return err;
 }
 
+/*
+ * The directory entry has been removed and only the dirsync checkpoint failed.
+ * The VFS takes the error to mean that nothing happened and skips S_DEAD,
+ * shrink_dcache_parent(), dont_mount(), detach_mounts() and d_delete(), so
+ * mark a removed directory S_DEAD and invalidate the dentry here.
+ */
+static void f2fs_drop_removed_dentry(struct dentry *dentry)
+{
+	struct inode *inode = d_inode(dentry);
+
+	if (!inode)
+		return;
+
+	/* don't allow new entries in a removed directory, as VFS does */
+	if (S_ISDIR(inode->i_mode))
+		inode->i_flags |= S_DEAD;
+	dont_mount(dentry);
+	d_invalidate(dentry);
+}
+
 static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 {
 	int err;
@@ -642,8 +668,11 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 	if (IS_ENABLED(CONFIG_UNICODE) && IS_CASEFOLDED(dir))
 		d_invalidate(dentry);
 
-	if (IS_DIRSYNC(dir))
+	if (IS_DIRSYNC(dir)) {
 		err = f2fs_sync_fs(F2FS_I_SB(dir)->sb, 1);
+		if (err)
+			f2fs_drop_removed_dentry(dentry);
+	}
 out:
 	trace_f2fs_unlink_exit(d_inode(dentry), err);
 	return err;
@@ -1154,8 +1183,11 @@ static int f2fs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 
 	if (IS_DIRSYNC(old_dir) || IS_DIRSYNC(new_dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			f2fs_drop_removed_dentry(new_dentry);
+			d_move(old_dentry, new_dentry);
 			return err;
+		}
 	}
 
 	f2fs_update_time(sbi, REQ_TIME);
@@ -1326,8 +1358,10 @@ static int f2fs_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 
 	if (IS_DIRSYNC(old_dir) || IS_DIRSYNC(new_dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			d_exchange(old_dentry, new_dentry);
 			return err;
+		}
 	}
 
 	f2fs_update_time(sbi, REQ_TIME);
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
