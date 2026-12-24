Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B1F606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dpCTEnVd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WzHEubyO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Pjs9pT8s;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqfZ6ZIT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y7k+bntU9MxmZk8fVMLk+XC14QVbUA3GUh4qV95YQNU=; b=dpCTEnVdCOqxlU5cugyMo+rx83
	kgA5GyDDW343eg9paAL1inwqcjxUVaGtLx+tW+v8ndLuXB6hET3NR1muFSO//aaI5YhHtiU6wDfzK
	7ZPYKrjP7cOnEWgGSRo2bVkiWNx9tIPU5AQRWDot3lxNVzUK41WMsqVQ37ujGSp6u4rQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xggNh-000000006yW-0Axb;
	Thu, 24 Dec 2026 10:49:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xggNJ-000000006y6-1fDL
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Reply-To:Cc:To:
 In-Reply-To:References:Message-Id:Content-Type:MIME-Version:Subject:Date:From
 :Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DbLei7nJRRZ/oVO4z032UMeJrx+9UcOpM431ZxMit8I=; b=WzHEubyOI1G/cn7H8qOhNmkx1g
 IK4/3dU1tbNtnjQwBSgvi7xOcUfdW2TSnI+qORa/KNVchau4y2yBn8Oe+soXgsN8/W7H1Ag19w8jE
 r8nNTE54Hejjd/I8UKQtBDgNAHw+eWjqmpZNX1sibUIg1DE9ttIbCTM3BrNtGqx7pZxo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Reply-To:Cc:To:In-Reply-To:References:
 Message-Id:Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DbLei7nJRRZ/oVO4z032UMeJrx+9UcOpM431ZxMit8I=; b=Pjs9pT8sBeQVVVTZIQ1ZbdeGlr
 3WWwgJBV4Y2ryOUVJdkj+xdfHYvSYGNyhuyxmRN2XbiO/AighBFuAFWs/RiPVzR9mHScOMFWi0rd2
 YeV9luyuQb/OVvwJtcA+EXKp0dPzC1c6CKtkHfOceLh3dIwKg2P2HPyuzJPEZjj7Csxw=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xggNG-000000006Yf-3Cz1
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 658B940257;
 Thu, 24 Dec 2026 10:48:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798109317;
 b=S2VRUZ/Izkn2w+MDsRbsJ6m7DgISmx7RUbT0bkfHUumbb+J44A0ToC6XsGg4lPnD0OAD
 CBsoTKRVQgfamRO87VtevSmm+PWiYiGrIGkUmdZsotqvWiqcO4ETsAx1wb33Vbb/loSJ8
 AT0RDzDRIPUGcCQvbz0UkfYCu3WtIyO461i+Cw3sCq+6rb5cgahygFsKnIOLJzwx1IPXG
 vBVQe6CElZ3QH8rWQ2C6R9BGMw6OH+T6sP+O2W2zIHUoZQ+683Mefrc5Pouu1d2VLOfHY
 rXw1Tb7qitHIi2NSDfuiXOW1bUOayUNvSvi4ZmLDOrhcLqcGM2qHBazBN8XpPeYnl5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798109317;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=DbLei7nJRRZ/oVO4z032UMeJrx+9UcOpM431ZxMit8I=;
 b=tmRBmPmjzp6KtGjweT3czD/lBIzE5xATGxhgme4fRumf921jwMVmkhAgQdFsmDsQnX58
 cPsZuv55erZ7uRAi1pMfpk/rUeAxuYkbHi02ivMn4r3YD06qb1iZU94psLkxJBZ2kTgfz
 Sp4bbXFCSlLJv35ob7C0Cx7iJn6Kv5MtZUmlKXSqOEO+MfwTbynfY3gOcB4mwWpum7pLE
 i/Dshj7EDT+cp0nzrddsoTT8XZuWSzqkLHNhrTue2sw2K9XKkMAjfTOwmpPaDTvmlNG3r
 W2r48veX3XRSJ5l14w70uR9zNYpiWTCZyaCsh6j+FbNnyUH6Q+kL/qfCuNE8ruyEaiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A0D461F000DA;
 Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798109317;
 bh=DbLei7nJRRZ/oVO4z032UMeJrx+9UcOpM431ZxMit8I=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=KqfZ6ZIT6nf9ym7kjTsEUXX70dsFmLxFFRd3ZKzDt1t3fSpnuQLYO8yHIBmzw6+F7
 zY6MzD4aRUxPcbePkMSIJVJPIHchBCdUD/Mid2DZIpVhsAUiSu2JbANI7XtjMQNoR0
 hpvUl7TMx/w0PL/G6gpHqB+p9tA5hoJGrAAvXuRI5LygPb9l/KKPxRa50ISl+1Bv1e
 CUpBNcGHiqPWeqRrPes1uoxFdwsej3bZ17V7ASlW93X8wYBL0zDHFLqLxzaNUbBDg/
 lVeyBpXLfA4pweA4kDi4y4iUOjai/LI0IOgckUtnPpiQS5OsxUmSHgBlMDJERxdQmt
 KjACX/7PsEwWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2C5FB574B9;
 Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
Date: Thu, 24 Dec 2026 19:48:35 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-f2fs-flush-devices-v1-1-f3429df74774@samsung.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
In-Reply-To: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109314; l=5655;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=VXxdWLV5klwmj1EjcC0tGM9z/4uB84qvvSMbBdDslQM=;
 b=kAU39co8naI4zesfEHhFjCKz0Gvwr9fDj85hKuBAspzzB0Xoc/fyP0c0qKvUxTorfYnY7k5M+
 /HDnUbo9nZ4CiJIpS4rMQKXxhKKP2lhDVAzANBQJoKP6gBgFPaW5uUn
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xggNG-000000006Yf-3Cz1
Subject: [f2fs-dev] [PATCH 1/3] f2fs: flush all devices before an atomic
 commit
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daejun Park via B4 Relay via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, pdaejun@gmail.com,
 Jingbo Fan <fanjingbo1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

On a volume with several devices, REQ_PREFLUSH on the last node block of
an atomic commit only reaches the device of that block. A power cut can
then keep the new node blocks and lose the data on another device. The
file has neither the old nor the new content.

Flush all devices before the COW blocks replace the old ones, so that a
failed flush aborts the commit. Hold i_gc_rwsem until the node blocks are
written, so that GC cannot move the flushed blocks. Write the data back
before taking it, as that can need GC to move blocks of this file.

Fixes: e7c75ab099c8 ("f2fs: avoid out-of-order execution of atomic writes")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Two null_blk devices with volatile caches, data on the second one, power
cut 1 s after the last commit: 15 of 20 files lost their data before, 0 of
20 after. The commits wrote one node block each. 50 of them sent 50 and 1
flushes to the two devices before, 100 and 51 after.

Each commit now waits for one flush of all devices. In a QEMU guest, with
both devices on one NVMe SSD, the median commit took 0.08 ms before and
1.0 ms after with 20 ms between commits. For commits back to back it stays
at 1.4 ms, as they already waited for the flush of the commit before.

If the flush fails, the commit returns EIO and the file keeps its old
content. The dirty device marks cannot pick the devices here, as fsync()
with fsync_mode=nobarrier clears them without a flush.

A commit whose node blocks are on two devices can still be lost as a whole
after it returned, because nothing flushes the device of the earlier ones
after they are written. Recovery stops there, so later fsync() calls of
other files can be lost too, unless they flush that device. From reading
the code, the commit can also be lost on one device, if the earlier node
blocks went out in their own bio that is still in flight when the last one
is submitted. All of this is the same before this patch and needs its own
fix.

A GC write that is still in flight when the commit flushes is not covered,
also for blocks that the transaction did not write. With GC running on the
file at the same time, 7 of 30 commits lost such blocks. The code before
this patch does not wait for these writes either, and neither does fsync()
of an encrypted file.

Daeho Jeong's pending "f2fs: flush devices when a sync checkpoint is
skipped" adds a helper that flushes all devices. This can use it if that
goes in first.

This is for v6.1 and later. Kernels before v5.19 have no COW inode.
---
 fs/f2fs/file.c    | 15 ++++++++++++---
 fs/f2fs/segment.c | 28 +++++++++++++++++++++-------
 2 files changed, 33 insertions(+), 10 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c30162..e2b71917f1 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2765,9 +2765,18 @@ static int f2fs_ioc_commit_atomic_write(struct file *filp)
 	inode_lock(inode);
 
 	if (f2fs_is_atomic_file(inode)) {
-		ret = f2fs_commit_atomic_write(inode);
-		if (!ret)
-			ret = f2fs_do_sync_file(filp, 0, LLONG_MAX, 0, true);
+		/* this can need GC to free space, so do it without the lock */
+		ret = filemap_write_and_wait_range(inode->i_mapping, 0,
+						   LLONG_MAX);
+		if (!ret) {
+			/* GC must not move blocks until nodes are written */
+			f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			ret = f2fs_commit_atomic_write(inode);
+			if (!ret)
+				ret = f2fs_do_sync_file(filp, 0, LLONG_MAX, 0,
+							true);
+			f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		}
 
 		f2fs_abort_atomic_write_locked(inode, ret);
 	} else {
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 6f4bdaec24..455ef1f5f6 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -408,21 +408,34 @@ static int __f2fs_commit_atomic_write(struct inode *inode)
 int f2fs_commit_atomic_write(struct inode *inode)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
-	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_inode_info *cow_fi = F2FS_I(F2FS_I(inode)->cow_inode);
 	struct f2fs_lock_context lc;
 	int err;
 
-	err = filemap_write_and_wait_range(inode->i_mapping, 0, LLONG_MAX);
-	if (err)
-		return err;
+	/*
+	 * GC must not move the COW blocks after the flush. The caller holds
+	 * i_gc_rwsem of the atomic inode.
+	 */
+	f2fs_down_write_nested(&cow_fi->i_gc_rwsem[WRITE],
+			       SINGLE_DEPTH_NESTING);
+
+	/*
+	 * PREFLUSH on the last node block only reaches its device. Flush all
+	 * devices before the blocks are replaced, so a failure can abort.
+	 */
+	if (f2fs_is_multi_device(sbi)) {
+		err = f2fs_issue_flush(sbi, 0);
+		if (err)
+			goto out;
+	}
 
-	f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
 	f2fs_lock_op(sbi, &lc);
 
 	err = __f2fs_commit_atomic_write(inode);
 
 	f2fs_unlock_op(sbi, &lc);
-	f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
+out:
+	f2fs_up_write(&cow_fi->i_gc_rwsem[WRITE]);
 
 	return err;
 }
@@ -605,7 +618,7 @@ static int submit_flush_wait(struct f2fs_sb_info *sbi, nid_t ino)
 				GFP_NOFS | __GFP_NOFAIL);
 
 	for (i = 0; i < sbi->s_ndevs; i++) {
-		if (!f2fs_is_dirty_device(sbi, ino, i, FLUSH_INO))
+		if (ino && !f2fs_is_dirty_device(sbi, ino, i, FLUSH_INO))
 			continue;
 
 		bio_init(&flush_bio[i].bio, FDEV(i).bdev, NULL, 0,
@@ -671,6 +684,7 @@ static int issue_flush_thread(void *data)
 	goto repeat;
 }
 
+/* flush the devices that have dirty data of @ino, or all if @ino is 0 */
 int f2fs_issue_flush(struct f2fs_sb_info *sbi, nid_t ino)
 {
 	struct flush_cmd_control *fcc = SM_I(sbi)->fcc_info;

-- 
2.43.0




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
