Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B42D60D56EA
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B7+vxh1w;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DGE13466;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NnqbbC1i;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTc8k9ej
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pYBvAhUej61aeSyhqzqSJl0gTwCRDD9hPssCcle40cs=; b=B7+vxh1wxPD2fqStKdLmNc30R8
	2kXHkNQzGzEQcCxIhiX/SUn8wVxGDZxiubi5L4ePtpH8oI0DkbxjGKhyDG4ydqiiF3BSig3q0renL
	zvyJa1tuc8rxrWIqFyOtJ57uZtWBxGzyiDskHd9gf1JbdOyuzyvw9RiaJyyoHAAPDiDY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhUl-0000000088b-2zy0;
	Mon, 21 Dec 2026 17:48:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhUi-0000000087Y-0AFO
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:48:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QfWuzEAonxM18zNzF94wr1wrZZXOde3M8EMXfdxHxYw=; b=DGE13466j55D0v9J9ujNlTRXIF
 IqfJNBkTgM9VN8vv9TJFKnbajGzgHbgzo5I+LcfJMGRN6PYm1pqBnbo5Y/YWD2jfLkcBnSaGDbmqw
 CveLJ574x82mTx1+hBBUaEIqGuPJNztQHzbm+7egf1YZrymanmTRFSFB1pNVwGdO35AY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QfWuzEAonxM18zNzF94wr1wrZZXOde3M8EMXfdxHxYw=; b=NnqbbC1ikH8Q7z18jgqz0KGs3u
 excPg+wbIoh7ZsyHAlHiHV5CXbRaM4Vj/noYu9UN4/ZOglzj9vJKcYejtlOdxFuEqIymVIz6Xlja0
 7CH/4P3Q7pncJOwIilW3z1SXRuMulvV2sh+jMb2drhFuIVOUtYpWawTRLl7mKI4jpBAI=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhUE-000000000X4-20Ho
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:48:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D2D8F62795;
 Mon, 21 Dec 2026 17:47:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C271F000D9;
 Mon, 21 Dec 2026 17:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875264;
 bh=QfWuzEAonxM18zNzF94wr1wrZZXOde3M8EMXfdxHxYw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VTc8k9ejDkVbr8sPTiBHx5NLZR2XJz7vvdcLTRDPz1a7sn4H2xqS6S1H/vcXTqgpe
 CyS65UBDEUo49iwBv7rilP5L5LSuxvcyR6ZFOgrG9GKkoe0aomDLZEJ4UBvmC90BSf
 9xUHhDd7lABFSwm9bVA9LAYYGQ7l/PdsjWDIP8CX0HhE3yaxjoUUbDeuH4yQuEl97E
 blkXl8e+UkP2zXgo1kuYnNJr4qHSZRu/Di/xG7dajnfgb473bAH6SbUaAfywa4RmvL
 5fnUL+cOd2U3HDgaCI+VQrGrdfUkl5MIYvLKPshUKjcg57umEgURQWXY8MNT9Hw0nP
 lvzw+b0SV1lQw==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:34 +0100
Message-ID: <20261221174645.47242-17-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhUE-000000000X4-20Ho
Subject: [f2fs-dev] [PATCH v23 16/27] xfs: handle fsverity I/O in write/read
 path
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

For write path set IOMAP_F_FSVERITY flag telling iomap to not update
inode size.

For read path let iomap know that we are reading fsverity metadata. So,
treat holes in the tree as request to synthesize tree blocks and hole
after descriptor as end of the fsverity region.

The xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY for every caller which
tries to write to the fsverity metadata region, on fsverity inodes or
ones which are enabling fsverity.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/Makefile          |  1 +
 fs/xfs/libxfs/xfs_bmap.c |  4 ++--
 fs/xfs/xfs_aops.c        |  5 ++--
 fs/xfs/xfs_fsverity.c    | 36 ++++++++++++++++++++++++++++
 fs/xfs/xfs_fsverity.h    | 14 +++++++++++
 fs/xfs/xfs_ioend.h       | 18 +++++++++++---
 fs/xfs/xfs_iomap.c       | 51 +++++++++++++++++++++++++++-------------
 fs/xfs/xfs_iomap.h       |  5 ++--
 fs/xfs/xfs_pnfs.c        |  2 +-
 9 files changed, 110 insertions(+), 26 deletions(-)
 create mode 100644 fs/xfs/xfs_fsverity.c
 create mode 100644 fs/xfs/xfs_fsverity.h

diff --git a/fs/xfs/Makefile b/fs/xfs/Makefile
index 399a207f2d0e..dd712c521862 100644
--- a/fs/xfs/Makefile
+++ b/fs/xfs/Makefile
@@ -150,6 +150,7 @@ xfs-$(CONFIG_XFS_POSIX_ACL)	+= xfs_acl.o
 xfs-$(CONFIG_SYSCTL)		+= xfs_sysctl.o
 xfs-$(CONFIG_COMPAT)		+= xfs_ioctl32.o
 xfs-$(CONFIG_EXPORTFS_BLOCK_OPS)	+= xfs_pnfs.o
+xfs-$(CONFIG_FS_VERITY)		+= xfs_fsverity.o
 
 # notify failure
 ifeq ($(CONFIG_MEMORY_FAILURE),y)
diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index 050522c58b16..f74411312901 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -4414,7 +4414,7 @@ xfs_bmapi_convert_one_delalloc(
 	 * the extent.  Just return the real extent at this offset.
 	 */
 	if (!isnullstartblock(bma.got.br_startblock)) {
-		xfs_bmbt_to_iomap(ip, iomap, &bma.got, 0, flags,
+		xfs_bmbt_to_iomap(ip, iomap, &bma.got, offset, 0, flags,
 				xfs_iomap_inode_sequence(ip, flags));
 		if (seq)
 			*seq = READ_ONCE(ifp->if_seq);
@@ -4462,7 +4462,7 @@ xfs_bmapi_convert_one_delalloc(
 	XFS_STATS_INC(mp, xs_xstrat_quick);
 
 	ASSERT(!isnullstartblock(bma.got.br_startblock));
-	xfs_bmbt_to_iomap(ip, iomap, &bma.got, 0, flags,
+	xfs_bmbt_to_iomap(ip, iomap, &bma.got, offset, 0, flags,
 				xfs_iomap_inode_sequence(ip, flags));
 	if (seq)
 		*seq = READ_ONCE(ifp->if_seq);
diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
index 1db6f3640c53..328fbb8cbad0 100644
--- a/fs/xfs/xfs_aops.c
+++ b/fs/xfs/xfs_aops.c
@@ -265,7 +265,8 @@ xfs_map_blocks(
 	    isnullstartblock(imap.br_startblock))
 		goto allocate_blocks;
 
-	xfs_bmbt_to_iomap(ip, &wpc->iomap, &imap, 0, 0, XFS_WPC(wpc)->data_seq);
+	xfs_bmbt_to_iomap(ip, &wpc->iomap, &imap, offset, 0, 0,
+			  XFS_WPC(wpc)->data_seq);
 	trace_xfs_map_blocks_found(ip, offset, count, whichfork, &imap);
 	return 0;
 allocate_blocks:
@@ -441,7 +442,7 @@ xfs_zoned_map_blocks(
 		imap.br_startblock = HOLESTARTBLOCK;
 		imap.br_state = XFS_EXT_NORM;
 		xfs_iunlock(ip, XFS_ILOCK_EXCL);
-		xfs_bmbt_to_iomap(ip, &wpc->iomap, &imap, 0, 0, 0);
+		xfs_bmbt_to_iomap(ip, &wpc->iomap, &imap, offset, 0, 0, 0);
 		return 0;
 	}
 	end_fsb = min(end_fsb, imap.br_startoff + imap.br_blockcount);
diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
new file mode 100644
index 000000000000..c7e30e4ce0ac
--- /dev/null
+++ b/fs/xfs/xfs_fsverity.c
@@ -0,0 +1,36 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Red Hat, Inc.
+ */
+#include "xfs_platform.h"
+#include "xfs_fs.h"
+#include "xfs_shared.h"
+#include "xfs_format.h"
+#include "xfs_log_format.h"
+#include "xfs_trans_resv.h"
+#include "xfs_mount.h"
+#include "xfs_inode.h"
+#include "xfs_fsverity.h"
+
+loff_t
+xfs_fsverity_metadata_offset(
+	const struct xfs_inode	*ip)
+{
+	return round_up(i_size_read(VFS_IC(ip)), XFS_FSVERITY_START_ALIGN);
+}
+
+bool
+xfs_fsverity_is_metadata(
+	struct xfs_inode	*ip,
+	loff_t			offset)
+{
+	struct inode		*inode = VFS_I(ip);
+
+	if (!(fsverity_active(inode) || fsverity_is_building(inode)))
+		return false;
+
+	if (offset < xfs_fsverity_metadata_offset(ip))
+		return false;
+
+	return true;
+}
diff --git a/fs/xfs/xfs_fsverity.h b/fs/xfs/xfs_fsverity.h
new file mode 100644
index 000000000000..448574358717
--- /dev/null
+++ b/fs/xfs/xfs_fsverity.h
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Red Hat, Inc.
+ */
+#ifndef __XFS_FSVERITY_H__
+#define __XFS_FSVERITY_H__
+
+#include "xfs_platform.h"
+#include <linux/fsverity.h>
+
+loff_t xfs_fsverity_metadata_offset(const struct xfs_inode *ip);
+bool xfs_fsverity_is_metadata(struct xfs_inode *ip, loff_t offset);
+
+#endif	/* __XFS_FSVERITY_H__ */
diff --git a/fs/xfs/xfs_ioend.h b/fs/xfs/xfs_ioend.h
index 7c2a1ea3e6ed..3d74c1b77fb9 100644
--- a/fs/xfs/xfs_ioend.h
+++ b/fs/xfs/xfs_ioend.h
@@ -2,13 +2,25 @@
 #ifndef __XFS_IOEND_H
 #define __XFS_IOEND_H
 
+#include "xfs_platform.h"
+#include "xfs_shared.h"
+#include "xfs_format.h"
+#include "xfs_inode.h"
+#include "xfs_fsverity.h"
+
 /*
  * Fast and loose check if this write could update the on-disk inode size.
  */
-static inline bool xfs_ioend_is_append(struct iomap_ioend *ioend)
+static inline bool xfs_ioend_is_append(
+	struct iomap_ioend	*ioend)
 {
-	return ioend->io_offset + ioend->io_size >
-		XFS_I(ioend->io_inode)->i_disk_size;
+	struct xfs_inode	*ip = XFS_I(ioend->io_inode);
+
+	if (IS_ENABLED(CONFIG_FS_VERITY) &&
+	    xfs_fsverity_is_metadata(ip, ioend->io_offset))
+		return false;
+
+	return ioend->io_offset + ioend->io_size > ip->i_disk_size;
 }
 
 void xfs_end_bio(struct bio *bio);
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 50eae7ff6145..e6c1eda5e840 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -32,6 +32,7 @@
 #include "xfs_rtbitmap.h"
 #include "xfs_icache.h"
 #include "xfs_zone_alloc.h"
+#include "xfs_fsverity.h"
 
 #define XFS_ALLOC_ALIGN(mp, off) \
 	(((off) >> mp->m_allocsize_log) << mp->m_allocsize_log)
@@ -101,6 +102,7 @@ xfs_bmbt_to_iomap(
 	struct xfs_inode	*ip,
 	struct iomap		*iomap,
 	struct xfs_bmbt_irec	*imap,
+	loff_t			offset,
 	unsigned int		mapping_flags,
 	u16			iomap_flags,
 	u64			sequence_cookie)
@@ -152,6 +154,15 @@ xfs_bmbt_to_iomap(
 			iomap->flags |= IOMAP_F_INTEGRITY;
 	}
 
+	/*
+	 * Tell iomap when this I/O covers fs-verity metadata so it handles size
+	 * updates and post-EOF folios correctly.  The attr fork uses a separate
+	 * offset space, so exclude it.
+	 */
+	if (IS_ENABLED(CONFIG_FS_VERITY) && !(iomap_flags & IOMAP_F_XATTR) &&
+	    xfs_fsverity_is_metadata(ip, offset))
+		iomap->flags |= IOMAP_F_FSVERITY;
+
 	/*
 	 * If the inode is dirty for datasync purposes, let iomap know so it
 	 * doesn't elide the IO completion journal flushes on O_DSYNC IO.
@@ -1006,7 +1017,8 @@ xfs_direct_write_iomap_begin(
 	seq = xfs_iomap_inode_sequence(ip, iomap_flags);
 	xfs_iunlock(ip, lockmode);
 	trace_xfs_iomap_found(ip, offset, length, XFS_DATA_FORK, &imap);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags, iomap_flags, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags, iomap_flags,
+			seq);
 
 allocate_blocks:
 	error = -EAGAIN;
@@ -1037,7 +1049,7 @@ xfs_direct_write_iomap_begin(
 		return error;
 
 	trace_xfs_iomap_alloc(ip, offset, length, XFS_DATA_FORK, &imap);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags,
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags,
 				 iomap_flags | IOMAP_F_NEW, seq);
 
 out_found_cow:
@@ -1045,13 +1057,15 @@ xfs_direct_write_iomap_begin(
 	trace_xfs_iomap_found(ip, offset, length - offset, XFS_COW_FORK, &cmap);
 	if (imap.br_startblock != HOLESTARTBLOCK) {
 		seq = xfs_iomap_inode_sequence(ip, 0);
-		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, flags, 0, seq);
+		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, offset, flags,
+				0, seq);
 		if (error)
 			goto out_unlock;
 	}
 	seq = xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED);
 	xfs_iunlock(ip, lockmode);
-	return xfs_bmbt_to_iomap(ip, iomap, &cmap, flags, IOMAP_F_SHARED, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &cmap, offset, flags,
+			IOMAP_F_SHARED, seq);
 
 out_unlock:
 	if (lockmode)
@@ -1270,7 +1284,8 @@ xfs_atomic_write_cow_iomap_begin(
 	trace_xfs_iomap_found(ip, offset, length, XFS_COW_FORK, &cmap);
 	seq = xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED);
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
-	return xfs_bmbt_to_iomap(ip, iomap, &cmap, flags, IOMAP_F_SHARED, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &cmap, offset, flags,
+			IOMAP_F_SHARED, seq);
 
 convert_delay:
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
@@ -1622,8 +1637,9 @@ xfs_zoned_fill_srcmap(
 	 */
 	xfs_trim_extent(&smap, offset_fsb, *end_fsb - offset_fsb);
 	*end_fsb = min(*end_fsb, smap.br_startoff + smap.br_blockcount);
-	return xfs_bmbt_to_iomap(ip, srcmap, &smap, flags, 0,
-			xfs_iomap_inode_sequence(ip, 0));
+	return xfs_bmbt_to_iomap(ip, srcmap, &smap,
+			XFS_FSB_TO_B(ip->i_mount, offset_fsb), flags,
+			0, xfs_iomap_inode_sequence(ip, 0));
 }
 
 static int
@@ -1796,7 +1812,7 @@ xfs_zoned_buffered_write_iomap_begin(
 	trace_xfs_iomap_alloc(ip, offset, XFS_FSB_TO_B(mp, count_fsb),
 			XFS_COW_FORK, &got);
 done:
-	error = xfs_bmbt_to_iomap(ip, iomap, &got, flags, iomap_flags,
+	error = xfs_bmbt_to_iomap(ip, iomap, &got, offset, flags, iomap_flags,
 			xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED));
 out_unlock:
 	xfs_iunlock(ip, lockmode);
@@ -2104,7 +2120,8 @@ xfs_buffered_write_iomap_begin(
 found_imap:
 	seq = xfs_iomap_inode_sequence(ip, iomap_flags);
 	xfs_iunlock(ip, lockmode);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags, iomap_flags, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags, iomap_flags,
+			seq);
 
 convert_delay:
 	xfs_iunlock(ip, lockmode);
@@ -2119,8 +2136,8 @@ xfs_buffered_write_iomap_begin(
 
 found_cow:
 	if (imap.br_startoff <= offset_fsb) {
-		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, flags, 0,
-				xfs_iomap_inode_sequence(ip, 0));
+		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, offset, flags,
+				0, xfs_iomap_inode_sequence(ip, 0));
 		if (error)
 			goto out_unlock;
 	} else {
@@ -2131,7 +2148,8 @@ xfs_buffered_write_iomap_begin(
 	iomap_flags |= IOMAP_F_SHARED;
 	seq = xfs_iomap_inode_sequence(ip, iomap_flags);
 	xfs_iunlock(ip, lockmode);
-	return xfs_bmbt_to_iomap(ip, iomap, &cmap, flags, iomap_flags, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &cmap, offset, flags, iomap_flags,
+			seq);
 
 out_unlock:
 	xfs_iunlock(ip, lockmode);
@@ -2238,7 +2256,7 @@ xfs_read_iomap_begin(
 	if (error)
 		return error;
 	trace_xfs_iomap_found(ip, offset, length, XFS_DATA_FORK, &imap);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags,
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags,
 				 shared ? IOMAP_F_SHARED : 0, seq);
 }
 
@@ -2298,7 +2316,7 @@ xfs_seek_iomap_begin(
 			end_fsb = min(end_fsb, data_fsb);
 		xfs_trim_extent(&cmap, offset_fsb, end_fsb - offset_fsb);
 		seq = xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED);
-		error = xfs_bmbt_to_iomap(ip, iomap, &cmap, flags,
+		error = xfs_bmbt_to_iomap(ip, iomap, &cmap, offset, flags,
 				IOMAP_F_SHARED, seq);
 		/*
 		 * This is a COW extent, so we must probe the page cache
@@ -2322,7 +2340,7 @@ xfs_seek_iomap_begin(
 done:
 	seq = xfs_iomap_inode_sequence(ip, 0);
 	xfs_trim_extent(&imap, offset_fsb, end_fsb - offset_fsb);
-	error = xfs_bmbt_to_iomap(ip, iomap, &imap, flags, 0, seq);
+	error = xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags, 0, seq);
 out_unlock:
 	xfs_iunlock(ip, lockmode);
 	return error;
@@ -2370,7 +2388,8 @@ xfs_xattr_iomap_begin(
 	if (error)
 		return error;
 	ASSERT(nimaps);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags, IOMAP_F_XATTR, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags,
+			IOMAP_F_XATTR, seq);
 }
 
 DEFINE_IOMAP_ITER_NEXT(xfs_xattr_iomap_next, xfs_xattr_iomap_begin);
diff --git a/fs/xfs/xfs_iomap.h b/fs/xfs/xfs_iomap.h
index 071fff666507..c9bd6de1bfda 100644
--- a/fs/xfs/xfs_iomap.h
+++ b/fs/xfs/xfs_iomap.h
@@ -22,8 +22,9 @@ xfs_fileoff_t xfs_iomap_eof_align_last_fsb(struct xfs_inode *ip,
 
 u64 xfs_iomap_inode_sequence(struct xfs_inode *ip, u16 iomap_flags);
 int xfs_bmbt_to_iomap(struct xfs_inode *ip, struct iomap *iomap,
-		struct xfs_bmbt_irec *imap, unsigned int mapping_flags,
-		u16 iomap_flags, u64 sequence_cookie);
+		struct xfs_bmbt_irec *imap, loff_t offset,
+		unsigned int mapping_flags, u16 iomap_flags,
+		u64 sequence_cookie);
 
 int xfs_zero_range(struct xfs_inode *ip, loff_t pos, loff_t len,
 		struct xfs_zone_alloc_ctx *ac, bool *did_zero);
diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index 945f7a3e11ca..f364835e3b58 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -258,7 +258,7 @@ xfs_fs_map_blocks(
 	}
 	xfs_iunlock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
-	error = xfs_bmbt_to_iomap(ip, iomap, &imap, 0, 0, seq);
+	error = xfs_bmbt_to_iomap(ip, iomap, &imap, offset, 0, 0, seq);
 	*device_generation = mp->m_generation;
 	return error;
 out_unlock:
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
