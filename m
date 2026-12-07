Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F55C606A332
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GZ3s0dnv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=i2EyK7Wh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZcSsUhb+;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P237HRtC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lUXaXC9tS3oqWIppBoUESxr6H3OYQyB2nsDQLxwRA+U=; b=GZ3s0dnvsKrjVZ3aclrI8jaPk7
	lZF/rqJC1wwAGU5qsDN/8SMmpRWI7nAYa1h1bma11Jw68ijcwknuSRoICE9nW9vvb+as9S2GPgjPI
	bHRan2e7sM0NI3llFtm1NneTJFrdbzR56S8nB8IxPG3Ok+6+pWoS/EFpvMcsfVNJCbN8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaWjY-000000003BG-2xmw;
	Mon, 07 Dec 2026 11:18:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xaWjX-000000003B5-3xSj
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f4+v26/JxWZ9BjTmWcrdpOrR/CnTN9xD/J4gVhge9GM=; b=i2EyK7Wh2f0L7/21ZacGvDgQzE
 MF0cKl582HIR6PcHxvu6nPcluveTGB/hRNw+otbdRvIbvkNqOKj/4TYf1bK8/sWGqTJFo8ldFZxEQ
 GH5XPH+afMExlXgTnl3lU3X22s1iB2C4gh2GAlkWSnrIeF+AM84RIT6dL87uCzBRAgOg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f4+v26/JxWZ9BjTmWcrdpOrR/CnTN9xD/J4gVhge9GM=; b=ZcSsUhb+ySAP2CYhvFBMZ2e8kS
 f8n4Xa+o4F1vqH7p37x0oO6AZgAxnr2eK6JpV+8gRf+gMIsILctbnlPERdw4HsMOvI28sjTRYccJV
 9DM9PpzWT0Pgy07dbwaxi026Lk38gdoV6VEs6MH1e5054gza2I8Bc6SR24Po25h/zNp8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaWjW-0000000068C-1NjQ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9AF5437FE
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 11:18:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC29E1F00936;
 Mon,  7 Dec 2026 11:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642288;
 bh=f4+v26/JxWZ9BjTmWcrdpOrR/CnTN9xD/J4gVhge9GM=;
 h=From:To:Cc:Subject:Date;
 b=P237HRtCCOYNFTmGAeHrvGDyiyVKnuBaBJRaZp8uqYCu42cfzQn8VLb0hXjnWR4KH
 32v8dNMqfc73vF6epwDrqIlDovXd9NlZkGA+uJ4350UfwrjcX99AsOrJpBavEp3UD4
 T9i8VxC83rkVpTQSjjmkNDiVY64JMlentSAx9Vnz80qgQNkoDTvAimxXR0TZmx7CBv
 DtKnY+9j1S+mmjf/fdn+RaBKZX8XEFNyHrtoZC/o5MkZo9Ageam/D8UHc1LKcuJhED
 o1JEkQYCRUAZMKjXE+Y54wvedAbjPvEKkWSt475BeniVD5rLwFxGkK9OE2a3y0qxel
 tqZEIzLX1uhUg==
To: jaegeuk@kernel.org
Date: Mon,  7 Dec 2026 11:18:02 +0000
Message-ID: <20261207111801.3397360-6-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaWjW-0000000068C-1NjQ
Subject: [f2fs-dev] [PATCH 1/5] f2fs: fix to zero post-EOF data on disk in
 zero_range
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

Commit fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
zeros and writes back post-EOF data of the last page when extending i_size
via truncate, fallocate and write, however, f2fs_zero_range() w/o
FALLOC_FL_KEEP_SIZE still calls f2fs_zero_post_eof_page() w/
writeback=false, so it only zeros cached page, then it zeros
[offset, offset + len) and extends i_size, but [i_size, offset) in the
last block was never zeroed on disk.

So stale data in the last block can be exposed after i_size is extended,
e.g.:

1. write 4096 bytes to file w/ 0x5a; fsync
2. truncate to 4080 -> tail of the last page is zeroed only in pagecache
3. checkpoint (i_size=4080 persisted); power cut before data writeback
4. after POR: fallocate -z 4096 4096, or fallocate -z 4088 4096
5. [4080,4096) or [4080,4088) exposes old data

Let's call f2fs_zero_post_eof_page() w/ writeback=true in
f2fs_zero_range() if i_size will be extended to fix this issue.

Note that even if truncation zeroes post-EOF data on disk when shrinking
i_size, stale post-EOF data may still exist on disk, e.g. it was left by
an old kernel, so it still needs to be zeroed when extending i_size.

Cc: stable@vger.kernel.org
Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file size")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index fcf326e3d19b..cfd5ffbfc324 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1971,7 +1971,13 @@ static int f2fs_zero_range(struct inode *inode, loff_t offset, loff_t len,
 	if (ret)
 		return ret;
 
-	ret = f2fs_zero_post_eof_page(inode, offset + len, true, false);
+	/*
+	 * If i_size will be extended, zero post-EOF data in the last page
+	 * and write it back, so that stale data in range of [i_size, offset)
+	 * won't be exposed after i_size is extended.
+	 */
+	ret = f2fs_zero_post_eof_page(inode, offset + len, true,
+				      !(mode & FALLOC_FL_KEEP_SIZE));
 	if (ret)
 		return ret;
 
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
