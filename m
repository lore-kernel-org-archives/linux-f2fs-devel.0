Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56916608BA76
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=j0wEWcwz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kuXPLU9W;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=U+ZKA6M2;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGACbXxA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1GB5ZHX2rN9lEbsW0gq7//JH7REB3AUn0/p0+hQ07Zs=; b=j0wEWcwzj+oYFMTmGbiL6Rwapk
	GA++qrPpOnzwwJFgOQXz1kwNsIvG/iRpMnpcA/loYCQPRKciNUxTI/DFxl36TTLcX30IQ1XEBnqxP
	fpM/at4ZTUZ8rYwKfjc65sr/EXMNBWO35VOYia8d28ABW5cRJJYQQ1EK/0f3rx+P0SfQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhU2-000000007Oo-0JUh;
	Mon, 21 Dec 2026 17:47:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhTz-000000007O9-3IPD
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ofXBM7nnjfag5tEpRd7QiV9p1CIXYkxy8cOL5UjiyPY=; b=kuXPLU9Wzt2wUFMhNiJKMXbGS2
 eFWmNBbd+L7HywVGii/cNQ6Z2vfDHaV62owdjjpxc4rPrY0X1bg+yA+rPpLFeW/LdHrEjyZc94x0H
 u2eiOehekSbFOYlqSP1fOmBKMKqUVzhR0ejxtnQNJ4n84ZRPbtpQHni8GR1IUIcSRwIs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ofXBM7nnjfag5tEpRd7QiV9p1CIXYkxy8cOL5UjiyPY=; b=U+ZKA6M2ARCVyUwSv+Domrj0wl
 4RIhLQ+YT7z3nD9+8nqqfwoUNeFPBg4zSRHQPiA6d/Unskr4y/IL1exXal6c4CRmvXO2gHqEyo9ak
 r7+/m+8wbbbTsqTWMXLxXZnJ3m+11samkl+ajCGyp8p0BP7A+La7kxccYqBMZfHIQDN0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhTx-000000000pi-496a
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:47:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9FDC43F3F;
 Mon, 21 Dec 2026 17:47:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD681F000E4;
 Mon, 21 Dec 2026 17:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875248;
 bh=ofXBM7nnjfag5tEpRd7QiV9p1CIXYkxy8cOL5UjiyPY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ZGACbXxA9gOSx+bZj1z2OA9JpJXbSeBq30QP9dbk3HHO1D1tTat+2Ryv+E/mpynCn
 6QrY8OUfvP6jE4Rx4WUThN85Zfzy+PA4TAOV6oNoA0oJoTd2K/z5VYkt9DiQVqhkAX
 l8QEWn5G5kHdmNr9gMxqvqWANhkf/LUjvWqLjoKN79hvDPLTS76wB++5g7yVD7NkaR
 S6P6nCH24MFUZ2MRBOGp4WvTJHW0SS1U/AeAiH12aN61l24mtedgFkR6kXpjgRH423
 q/xQmPAdko8vvQu10c/TuJGKlSjYclqFfnv+Y7/ZH1b/yRb8a7WMbGJ56L6dEj/6Kw
 N0dBBnnXKYV2w==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:29 +0100
Message-ID: <20261221174645.47242-12-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfhTx-000000000pi-496a
Subject: [f2fs-dev] [PATCH v23 11/27] xfs: don't read-modify inode flags
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: david@fromorbit.com, Christian Brauner <brauner@kernel.org>,
 Andrey Albershteyn <aalbersh@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The read-modify without lock and inode_set_flags() is racy. Other
threads can modify flags in between.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Fixes: 840d493dff1a ("fs/xfs: Combine xfs_diflags_to_linux() and xfs_diflags_to_iflags()")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_iops.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index e04b7d9d212d..8e387b748fdb 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1406,6 +1406,8 @@ xfs_diflags_to_iflags(
 	struct inode            *inode = VFS_I(ip);
 	unsigned int            xflags = xfs_ip2xflags(ip);
 	unsigned int            flags = 0;
+	unsigned int            mask =
+		S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME;
 
 	ASSERT(!(IS_DAX(inode) && init));
 
@@ -1417,15 +1419,17 @@ xfs_diflags_to_iflags(
 		flags |= S_SYNC;
 	if (xflags & FS_XFLAG_NOATIME)
 		flags |= S_NOATIME;
-	if (init && xfs_inode_should_enable_dax(ip))
-		flags |= S_DAX;
+	if (init) {
+		mask |= S_DAX;
+		if (xfs_inode_should_enable_dax(ip))
+			flags |= S_DAX;
+	}
 
 	/*
 	 * S_DAX can only be set during inode initialization and is never set by
 	 * the VFS, so we cannot mask off S_DAX in i_flags.
 	 */
-	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
-	inode->i_flags |= flags;
+	inode_set_flags(inode, flags, mask);
 }
 
 /*
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
