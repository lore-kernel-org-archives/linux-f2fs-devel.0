Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240BD606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  1 Jan 2027 11:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q8Qz4RB5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KkjMNHya;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=R3vY8CfQ;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jlod2tDv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=XtbsxGzsqEIxBCBdegrnxfrHaVWRzdgp5xjO4ImK6Ag=; b=Q8Qz4RB5AvomvD+pa3ceDhbm07
	GYO6g3m57S1TJcZQfojDE1X/Uc4xFr9zDHqYR9CnpvNVTtEmRX1CmEF0Aba2P1+Jn63E2j/XJZrXe
	L2LKHHLWlxIqyHNgOQrSip3/7sy+abW1Bxtkc3yfYbxqxqYPTA4cYBSDTNZFnm4n6CBE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjb0c-000000000Tv-2BhE;
	Fri, 01 Jan 2027 11:41:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <karimjobeily@gmail.com>) id 1xjb0b-000000000Tn-1YS1
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:41:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=; b=KkjMNHyah5V2SNrLUwM744P/RI
 cy8Q7gPt0I3+6Gaj5X8HC5Ofklr/Vq7rWtq0zucfnPi+dw6LuwJKRr/X7sybPiWVFZWMKK0poJqof
 194RPlQbKOBjU19Lc0b8dmvntqbpP+aUakdc5OBSmFF873/uF20hmxyFhl/KTuWjJtMY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=; b=R3vY8CfQMqDS2BhX9qxNtL6HHU
 FUorqi11UfbdX9Z6SE5siLqWAmyf3OE+BfEUMECYux9+5iC98Zci4birmhNSknJyz+7VAq9q0Da5d
 qQyDymGSkFVWl0/XvaYigrzEi5J5fV4JDzfQTKiRo9tX+WlCkamrkcis2rJJ2EM3gypY=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjb0a-000000003eR-3SuF
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:41:21 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so55764685e9.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 03:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798803674; x=1799408474; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=;
 b=Jlod2tDvYUqL5JNgGPQbb7ojvbpGpL1hiOhuryHpkiU8QI9y/49bm90TTP/lrpXdI4
 ZvjnBb1agxQabM4uIyflzwzYyVxhpVHqLySuYdFCV4tdiZTSnZSb9KSDDkwyATQLVm/1
 7hEK4Bp+pp/v5RV9Y3j1RPs+SI8NhllqmoduDDh5Hqjk+FJRy9AAMZmsN1ov7F3z5+Lx
 h6XTJoO7MYFkJCJorcfBG/JVFBI28rfcuuu4Kb+pVDzUxqk5MnYMtWR5G7trL/NClYuj
 nXoJEXyPReMfn++/GAYgx7MqxQc7eZbwEaaBTUi4bHb8w8vWN6VeNVzRjQavSDyiIR3a
 S7pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798803674; x=1799408474;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=;
 b=F0ioXu8dWBwPAN5PD1ozd8RIM5MZPQtvT7GuDiuwhCDGcS8frgG9Yf2QgQsVB3MIfF
 PMHZyEexaNU8Utd4ZKgSI8QieIoXlOka5Z71pefxwKXR77AspydrAjSI3o46rAZnYLQ8
 XbXqpMAcOJvDtj84woaW2JNtihUthTdJ5uVPlQ+hDro8HSig6TabDZFEAIl0qyP/prkK
 62ndxH252KrnFto+QNNQWePbtfHrKpa7eHR4BOplNU6IXpP3XuGWWvEZOdZcnRqZHwGU
 LyAHPiXhbEbkW6TL7bRb7JOKdFCaCLU/8cuZkBna5dgltNBTsyIN6J4F6jf9IEFq7byR
 U1Ew==
X-Gm-Message-State: AB4q+uGbREjX93p0Q7pWX/5ein5lyuGe6uLku5EYJoXMNQ8egxDNDK24
 +O8e3sVPLzIWloZ2wo7Z5PclyZULVDbKsHcGme5+hJieI4n1pey3Xhki
X-Gm-Gg: AZFdTZfvmSSuAaW+w/nMfj9ri/8iyrAYXkYGS7fI5U0dys360kZ7GwQzl0z2NDDcI0r
 MGHMUS2/shRUw3zRmrDq5hvaRYvvaQmVzsP0HRkdyyi5ryoAa55SaoWTmLpgC4Ztpqvjy6tVRHK
 ozIqM54J/t0D7CMSCKCGATEXlW84amoJ+DFFa+RlXYZQz9KcY7IavKAvG73Ip8qEn04spFko1jT
 ABCV+Xktw3jwf8yXy1RBcbDX7ygtwK/dhUvpAae7Q2Svs+trIc8Hka89gycL3E6srOFT6ISW9ag
 fB1MVNUYskAARrbchO+wgOX2x1z/ODiVKUCu8lNN/ObvqnRhwJteMV/D6QoMdtpjkAHOYcJ29X9
 OHZG9oTYezk2d5JB4A+GtTyHQ/pYCGKlIOrcvvA3Yox9ICxo27gu4QdA4nu0xhtiBOwYiDrFQoX
 NHZ1cMRPOv25QLyekLCTAsmWvQV+KGwweoCa8pPvNdkJFzq994H3m14emV2Y0RZr1y1xUAD+Wdy
 XfkHOyugku87igUYKlbK3I0KZevyY6ybMTFuGarCM6SbgAlJV0ef4Gw/+7A52JzkeFNm/uO+sYp
 oB9U281nznT3EqaNKu9TsdIF2keCoTkfVzE=
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id
 5b1f17b1804b1-4bdd2beca89mr426336505e9.0.1798803674207; 
 Fri, 01 Jan 2027 03:41:14 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm1198588255e9.3.2027.01.01.03.41.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 03:41:13 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri,  1 Jan 2027 13:41:09 +0200
Message-ID: <20270101114111.455182-2-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101114111.455182-1-karimjobeily@gmail.com>
References: <20270101114111.455182-1-karimjobeily@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjb0a-000000003eR-3SuF
Subject: [f2fs-dev] [PATCH 1/2] f2fs: don't reserve a block beyond i_size
 when punching a hole
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) must not change
the file size.  On f2fs the file is larger after a power cut when the
hole starts inside the file and ends, not block aligned, in a block
that lies beyond i_size:

  # mkfs.f2fs -q -f /dev/vdb; mount /dev/vdb /mnt
  # xfs_io -f -c "pwrite -q 0 500000" -c fsync /mnt/f
  # sync
  # xfs_io -c "fpunch 0 1000000" -c fsync /mnt/f
  # stat -c "%s bytes, %b sectors" /mnt/f
  500000 bytes, 8 sectors
  # xfs_io -x -c shutdown /mnt; umount /mnt; mount /dev/vdb /mnt
  # stat -c "%s bytes, %b sectors" /mnt/f
  1003520 bytes, 8 sectors

The hole ends in block 244, which lies beyond i_size.
f2fs_punch_hole() calls fill_zero() to zero the first 576 bytes of that
block, and fill_zero() reserves the block to do so.  fsync writes the
node block with the reserved block, and do_recover_data() extends
i_size to the end of that block, because the inode does not have
FADVISE_KEEP_SIZE_BIT set.  With a hole that ends 16G further, the
file is 16G large after recovery.  Without a power cut, the reserved
block stays allocated beyond i_size: these are the 8 sectors above.

Commit e8ed90a6d9a4 ("f2fs: keep isize once block is reserved cross
EOF") stopped setting the bit for every FALLOC_FL_KEEP_SIZE request
and set it where blocks are preallocated.  Commit 17cd07ae9507 ("f2fs:
fix to set KEEP_SIZE bit in f2fs_zero_range") set it again for zero
range.  Punch hole was left out.

A block that lies entirely beyond i_size has no data to zero, so do
not call fill_zero() for it.  Nothing is reserved then, and the size
stays as it is.  Today only the last block of a hole can be such a
block, because f2fs_fallocate() returns early for a hole that starts
at or beyond i_size.  The helper checks all three callers, so that it
stays correct when that early return goes away.

An AI coding assistant (Claude) was used to write the power-cut test
that found this, to find the cause, and to write this patch and its
description.

Fixes: e8ed90a6d9a4 ("f2fs: keep isize once block is reserved cross EOF")
Cc: stable@vger.kernel.org
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
 fs/f2fs/file.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 52d645c3a..23a77ddf2 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1517,6 +1517,20 @@ static void f2fs_truncate_pagecache_range(struct inode *inode,
 	truncate_inode_pages_range(mapping, start, end - 1);
 }
 
+/*
+ * Zero the part of a block that a hole covers.  A block that lies entirely
+ * beyond i_size has no data to zero.  fill_zero() would reserve it, and
+ * roll-forward recovery would then extend i_size to cover it.
+ */
+static int punch_fill_zero(struct inode *inode, pgoff_t bidx,
+					loff_t start, loff_t len)
+{
+	if (F2FS_BLK_TO_BYTES(F2FS_I_SB(inode), bidx) >= i_size_read(inode))
+		return 0;
+
+	return fill_zero(inode, bidx, start, len);
+}
+
 static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
@@ -1539,19 +1553,19 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 	off_end = (offset + len) & F2FS_BLKSIZE_MASK(sbi);
 
 	if (blk_start == blk_end) {
-		ret = fill_zero(inode, blk_start, off_start,
+		ret = punch_fill_zero(inode, blk_start, off_start,
 						off_end - off_start);
 		if (ret)
 			return ret;
 	} else {
 		if (off_start) {
-			ret = fill_zero(inode, blk_start++, off_start,
+			ret = punch_fill_zero(inode, blk_start++, off_start,
 						F2FS_BLKSIZE(sbi) - off_start);
 			if (ret)
 				return ret;
 		}
 		if (off_end) {
-			ret = fill_zero(inode, blk_end, 0, off_end);
+			ret = punch_fill_zero(inode, blk_end, 0, off_end);
 			if (ret)
 				return ret;
 		}
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
