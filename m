Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05457606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LJgFd+aC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GK1Pdt7I;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QOzXYGgO;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T62BXPeX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zAver80QMxef38P1zKV2BiPpOJ8H9Ymy26Z9hHxeCLc=; b=LJgFd+aCaLlZe8Y9nEY5xpVHay
	gORorxhuMTDP3+Xv+y/5ZakYyrVQAtK4SKG+al0K5VCicZB4wLV710oMjHYJJhynTu4UAnmk83kJr
	EINJHIlT9BVnPwI49IKSf8mDI7nkF914ubJ/2zlBCAPGFNSUhZalQuG7Q38ZU/qlQqwI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdFWq-000000001iw-3D5O;
	Mon, 14 Dec 2026 23:32:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3k3UgawsKAGAXFCLEB8LGCJEMMEJC.AMK@flex--zhengdaniel.bounces.google.com>)
 id 1xdFWp-000000001iq-3WHJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 23:32:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 Mime-Version:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=; b=GK1Pdt7I+5J0kc7uolZ2iWj9vg
 QiT7lKVxmfdvU/cO2mFLBcZaWgf5b4TSqo7Qehz+Xk5dPi9ARCd3kh0kGbF0xAWkfQiPhlLpXg8Nc
 X8ANjhZ9Gu32sh2cvlfAnZhwhOCjrsME7hyXwCyEjD4795QFuOil8z9UsCKsJN0KiWt8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=; b=QOzXYGgOjKA2ic3gwzqsmLLMj3
 4ZIS/NbVNpQ1vsBob01JKpbTprn01jaKEG0tKUc9q0r/c7uILTI7PINL7U15krqwqrCYlI9q8JiK5
 VqMs3WtETTLs6f8JECk9BIs+BACU/abaQUl4wVAYfxKJDVP1scOwysKTdNOFYr/1XjDw=;
Received: from mail-oi1-f199.google.com ([209.85.167.199])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdFWp-0000000057i-1fUY
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 23:32:23 +0000
Received: by mail-oi1-f199.google.com with SMTP id
 5614622812f47-4c7f887ac6bso274923b6e.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 15:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797291138; x=1797895938;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=;
 b=T62BXPeXRpELxTUMl+ClIPqvaBsc+Gp6u7uVpkcpvBf5GNualgqkPB9mt7P5nQfLDJ
 TVDYBsmmbN/6rtJMHAz5IKkf3IbiiED9nply2U0Yv2PINnYQE9X+5R7Q4mxc27kwjUPY
 nbmFeKB+X49cW0+wEuYb/90rNLfoC4onx/gt+FHNeytF8es2N68ArKtEVxvpmApzOI7L
 CDHZPx7nyoy88UPBNVCWHREB76FD3llZDjmzC/jOydLq4vWRAVofdc5+3dZ6KaJxVUL5
 +D9dhV1DghyUPCERduzgFUXPu8wtt0ZfeoxQsIS6B1a5E5nf+OyPsqMDyrq63jhsEzy2
 9+XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797291138; x=1797895938;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=;
 b=ryXonV/fNwJ8/YZPJm3/QjRmmdckGLL3LskCutkRjlhbSFy0p0UlISvuUQaPNcRWmU
 8gUVZUGV11ip6+mnKY0lKp93PZQ3dAl98DukvNRKCU/b9SAABAIzMLAP3zvHReewnp3q
 Sj4/3iwLmOeTFb1lDLNhw+7JRrAf502F0uOw1SnyVEaaKU4dTAFixYLkCZnGYInIJz/3
 waz0Vm2d4mg3+nIo+MGCa8vpyxeiF1fbvh4E0XqgqMlZNPqEGkfg4uimnm5CmBva1KGv
 VxsRCRy8f6ETWFMPr+3cVk+76fITBfCUckXoyKJr6ZfeubiUk7eczed4Yrm1FfWeoTkl
 E+Cw==
X-Gm-Message-State: APuU4Z+/KkvAKyp2+ILeKKTIfLhLrbL94wg0LmPhRhvP8z+iPPmkaeUj
 v3PjshhlO61KnBzkBqg8hfdM+dncbtUGHW0oMVfVI4nCADpBGIimmA6RCyJbXMRHsXVj5TZ5qLk
 Qu5wUrc9lv+GKnlx5VZgQP1AsrA==
X-Received: from pggo29-n1.prod.google.com
 ([2002:a05:6a02:829d:10b0:ce1:50cd:1de2])
 (user=zhengdaniel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:c47:20b0:423:5c29:1ab1 with SMTP id
 adf61e73a8af0-42708b2b21amr79559637.91.1797289363925; 
 Mon, 14 Dec 2026 15:02:43 -0800 (PST)
Date: Mon, 14 Dec 2026 23:02:38 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214230238.4139665-1-zhengdaniel@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xdFWp-0000000057i-1fUY
Subject: [f2fs-dev] [PATCH] f2fs: fix multi-device resize div-by-zero
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daniel Zheng via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Daniel Zheng <zhengdaniel@google.com>
Cc: Daeho Jeong <daehojeong@google.com>, Daniel Zheng <zhengdaniel@google.com>,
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

update_fs_metadata() updates nr_blkz of the last device with
div_u64(blks, sbi->blocks_per_blkz) whenever CONFIG_BLK_DEV_ZONED is
enabled. blocks_per_blkz is only set when a zoned device is present, so
F2FS_IOC_RESIZE_FS on a multi-device filesystem of regular block devices
divides by zero. On x86 this oopses after the shrunk superblock has
been committed:

  Oops: divide error: 0000 [#1] PREEMPT SMP NOPTI
  RIP: 0010:update_fs_metadata+0x110/0x130
  Call Trace:
   f2fs_resize_fs+0x45f/0x5b0
   f2fs_ioc_resize_fs+0x84/0xb0
   __f2fs_ioctl+0x74d/0x840

blks is also negative when shrinking, which div_u64() does not handle.

Only update nr_blkz when the last device is zoned, and divide signed.

Tested by shrinking the last (non-zoned) device of a multi-device f2fs
on an x86_64 6.12-based kernel with CONFIG_BLK_DEV_ZONED=y, which oopsed
without this fix. Build-tested on this tree for arm64 with W=1.

The fix and changelog were drafted with an AI coding assistant (Gemini)
and reviewed and tested by the submitter.

Fixes: 2e2c6e9b72ce ("f2fs: remove power-of-two limitation of zoned device")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Zheng <zhengdaniel@google.com>
---
 fs/f2fs/gc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index eaecad5e6..d2d62a188 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -2458,8 +2458,9 @@ static void update_fs_metadata(struct f2fs_sb_info *sbi, int secs)
 		FDEV(last_dev).end_blk =
 				(long long)FDEV(last_dev).end_blk + blks;
 #ifdef CONFIG_BLK_DEV_ZONED
-		FDEV(last_dev).nr_blkz = FDEV(last_dev).nr_blkz +
-					div_u64(blks, sbi->blocks_per_blkz);
+		if (bdev_is_zoned(FDEV(last_dev).bdev))
+			FDEV(last_dev).nr_blkz = FDEV(last_dev).nr_blkz +
+					div_s64(blks, sbi->blocks_per_blkz);
 #endif
 	}
 }
-- 
2.56.1.987.g2ec0ab4260-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
