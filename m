Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3F7606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cWm/OohR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lwNKB0S9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=D1bzgoRD;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFXXaFia
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kr8NDwsidVoQ93dl6XFCUuATDSK4UUAyZMWAudpwlhA=; b=cWm/OohRxDxKWfyJDoOQWpSrL6
	hj5KXCikHVV7fWLPdt3dXyogCtbzY55yyccNcaNIam6rlvszeaYjU3uX7EvpZ1W9q5XZKBkLUgwuY
	O1lygdC92D6DZS/sMz/nnWjbIbtXcKRDg2oOLUkosP0ZQ/CKBQR4nrjzUn+55jMtfZ00=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe9jo-000000000GM-38nv;
	Thu, 17 Dec 2026 11:33:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xe9jn-000000000GG-3f22
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 11:33:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4IqKiCa0bHbYTc0jZkGrsrWB/f5wmBoCUQTxVpf6ppA=; b=lwNKB0S9c9ppLWYHuHgeUbGKvU
 AT4m1XgxtpzcI2VTqC82K0IMJKm7oB8xp0uB0U5hzj15y3n81/2G6jBhScUM+VS9eECrdqac2uJc0
 AHyqwop2epp5q+OtI7JKl6FzinNGLr3oWKpwucg7PwiFR588C6Onr+aTiBWF/vlCVkmw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4IqKiCa0bHbYTc0jZkGrsrWB/f5wmBoCUQTxVpf6ppA=; b=D1bzgoRDa1TOM/B6dVNFR+jXJX
 x2KNEKkJWBGQzD7xhRkASSnGc5V0mzglvfByrW2pCRY8L4UVKH+MJCzAduyoC8CeRuA8m/zBCcBBB
 9wQlRArG38PzMkS1P4sgk8aXqgMYIGxE/pDpRRU9cyEcEUaFm2g4C34VIcoW2D7IAuXw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe9jm-000000006d7-1Ka3
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 11:33:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9FB7C61360;
 Thu, 17 Dec 2026 11:33:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CAEE1F00936;
 Thu, 17 Dec 2026 11:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797507204;
 bh=4IqKiCa0bHbYTc0jZkGrsrWB/f5wmBoCUQTxVpf6ppA=;
 h=From:To:Cc:Subject:Date;
 b=JFXXaFiaKCBlcuufBoM5fraMtrgKIdAGNxqRZ35Ns8zyP25TIXDCnFGdxwfHRi3wo
 NKQpkDP+GjXORb60JuazyzklaJ+pGBh0o1ovQrJRcTzz8RUeCBFJRUTIoWzNbifQ5+
 9aA6nbz8XUchiBld0qKarExSZSrcZ7pKjyOipDVKSnYlKECWk2Vco6GEFOMrrHS4YM
 JIcmw53KbtNXDAAJQK7zXfpx2sBqj15H0ZTfydn51aV0ovum5v3wjDF8d4FjDpB8un
 vvacOPelH2s3xgP3NVZClKW3XOWPVr3FwgQ1QMuJ1hhcZMXb4FGa0BmlWdqssqjyte
 YzvgfnIelPbeA==
To: jaegeuk@kernel.org
Date: Thu, 17 Dec 2026 11:33:19 +0000
Message-ID: <20261217113318.3637829-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xe9jm-000000006d7-1Ka3
Subject: [f2fs-dev] [PATCH] f2fs: fix to drop stale dentries when dirsync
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
f2fs_sync_fs()"), unlink, rmdir and rename on a dirsync directory return
the checkpoint error after the directory has been changed. The VFS takes
an error to mean that nothing happened, and skips d_delete(), d_move(),
d_exchange() and S_DEAD, so the dcache no longer matches the directory:
e.g. a failed rename() leaves new_dentry pointing to the overwritten inode
whose link count has already been dropped, and a removed directory can
still get new entries via its cwd/fd.

Keep returning the error, since the caller asked for a durable change and
it is not, but unhash the dentries that no longer match the directory, as
commit d33f89b34aa3 ("f2fs: invalidate dentry cache on failed whiteout
creation") does for the whiteout error path, so that the next lookup
rebuilds them from the directory. Use d_drop() rather than d_invalidate()
so that submounts below a renamed directory survive, and mark a removed
directory S_DEAD as vfs_rmdir() and vfs_rename() would do.

The create family doesn't need this: the dentry has been instantiated
already, and the VFS doesn't undo that on error.

Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
Cc: stable@vger.kernel.org
Reported-by: Hengyu Liang <hengyul@cs.unc.edu>
Closes: https://lore.kernel.org/linux-f2fs-devel/20261030091524.292463-1-hengyul@cs.unc.edu
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/namei.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index aaf5d988e08d..a853ffdeebdf 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -624,6 +624,22 @@ static int __do_unlink(struct inode *dir, struct inode *inode,
 	return err;
 }
 
+/*
+ * The directory has been changed and only the dirsync checkpoint failed.
+ * The VFS takes the error to mean that nothing happened and skips d_move(),
+ * d_exchange(), d_delete() and S_DEAD, so unhash the dentries that no longer
+ * match the directory and let the next lookup rebuild them from it.
+ */
+static void f2fs_drop_stale_dentry(struct dentry *dentry, bool removed)
+{
+	struct inode *inode = d_inode(dentry);
+
+	/* don't allow new entries in a removed directory, as VFS does */
+	if (removed && inode && S_ISDIR(inode->i_mode))
+		inode->i_flags |= S_DEAD;
+	d_drop(dentry);
+}
+
 static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 {
 	int err;
@@ -642,8 +658,11 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 	if (IS_ENABLED(CONFIG_UNICODE) && IS_CASEFOLDED(dir))
 		d_invalidate(dentry);
 
-	if (IS_DIRSYNC(dir))
+	if (IS_DIRSYNC(dir)) {
 		err = f2fs_sync_fs(F2FS_I_SB(dir)->sb, 1);
+		if (err)
+			f2fs_drop_stale_dentry(dentry, true);
+	}
 out:
 	trace_f2fs_unlink_exit(d_inode(dentry), err);
 	return err;
@@ -1152,8 +1171,11 @@ static int f2fs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 
 	if (IS_DIRSYNC(old_dir) || IS_DIRSYNC(new_dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			f2fs_drop_stale_dentry(old_dentry, false);
+			f2fs_drop_stale_dentry(new_dentry, true);
 			return err;
+		}
 	}
 
 	f2fs_update_time(sbi, REQ_TIME);
@@ -1324,8 +1346,11 @@ static int f2fs_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 
 	if (IS_DIRSYNC(old_dir) || IS_DIRSYNC(new_dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			f2fs_drop_stale_dentry(old_dentry, false);
+			f2fs_drop_stale_dentry(new_dentry, false);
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
