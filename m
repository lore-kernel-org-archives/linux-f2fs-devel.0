Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6EE606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QY6di/pt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=nE9OoDkj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gQs1Iu48;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f427YMNo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-Id:MIME-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Anh+wpEaZ5nD6PeVr17PQSBoedpxWjg/rmUU/m97/54=; b=QY6di/ptvdvtBfIWe9GHqwRJbV
	7K1SdYqlVVtTBKobsULhoHh1iF6gWiYko1RxrM+lOPR5dfUmhzy0vcHzLpNA0loWMtYacfHObe7GJ
	2NsXlFdrn9mQ0x+Y5OC+SAOBHy8AtFuhUcqXvNozzAbiV+86Xuf04H11E4btp+vgam9Q=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xggW0-000000006NU-3pPs;
	Thu, 24 Dec 2026 10:57:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xggVk-000000006NE-1oYA
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:57:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id
 :Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qxHnbh54pTuKRLYonHIKafcVTWphYZNKHiMEMDM2CBw=; b=nE9OoDkjFfYOOJrAlamF0mL2M+
 4V+gYP0aScD0IKxAyV+ctZxlFELnFzAuI2CKSOtmfbD1rVGVScupc8KR4D7sqEdxDjdslW96WSq1E
 d1PYLTBN2/FtDEo2PEd18mVWwqzKRLGdVherBWxEEZtjaGx7Tga6e3KBPK0lIgHCTOv0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id:Content-Type:
 MIME-Version:Subject:Date:From:Sender:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qxHnbh54pTuKRLYonHIKafcVTWphYZNKHiMEMDM2CBw=; b=gQs1Iu48Ch9Kc9/uZuAlI0l9L9
 ZuHPAX5FR01iLvgKQ3whEf6GtfgufuDSlsQZ/7ElNP3NtgpV2ON2mq7j4507wrtVVPKxnh+Tq4RHK
 7A4Gz39DkSf/qy4DZGUYBgedjpDp3Fz62Y5uAD0QBox7TgbTeRqMXtx925f4Ie+ObuZg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xggVj-000000006o9-2mgu
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:57:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4966C43D97;
 Thu, 24 Dec 2026 10:57:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798109842;
 b=Dw7L4wcTEqxUha1RAFnv3qFokjvbsGRapxvyHdqBJLqdGv4nC14RaK0NRurvSdrdmK77
 +EymVsyuOEzRB/xKBX2wnLddXdg4OW8j7zMzfj9ZNgP/hb+96eML5MsD7wnKKjzvMM/1D
 dneCSOw6Gt4X06o/XZJEimegwVQiOepUMyZmXlWO9rhVQBhlTSujrIFIBXA94D6uEieOJ
 pO+z4BkaBLVH734nN98WB4Yn7TQY9jtPaDmO/HMSlhIZY4Lg4d2t+hGigZjDp6rxjAEwF
 pxTwupaFybPwy3/ABXvy/If4IL31nJp31nLOJz+v1c6fn0e16Phez/nKmyNwXMIGrfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798109842;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=qxHnbh54pTuKRLYonHIKafcVTWphYZNKHiMEMDM2CBw=;
 b=F6DfU1c2xXl8qnJc1XZJ3i7Y2RH3gERJ1ADe9sGwPDbUEyWTxfwT58GsdtsAfOFd/0Ku
 6rdItG32E97G1i0VM3nvqcATv0QUXp2NZ44smSKRZg5X7fZGPm0RMqsmUqNfYPtDTmAg/
 mfZ3eg181x+ISDZQ4xQPYC7z3lzdOmDftKVnUpQF9NdGmUkwIJT57xHcd53yQLX9V/9hU
 pZXDW7nqv9ukTFYQMSqSLHNAB97fbaycGp2XNsRxvM3CYdT80XOfgw3UO+Azi5HveluU5
 yg7FINTiSZdD6M0GAe7PzWQZ3vOrKy6xolNHGH1qKjxtf2uuI2bCipMTZQW0ilwERwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 983EB1F008B4;
 Thu, 24 Dec 2026 10:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798109842;
 bh=qxHnbh54pTuKRLYonHIKafcVTWphYZNKHiMEMDM2CBw=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=f427YMNofg75wft/tiKvz9ONgdKaO/8BdyDeixlroR6Ld3eSevJFfzmzxyJkrkYY3
 1u+IptwLXewDPN5X6jvODcrS+EiyGxqeTImuJ6tsEOPGF6+4JZnl208EuX6fsdA6k4
 Aa31alTmVFrW8nMzZ7h/gceetkcuk4y3dmjjCqlhDl/qWK9hw9kVSylprZj3Ja/qoq
 8wN7/R6iTAyOScZL1ziCPgQiA2jwLupkaF3EJvsYeKD3O729j6aeD4nD+lOBzcJynm
 plqC6zqEgPzY/WHVK+x1HChVNmNUPCWYHuLp/qVIpO73odLkUgrKM9w+rqZk5qErg1
 qkRQ7WABdhXDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E403A574B9;
 Thu, 24 Dec 2026 10:57:20 +0000 (UTC)
Date: Thu, 24 Dec 2026 19:57:21 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-f2fs-append-nowait-v1-1-2fe31f1ccc76@samsung.com>
X-B4-Tracking: v=1; b=H4sIAJD6LGsC/x3MMQqAMAxA0atIZgM2FEWvIg7VJpqlllZUEO9uc
 XzD/w9kTsoZhuqBxKdm3UOBqStYNhdWRvXFQA21hsiikGR0MXLwGPbL6YEyW8vcd2JmDyWMiUX
 vfzpO7/sB75Is3mQAAAA=
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109840; l=4736;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=T5HXvh1xqsYS6Vt1qyQ0VuhlNYlcclArlOeELiDsYp8=;
 b=OiT8TWx8ahh1E+n6ToUi8BBdvU0xMoPYvxOOQECJOgLyXjX4IPDJd49NpJdQgQbOYBr+kllZW
 KHANR/MhpX6D49iY4pVM7n0MsFiZ3Z6bEntiga/dWg1q76CCztM68Pi
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xggVj-000000006o9-2mgu
Subject: [f2fs-dev] [PATCH] f2fs: don't wait for the EOF block if it is not
 on disk yet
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
 linux-f2fs-devel@lists.sourceforge.net, pdaejun@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

Growing a file from an unaligned size writes the EOF block and waits, so
that old data behind the EOF cannot show up after a crash. This makes
every small append synchronous, in every fsync_mode.

A reserved block has no old data on disk. Zero its tail in the page cache
and leave it to normal writeback.

Blocks that are on disk still wait, and so do compressed and pinned files.
As with any new block, old data can show up if the power fails while its
first write is in flight.

Write requests until the last call returns, in a QEMU guest with a virtio
disk:

  workload                                    before    after
  20,000 appends of 100 bytes                 19,948        8
  100 bytes every 10 ms for 60 s               5,687       67
  5,000 inserts, growing SQLite WAL,
  synchronous=normal, no auto-checkpoint      10,522        2
  5,000 appends of 100 bytes + fdatasync      19,929   19,929

Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file size")
Fixes: fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
In a QEMU guest with an NVMe SSD behind the virtio disk, the median 100
byte append without fsync() fell from 15 us to 1 us. With an fsync() after
every 100 appends the guest did 67,900 appends per second instead of 38,700
(median of 8 runs). With one after every 10 or every single append the rate
stayed the same. generic/794 passes, and fstests in the default mode, with
mode=lfs and with fsync_mode=strict show no new failure. They ran with my
other pending f2fs fixes applied.

Once the block has been written, an append into it still writes and waits,
as in the last row. So does growing a compressed or pinned file.

This also applies to fsync_mode=strict. The base writes the block before it
changes the size. Without that, four cases get weaker. Other newly written
blocks have the first three problems today.

- Data in the block that was never synced can read as zeros after a crash
  that keeps the larger size.

- If the first write of the block fails, the call that grew the file has
  already returned success. A later call such as fsync() returns the error.
  Old data can then show up in the whole block, today only before the old
  EOF. An O_DIRECT write that falls back to a buffered write also returns
  success.

- If a checkpoint, or a sync of another range of the file, completes while
  that write is in flight and the power fails, the whole block can hold old
  data.

- A store behind the EOF through a shared mapping that races with
  ftruncate() or F2FS_IOC_MOVE_RANGE can stay visible in the larger file.
  With write() and fallocate() it can today.

Jan Prusakowski's pending "f2fs: zero post-EOF data regardless of
fsync_mode when extending file size" never waits when a write starts at the
EOF. This patch still does if the block is on disk.

The patch looks the block up again because fill_zero() does not return its
address. Passing it up through the helpers would make the backport larger.

Commit fda0c0dcefc2 is in the dev branch. Both commits in Fixes: are marked
for stable.
---
 fs/f2fs/file.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c30162..d8a1fb35a2 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -43,6 +43,7 @@ static int do_zero_post_eof_page(struct inode *inode, loff_t new_size)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	loff_t old_size = i_size_read(inode);
+	struct dnode_of_data dn;
 	unsigned int offset, len;
 	pgoff_t bidx;
 	int err;
@@ -67,6 +68,23 @@ static int do_zero_post_eof_page(struct inode *inode, loff_t new_size)
 	err = fill_zero(inode, bidx, offset, len);
 	if (err)
 		return err;
+
+	/*
+	 * A block that is still only reserved has no old data on disk, so
+	 * normal writeback can take care of it. A compressed cluster can have
+	 * data on disk behind a reserved block, and fallocate() on a pinned
+	 * file gives a reserved block an address without writing it.
+	 */
+	if (!f2fs_compressed_file(inode) && !f2fs_is_pinned_file(inode)) {
+		set_new_dnode(&dn, inode, NULL, NULL, 0);
+		err = f2fs_get_dnode_of_data(&dn, bidx, LOOKUP_NODE);
+		if (err)
+			return err;
+		f2fs_put_dnode(&dn);
+		if (dn.data_blkaddr == NEW_ADDR)
+			return 0;
+	}
+
 	return filemap_write_and_wait_range(inode->i_mapping,
 				old_size, old_size + len - 1);
 }

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261224-f2fs-append-nowait-fb44ee97f1bd

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
