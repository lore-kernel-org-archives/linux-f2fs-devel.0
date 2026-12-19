Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65973606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 19 Dec 2026 23:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F4JHgLJe;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MOtiCmFX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ANfgPFef;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YB6VDql0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZF0OtbtK4d5WNi3zjvbuiwmodMfz+V1VoPFYcj7UxPE=; b=F4JHgLJeiGJGwOdiR5JqJfPBP4
	4xOrgWwrKWFa6DNEvt3jE5L8u6TS/n8BcnraEmClHQs5VZMcQC/fjFGhfpw1yqhi2Tqn88fBzZMwR
	ojYWPARZ4l+DTRyvqVHlh1fJYZXMhB1YSGRgx/Dv30J8ulxMZBKEMzBkTWQ6jyqRsTww=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xf4CX-000000007rC-2RMN;
	Sat, 19 Dec 2026 23:50:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashal@kernel.org>) id 1xf4CV-000000007r3-2K1f
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 23:50:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=P+rXhB2z5zoBp3EjgH1ivt+uJ0S7qwjHxhbkakUZzX4=; b=MOtiCmFXoP9vuKk29/p4CPnsxh
 VSXQcCpDg6GuFxNnz9IUCCRzbz6sginv5cdXosXpyut6RN/Akj+DvZrnk2K6z4HgRm0/1JULgrR0I
 KTbdLa1baLzTkO9oHPHPZLo5sKUd72qrhmAA0bI2csGFTKeWyw8IrK92RbDX3ZKqUKNQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=P+rXhB2z5zoBp3EjgH1ivt+uJ0S7qwjHxhbkakUZzX4=; b=ANfgPFefV4E8/dhuioizFazEDD
 udWjqm1u8OvrAluwb+2OESUCGvddnlIMwE/sTbFQSpQqRC91mS3bU57/AaPOYzw0JqzSapALF4ePM
 IRTB/pHircsg11KGqFdGfaHzEq9evmYdlgkuvpnC/BW904RtUmwVeeLfY/7wgG/INuo0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xf4CV-000000001xm-0Hkp
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 23:50:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A939F44226
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 23:50:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A5BD1F000D9;
 Sat, 19 Dec 2026 23:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797724249;
 bh=P+rXhB2z5zoBp3EjgH1ivt+uJ0S7qwjHxhbkakUZzX4=;
 h=From:To:Cc:Subject:Date;
 b=YB6VDql0hjPyw1TSetD6DP8wmbECELogIIi83ikf1ZPyFodR3LwajiNPfrNYfz9Ws
 tnyoB2hq/x+84pyJhyHFgwnfp/eFlIK1PAiBvCkENfMrL1IUNTB0/fIkVWB6dsI3gl
 TVDTuSH/bvKo00mObI1RNk5vnk+v6c0tCgIkB1VTT23bFgLm+sUK1H9Dk2ZvLq55v5
 pfZwPfJVotlZRT0lDiF7+ndtj1f+6lREhOz/mCS5BwsJLThnqObCOOxIwm9+qToT2w
 0J2DJfYxyH90RQpdwZHpc04BvLR9Pt+dCWfKs0xivkpfI4k/pOuk0qngFcyfpC/PV0
 G7wzj4jjkdViw==
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Sat, 19 Dec 2026 18:50:48 -0500
Message-ID: <20261219235048.3712684-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xf4CV-000000001xm-0Hkp
Subject: [f2fs-dev] [PATCH] f2fs: quota: don't lock the quota file in sync
 for journalled quota
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Sasha Levin via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Sasha Levin <sashal@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With journalled quota in external files (usrjquota= and similar, no
quota_ino), the checkpoint holds gc_lock and cp_global_sem and takes the
quota file's i_rwsem in f2fs_do_quota_sync(). Writes, fallocate, setattr
and F2FS_IOC_COMMIT_ATOMIC_WRITE hold a file's i_rwsem and can then take
gc_lock or wait for a checkpoint. Root can issue that ioctl on the quota
file through a writable descriptor opened before quotaon; if its fsync
needs a checkpoint while quota is dirty, the checkpoint waits for its
own caller and the filesystem hangs. All regular files share the lock
class, so a plain write by an ordinary user on a nearly full filesystem
makes lockdep report the inversion and turn itself off:

  WARNING: possible circular locking dependency detected
  dd/1184 is trying to acquire lock:
  (&sbi->gc_lock){+.+.}-{4:4}, at: f2fs_down_write_trace+0x29/0x1d0
  but task is already holding lock:
  (&sb->s_type->i_mutex_key#16){+.+.}-{4:4}, at: f2fs_file_write_iter+0x20b/0x21a0
  Chain exists of:
    &sbi->gc_lock --> &sbi->cp_global_sem_key --> &sb->s_type->i_mutex_key#16

The lock is there for truncate_inode_pages(), which the journalled case
skips, and f2fs_quota_write() does not take it. Take it only for
non-journalled quota, as before the commit below; the lock order stays
as that commit set it. quota_ino is journalled and is not affected.

Found with slockdep.

Fixes: 9de71ede81e6 ("f2fs: quota: fix potential deadlock")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
This is on the f2fs dev branch (7b9e3243d8c3); it also applies to mainline.

 fs/f2fs/super.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c8ed294ed74ce..8b4f462d2702f 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3520,6 +3520,7 @@ int f2fs_do_quota_sync(struct super_block *sb, int type)
 {
 	struct f2fs_sb_info *sbi = F2FS_SB(sb);
 	struct quota_info *dqopt = sb_dqopt(sb);
+	bool lock_inode = !is_journalled_quota(sbi);
 	int cnt;
 	int ret = 0;
 
@@ -3536,7 +3537,7 @@ int f2fs_do_quota_sync(struct super_block *sb, int type)
 		if (!sb_has_quota_active(sb, cnt))
 			continue;
 
-		if (!f2fs_sb_has_quota_ino(sbi))
+		if (lock_inode)
 			inode_lock(dqopt->files[cnt]);
 
 		/*
@@ -3556,7 +3557,7 @@ int f2fs_do_quota_sync(struct super_block *sb, int type)
 		f2fs_up_read(&sbi->quota_sem);
 		f2fs_unlock_op(sbi, &lc);
 
-		if (!f2fs_sb_has_quota_ino(sbi))
+		if (lock_inode)
 			inode_unlock(dqopt->files[cnt]);
 
 		if (ret)
-- 
2.53.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
