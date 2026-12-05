Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58AF606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Sat,  5 Dec 2026 02:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F5XpgWMO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gWvvyM+0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MZiK7Kk/;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzU0RUQK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=CG9zNv7RFGDjlMdDYu5/SILXrBcDFBynSmH0ywdZk3I=; b=F5XpgWMOh2cNyxl3jcpyuIiULh
	IXstTy+FxxwSofaI5Y1gvtkMr+TY18vhtmIsHFj4iycZ6a5wERR6R8OHoRzJghOSrQuU0qOdQhfDq
	COqEGQ2im1nV+/X/+rZkmxB4O5wcJzOVAkOtGtBKd1DjlzVP95ntKxfYnM27yHmW3aD0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZfP5-000000002xo-2CCx;
	Sat, 05 Dec 2026 02:21:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xZfP2-000000002xN-29Ux
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 02:21:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ixn572RpN3W2l606NscNB8B40QRxii/XBCwe5Z9rQkE=; b=gWvvyM+0mgGUtqwcJfXeZwxXa8
 gOqUfyoO71spGxYZMS6G3v7ZsUdx9hoVvaMRRcfN7j5ZBabEibC3IkSrfxV5I+cyvEZC9VChnNR3a
 gUrDNQhoWrQhcvZsJ3/kLxZ3nRD0MeeNkO4fmDoxZkUulQvXyY2mBlWrFN6RLZqbp294=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ixn572RpN3W2l606NscNB8B40QRxii/XBCwe5Z9rQkE=; b=MZiK7Kk/icng1MhnTTF5TpLLqp
 kBxqEB+TuRt31wLWJQHhj9mJSOKtcshOxpvZ1y4VWhQarGZPBLOOaI0ziEIivcgDiq6W+qm5pAbPX
 DS6Q1gg1H5OrfnAaH0WG8G+AW0x09rV2bjT24N/QIaEjsH0ehUY27zDo7DG8I0chSlMY=;
Received: from mail-dy2-f5.google.com ([74.125.229.5])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZfP1-000000002az-46zL
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 02:21:32 +0000
Received: by mail-dy2-f5.google.com with SMTP id
 5a478bee46e88-386a9c93b4eso1168708eec.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 18:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796437286; x=1797042086; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ixn572RpN3W2l606NscNB8B40QRxii/XBCwe5Z9rQkE=;
 b=pzU0RUQKkY6HspHlTsEULqwwlNWRgIQ/o4IvWUPv/F5yOdSBn7xnVAXKRvV5q5BvtT
 M1ZCYTC8y7SwIOquH8N5Ayqdv6CJGpnS67l5JP01kZhl2IVIW9m4YA2RDiFatestLa4e
 jAnx4gsfG8hBrParKxs9e/Gil7iBt5QqNX2GrHcWFQKBZVhOgesMsN+H+YDMMMDKBWXb
 YuVZ4KbVC+8lYBaQvUW2o0h3+Q2W4pXn8/TttU0s7uuUY3KR1LAhmWvBqxjjo1FNXz/E
 8HNwD8LyA6ebyYn6opq9a9NJeewaBewMe07+NRyiTHem+vEuh788aiZojTt/JT8ISIDi
 WMvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796437286; x=1797042086;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ixn572RpN3W2l606NscNB8B40QRxii/XBCwe5Z9rQkE=;
 b=yBofTpUTfshucm7drj4e/pnJZn7wxiiCzTQEzzil9DDZ0GKIaSD6Fmb8MeYFH59lq9
 N3VhkE8KN8dMunos1lfZPFdCzpdE6zakmY42aHYW/QdJfuzaqnqTIAAZbXuOfjPvKCMD
 3j5hT3IeCOYlYc+eTxfINKMrPMvzLVmNIFNYmKDY/1em2eL9dHn3vGqNbborRK1sUAm8
 VkUwY76QS3VCdIj4NV7LuUqU4kLS5y15TFbHyiChAJzaQiZzSQat2HyM3NvdXw/TMd+3
 gX31LOvcbj4rmN4XE5eWGc/KZ+0CTGXe0s+ic+TK+2ahWgXCXeEWo30/2LeAx5tcHFo6
 p2nA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5HbH8U82COKQc9GeYN0UYcSBITyBbht1eRsdDFCz+9BprsZVYnxhEjRrak1bcc8qPXWXelYcvryET+H4fKi/H@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH1DHe+DagBSSstGcYq0oertg3HBoAXKhtzxRhoEm3HPVb+X74s
 hZ6SyXeOB7QFFCYkYqQ1lbmfg2LJ0CYuVX8xd/EMc+M8oz108+QZw/dR
X-Gm-Gg: AZFdTZeQ98HwR029hiFJctapco/jWWLXE3giOkeYVzi5Lqj5+yu+VuJo2tIYrTqL7Z/
 JZ6IS3kNxbSRKFOmuFOQC/nDjrm7+c2LViJeu6qjZa+9Vzm1DahLxLHMelxFrNbYqC4/DpW6lVB
 xmSpExSI5yGfNYXAeYmTxxVpaKeCiKF66KwO8atYs8FDc0IZXWLTUVpykJXzW1GMzWu8GS4xK9h
 NXg+IZzBYhBqgkHwTvkHKzzLVW/6DUO1ET4yCqlOWvX1+/vUNjq8MDacRC+gpazNiFaibbxvE2v
 GpuoZmMI8Cm73uiLQxms4z8IBQyaYLF4lU1s8hzTbscaLvLsS/9LZ+/+1q74rKQnhF4K6ArAADX
 Nzu5SZ36M2kRt7c7sjp2rV/siMOOAh0dlb5FL+wb20eECQV4nz/SwlkGK/VBp+v8DS4UW3xYT41
 8ts/wKA6k9wCdF99bXQIfk35rAMYpnvwHMqD0XMAwRr/0hIA93QsiAg7NoL3PtyKMtHt3m8DJOq
 gVnbWx23/QHypgIETRe0VaNQCTcloDxoBS9Z3JdxX88SbJEjU3Iw9SFiEFO3Qw7SNTu7psoHXeI
 OhvI8rR6ZDtNyTsZacCxPFKupRMKjMhlofu4+Wx/vbzs7xpGfYzby1x4oAabMmnx+07O76x/49F
 uvBn0QfpCvZCkkITkuJTl/zY7bX5DVLSgxnSENQRahT5ezvrrMc/YIV5tjAfVug==
X-Received: by 2002:a05:693c:864e:10b0:386:ebc5:4747 with SMTP id
 5a478bee46e88-387520dbf49mr4155163eec.11.1796437286282; 
 Fri, 04 Dec 2026 18:21:26 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c17a3sm15373886eec.11.2026.12.04.18.21.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 18:21:26 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Sat,  5 Dec 2026 02:21:11 +0000
Message-ID: <20261205022111.49900-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205022111.49900-1-dennylin0707@gmail.com>
References: <20261205022111.49900-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xZfP1-000000002az-46zL
Subject: [f2fs-dev] [PATCH v2 2/2] f2fs: zero preallocated blocks of pinned
 files for unprivileged users
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: dennylin0707@gmail.com, lizhijun3@xiaomi.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fallocate() on a pinned file allocates blocks without zeroing them, so
reading the file returns whatever the blocks held before.
Documentation/filesystems/f2fs.rst describes this as "zero or random
data". Commit cad3836f9eb2 ("f2fs: allocate blocks for pinned file")
added this while F2FS_IOC_SET_PIN_FILE required CAP_SYS_ADMIN, but
commit b13bdf03bb80 ("f2fs: allow all the users to pin a file") then let
any user pin a file. Since then any user can create a file, pin it,
fallocate() it and read back data of files that other users have
deleted.

For callers without CAP_SYS_ADMIN, zero out the free blocks of the
pinning section before they are allocated to the file, after dropping
the discard commands which are queued for them. The blocks are zeroed
before the allocation rather than after it, so that a concurrent read
never sees the old data and the blocks which the file already had are
not touched.

Fixes: b13bdf03bb80 ("f2fs: allow all the users to pin a file")
Cc: stable@vger.kernel.org
Suggested-by: Chao Yu <chao@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/f2fs/f2fs.h    |  1 +
 fs/f2fs/file.c    |  3 +++
 fs/f2fs/segment.c | 38 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index e9ef37be869e..c9fea5a2437d 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4334,6 +4334,7 @@ int f2fs_allocate_segment_for_resize(struct f2fs_sb_info *sbi, int type,
 					unsigned int start, unsigned int end);
 int f2fs_allocate_new_section(struct f2fs_sb_info *sbi, int type, bool force);
 int f2fs_allocate_pinning_section(struct f2fs_sb_info *sbi);
+int f2fs_zero_pinning_section(struct f2fs_sb_info *sbi);
 int f2fs_allocate_new_segments(struct f2fs_sb_info *sbi);
 int f2fs_trim_fs(struct f2fs_sb_info *sbi, struct fstrim_range *range);
 bool f2fs_exist_trim_candidates(struct f2fs_sb_info *sbi,
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 2f36869a7cdc..9036c55d3884 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2194,6 +2194,7 @@ static int f2fs_expand_inode_data(struct inode *inode, loff_t offset,
 	if (f2fs_is_pinned_file(inode)) {
 		block_t sec_blks = CAP_BLKS_PER_SEC(sbi);
 		block_t sec_len;
+		bool zeroout = !capable(CAP_SYS_ADMIN);
 
 		if (map.m_lblk % sec_blks) {
 			blk_start = rounddown(map.m_lblk, sec_blks);
@@ -2231,6 +2232,8 @@ static int f2fs_expand_inode_data(struct inode *inode, loff_t offset,
 		}
 
 		err = f2fs_allocate_pinning_section(sbi);
+		if (!err && zeroout)
+			err = f2fs_zero_pinning_section(sbi);
 		if (err) {
 			f2fs_up_write(&sbi->pin_sem);
 			goto out_err;
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 61be4dbf76db..131d6e325f11 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -3567,6 +3567,44 @@ int f2fs_allocate_pinning_section(struct f2fs_sb_info *sbi)
 	return err;
 }
 
+int f2fs_zero_pinning_section(struct f2fs_sb_info *sbi)
+{
+	struct curseg_info *curseg = CURSEG_I(sbi, CURSEG_COLD_DATA_PINNED);
+	block_t blkaddr, blkcnt;
+	int err = 0;
+
+	mutex_lock(&curseg->curseg_mutex);
+	if (curseg->segno == NULL_SEGNO) {
+		mutex_unlock(&curseg->curseg_mutex);
+		return -ENOSPC;
+	}
+	blkaddr = NEXT_FREE_BLKADDR(sbi, curseg);
+	blkcnt = START_BLOCK(sbi, GET_START_SEG_FROM_SEC(sbi, curseg->segno)) +
+					BLKS_PER_SEC(sbi) - blkaddr;
+	mutex_unlock(&curseg->curseg_mutex);
+
+	f2fs_drop_discard_cmd_range(sbi, blkaddr, blkcnt);
+
+	while (blkcnt && !err) {
+		struct block_device *bdev;
+		block_t blks = blkcnt;
+		sector_t sector;
+
+		if (f2fs_is_multi_device(sbi)) {
+			int devidx = f2fs_target_device_index(sbi, blkaddr);
+
+			blks = min(blks, FDEV(devidx).end_blk - blkaddr + 1);
+		}
+		bdev = f2fs_target_device(sbi, blkaddr, &sector);
+		err = blkdev_issue_zeroout(bdev, sector,
+					   SECTOR_FROM_BLOCK(sbi, blks),
+					   GFP_NOFS, 0);
+		blkcnt -= blks;
+		blkaddr += blks;
+	}
+	return err;
+}
+
 int f2fs_allocate_new_segments(struct f2fs_sb_info *sbi)
 {
 	int i;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
