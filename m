Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278C8606A6B7
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Uwl+VGqo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=k6MS2mXW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LvKPJkhW;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TQwBnKYS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=fRy3Nt3YJLzc3J+9QbwDO3sVZDiZIQAteLYkxsHWQMA=; b=Uwl+VGqo2mpJCuasUJxiCXkDl2
	swhJAfZ4O4ijkwJ1swF4NACrn/rRmyU2QKNMpZMoJtHbBlIC2kX9wxVCUi6yy53RYumvHOZjQPPhg
	5ygkxIXeG1sM8nhGJOY+diDIUa6Q2YDoVW43jDXpIo9BVXObyPcwo03oUxTMAhCZLfFI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiSxI-000000005Fx-2kYU;
	Tue, 29 Dec 2026 08:53:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <foresthhys@163.com>) id 1xiSxG-000000005Fq-3CbN
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 08:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BUaBxg4K+CBx/PycdcUSh5hBpL8P9cgSb2h+Uedg/A4=; b=k6MS2mXWs9ThG8x7olKwoCnPsC
 ZItaKIIN/tdkc8ldhnSrL2s3CEpT6krW2jbgs/t3IdS+FEX4eEySEdYfkWj0s4hiTRWqlMC1nhiXz
 UeAenR74JCpxrFuSl+d+Z3ZIwq7hnxEvJkrpRCj0vWLKLASBMY5/xdfac5uNLICeIwRY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BUaBxg4K+CBx/PycdcUSh5hBpL8P9cgSb2h+Uedg/A4=; b=LvKPJkhW7eKUBiFmqeRF+GlMPK
 3eJB6U1EDoV9+vfDSBhoUnOlnwprboqsLqOBPPJwTCS+vz6P/qjqe8oZ1RlsWl+DfosnWweILwjHN
 Y1hK9xMLTWa+cemYaLqCR2F5opXUa28Zc6mkdOH+dsmrCEGlwLtHHkZUbAq/DU8fAsu8=;
Received: from m16.mail.163.com ([117.135.210.2])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiSxF-0000000030U-0G2E
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 08:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=BU
 aBxg4K+CBx/PycdcUSh5hBpL8P9cgSb2h+Uedg/A4=; b=TQwBnKYSgbQ15+A1iV
 8BGi97ErmeZBFt1Z2dz5aicok5UTz25ISQb/6+3lw8NIA/WS1Vh88CgkkO0q5yyE
 Cn/uOipNY8V5elxhcBq9VfZ7+dx2fCgpy+R9/u/bHO4m0VCgEYCyPZ43yXppDWTM
 w5Mx7KNzO6U3wcyHDjJ+iSIR4=
Received: from user-ThinkStation-P920.. (unknown [])
 by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id
 _____wDnb6vndDNr7u+vRA--.16708S3; 
 Tue, 29 Dec 2026 16:52:57 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Tue, 29 Dec 2026 16:52:53 +0800
Message-ID: <20261229085254.3232230-2-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261229085254.3232230-1-foresthhys@163.com>
References: <20261229085254.3232230-1-foresthhys@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnb6vndDNr7u+vRA--.16708S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrykGFW7tr1ktry8CFyDJrb_yoW8Ary8pF
 W5KFZxtrykArWxWr92ka1DXas5KrWIgr47WFykW34kAw1qqw1FgrWSkFy3uF15GFyxXF4Y
 qF1UK34UW3yjvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bbo7NUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzwn+BmszdOlrHgAA3O
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiSxF-0000000030U-0G2E
Subject: [f2fs-dev] [PATCH 1/2] f2fs: remove file privileges during move
 range
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS_IOC_MOVE_RANGE changes the contents of both its source and
destination, but updates only their timestamps directly. It never applies
the normal VFS write cleanup, so setuid/setgid bits and file capabilities
survive replacement of executable contents.

Call file_modified() for both files after validating the ranges and while
holding the inode locks. This removes file privileges and updates
timestamps through the normal write path, so the manual timestamp updates
can be removed.

Fixes: 4dd6f977fc77 ("f2fs: support an ioctl to move a range of data blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

 fs/f2fs/file.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad4..4d99847e843d 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3307,6 +3307,16 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 			!IS_ALIGNED(pos_out, F2FS_BLKSIZE(sbi)))
 		goto out_unlock;
 
+	ret = file_modified(file_out);
+	if (ret)
+		goto out_unlock;
+
+	if (src != dst) {
+		ret = file_modified(file_in);
+		if (ret)
+			goto out_unlock;
+	}
+
 	ret = f2fs_convert_inline_inode(src);
 	if (ret)
 		goto out_unlock;
@@ -3355,12 +3365,6 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 	if (ret)
 		goto out_unlock;
 
-	inode_set_mtime_to_ts(src, inode_set_ctime_current(src));
-	f2fs_mark_inode_dirty_sync(src, false);
-	if (src != dst) {
-		inode_set_mtime_to_ts(dst, inode_set_ctime_current(dst));
-		f2fs_mark_inode_dirty_sync(dst, false);
-	}
 	f2fs_update_time(sbi, REQ_TIME);
 
 out_unlock:
-- 
2.45.2



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
