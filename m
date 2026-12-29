Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F16606A335
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Sspverm6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ee95EmOo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RplG8W8F;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEDC2ABi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P2Da6JQZuR5CNZnDuiLp/dcqvoV5ys2NncJq2OpJFac=; b=Sspverm6c5nGULoK4UKQZvgfZw
	qPP2MpKsZA71eTqdACpRyq8U3+CIIMvk/XPMn4jNt97HQidM9B+EcsE4XNuEgGX1Oy5ltcP7J4uGv
	MqLSm9z16CXWmLNLVw+xNNFRrupbeIlUxk2Iedr8j58p7aoNnCiVrfAl3mYa0uOtotBE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiN0C-000000007OK-1eyS;
	Tue, 29 Dec 2026 02:31:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xiN0A-000000007O4-3DXp
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 02:31:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yn3jC1Dq2yv1+dEUzGJuc2tEuqjJIaSKv0zSjCkSX2s=; b=ee95EmOoetog06hrUx7bOkxSRO
 8d/5XYjsoVT/nsD12iZeGw26L2uvBjZtPFUczyjJm8PJ8VfWKbfMu6hbQRkevHquvSdsg3O8slNOD
 5xIZLnMEFd50rtbRwJxdgUU3SvGYFS7oMmks39oWVb9T2EfAQIrc7Gew3B/b7SiVvrP0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yn3jC1Dq2yv1+dEUzGJuc2tEuqjJIaSKv0zSjCkSX2s=; b=RplG8W8F+dGt51Jd1e+OJhhp4V
 5HgkCq0pzRYWPR1psp1FdZxcZ+AoTPRLxYyYxMcwWcOH08kzO2iO5XKY+t/LqpkL2rnHC5I7ksCp3
 fbtr9m7QJW+/IfX5zpGZ2gxXH0p+mQVV5PP9xbGRfo2SuJeIaXsrRfFe7qZ2bBOTgt9M=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiN0A-000000002uv-0XgA
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 02:31:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE4AA4170E;
 Tue, 29 Dec 2026 02:31:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37971F00ACA;
 Tue, 29 Dec 2026 02:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798511504;
 bh=yn3jC1Dq2yv1+dEUzGJuc2tEuqjJIaSKv0zSjCkSX2s=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=eEDC2ABikqviiHvVqO1ichdrzlmyctqFIUu8Fw/3PToWRqDbVztGnFywe0t61K6PH
 T3ROt4nLVToVQB7XeEqqBuoeGIqZ+t36PV13j5WNIK8al6sOgvnywxXGB/NXecgj6n
 s378WnrFHFdaJbQCoi3Eh7M5yhJ7bvlRXRFbdaE8FibdI0PtoMmOCuEVWqvp4Sp1wd
 G7SLDHn3tL8Ufeo1hVyrtPqHGNwQCeZ893mD6PPO8Diyqx8SESyR490gCobG+Uoafb
 CJpVfNeD0ZVVcjo1ZyHeiGR31Mk6x8uMTstzhAqQibto/R+nMYFmEgw9layf7B3ilh
 KHEz289Eu90fQ==
To: jaegeuk@kernel.org
Date: Tue, 29 Dec 2026 02:31:37 +0000
Message-ID: <20261229023131.2696015-12-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229023131.2696015-7-chao@kernel.org>
References: <20261229023131.2696015-7-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiN0A-000000002uv-0XgA
Subject: [f2fs-dev] [PATCH v2 6/6] f2fs: fix to deny write access on quota
 file during quota_on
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
Cc: syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com,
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

syzbot reported a reference count leak and kernel BUG in f2fs_put_super()
during unmount:

  F2FS-fs (loop3): detect filesystem reference count leak during umount, type: 2, count: -1, err: -5, cp_err: 1
  kernel BUG at fs/f2fs/super.c:2084!

F2FS_DIRTY_QDATA (type 2) is incremented in inode_add_dirty_blocks() and
decremented in inode_sub_dirty_blocks() conditionally on IS_NOQUOTA(inode)
(S_NOQUOTA). This issue is a race between quotactl(Q_QUOTAON) and a
concurrent userspace write on the same external quota file (other files
are unaffected, and hidden quota sysfiles are not exposed to userspace).

f2fs_quota_on() flushes dirty pages via filemap_fdatawrite()/fdatawait()
and calls dquot_quota_on() without preventing concurrent userspace writes
to that external quota file across the S_NOQUOTA transition:

Thread A (quota_on on quota_file)      Thread B (write on same quota_file)
- f2fs_quota_on(quota_file)
 - filemap_fdatawrite
 - filemap_fdatawait
                                       - vfs_write / page_mkwrite
                                        - f2fs_dirty_data_folio
                                         - inode_add_dirty_blocks
                                          : S_NOQUOTA is not set yet
                                          : F2FS_DIRTY_DATA += 1
 - dquot_quota_on
  - dquot_load_quota_inode
   - vfs_setup_quota_inode             (set S_NOQUOTA)
   - dquot_load_quota_sb
    - sync_filesystem
     - f2fs_write_cache_pages
      - inode_sub_dirty_blocks
       : IS_NOQUOTA(inode) is now true
       : F2FS_DIRTY_QDATA -= 1         (drifts to -1)
- umount
 - f2fs_put_super
  : F2FS_DIRTY_QDATA == -1 -> kernel BUG!

Conversely, if a concurrent write on the same external quota file dirties
a folio after S_NOQUOTA is set and sync_filesystem() completes (or when
dquot_load_quota_sb() fails before flushing), before
vfs_cleanup_quota_inode() clears S_NOQUOTA on an error path, it increments
F2FS_DIRTY_QDATA and fails to decrement it when cleaned afterwards,
driving F2FS_DIRTY_QDATA positive:

Thread A (quota_on on quota_file)      Thread B (write on same quota_file)
- f2fs_quota_on(quota_file)
 - dquot_quota_on
  - dquot_load_quota_inode
   - vfs_setup_quota_inode             (set S_NOQUOTA)
   - dquot_load_quota_sb
    - sync_filesystem
                                       - vfs_write / page_mkwrite
                                        - f2fs_dirty_data_folio
                                         - inode_add_dirty_blocks
                                          : IS_NOQUOTA(inode) is true
                                          : F2FS_DIRTY_QDATA += 1
    - check_quota_file                 (returns -EINVAL)
   - vfs_cleanup_quota_inode           (clear S_NOQUOTA)
                                       - writeback / evict
                                        - inode_sub_dirty_blocks
                                         : IS_NOQUOTA(inode) is false
                                         : F2FS_DIRTY_QDATA stays +1

F2FS_QUOTA_DEFAULT_FL, which includes the immutable flag, is only set after
quota is on. Fix this by setting it before flushing dirty pages, and restore
it if quota_on fails. Still set it once quota is on, as it may be cleared by
chattr before S_NOQUOTA is set.

Also let quota_on fail w/ -ETXTBSY if the file is opened for write already.
If an open which has passed the immutable check in may_open() increases
i_writecount after that, its write() and truncate() will still fail w/ -EPERM,
as they check the immutable flag under inode_lock.

Fixes: 2c8a4a282334 ("f2fs: expose quota information in debugfs")
Reported-by: syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=467d56faa7809a907f05
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- set immutable flag before flushing dirty pages instead of changing
  i_writecount, and restore it if quota_on fails.

 fs/f2fs/super.c | 57 ++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 45 insertions(+), 12 deletions(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 30f5043ba741..bce0de2726ce 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3575,10 +3575,21 @@ static int f2fs_quota_sync(struct super_block *sb, int type)
 	return ret;
 }
 
+static void f2fs_update_quota_file_flags(struct inode *inode,
+					 unsigned int flags)
+{
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+
+	fi->i_flags = (fi->i_flags & ~F2FS_QUOTA_DEFAULT_FL) | flags;
+	f2fs_set_inode_flags(inode);
+	f2fs_mark_inode_dirty_sync(inode, false);
+}
+
 static int f2fs_quota_on(struct super_block *sb, int type, int format_id,
 							const struct path *path)
 {
 	struct inode *inode;
+	unsigned int old_flags;
 	int err = 0;
 
 	/* if quota sysfile exists, deny enabling quota with specific file */
@@ -3598,27 +3609,51 @@ static int f2fs_quota_on(struct super_block *sb, int type, int format_id,
 
 	inode = d_inode(path->dentry);
 
+	/*
+	 * Make the file immutable before flushing dirty pages, so that no one can
+	 * dirty it while S_NOQUOTA is being changed.
+	 */
+	inode_lock(inode);
+
+	/* do not disturb existing writer, e.g. mmap write gets SIGBUS */
+	if (atomic_read(&inode->i_writecount)) {
+		inode_unlock(inode);
+		err = -ETXTBSY;
+		goto out;
+	}
+
+	old_flags = F2FS_I(inode)->i_flags & F2FS_QUOTA_DEFAULT_FL;
+	f2fs_update_quota_file_flags(inode, F2FS_QUOTA_DEFAULT_FL);
+
+	/* either we see the racing writer, or it sees the immutable flag */
+	smp_mb();
+	if (atomic_read(&inode->i_writecount)) {
+		f2fs_update_quota_file_flags(inode, old_flags);
+		inode_unlock(inode);
+		err = -ETXTBSY;
+		goto out;
+	}
+	inode_unlock(inode);
+
 	err = f2fs_quota_convert_inline(inode);
 	if (err)
-		goto out;
+		goto out_restore;
 
 	err = filemap_fdatawrite(inode->i_mapping);
 	if (err)
-		goto out;
+		goto out_restore;
 
 	err = filemap_fdatawait(inode->i_mapping);
 	if (err)
-		goto out;
+		goto out_restore;
 
 	err = dquot_quota_on(sb, type, format_id, path);
-	if (err)
-		goto out;
-
+out_restore:
+	/* it may be changed by chattr before S_NOQUOTA is set */
 	inode_lock(inode);
-	F2FS_I(inode)->i_flags |= F2FS_QUOTA_DEFAULT_FL;
-	f2fs_set_inode_flags(inode);
+	f2fs_update_quota_file_flags(inode, err ? old_flags :
+						F2FS_QUOTA_DEFAULT_FL);
 	inode_unlock(inode);
-	f2fs_mark_inode_dirty_sync(inode, false);
 out:
 	F2FS_SB(sb)->umount_lock_holder = NULL;
 	return err;
@@ -3641,10 +3676,8 @@ static int __f2fs_quota_off(struct super_block *sb, int type)
 		goto out_put;
 
 	inode_lock(inode);
-	F2FS_I(inode)->i_flags &= ~F2FS_QUOTA_DEFAULT_FL;
-	f2fs_set_inode_flags(inode);
+	f2fs_update_quota_file_flags(inode, 0);
 	inode_unlock(inode);
-	f2fs_mark_inode_dirty_sync(inode, false);
 out_put:
 	iput(inode);
 	return err;
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
