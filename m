Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94545606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=duEVLnIZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NaKZ1wzD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jqXtmyzd;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtVksuD9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SaPlOmdfJFisymRNH98JvefkgBenrNhlKISZQkXLF9A=; b=duEVLnIZDzdvi7lZ7zzp3BVVRe
	kxHS40G8eXzpfjntkcQmeRogqSsRD6bgGXPthl9QEoW547oikjKfvyq53OLePdf0WFi9izXbEDtP9
	2lfUmcI36hjoh/rpgTsy1vVY5o97aM6moea0JoaVZqYxHF9kHJ2Lqh8VijsEPr2ByIU0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe6it-000000007xD-0uYk;
	Thu, 17 Dec 2026 08:20:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xe6ir-000000007x5-2L2D
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 08:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ba17A6O5mGBNx71jr3CjWbAv/qJm7QcjHKM5lR7kZi0=; b=NaKZ1wzDGxw1hoxeeEEvh5/TaT
 +alEVfrFJq1/NY+3ZADHjJT3fIyxTV0B6WQ6huZ+3TrJhXTBFwCZM5Cr5zDe5Sf+N14yErv/FFIbs
 UJPxGpsYWV5qutHIuFzVDTAzcek7WWbeGtdlOuYXMJNw39Cu1ZciEyfJViOLtyYd6nf0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ba17A6O5mGBNx71jr3CjWbAv/qJm7QcjHKM5lR7kZi0=; b=jqXtmyzdMJTikUwY3jreiQAYMs
 4Ql9glQ0TJsN9S6gQatduhvZ2CgL8cTB9evVkMEGpmfaOBQhgsvPKnmOQaU8lgKuAGXq9l0tWbbFB
 nVRPMq/NgsjPElL6MWxr9blWDGPYO4yuOeKjywUD6+i+38ne/zTAtKcgbq8AAfzmYsko=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe6io-000000007kG-3FgB
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 08:20:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1F9C361196
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 08:20:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37AC41F00936;
 Thu, 17 Dec 2026 08:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495612;
 bh=Ba17A6O5mGBNx71jr3CjWbAv/qJm7QcjHKM5lR7kZi0=;
 h=From:To:Cc:Subject:Date;
 b=WtVksuD9RRlvG0T3QPWoYy5YgQVAkhLwX5Pl6Jx9U5n02dQNQlp7kWEgDPBs9njAT
 /6Yc2sT/VwhvNxgZ729aDmwlV2bxOdAi/BO7MAlYq74Odv0Os+4qMzls8voX368uoy
 rDHn5jQrJJGiMItJL1bUXRQUILm/Ojoqjgxleex7M1aJcmjzT8xr5rD59n9DGaEIcG
 dsy6QuaPrXfqotBF3ejPV+D5+saK1/7dzBu7owBn2qaA+m6y7KPaPjSn77LVwO6D41
 ZA7t6jgJ2KmLXKYHgNPPPyCoUn43klPRzY4gkP6f6fBueMCg8/W6BTLOQbbd00FIGO
 p6OV/nKT7S64w==
To: jaegeuk@kernel.org
Date: Thu, 17 Dec 2026 08:19:58 +0000
Message-ID: <20261217081957.3207873-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xe6io-000000007kG-3FgB
Subject: [f2fs-dev] [PATCH] dump.f2fs: fix missing else branches in
 dump_data_blk() and dump_xattr()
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
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

In dump_data_blk() and dump_xattr(), the symlink branch was written as
`if (S_ISLNK(type) ...)` instead of `else if (S_ISLNK(type) ...)`, so
when dumping a directory (S_ISDIR(type)):
- dump_data_blk() falls through to the `else` branch after
  dump_folder_contents() and calls dev_write_dump() on a stale/closed
  c.dump_fd.
- dump_xattr() falls through to the `else` branch after setxattr(".")
  and calls fsetxattr(c.dump_fd, ...) on a stale/closed c.dump_fd (both
  Linux and macOS paths), overwriting ret and logging spurious xattr
  errors.

Add the missing `else` keywords to all three branches.

Fixes: a66d49fd2678 ("dump.f2fs: Dump symlinks as symlinks")
Fixes: 8b0c58b4e40e ("dump.f2fs: macOS does not support lsetxattr")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fsck/dump.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fsck/dump.c b/fsck/dump.c
index c68dc6e..423819c 100644
--- a/fsck/dump.c
+++ b/fsck/dump.c
@@ -325,7 +325,7 @@ static void dump_data_blk(struct f2fs_sb_info *sbi, __u64 offset, u32 blkaddr, i
 		dump_folder_contents(sbi, d->dentry_bitmap, F2FS_DENTRY_BLOCK_DENTRIES(d),
 					F2FS_DENTRY_BLOCK_FILENAMES(d), NR_DENTRY_IN_BLOCK);
 #if !defined(__MINGW32__)
-	} if (S_ISLNK(type)) {
+	} else if (S_ISLNK(type)) {
 		dev_write_symlink(buf, c.dump_sym_target_len);
 #endif
 	} else {
@@ -450,7 +450,7 @@ static void dump_xattr(struct f2fs_sb_info *sbi, struct f2fs_node *node_blk, int
 		if (S_ISDIR(type)) {
 			ret = setxattr(".", xattr_name, value,
 							le16_to_cpu(ent->e_value_size), 0);
-		} if (S_ISLNK(type) && c.preserve_symlinks) {
+		} else if (S_ISLNK(type) && c.preserve_symlinks) {
 			ret = lsetxattr(c.dump_symlink, xattr_name, value,
 							le16_to_cpu(ent->e_value_size), 0);
 		} else {
@@ -463,7 +463,7 @@ static void dump_xattr(struct f2fs_sb_info *sbi, struct f2fs_node *node_blk, int
 			ret = setxattr(".", xattr_name, value,
 					le16_to_cpu(ent->e_value_size), 0,
 					XATTR_CREATE);
-		} if (S_ISLNK(type) && c.preserve_symlinks) {
+		} else if (S_ISLNK(type) && c.preserve_symlinks) {
 			ret = setxattr(c.dump_symlink, xattr_name, value,
 					le16_to_cpu(ent->e_value_size), 0,
 					XATTR_CREATE | XATTR_NOFOLLOW);
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
