Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF3A606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gpKKSC/i;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ucz0rHS0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mlb2ye1e;
	dkim=neutral header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WlhvSvt1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Mime-Version:Message-Id:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8c0ZL7n2EDhWvSTd/2eNyt+u/MrGMgobhMu6lZHdPjI=; b=gpKKSC/ihPbPbs1WV5ogjJubsk
	qnplmspsEPZV1clAoheh97RjZNgJ5ghkpXPqMEXERxdn48i8FN/D+8IlrFVhV8glgdF67lZ9O2Iv8
	qguv+nJPOsbGx52KijSO53RKa7Y5+6W6aofTekqTR1h/6KZW/+u9YHZSC5l+gRPTXyi4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcQ7c-000000007qQ-3s69;
	Sat, 12 Dec 2026 16:38:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <luojiahao.fs@bytedance.com>)
 id 1xcQ7E-000000007p4-31Aa
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 16:38:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=From:Mime-Version:Subject:Cc:Message-Id:Date:
 Content-Type:Content-Transfer-Encoding:To:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GjFkmap4LYUhUMQRxH+Bg+UNE2+NKl6vptx1iZvqfag=; b=Ucz0rHS0AvYm9kDSXM39UWaVrX
 LCz7g1vF6dsZ6ziveD2y+2h9piDATAjOqXoryYHk7glnioixDxiKMnE0JPD2RzkapJEebyMteBe4d
 oURiVzRvYd/zTOzmFoUnY6Cs4j1B83+HdRBqf75Gurh+NBGBL94y9XTGG6x2um3Zipjg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=From:Mime-Version:Subject:Cc:Message-Id:Date:Content-Type:
 Content-Transfer-Encoding:To:Sender:Reply-To:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GjFkmap4LYUhUMQRxH+Bg+UNE2+NKl6vptx1iZvqfag=; b=mlb2ye1ep5YyPxy40SB0DzHC3w
 CkbY1jTQBtMm3Qa41nW1H88HNPWR0eiXGcSpN6AAzMMstBF9iO6tjQe8ZOVR2GNbN7/pUM8x4WMLR
 ZnDUM3m0BzHlN5J1v150QYE2QPLLSwzIf2o70iQcwPYMHsTUbqTEnNnI8JQ7xFWmjSsY=;
Received: from va-1-114.ptr.blmpb.com ([209.127.230.114])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcQ7D-0000000057t-0wKa
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 16:38:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797093501; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=GjFkmap4LYUhUMQRxH+Bg+UNE2+NKl6vptx1iZvqfag=;
 b=WlhvSvt10SCvbPvkxcXNARjbCvYF/l7hGN5R7+7Gd9xdasbos5/myazfZK4cdZymjfGeKZ
 cVnWZgwzvsKgpzQLkrlqYVRyUGw1WBP+BjT3PaH4ntADqgDRje829eN4ZxBFshSUuFHmCr
 8KGKebGptsuoGwmTm5L5tWG03EkDoziOX6KTdsNTYmdo0isjIHodA0Aki1PNtfIoQDVEwu
 omp2Wpo/SXycidLW0OYUb7df235k73C9ji4aijWI6CdZgXrd+UUxQyYHNnWa5lJKeyc2YB
 YR3Yl2LC7m+nlFe0/ejey4+c/r6Nuh/98zvLfeHe8hxwl47IjCpHn75HPoA8mQ==
To: <jaegeuk@kernel.org>, <chao@kernel.org>, 
 <linux-f2fs-devel@lists.sourceforge.net>
X-Lms-Return-Path: <lba+26b1d787b+63e604+lists.sourceforge.net+luojiahao.fs@bytedance.com>
Date: Sun, 13 Dec 2026 00:37:56 +0800
Message-Id: <20261212163756.2906324-1-luojiahao.fs@bytedance.com>
X-Mailer: git-send-email 2.20.1
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcQ7D-0000000057t-0wKa
Subject: [f2fs-dev] [PATCH] f2fs: reject fallocate() on compressed files
 with released blocks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jiahao Luo via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: Jiahao Luo <luojiahao.fs@bytedance.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS_IOC_RELEASE_COMPRESS_BLOCKS gives up the blocks reserved for the
clusters of a compressed file and marks the inode with
FI_COMPRESS_RELEASED, so that the reservation can be restored later with
F2FS_IOC_RESERVE_COMPRESS_BLOCKS.

fallocate() is still allowed on such a file.  Its preallocation path
reserves every NULL_ADDR block in range, including those inside the
released clusters, without the accounting that the release and reserve
ioctls maintain.  After

    fd = open(file, O_RDWR);
    ioctl(fd, F2FS_IOC_RELEASE_COMPRESS_BLOCKS, &count);
    fallocate(fd, 0, 0, size);
    ioctl(fd, F2FS_IOC_RESERVE_COMPRESS_BLOCKS, &count);

a file of four clusters that saved 12 blocks is left with
i_compr_blocks = 0, the reserve ioctl reports 0 reserved blocks, and a
second release fails with -EPERM, although the clusters are still
compressed.  The counts only recover once every cluster has been
rewritten.

Writes and mmap writes already refuse released compressed files, and
f2fs_setattr() refuses unaligned truncation on them for the same
reason.  Refuse fallocate() as well.

Fixes: c61404153eb6 ("f2fs: introduce FI_COMPRESS_RELEASED instead of using IMMUTABLE bit")
Cc: stable@vger.kernel.org
Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
---
 fs/f2fs/file.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..ccc806660954 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2368,6 +2368,17 @@ static long f2fs_fallocate(struct file *file, int mode,
 		goto out;
 	}
 
+	/*
+	 * A released compressed file has given up the blocks reserved for its
+	 * clusters.  Preallocating into it reserves blocks in those clusters
+	 * without the accounting F2FS_IOC_RESERVE_COMPRESS_BLOCKS maintains,
+	 * leaving i_compr_blocks stale, so refuse it like a write.
+	 */
+	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	ret = file_modified(file);
 	if (ret)
 		goto out;
-- 
2.20.1


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
