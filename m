Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A5C606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=A3/kiiU0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R+NOqfX3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XliUW0BW;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NamuYxSS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+kjeT0OMmmcEx+DuVcA0D2BO/Feglalpzf7PqLTo96w=; b=A3/kiiU0PKYqak4ejYvvX3VmPn
	2Ha6VPryo4lrl7brYwYmd2K9pdUpLKYK+q9BWS3ll94kU0TTvznMIWuVe979idMOgpmjEvpnDEx1p
	q2a7e7j6Xe72eqNxNWvO23LYMMGfxzUDOFcngHLisvYGK+gsBVBCepotZMBYkpXdKY6I=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xacG0-000000008HA-1wmV;
	Mon, 07 Dec 2026 17:12:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xacFz-000000008Gv-30W0
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:12:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2SjWUTkxpLzy0QSXLJMkRKv4dbvJq5x96j4k19uJdBk=; b=R+NOqfX36WZwOR5kPb40pY1amY
 1s1KVxo7BoY6jHi+0ie4bmuusF3ca53vqMNGW8kYGOQR46p1NUCZKJhBbfQwXPnIxQpiDlKPeiaas
 ipTSPRljyY+tcXPyro65AdQv+N5xWkCibPDXXXnrXZpHoL+jBdQCqyVdTJZ0xrI04pYU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2SjWUTkxpLzy0QSXLJMkRKv4dbvJq5x96j4k19uJdBk=; b=XliUW0BWlcoXl6thjk2dzuGQtk
 Trjf+TC3Sj9KxMV2e8veSkCJbxr0ef7u60ppF1Y3BFUgjjLZ7gWDvIUAxhXuVTfWgYNDoouzxwh6l
 mWm284qwElBAwVSWqasLYp8Itlef45WSHufqRFLxfInr05WEwzs5ZhIpbsJ6Fh4SyZmk=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xacFm-000000006pW-0XpT
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:12:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8EE5262337;
 Mon,  7 Dec 2026 17:11:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7CC1F0093B;
 Mon,  7 Dec 2026 17:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796663508;
 bh=2SjWUTkxpLzy0QSXLJMkRKv4dbvJq5x96j4k19uJdBk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=NamuYxSS7Z6GinqjRKvroL2uUhe6mK5leLweVw4jECadfjK7OSslLseVj8E0WduF+
 8ZLtcbP6MU8rPbjvb+vF+/68EzxauTJi1/C73TMopyc5DAiHQ+QVLyjKNWDunaLIzF
 CEJqWpsk6IR/fg0PAtiC5cY+irh5svrvjJWSQhw65CXuR+mHhZzF5MK3dSrCxbeje9
 OZtWvy4+PP2vfuFYWBQ3SfLPbpqDhlMcihdCZo7vrrmNUCKxE6jhzUAIuKS6CLGD1d
 pmycA9Q6UOJdEYdkUJvWEOA5A2M9KyzQKUT4cFIqqZOMcYXkFmLjr/lQNt2R6I4Zlh
 EYTNhMp2Tbocg==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon,  7 Dec 2026 18:10:24 +0100
Message-ID: <20261207171031.147822-18-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xacFm-000000006pW-0XpT
Subject: [f2fs-dev] [PATCH v21 17/23] xfs: reject reflinks that would modify
 fsverity inodes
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FS_IOC_ENABLE_VERITY does not hold the IOLOCK while it builds the Merkle
tree and relies on deny_write_access() to keep the file stable.

That does not stop clone or dedupe. These could still race with fsverity
and modify data fork.

Reject clone or dedupe if either file is being sealed, or if the
destination is already sealed. Sharing a source file's blocks sets its
reflink flag and initializes its COW fork mid-build, while modifying a
destination's data fork races with the build or breaks the sealed file's
immutability.

Cloning from a sealed file remains allowed because its data
cannot change.

Also stop xfs_can_free_cowblocks() from freeing CoW fork reservations
while a Merkle tree is being built. The build does not hold the IOLOCK,
so background CoW garbage collection could cancel CoW fork reservations
that the Merkle tree writes are using.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_reflink.c | 18 ++++++++++++++++++
 fs/xfs/xfs_reflink.h |  9 ++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fec1..9dfd2c339337 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -1711,6 +1711,24 @@ xfs_reflink_remap_prep(
 
 	/* Check file eligibility and prepare for block sharing. */
 	ret = -EINVAL;
+
+	/*
+	 * Don't let a clone or dedupe operation touch either file while
+	 * fs-verity is building the Merkle tree, or modify the destination
+	 * after verity has been enabled. The merkle tree build doesn't hold
+	 * IOLOCK.
+	 */
+	if (fsverity_is_building(inode_in) || fsverity_is_building(inode_out)) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
+	if (fsverity_active(inode_out) ||
+	    (dest->i_diflags2 & XFS_DIFLAG2_VERITY)) {
+		ret = -EPERM;
+		goto out_unlock;
+	}
+
 	/* Can't reflink between data and rt volumes */
 	if (XFS_IS_REALTIME_INODE(src) != XFS_IS_REALTIME_INODE(dest))
 		goto out_unlock;
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 683c1841e640..0b5f37bd6439 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -6,18 +6,25 @@
 #ifndef __XFS_REFLINK_H
 #define __XFS_REFLINK_H 1
 
+#include <linux/fsverity.h>
+
 /*
  * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
  * to do so when an inode has dirty cache or I/O in-flight, even if no shared
  * extents exist in the data fork, because outstanding I/O may target blocks
  * that were speculatively allocated to the COW fork.
+ *
+ * It is also unsafe while fs-verity is building the Merkle tree: the inode
+ * can have COW fork reservations that the build still needs, and cancelling
+ * them behind the build's back corrupts the Merkle tree.
  */
 static inline bool
 xfs_can_free_cowblocks(struct xfs_inode *ip)
 {
 	struct inode *inode = VFS_I(ip);
 
-	if ((inode_state_read_once(inode) & I_DIRTY_PAGES) ||
+	if (fsverity_is_building(inode) ||
+	    (inode_state_read_once(inode) & I_DIRTY_PAGES) ||
 	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY) ||
 	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_WRITEBACK) ||
 	    atomic_read(&inode->i_dio_count))
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
