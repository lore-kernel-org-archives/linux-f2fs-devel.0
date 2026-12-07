Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60024606A339
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JHHUOhut;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mr4M42Uz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UgPZJLi1;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YogPVC/r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=akFeFddBQeK6p+QrB/YsgwZbWTYaGCJhI3njtoNhQDw=; b=JHHUOhutMDNa356ubPnQkFEcx4
	CSndfl9odrR6pjWlIm24acTAOA8G/UDvfzZJ6d8bu9/RIxADeLf/zzq0nbPI3dMleycHVSFhRKx3i
	fHopTfPind56pDoe/zIm3JiRxk834JGBdHtCaT5iyAfLqmid7JapZoO17qHMTZeYSESM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaWja-000000000D2-0W8x;
	Mon, 07 Dec 2026 11:18:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xaWjZ-000000000Cu-0ky1
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pacAxRYBqQseqJEI+kXclSbv4wn1gHnbA+88brVgcp8=; b=mr4M42Uzg3imzXWDf58NpNSyEP
 mMQSP8HD3WB/KmR182GTgaa2ZDaAz6EPJPIacDb1FOG5i0C4FLZOc4y8SIhpWzNLm5gASoYU3yMb+
 P73sz5jL+ua3Y1ZZBROB8/N3adizLk0mtyj5Le0phiQpg/eI5t3gtleqLG4cmST3zq3c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pacAxRYBqQseqJEI+kXclSbv4wn1gHnbA+88brVgcp8=; b=UgPZJLi1Y1suWKQyA9iqKSB4fr
 ymMqtZE4jVE0DFNOkZWvw+yKf0U4OXVnvJG7zje5b/klZSbUiJiElUKn9zvgDV7XrS89NMh+k/8ci
 MaloRbvOSn00kGz9O+LmZH74I3USnTUeHZyUDP5cWx4J+Bkn+eYjieMSjKkxjTupmlTM=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaWjY-000000000qX-2yHk
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6467B4117F
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 11:18:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D281F00A12;
 Mon,  7 Dec 2026 11:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642291;
 bh=pacAxRYBqQseqJEI+kXclSbv4wn1gHnbA+88brVgcp8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=YogPVC/rotO2KGoLmYiNzscs1nDav5ROyXOoz+jqpFa4yfXEftyzx4meANPuWWiUJ
 mwvdkmucDqMbw/PHrY2LH4R7tnqUxKGuPJVrJaCW1qvvj4SwA8wLyoebuurVnwhXuI
 oTrZDfSAo1s+MUH884xCv2KabeduyD1jU7e1F6bo/C5HzPtezIZG7ZHZIwDN63YZYD
 iybfs7lF2kXWZr6ndb4SosBWwHUalpiwS1kDrwiVkQ/Ouflc9HDUmSDJlZvCDSn2xV
 ol4MYFROlutYmcl3k13YJYztwAdZ8fofJrpH3XGhgTmheHGiF8Q0sQTmt0MLvv5c8R
 ouD8V/qCXOwGw==
To: jaegeuk@kernel.org
Date: Mon,  7 Dec 2026 11:18:04 +0000
Message-ID: <20261207111801.3397360-8-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
References: <20261207111801.3397360-6-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaWjY-000000000qX-2yHk
Subject: [f2fs-dev] [PATCH 3/5] f2fs: fix to avoid zeroing post-EOF data of
 atomic file via original inode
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

ftruncate(), fallocate() w/ mode 0 and write past EOF can extend i_size
of an atomic file, then f2fs_zero_post_eof_page() zeroes post-EOF data
of the last block and writes it back via the original inode, however:

- once the last block was written back to cow_inode, it loses its atomic
flag, so its uncommitted data is written to the original inode, which
can't be rolled back by aborting the atomic write.
- fill_zero() reserves block for the original inode outside the atomic
write.

e.g.
1. create a 4080-byte file w/ 0x41; fsync
2. ioctl(F2FS_IOC_START_ATOMIC_WRITE)
3. pwrite 16 bytes of 0x42 at offset 0
4. sync_file_range() writes the block back to cow_inode
5. ftruncate(fd, 8192), fallocate(fd, 0, 4096, 4096), or pwrite past EOF
6. ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
7. [0, 16) of the original file is 0x42

SQLite may hit this w/ 16KB blocks: its file size is aligned to its 4KB
page size, not to the block size, so appending a page in the atomic
write zeroes the partial last block via the write path.

Atomic data will be committed from cow_inode, so let's skip zeroing
post-EOF data via the original inode for atomic file in
f2fs_zero_post_eof_page().

Cc: stable@vger.kernel.org
Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file size")
Fixes: fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index b15b556f4a40..376576c1d283 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -86,7 +86,12 @@ static int f2fs_zero_post_eof_page(struct inode *inode,
 	if (lock)
 		filemap_invalidate_unlock(inode->i_mapping);
 
-	if (!writeback)
+	/*
+	 * Don't zero post-EOF data of atomic file via the original inode, its
+	 * last block may hold uncommitted data, and atomic data will be
+	 * committed from cow_inode.
+	 */
+	if (!writeback || f2fs_is_atomic_file(inode))
 		return 0;
 
 	return do_zero_post_eof_page(inode, new_size);
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
