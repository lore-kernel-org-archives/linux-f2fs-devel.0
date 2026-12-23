Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE09606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=H64YgmXt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Wo0cWNFN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TYGhWyq/;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw2i+U/F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z5Y5hQNZ+Km6mmR9Z93XjXt4eWDuMZFmmNIAQ5u7pho=; b=H64YgmXtCGSKeBPUekXtqiTtaf
	NZ5jbs1YcfLjyoIK7QhOkvFPtpUfJT8/p476rKcsUf475V0X2i/vwmSTAnBaQvUKIT+nyybaZnfp4
	kGAZCAS0srFXFodF4GL7ba4oyT7eGIdDBv4/q57WpQ/azZt1zOdfTYz0E8AFUXj8obk8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgJnP-000000006V3-0yJI;
	Wed, 23 Dec 2026 10:42:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgJnO-000000006Uw-1Bb1
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Rp7YsNULgJTkH6dTQbtMZ+x6BkHnntv7zQyNBFGsOGA=; b=Wo0cWNFNLm/lPlCT8nlU1ZnM4z
 V1amZ4wpFj3REgMVUgsC60RHh3qXhAwvLzq8Q+phQC2JcG/I4jfoQ/D+/o2H3aIcBsHEWoRyBtcRC
 BycsBpeCbUEOb4MBBcDgF+W3nX255DuEJ5UuUvlc+bbnbidMuWWidHpiiatqCk6aTMUk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Rp7YsNULgJTkH6dTQbtMZ+x6BkHnntv7zQyNBFGsOGA=; b=TYGhWyq/H2zKzN+GVioRFOModb
 iwSZr4L8+feoSjxdLFiThazh3ZkivVyH8/OSP+XiixzsDPmpee+dHhgM1awthngBv0jjE90xOZsCw
 9me+YjJrlLGhDmKt2rJqbQ6CKbmriI/knPmBsP9mahvOta8iJgHlUn4zxBERuPif2Mig=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgJnL-000000000P5-23Qw
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3479144E1D;
 Wed, 23 Dec 2026 10:42:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3AF61F000DD;
 Wed, 23 Dec 2026 10:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798022522;
 bh=Rp7YsNULgJTkH6dTQbtMZ+x6BkHnntv7zQyNBFGsOGA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Pw2i+U/Fl1ly3ukR7yPJgsHXGKLP08Z+1SAFev/2yayFdcqe5pzdAt040LhxHzRIz
 MD/HuTjKHx8dVNTpzTtKujuYQ2nvjxSxDtiT2zWNnmTcnF/0jCuBhGN+bwk043qFrF
 IW4Xfo38HYH7/074OdNbg8BJa9xjJ6/oOfxW0S0eFcq80tYINOraxQjteEwCXdzqG1
 HRHUzK1qIyRy2C+QTB5V5DbfF6dCa9d1eKAKCZNR26B+vJBtMxPqzFz4hFrx32QtqD
 vpmR4V59cVUq4jPI3xcXtG7TGETIA7AmbCo7appD7Dxy/Cp5/mRsjudPfQHFpV3yTO
 LPL2hperOaX5g==
To: jaegeuk@kernel.org
Date: Wed, 23 Dec 2026 18:41:41 +0800
Message-ID: <20261223104141.1472321-6-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223104141.1472321-1-chao@kernel.org>
References: <20261223104141.1472321-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xgJnL-000000000P5-23Qw
Subject: [f2fs-dev] [PATCH 6/6] f2fs: fix to deny write access on quota file
 during quota_on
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Fix this by denying userspace write access on that external quota inode
via i_writecount in f2fs_quota_on() before converting inline data,
flushing dirty pages, and enabling quota (returning -ETXTBSY if any writer
already holds that quota file open or mapped for write; other files are
unaffected), and releasing it only after F2FS_QUOTA_DEFAULT_FL (which
includes S_IMMUTABLE) is set or dquot_quota_on() has cleaned up S_NOQUOTA
on error:

Thread A (quota_on on quota_file)      Thread B (write on same quota_file)
- f2fs_quota_on(quota_file)
 - atomic_dec_unless_positive          (i_writecount: 0 -> -1)
 - filemap_fdatawrite / fdatawait      (flush dirty pages, S_NOQUOTA=0)
                                       - open(quota_file, O_RDWR)
                                        - get_write_access
                                         : i_writecount < 0 -> -ETXTBSY
 - dquot_quota_on                      (set S_NOQUOTA; or clear on error)
 - set F2FS_QUOTA_DEFAULT_FL           (set S_IMMUTABLE)
 - atomic_inc(&i_writecount)           (i_writecount: -1 -> 0)
                                       - open(quota_file, O_RDWR)
                                        : S_IMMUTABLE -> -EPERM

Fixes: 2c8a4a282334 ("f2fs: expose quota information in debugfs")
Reported-by: syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=467d56faa7809a907f05
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/super.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c50ad1c7a777..05b73d9d31b5 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3598,27 +3598,39 @@ static int f2fs_quota_on(struct super_block *sb, int type, int format_id,
 
 	inode = d_inode(path->dentry);
 
+	/*
+	 * Deny write access before flushing dirty pages and toggling
+	 * S_NOQUOTA so concurrent writers cannot dirty the quota file
+	 * across the transition and corrupt F2FS_DIRTY_QDATA.
+	 */
+	if (!atomic_dec_unless_positive(&inode->i_writecount)) {
+		err = -ETXTBSY;
+		goto out;
+	}
+
 	err = f2fs_quota_convert_inline(inode);
 	if (err)
-		goto out;
+		goto out_allow;
 
 	err = filemap_fdatawrite(inode->i_mapping);
 	if (err)
-		goto out;
+		goto out_allow;
 
 	err = filemap_fdatawait(inode->i_mapping);
 	if (err)
-		goto out;
+		goto out_allow;
 
 	err = dquot_quota_on(sb, type, format_id, path);
 	if (err)
-		goto out;
+		goto out_allow;
 
 	inode_lock(inode);
 	F2FS_I(inode)->i_flags |= F2FS_QUOTA_DEFAULT_FL;
 	f2fs_set_inode_flags(inode);
 	inode_unlock(inode);
 	f2fs_mark_inode_dirty_sync(inode, false);
+out_allow:
+	atomic_inc(&inode->i_writecount);
 out:
 	F2FS_SB(sb)->umount_lock_holder = NULL;
 	return err;
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
