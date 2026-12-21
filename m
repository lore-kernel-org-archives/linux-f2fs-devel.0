Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65E660D70E8
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dpgfJcD8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=j7GsQFJV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ALULZb1D;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7tlHl1/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4+DEKJoxl6eo4YjEZHNYjn2ll6ho/24wDI62AxmJoRo=; b=dpgfJcD8+1kTamux24+kRjhZgc
	I+XyuoVFBrok+Soha8Sj/kv12CWLokW5Vw4R1J5uZ204zLZRW5HA2rmf1kblax76ZIxSZjZbwZVd5
	pSuehZNRE3h6UVKYMvPtte3S2rDtKnecN+Atr56h2Mga60qjyw26oT0UlguntWQcCeGk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhVZ-000000002kM-2lsG;
	Mon, 21 Dec 2026 17:49:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhVY-000000002kE-0fQM
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:49:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PgC4giiStaEescCwrqziklD0EeP3HIigK2dyjH5CbmU=; b=j7GsQFJViAyVmSXuit1TabybDv
 u88IjHX8Fr1UP251qHSdlQ+bJU4r9tzyvzZCnjM+eUFF7NBXJh38wUK/aCyqPcBz+bLbYJ/Uyx1Ra
 prgv90cIB8xMYisAp0DxxWwiNrkZVwQ3ST9vvekl2F9btPXJecwxTh2MJK35duuaVr10=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PgC4giiStaEescCwrqziklD0EeP3HIigK2dyjH5CbmU=; b=ALULZb1DpBWmP89dS0p47/jE0z
 4B9E5MzhMy7m4whm7jXwzLtCgUJS1pOIY/ky+NpuFSElHIBrBcI+voPyRY9m4nV3AvwH86gfcbR0g
 HlWDM80b+zA8sAxVHmtxASlPkkwc7WU6zdSwJLfgz8bsah01lKRQoLeh2NH8RZKCyKOY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhUg-000000000uI-3j5x
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:49:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 966144597E;
 Mon, 21 Dec 2026 17:48:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01C31F000E8;
 Mon, 21 Dec 2026 17:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875293;
 bh=PgC4giiStaEescCwrqziklD0EeP3HIigK2dyjH5CbmU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=P7tlHl1/DtSq3sliYHzm22Y3DRc7k++NN8QvRXPKd1/kQeIBXp9bP0g2st4RjiQ9C
 eDzUBvst0aHFiA8y70wTDtAd9+0xxyjBHavZ++xHPvJY26QESY5ID5FKnx32sCEqk3
 9i8U2pwOiyMQBWIu8wULvpW8RQD8R74np3A9gftaXjy/fQc4o8LQcXT6cnfRkZQEIv
 iSJA6U4HI6gcZqpSvHC/4lT+JwFcC6ysBCtUtIDjzLe4M5BGrX1gi/OwYfewpF9QSW
 CgeK1ixpQfEjh5ocG953xfruhU9vHKzq/bcqKe+iEUVTIf+Z+iN93MUw24zagmq+h9
 wV26qG2VdP9rA==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:43 +0100
Message-ID: <20261221174645.47242-26-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfhUg-000000000uI-3j5x
Subject: [f2fs-dev] [PATCH v23 25/27] xfs: repair fsverity metadata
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
 Andrey Albershteyn <aalbersh@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XFS online repair does not regenerate bad fsverity descriptor.  Repair
removes the fsverity metadata that is mapped past EOF and clears the
verity flag. The usage model for fsverity says that programs that care
about verity state must check the flag after opening the file, so
clearing it does not compromise that model.

Repair also frees the orphaned metadata of files marked with
XFS_SICK_INO_FSVERITY_ZAPPED, whose verity flag is already gone.

Only whole realtime allocation units can be freed, so start at the first
allocation unit boundary past EOF.  If the data fork is damaged or its
extents cannot be loaded, fail the repair and leave the health state
alone so that a later run can free the metadata once the data fork has
been repaired.

Drop the page cache for the post-EOF blocks before freeing them.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/Makefile                |   1 +
 fs/xfs/scrub/fsverity.c        |  18 +++-
 fs/xfs/scrub/fsverity_repair.c | 156 +++++++++++++++++++++++++++++++++
 fs/xfs/scrub/inode_repair.c    |   7 +-
 fs/xfs/scrub/repair.h          |   5 ++
 fs/xfs/scrub/scrub.c           |   2 +-
 6 files changed, 183 insertions(+), 6 deletions(-)
 create mode 100644 fs/xfs/scrub/fsverity_repair.c

diff --git a/fs/xfs/Makefile b/fs/xfs/Makefile
index 2dcc8043fd30..1e56d9926c85 100644
--- a/fs/xfs/Makefile
+++ b/fs/xfs/Makefile
@@ -228,6 +228,7 @@ xfs-y				+= $(addprefix scrub/, \
 				   dirtree_repair.o \
 				   findparent.o \
 				   fscounters_repair.o \
+				   fsverity_repair.o \
 				   ialloc_repair.o \
 				   inode_repair.o \
 				   newbt.o \
diff --git a/fs/xfs/scrub/fsverity.c b/fs/xfs/scrub/fsverity.c
index 7000ea4619b6..dc10afa61e16 100644
--- a/fs/xfs/scrub/fsverity.c
+++ b/fs/xfs/scrub/fsverity.c
@@ -142,6 +142,16 @@ xchk_setup_fsverity(
 	if (xfs_inode_has_bigrtalloc(sc->ip))
 		resblks = XFS_DIOSTRAT_SPACE_RES(sc->mp, 0);
 
+	/*
+	 * Repair will free the Merkle tree, so invalidate those pages first or
+	 * they would sit over a hole
+	 */
+	if (xchk_could_repair(sc)) {
+		error = xrep_setup_fsverity(sc);
+		if (error)
+			return error;
+	}
+
 	error = xchk_trans_alloc(sc, resblks);
 	if (error)
 		return error;
@@ -220,10 +230,12 @@ xchk_fsverity(
 		}
 
 		/*
-		 * There is no fsverity metadata to check, so tell userspace
-		 * that this file has nothing to scrub.
+		 * Not verity: report clean after a repair removed the
+		 * metadata, or to clear a stale health flag.
 		 */
-		return -ENOENT;
+		if (!(sc->flags & XREP_ALREADY_FIXED) &&
+		    !xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_FSVERITY))
+			return -ENOENT;
 	}
 
 	/* There is no orphaned fsverity metadata left to remove. */
diff --git a/fs/xfs/scrub/fsverity_repair.c b/fs/xfs/scrub/fsverity_repair.c
new file mode 100644
index 000000000000..674533c870ee
--- /dev/null
+++ b/fs/xfs/scrub/fsverity_repair.c
@@ -0,0 +1,156 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2026 Red Hat, Inc.
+ */
+#include "xfs_platform.h"
+#include "xfs_fs.h"
+#include "xfs_shared.h"
+#include "xfs_format.h"
+#include "xfs_trans_resv.h"
+#include "xfs_mount.h"
+#include "xfs_log_format.h"
+#include "xfs_trans.h"
+#include "xfs_inode.h"
+#include "xfs_health.h"
+#include "xfs_bmap.h"
+#include "scrub/scrub.h"
+#include "scrub/common.h"
+#include "scrub/fsverity.h"
+#include "scrub/health.h"
+#include "scrub/repair.h"
+
+#include <linux/pagemap.h>
+
+/*
+ * fsverity Metadata Repair
+ * ========================
+ *
+ * XFS fsverity repair should not try to regenerate bad fsverity descriptor, so
+ * repair removes the post-EOF metadata and clears the verity flag.  The usage
+ * model for fsverity requires that any program that cares about verity state
+ * call statx/getflags to check that the flag is set after opening the file, so
+ * clearing the flag does not compromise that model.
+ *
+ * Repair clears only the ondisk flag.  fsverity assumes that S_VERITY is set
+ * once and never cleared while the inode is in use, so leave the in-core flag
+ * alone and mark the dentries dontcache so that the inode is evicted and
+ * reloaded from disk soon after repair.
+ *
+ * Inode repair clears verity flags that cannot be valid, but it leaves the
+ * orphaned metadata in place and marks the inode instead.  Repair removes that
+ * metadata here, once the data fork is known to be intact.
+ */
+
+/* Will repair remove fsverity metadata from this file? */
+static inline bool
+xrep_fsverity_will_zap(
+	struct xfs_scrub	*sc)
+{
+	struct xchk_fsverity	*fsv = sc->buf;
+
+	if (fsv->state == XCHK_VERITY_BAD_DESC)
+		return true;
+
+	/*
+	 * Test the ondisk flag, not IS_VERITY(), because the in-core flag is
+	 * only cleared when the inode is evicted.
+	 */
+	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		return false;
+
+	return xchk_file_looks_zapped(sc, XFS_SICK_INO_FSVERITY_ZAPPED);
+}
+
+/* Drop the stale post-EOF metadata before repair frees those blocks. */
+int
+xrep_setup_fsverity(
+	struct xfs_scrub	*sc)
+{
+	if (!xrep_fsverity_will_zap(sc))
+		return 0;
+
+	/* the lock would be unlocked by teardown */
+	xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
+	truncate_inode_pages(VFS_I(sc->ip)->i_mapping, XFS_ISIZE(sc->ip));
+	return 0;
+}
+
+static int
+xrep_fsverity_clear_flag(
+	struct xfs_scrub	*sc)
+{
+	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
+
+	/*
+	 * Leave S_VERITY set: fsverity assumes that the flag is never cleared
+	 * while the inode is in use.  The inode is reloaded from disk without
+	 * the flag after it is evicted.
+	 */
+	d_mark_dontcache(VFS_I(sc->ip));
+
+	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
+	return xrep_roll_trans(sc);
+}
+
+int
+xrep_fsverity(
+	struct xfs_scrub	*sc)
+{
+	struct xchk_fsverity	*fsv = sc->buf;
+	int			error;
+
+	if (fsv->clear_dax) {
+		xfs_trans_ijoin(sc->tp, sc->ip, 0);
+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
+		xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
+
+		return xrep_roll_trans(sc);
+	}
+
+	if (!xrep_fsverity_will_zap(sc))
+		return 0;
+
+	/*
+	 * We cannot find the metadata without a working data fork.  Fail and
+	 * leave the health state alone so that a later repair can retry once
+	 * the data fork has been fixed.
+	 */
+	if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
+					   XFS_SICK_INO_BMBTD_ZAPPED))
+		return -EFSCORRUPTED;
+
+	xfs_trans_ijoin(sc->tp, sc->ip, 0);
+
+	/*
+	 * xfs_bunmapi_range() subtracts the freed blocks from i_nblocks and
+	 * decrements if_nextents without validating either.  If the ondisk
+	 * counters were understated, the decrements can underflow and the
+	 * deferred rolls can commit the bad values.  Recompute the counters
+	 * from the forks before unmapping anything.
+	 */
+	error = xrep_inode_blockcounts(sc);
+	if (error)
+		return error;
+	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
+
+	/*
+	 * Start the unmap at EOF instead of rounding up to the next realtime
+	 * extent boundary: __xfs_bunmapi() splits the tail realtime extent and
+	 * converts the part beyond EOF to unwritten, so leftover Merkle tree
+	 * blocks read back as zeroes and a later eofblocks scan can free them.
+	 * The scrub transaction reserved blocks for that split.
+	 */
+	error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
+			XFS_B_TO_FSB(sc->mp, XFS_ISIZE(sc->ip)),
+			XFS_MAX_FILEOFF);
+	if (error)
+		return error;
+
+	/* Inode repair already cleared the flag on an orphaned tree. */
+	if (fsv->state != XCHK_VERITY_BAD_DESC) {
+		if (sc->ip->i_diflags2 & XFS_DIFLAG2_DAX)
+			d_mark_dontcache(VFS_I(sc->ip));
+		return 0;
+	}
+	return xrep_fsverity_clear_flag(sc);
+}
diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
index a9ccf763c059..8e00bff6b704 100644
--- a/fs/xfs/scrub/inode_repair.c
+++ b/fs/xfs/scrub/inode_repair.c
@@ -1702,8 +1702,11 @@ xrep_dinode_problems(
  * detect, so we don't check them all that rigorously.
  */
 
-/* Make sure block and extent counts are ok. */
-STATIC int
+/*
+ * Make sure block and extent counts are ok.  The caller must hold the ILOCK
+ * and must have joined the inode to the scrub transaction.
+ */
+int
 xrep_inode_blockcounts(
 	struct xfs_scrub	*sc)
 {
diff --git a/fs/xfs/scrub/repair.h b/fs/xfs/scrub/repair.h
index 842f811491be..fcae335c233e 100644
--- a/fs/xfs/scrub/repair.h
+++ b/fs/xfs/scrub/repair.h
@@ -80,6 +80,7 @@ int xrep_setup_xfbtree(struct xfs_scrub *sc, const char *descr);
 
 int xrep_ino_ensure_extent_count(struct xfs_scrub *sc, int whichfork,
 		xfs_extnum_t nextents);
+int xrep_inode_blockcounts(struct xfs_scrub *sc);
 int xrep_reset_perag_resv(struct xfs_scrub *sc);
 void xrep_reset_fork_to_extents(struct xfs_scrub *sc, int whichfork);
 int xrep_bmap(struct xfs_scrub *sc, int whichfork, bool allow_unwritten);
@@ -91,6 +92,7 @@ int xrep_setup_directory(struct xfs_scrub *sc);
 int xrep_setup_parent(struct xfs_scrub *sc);
 int xrep_setup_nlinks(struct xfs_scrub *sc);
 int xrep_setup_symlink(struct xfs_scrub *sc, unsigned int *resblks);
+int xrep_setup_fsverity(struct xfs_scrub *sc);
 int xrep_setup_dirtree(struct xfs_scrub *sc);
 int xrep_setup_rtrmapbt(struct xfs_scrub *sc);
 int xrep_setup_rtrefcountbt(struct xfs_scrub *sc);
@@ -144,6 +146,7 @@ int xrep_xattr(struct xfs_scrub *sc);
 int xrep_directory(struct xfs_scrub *sc);
 int xrep_parent(struct xfs_scrub *sc);
 int xrep_symlink(struct xfs_scrub *sc);
+int xrep_fsverity(struct xfs_scrub *sc);
 int xrep_dirtree(struct xfs_scrub *sc);
 int xrep_metapath(struct xfs_scrub *sc);
 
@@ -228,6 +231,7 @@ xrep_setup_nothing(
 	return 0;
 }
 #define xrep_setup_ag_allocbt		xrep_setup_nothing
+#define xrep_setup_fsverity		xrep_setup_nothing
 #define xrep_setup_ag_rmapbt		xrep_setup_nothing
 #define xrep_setup_ag_refcountbt	xrep_setup_nothing
 #define xrep_setup_xattr		xrep_setup_nothing
@@ -272,6 +276,7 @@ static inline int xrep_setup_symlink(struct xfs_scrub *sc, unsigned int *x)
 #define xrep_directory			xrep_notsupported
 #define xrep_parent			xrep_notsupported
 #define xrep_symlink			xrep_notsupported
+#define xrep_fsverity			xrep_notsupported
 #define xrep_dirtree			xrep_notsupported
 #define xrep_metapath			xrep_notsupported
 #define xrep_rgsuperblock		xrep_notsupported
diff --git a/fs/xfs/scrub/scrub.c b/fs/xfs/scrub/scrub.c
index 51f0d9700f9b..01e1c140e2a6 100644
--- a/fs/xfs/scrub/scrub.c
+++ b/fs/xfs/scrub/scrub.c
@@ -493,7 +493,7 @@ static const struct xchk_meta_ops meta_scrub_ops[] = {
 		.setup	= xchk_setup_fsverity,
 		.scrub	= xchk_fsverity,
 		.has	= xfs_has_verity,
-		.repair	= xrep_notsupported,
+		.repair	= xrep_fsverity,
 	},
 };
 
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
