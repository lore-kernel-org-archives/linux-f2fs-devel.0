Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7DE606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 11:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bpXkfHUJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IvsGTGHe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dhbaAS2y;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbN8rNEs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kBimqaQYkRiDJF5yc1XhItdx7Uf7LCiKs8g4JnaS7vQ=; b=bpXkfHUJpHJduohAzFzefYyDF9
	r+pberejlAk72f53PyotMGPbZKOmo7GTehS2pXbMdCO+qW+mv8Uwq6EsSKVmeT5rNtEf1WcOnwjR1
	PxvmmbRRbCCX8XhqwtvEyM0vwxDc22u9jjZfVDvJ/vAvP2qEm3iJiTrAEjGn8RlaxXIY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjE8G-000000005Jg-30sX;
	Thu, 31 Dec 2026 11:15:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xjE81-000000005JR-1mQ2
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 11:15:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GjkuhMr0K50zH9PovcihkHw/QJFP9ZzZWbzNKbV/lxs=; b=IvsGTGHeX48TWqSSQ+cvcEH3Hu
 ezHsADviqZvohP8ToD4Wq5njp7oDRcH/aAH1AIVTKGRxpbjaeeQkbKa0uJ2ctwTxTxAr+qNaZGrut
 o7uY7u4YM6S51WRrZmRV8LKrEeGRCWZ1sL5o5ejFo0dJPQqF6cpjL6zwgBViL921AnM4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GjkuhMr0K50zH9PovcihkHw/QJFP9ZzZWbzNKbV/lxs=; b=dhbaAS2yoovrbQ2AqTRtnpYgHo
 cnQ6+4k81nP4c4cDHFOVHRw9QLcIFdP31lfDf2kqfgkJWTNjw4tSgBOA+eS1W5wtZaNP4sZLANC/d
 zqfxtUoIZ92AVuxIi7X1Ug5q9eptxugVjiOKXqAdyz7bxRMMoV+7uzP60tUKpYNTcmd4=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xjE80-0000000050B-3sS2
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 11:15:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3D4A4609FA
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 11:15:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10D321F000DA;
 Thu, 31 Dec 2026 11:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798715723;
 bh=GjkuhMr0K50zH9PovcihkHw/QJFP9ZzZWbzNKbV/lxs=;
 h=From:To:Cc:Subject:Date;
 b=FbN8rNEszvbwXqH8Kx/FEtZHoME92bV94eG32I4XsXCYzywpSmM5L782zJ2Ue2XWl
 mi9/HnoiP5XB3drz04o4NxH7oWr0Gl8C1f7ZGoT9+6/VPY8qm1AvGxQEFg692pRxoI
 phmO+DeoejEOIKp714TF8wIUbW+YRcnf0Ks5LXsvfJGeaBBO3B/1QWt1C4qkVoo02M
 BNklja1fz2Lly49sLyLwtSjU/H6clgZ5I86v25hgPyFSjcytawS8qyUdvxztV0CzmK
 ENvL79UB8vNqKlE/dUolod0cjHBEUiMj8tehpsvYozWm1L3Uh8EMy0jhk1yRHb3PKm
 e4G1SuoR2DOqg==
To: jaegeuk@kernel.org
Date: Thu, 31 Dec 2026 11:15:14 +0000
Message-ID: <20261231111513.2257101-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjE80-0000000050B-3sS2
Subject: [f2fs-dev] [PATCH] f2fs: fix to initialize dquots before converting
 inline dir in rename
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

f2fs_rename() converts the inline dentry of old_dir w/
f2fs_try_convert_inline_dir() before it calls f2fs_dquot_initialize()
for old_dir, new_dir and new_inode.

The conversion allocates a dentry block for old_dir. If dquots of
old_dir were not attached yet, e.g. the dir was evicted and looked up
again, dquot_alloc_block() only updates i_blocks and charges no quota,
so the quota usage of the dir's owner is one block less than it should
be, then fsck.f2fs reports:

[QUOTA WARNING] Usage inconsistent for ID 320062:actual (4096, 1) != expected (0, 1)

- echo 3 > /proc/sys/vm/drop_caches
: old_dir is evicted, its dquots are released
- rename(old_dir/a, old_dir/<200-char name>)
 - f2fs_lookup
  - f2fs_iget(old_dir)
  : old_dir is read again, i_dquot[] are all NULL
 - vfs_rename
  - f2fs_rename2
   - f2fs_rename
    - f2fs_try_convert_inline_dir(old_dir)
    : no room for the new name in the inline dentry
     - f2fs_move_inline_dirents
      - f2fs_reserve_block
       - f2fs_reserve_new_blocks
        - inc_valid_block_count
         - dquot_reserve_block
          - __dquot_alloc_space
          : no dquot attached, only i_blocks is updated
    - f2fs_dquot_initialize(old_dir)
    : too late, the dentry block is not charged to the owner

Let's initialize dquots of old_dir, new_dir and new_inode before
converting the inline dir.

Fixes: b06af2aff28b ("f2fs: convert inline_dir early before starting rename")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/namei.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 4a8170c7572b..be81dc8c15f8 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -1023,6 +1023,20 @@ static int f2fs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			F2FS_I(old_inode)->i_projid)))
 		return -EXDEV;
 
+	err = f2fs_dquot_initialize(old_dir);
+	if (err)
+		return err;
+
+	err = f2fs_dquot_initialize(new_dir);
+	if (err)
+		return err;
+
+	if (new_inode) {
+		err = f2fs_dquot_initialize(new_inode);
+		if (err)
+			return err;
+	}
+
 	/*
 	 * If new_inode is null, the below renaming flow will
 	 * add a link in old_dir which can convert inline_dir.
@@ -1051,20 +1065,6 @@ static int f2fs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			return err;
 	}
 
-	err = f2fs_dquot_initialize(old_dir);
-	if (err)
-		goto out;
-
-	err = f2fs_dquot_initialize(new_dir);
-	if (err)
-		goto out;
-
-	if (new_inode) {
-		err = f2fs_dquot_initialize(new_inode);
-		if (err)
-			goto out;
-	}
-
 	err = -ENOENT;
 	old_entry = f2fs_find_entry(old_dir, &old_dentry->d_name, &old_block);
 	if (!old_entry) {
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
