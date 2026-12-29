Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D676F606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=is5sDk14;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CC7CQ9jM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eSsiPLJ/;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bvb/zo1r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=q0+fXyZsD0Bup74s3SRK+IL21wX1Wem9BLvn56iBrkc=; b=is5sDk14hTgBKr1IDlrIPH5DGB
	fU1Bcnrzzx0huCWe91e5WJ64hdvwMA6a4t2oETOj81qKLSMtRp4liefBW8j+6Xzg8/OGJyt6btPoI
	OB49CVd93/QDL+6aAVrEbWO3yLcmgAr0aO5FYc82gbrvoUggm4bs35GTo6haYnGqknC4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiN05-000000008Lx-2nim;
	Tue, 29 Dec 2026 02:31:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xiN04-000000008Li-1YXx
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 02:31:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=At4/8RCxsMTZC60+m/fOKfmsNu5MNvWG9dkKqHBPR+I=; b=CC7CQ9jMlljQBSy0IH218E+4jn
 1vnI4xpbJsTKj7wGS5b9gA+47O8qiRth78a04wzapOBkfCdYybddtKAojsheajy4t8toMr2tHop/j
 k2H8fiMglX1Jtw/jDurySXXPuTFC6DOLFqz2mGaFbGVgs4UKNSn7Zv4WDWu87/SBTB2M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=At4/8RCxsMTZC60+m/fOKfmsNu5MNvWG9dkKqHBPR+I=; b=eSsiPLJ/CV2CbJKhBlEuFjgLpz
 wkfKc+MLuSLxVe2M4ENB51E/0vE8T/FcM6w9FHZndWhZTYH3c6U2k4i4hCA7qcnbr9OqUy5pPTWE4
 YUTPtmeRHgSaTY7gBkbONFqoVMl7CGT76JD/Hd5k2mqdWtdwqfqLjuK4lcMOpSUn/RV8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiN03-000000002uk-2atT
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 02:31:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 45B20404B9;
 Tue, 29 Dec 2026 02:31:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081FD1F000DA;
 Tue, 29 Dec 2026 02:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798511498;
 bh=At4/8RCxsMTZC60+m/fOKfmsNu5MNvWG9dkKqHBPR+I=;
 h=From:To:Cc:Subject:Date;
 b=Bvb/zo1rd4XFdtoe+f2EpU+5oSfJzuQN8y4z0plFe41nMvx6QwrVpkdAXW1F5rgPu
 GgMJ2sowu452/AGzNGMIaNeLrTaMPaHhC1RS6BaI72l9X8qPFJgaGgN6uJ8OONveuI
 6xXlwlhRr/JaRX02lve6nbnD7Li91oGzwm5+IB3mFwNHa4h3pM+ARjoFrCiR490p7z
 /geZ2AScn5jpz5lYoH8UeubBk3+r5KiDEonQ9P6N1mAQj5RStJo5+83Gw3IAMvpbix
 7/X3b8xqhx/XwECPk9dqWFZFCUN33ebM4kKCZOgVjWy71ILAvEqiaYV6BQoVEWynj5
 ufkXxTip1Xbsw==
To: jaegeuk@kernel.org
Date: Tue, 29 Dec 2026 02:31:32 +0000
Message-ID: <20261229023131.2696015-7-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiN03-000000002uk-2atT
Subject: [f2fs-dev] [PATCH v2 1/6] f2fs: fix to do sanity check on
 block_count in sanity_check_raw_super()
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
Cc: syzbot+8b85865808c8908a0d8c@syzkaller.appspotmail.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net,
 syzbot+942fb6ce3ac2843a1420@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

syzbot reported hung tasks in f2fs_balance_fs() and f2fs_llseek() on
crafted images whose superblock declares a block_count (e.g. 16384
blocks) larger than the backing device (5053 blocks / 40427 sectors):

  attempt to access beyond end of device
  loop0: rw=0, sector=88936, nr_sectors = 8 limit=40427

  INFO: task kworker/u8:12:3318 blocked for more than 143 seconds.
        Not tainted syzkaller #0
  Workqueue: writeback wb_workfn (flush-7:0)
  Call Trace:
   <TASK>
   __schedule+0x1760/0x5ba0
   rt_mutex_schedule+0x76/0xf0
   __rt_mutex_slowlock_locked+0x1f86/0x25f0
   rwbase_write_lock+0x14c/0x780
   f2fs_down_write_trace+0x34/0x1f0
   f2fs_balance_fs+0x5d1/0x810
   f2fs_write_inode+0x369/0x510
   __writeback_single_inode+0x6a0/0x1230
   writeback_sb_inodes+0x9db/0x1aa0
   __writeback_inodes_wb+0x114/0x250
   wb_writeback+0x42f/0xad0
   wb_workfn+0xc98/0x10f0
   </TASK>

  INFO: task syz.1.23:6086 blocked for more than 143 seconds.
        Tainted: G        W           syzkaller #0
  Call Trace:
   <TASK>
   __schedule+0x16f3/0x4c20
   rt_mutex_schedule+0x77/0xf0
   __rt_mutex_slowlock_locked+0x1e04/0x25e0
   __rwbase_read_lock+0xbc/0x180
   down_read+0x127/0x1f0
   f2fs_llseek+0x1e5/0x1840
   __x64_sys_lseek+0x155/0x1f0
   </TASK>

In sanity_check_raw_super(), raw_super->block_count is validated only
against segment_count and never against the backing block device size.
On an oversized image, mount succeeds and the main area extends past
the end of the device. When foreground GC (f2fs_balance_fs() ->
f2fs_gc()) selects a victim segment beyond the device end, every read
fails in bio_check_eod(). Because no blocks can be migrated
(seg_freed == 0) and no write error triggers stop_checkpoint, f2fs_gc()
loops indefinitely while holding gc_lock (and callers such as
f2fs_fallocate() hold i_rwsem), hanging writeback, checkpoint, and
concurrent lseek() threads.

Validate raw_super->block_count against the backing device capacity
during mount:
- For single-device mounts, check in sanity_check_raw_super() using
  bdev_nr_bytes(sb->s_bdev) >> le32_to_cpu(raw_super->log_blocksize)
  (since sb->s_blocksize_bits is not yet updated at that point).
  Also check the end of main area in sanity_check_area_boundary(), as
  segment0_blkaddr plus segment_count can still exceed the device when
  block_count doesn't.
- For multi-device mounts, check each device's expected block count
  against its bdev size and verify raw_super->block_count against the
  sum of all device capacities in f2fs_scan_devices().

Reported-by: syzbot+8b85865808c8908a0d8c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8b85865808c8908a0d8c
Reported-by: syzbot+942fb6ce3ac2843a1420@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=942fb6ce3ac2843a1420
Fixes: aff063e266cb ("f2fs: add super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- check the end of main area against device size as well.

 fs/f2fs/super.c | 57 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 56 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index d72369f45e61..30f5043ba741 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4028,6 +4028,14 @@ static int __f2fs_commit_super(struct f2fs_sb_info *sbi, struct folio *folio,
 	return ret;
 }
 
+/* sbi->log_blocksize and sb->s_blocksize_bits are not initialized yet */
+static u64 raw_super_dev_blocks(struct f2fs_sb_info *sbi,
+				struct f2fs_super_block *raw_super)
+{
+	return bdev_nr_bytes(sbi->sb->s_bdev) >>
+				le32_to_cpu(raw_super->log_blocksize);
+}
+
 static inline bool sanity_check_area_boundary(struct f2fs_sb_info *sbi,
 					struct folio *folio, pgoff_t index)
 {
@@ -4094,7 +4102,18 @@ static inline bool sanity_check_area_boundary(struct f2fs_sb_info *sbi,
 			  main_blkaddr, seg_end_blkaddr,
 			  segment_count_main << log_blocks_per_seg);
 		return true;
-	} else if (main_end_blkaddr < seg_end_blkaddr) {
+	}
+
+	/* multi-device image is checked in f2fs_scan_devices() */
+	if (!RDEV(0).path[0] &&
+	    main_end_blkaddr > raw_super_dev_blocks(sbi, raw_super)) {
+		f2fs_info(sbi, "MAIN_AREA end (%llu) exceeds device size (%llu blocks)",
+			  main_end_blkaddr,
+			  raw_super_dev_blocks(sbi, raw_super));
+		return true;
+	}
+
+	if (main_end_blkaddr < seg_end_blkaddr) {
 		int err = 0;
 		char *res;
 
@@ -4255,6 +4274,16 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 		return -EFSCORRUPTED;
 	}
 
+	/* multi-device image is checked in f2fs_scan_devices() */
+	if (!RDEV(0).path[0] &&
+	    le64_to_cpu(raw_super->block_count) >
+				raw_super_dev_blocks(sbi, raw_super)) {
+		f2fs_info(sbi, "block_count (%llu) exceeds device size (%llu blocks)",
+			  le64_to_cpu(raw_super->block_count),
+			  raw_super_dev_blocks(sbi, raw_super));
+		return -EFSCORRUPTED;
+	}
+
 	if (__F2FS_HAS_FEATURE(raw_super, F2FS_FEATURE_DEVICE_ALIAS) &&
 	    (!RDEV(0).path[0] || !RDEV(1).path[0])) {
 		f2fs_info(sbi, "Device aliasing requires a multi-device configuration");
@@ -5102,6 +5131,7 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
 	unsigned int max_devices = MAX_DEVICES;
 	unsigned int logical_blksize;
 	blk_mode_t mode = sb_open_mode(sbi->sb->s_flags);
+	u64 total_dev_blocks = 0;
 	int i;
 
 	/* Initialize single device information */
@@ -5174,6 +5204,24 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
 		/* to release errored devices */
 		sbi->s_ndevs = i + 1;
 
+		if (max_devices > 1) {
+			u64 bdev_blocks = bdev_nr_bytes(FDEV(i).bdev) >>
+					sbi->log_blocksize;
+			u64 expected_blocks =
+				((u64)FDEV(i).total_segments <<
+					sbi->log_blocks_per_seg) +
+				(i == 0 ?
+				 le32_to_cpu(raw_super->segment0_blkaddr) : 0);
+
+			if (expected_blocks > bdev_blocks) {
+				f2fs_info(sbi, "Device [%2d] (%s) expected blocks (%llu) exceeds device size (%llu blocks)",
+					  i, FDEV(i).path, expected_blocks,
+					  bdev_blocks);
+				return -EFSCORRUPTED;
+			}
+			total_dev_blocks += bdev_blocks;
+		}
+
 		if (logical_blksize != bdev_logical_block_size(FDEV(i).bdev))
 			sbi->aligned_blksize = false;
 
@@ -5201,6 +5249,13 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
 			  FDEV(i).total_segments,
 			  FDEV(i).start_blk, FDEV(i).end_blk);
 	}
+	if (max_devices > 1 &&
+	    le64_to_cpu(raw_super->block_count) > total_dev_blocks) {
+		f2fs_info(sbi, "block_count (%llu) exceeds total device size (%llu blocks)",
+			  le64_to_cpu(raw_super->block_count),
+			  total_dev_blocks);
+		return -EFSCORRUPTED;
+	}
 	return 0;
 }
 
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
