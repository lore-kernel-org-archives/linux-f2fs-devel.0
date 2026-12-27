Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB3C606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 27 Dec 2026 08:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iyNUExzO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DmmKAp34;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=idqZ9llu;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eYt2ZCyt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=MGiHj3n5VD1LwKWDtG4JfuwE2/LHWXtSwQ2TkkoPSIE=; b=iyNUExzOWktr1NVoL8ZcczRukQ
	EsEm4kW20IamTxtft2j832gq1mtFMRZM48zUTjoucsg3Dw7N11VS9fl9o6SW5D4ycBii7n2y3JjQg
	/T9F9poZTkKfvKLqosU2WA6qQIgpSbox900F2sXYOpelfhBvKBEeKwKcLxlCaqDLKoBM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhjPt-000000005FD-1knb;
	Sun, 27 Dec 2026 08:15:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <shawnq1@163.com>) id 1xhjPr-000000005F5-44ju
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 08:15:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+B8KT+29+z0sqncktFxsMjOppdzjA2D9Re0fHS4SUqg=; b=DmmKAp34fc+lmfMPmB6HO6974s
 n5hyiRivCttiGtAMF85zpTJBpd64wezuBUOEajWAwxoVkB54mWeGZIOCN35nxmh5J23iJ0RI6ZLH7
 TOwM42D9B6DDA8lP20L1WvP5OJeXOZMhBSqFtBAP3k79zxljoHCJJ6RFDQ7gWQE3o4+4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+B8KT+29+z0sqncktFxsMjOppdzjA2D9Re0fHS4SUqg=; b=idqZ9llunfNDXNAASY/1awqCn9
 wcnvvkpT8ODJCRv6wzHakEBml84V9pWseTub71SMBflKLM2UryicDGUk6lvNwwo7YLU05kLoOZjki
 AAjVGY05xDZP4iM8nYb/KMIpW1lEpYAqoBw6k6Vv8AOeDNBGRTEq8CUDif9pnqj+PQgc=;
Received: from m16.mail.163.com ([117.135.210.3])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhjPq-000000002Xp-1veZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 08:15:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+B
 8KT+29+z0sqncktFxsMjOppdzjA2D9Re0fHS4SUqg=; b=eYt2ZCytJ0z7Kbi3iA
 nzqMUPMhcszb8kvab9c6szQV8GUifcx0dGVHbALeVfdBY0X98Lz7qkZ9i9TZPzC0
 Db0XFqNPRwHW6GDRiPcOK/bGEtXO6h0EhjS30XTUdoihGVwoUpSY5ijJ5AGKSqwy
 fCGwJH3c9btaOof5AiDURFKok=
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id
 _____wDnLzL4yDBrZPhiRg--.36936S2; 
 Sun, 27 Dec 2026 16:14:48 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Date: Sun, 27 Dec 2026 08:14:48 +0000
Message-Id: <20261227081448.3016569-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnLzL4yDBrZPhiRg--.36936S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GrykWw1xKrWfCrWrXFW8JFb_yoWxtryfpF
 n5AFsYqF18JF1UXan7tFn5Xry3tw18Aay7KrZ5C34fX34Yqrn5Xas2y3WrXFZ3tFWIv3W7
 ZF4vya47GFyUAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxTmhUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxlXZWswyPl5SwAA38
X-Spam-Score: -1.0 (-)
X-Headers-End: 1xhjPq-000000002Xp-1veZ
Subject: [f2fs-dev] [PATCH] f2fs: honor norecovery for orphan cleanup
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: corbet@lwn.net, rdunlap@infradead.org, linux-doc@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 skhan@linuxfoundation.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NORECOVERY option skips roll-forward recovery, but
f2fs_need_recovery() checks for orphan inodes first and f2fs_fill_super()
always cleans them up. On a read-only mount this can temporarily enable
writes, update orphan metadata, and allow the changes to be checkpointed
on unmount.

Honor NORECOVERY before quota recovery checks and skip orphan cleanup when
the option is set. Use the effective remount flags, reject a read-write
NORECOVERY remount before deferred superblock repair can write to disk,
and validate remount options before the read-only shortcut. Clarify the
difference between disable_roll_forward and norecovery in the mount
option documentation.

Fixes: 2d834bf9ac8e ("f2fs: support norecovery mount option")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/super.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 Documentation/filesystems/f2fs.rst |    8 ++-
 fs/f2fs/super.c                    |   97 +++++++++++++++++++-----------------
 2 files changed, 57 insertions(+), 48 deletions(-)

diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
index 55798421f2c45..fb333a342de0b 100644
--- a/Documentation/filesystems/f2fs.rst
+++ b/Documentation/filesystems/f2fs.rst
@@ -123,9 +123,11 @@ gc_merge		 When background_gc is on, this option can be enabled to
 			 GC operation when GC is triggered from a process with limited
 			 I/O and CPU resources.
 nogc_merge		 Disable GC merge feature.
-disable_roll_forward	 Disable the roll-forward recovery routine
-norecovery		 Disable the roll-forward recovery routine, mounted read-
-			 only (i.e., -o ro,disable_roll_forward)
+disable_roll_forward	 Disable roll-forward recovery. Orphan inode cleanup
+			 is still performed and may update filesystem metadata.
+norecovery		 Disable roll-forward and orphan inode recovery. Must be
+			 mounted read-only; pending recovery data is left on disk.
+			 A norecovery mount cannot be remounted read-write.
 discard/nodiscard	 Enable/disable real-time discard in f2fs, if discard is
 			 enabled, f2fs will issue discard/TRIM commands when a
 			 segment is cleaned.
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059f2cc22..344c86153e2b0 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -1506,9 +1506,12 @@ static int f2fs_check_opt_consistency(struct fs_context *fc,
 {
 	struct f2fs_fs_context *ctx = fc->fs_private;
 	struct f2fs_sb_info *sbi = F2FS_SB(sb);
+	unsigned int sb_flags = (sb->s_flags & ~fc->sb_flags_mask) |
+				 (fc->sb_flags & fc->sb_flags_mask);
 	int err;
 
-	if (ctx_test_opt(ctx, F2FS_MOUNT_NORECOVERY) && !f2fs_readonly(sb))
+	if ((ctx_test_opt(ctx, F2FS_MOUNT_NORECOVERY) ||
+	     test_opt(sbi, NORECOVERY)) && !(sb_flags & SB_RDONLY))
 		return -EINVAL;
 
 	if (f2fs_hw_should_discard(sbi) &&
@@ -2839,7 +2842,8 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 	struct f2fs_sb_info *sbi = F2FS_SB(sb);
 	struct f2fs_mount_info org_mount_opt;
 	unsigned long old_sb_flags;
-	unsigned int flags = fc->sb_flags;
+	unsigned int flags = (sb->s_flags & ~fc->sb_flags_mask) |
+			      (fc->sb_flags & fc->sb_flags_mask);
 	int err;
 	bool need_restart_gc = false, need_stop_gc = false;
 	bool need_restart_wb = false, need_stop_wb = false;
@@ -2886,6 +2890,12 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 	}
 #endif
 
+	default_options(sbi, true);
+
+	err = f2fs_check_opt_consistency(fc, sb);
+	if (err)
+		goto restore_opts;
+
 	/* recover superblocks we couldn't write due to previous RO mount */
 	if (!(flags & SB_RDONLY) && is_sbi_flag_set(sbi, SBI_NEED_SB_WRITE)) {
 		err = f2fs_commit_super(sbi, false);
@@ -2895,50 +2905,12 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 			clear_sbi_flag(sbi, SBI_NEED_SB_WRITE);
 	}
 
-	default_options(sbi, true);
-
-	err = f2fs_check_opt_consistency(fc, sb);
-	if (err)
-		goto restore_opts;
-
 	f2fs_apply_options(fc, sb);
 
 	err = f2fs_sanity_check_options(sbi, true);
 	if (err)
 		goto restore_opts;
 
-	/* flush outstanding errors before changing fs state */
-	flush_work(&sbi->s_error_work);
-
-	/*
-	 * Previous and new state of filesystem is RO,
-	 * so skip checking GC and FLUSH_MERGE conditions.
-	 */
-	if (f2fs_readonly(sb) && (flags & SB_RDONLY))
-		goto skip;
-
-	if (f2fs_dev_is_readonly(sbi) && !(flags & SB_RDONLY)) {
-		err = -EROFS;
-		goto restore_opts;
-	}
-
-#ifdef CONFIG_QUOTA
-	if (!f2fs_readonly(sb) && (flags & SB_RDONLY)) {
-		err = dquot_suspend(sb, -1);
-		if (err < 0)
-			goto restore_opts;
-	} else if (f2fs_readonly(sb) && !(flags & SB_RDONLY)) {
-		/* dquot_resume needs RW */
-		sb->s_flags &= ~SB_RDONLY;
-		if (sb_any_quota_suspended(sb)) {
-			dquot_resume(sb, -1);
-		} else if (f2fs_sb_has_quota_ino(sbi)) {
-			err = f2fs_enable_quotas(sb);
-			if (err)
-				goto restore_opts;
-		}
-	}
-#endif
 	/* disallow enable atgc dynamically */
 	if (no_atgc == !!test_opt(sbi, ATGC)) {
 		err = -EINVAL;
@@ -2983,6 +2955,38 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 		goto restore_opts;
 	}
 
+	/* flush outstanding errors before changing fs state */
+	flush_work(&sbi->s_error_work);
+
+	/*
+	 * Previous and new state of filesystem is RO,
+	 * so skip checking GC and FLUSH_MERGE conditions.
+	 */
+	if (f2fs_readonly(sb) && (flags & SB_RDONLY))
+		goto skip;
+
+	if (f2fs_dev_is_readonly(sbi) && !(flags & SB_RDONLY)) {
+		err = -EROFS;
+		goto restore_opts;
+	}
+
+#ifdef CONFIG_QUOTA
+	if (!f2fs_readonly(sb) && (flags & SB_RDONLY)) {
+		err = dquot_suspend(sb, -1);
+		if (err < 0)
+			goto restore_opts;
+	} else if (f2fs_readonly(sb) && !(flags & SB_RDONLY)) {
+		/* dquot_resume needs RW */
+		sb->s_flags &= ~SB_RDONLY;
+		if (sb_any_quota_suspended(sb)) {
+			dquot_resume(sb, -1);
+		} else if (f2fs_sb_has_quota_ino(sbi)) {
+			err = f2fs_enable_quotas(sb);
+			if (err)
+				goto restore_opts;
+		}
+	}
+#endif
 	/*
 	 * We stop the GC thread if FS is mounted as RO
 	 * or if background_gc = off is passed in mount
@@ -3173,14 +3177,14 @@ static void f2fs_shutdown(struct super_block *sb)
 #ifdef CONFIG_QUOTA
 static bool f2fs_need_recovery(struct f2fs_sb_info *sbi)
 {
+	if (test_opt(sbi, NORECOVERY))
+		return false;
 	/* need to recovery orphan */
 	if (is_set_ckpt_flags(sbi, CP_ORPHAN_PRESENT_FLAG))
 		return true;
 	/* need to recovery data */
 	if (test_opt(sbi, DISABLE_ROLL_FORWARD))
 		return false;
-	if (test_opt(sbi, NORECOVERY))
-		return false;
 	return !is_set_ckpt_flags(sbi, CP_UMOUNT_FLAG);
 }
 
@@ -5502,9 +5506,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	quota_enabled = f2fs_recover_quota_begin(sbi);
 #endif
 	/* if there are any orphan inodes, free them */
-	err = f2fs_recover_orphan_inodes(sbi);
-	if (err)
-		goto free_meta;
+	err = 0;
+	if (!test_opt(sbi, NORECOVERY)) {
+		err = f2fs_recover_orphan_inodes(sbi);
+		if (err)
+			goto free_meta;
+	}
 
 	if (unlikely(is_set_ckpt_flags(sbi, CP_DISABLED_FLAG))) {
 		skip_recovery = true;



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
