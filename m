Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8420606A695
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QUE/XlMD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BnhJiMy/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iD18KdhR;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=np7kQPzn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=piQtn87WqMKHRzDKSnYIH71+xwd6Fsly9w7b/xqucKk=; b=QUE/XlMDR0WENpk/3Ci++8OlFk
	EpF6/4YpFTHDfNBsq7w9/d666NZw1e2EkYV/Y+l7V4jiyzPf7smXWbAQlqlvJqTTxBWfCSavoMhrz
	8/Sd0S/BUKlPWeWG7t1pA1ZOOTGkUnHhp579bOCszWWRJUwIuzKBPHXRfOyfTGnHQ8LM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xacFw-000000004jf-1xnG;
	Mon, 07 Dec 2026 17:12:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xacFu-000000004hi-0x3w
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:12:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FXM7coQSqRAQhvx9ES2Fj4Pe5a2dLnVTzSHYhH7TnqA=; b=BnhJiMy/+zArThwD+LmBuK2eDE
 iQUZZXsGM1LdOnXvCNTlS4M2gWAEBFbAXa3xmbROwNWlwZqxSbzIcv0lnRplq7dEz2f8NqLQGc9Ya
 J+HTrvmTpYieCAR4rqifz7tR3fvzzOXHmnnwM2oF3u+DILc7zFvetI/pZRFOZInaDwd0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FXM7coQSqRAQhvx9ES2Fj4Pe5a2dLnVTzSHYhH7TnqA=; b=iD18KdhRov3v7p3yzsM+iJGIj3
 6QWU+1lZuZJCJg//GwwPcDCIv3XUIOiITuaPpzpZLzRLMjYDqo7CmOfTkUfGWQNeWXnuRgUK826Ce
 nmXADxb/pLkDukrVnMubySJh9tqvvJo4r00V0vtyN4OxuEeyxr5Z6IaBSDPRTAI610yI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xacFf-0000000020v-2FRU
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:11:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3F80541920;
 Mon,  7 Dec 2026 17:11:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B02F1F00A20;
 Mon,  7 Dec 2026 17:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796663502;
 bh=FXM7coQSqRAQhvx9ES2Fj4Pe5a2dLnVTzSHYhH7TnqA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=np7kQPznYcohgNp6c/SBmzpBIuYtbnC7ngn0MXOAD5I1Ss3T6L1EpmDB1xOMxjcA4
 lFNb/kUyVslNBtiPvzQ6GugJCBSX8u4wm7yOi1279Ko369oblu2puhKtKXXrIARxCe
 QyMrjrxQ+4sJER5Bv/LilAsl/AsSbvGa8HWxifxgfXwdsdI1j8SV8b3dUvtYGBlkHp
 evtpB6gAxC3mF448lOD8LuhlWD3lOcZl5UfIPoPtXbbmizTK7SijwW1JImYCCln6FA
 j76ebCXcnWAOKbqFzdunN3e7It97YLIRqMQyO8ETXJke5XUhJlwoWicG1PW6FkQkXc
 N+CyxvCqwSfWQ==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon,  7 Dec 2026 18:10:22 +0100
Message-ID: <20261207171031.147822-16-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xacFf-0000000020v-2FRU
Subject: [f2fs-dev] [PATCH v21 15/23] xfs: don't remove written extents past
 EOF on fsverity inodes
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

xfs_free_eofblocks() removes all extents past EOF unless the
XFS_DIFLAG_PREALLOC or XFS_DIFLAG_APPEND flags are set. This is
undesired for fsverity as it stores metadata beyond EOF. However, while
merkle tree is being built, delayed preallocation and unwritten extents
are used. After metadata construction is done, fsverity inodes becomes
read-only and won't be changed anymore, none of these unwritten extents
or preallocations in post EOF region will be used.

Inodes which are undergoing merkle tree construction or have fsverity
enabled need to be skipped in case reclaim takes place.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/xfs_bmap_util.c | 44 +++++++++++++++++++++++++++++++++---------
 fs/xfs/xfs_icache.c    | 11 ++++++++++-
 2 files changed, 45 insertions(+), 10 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 4808bb728a95..2289d77e3323 100644
--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -31,6 +31,7 @@
 #include "xfs_rtbitmap.h"
 #include "xfs_rtgroup.h"
 #include "xfs_zone_alloc.h"
+#include <linux/fsverity.h>
 
 /* Kernel only BMAP related definitions and functions */
 
@@ -553,6 +554,17 @@ xfs_can_free_eofblocks(
 	if (last_fsb <= end_fsb)
 		return false;
 
+	/*
+	 * Don't clean fsverity inodes as they already have been cleaned up and
+	 * are read-only. Skip inodes which have merkle tree being built, the
+	 * merkle tree is written beyond EOF. Skip inodes which have
+	 * XFS_DIFLAG2_VERITY in case this kernel has fsverity disabled.
+	 */
+	if (fsverity_active(VFS_IC(ip)) ||
+	    fsverity_is_building(VFS_I(ip)) ||
+	    ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		return false;
+
 	/*
 	 * Check if there is an post-EOF extent to free.  If there are any
 	 * delalloc blocks attached to the inode (data fork delalloc
@@ -579,6 +591,8 @@ xfs_free_eofblocks(
 	struct xfs_trans	*tp;
 	struct xfs_mount	*mp = ip->i_mount;
 	int			error;
+	int			bmapi_flags = XFS_BMAPI_NODISCARD;
+	xfs_off_t		aligned_size;
 
 	/* Attach the dquots to the inode up front. */
 	error = xfs_qm_dqattach(ip);
@@ -589,17 +603,29 @@ xfs_free_eofblocks(
 	inode_dio_wait(VFS_I(ip));
 
 	/*
-	 * For preallocated files only free delayed allocations.
+	 * On fs-verity inodes, while fs-verity builds metadata past EOF, it can
+	 * leave delayed preallocations and unwritten extents. Clear delayed
+	 * preallocation here and tell bmapi to remove unwritten extents.
 	 *
-	 * Note that this means we also leave speculative preallocations in
-	 * place for preallocated files.
+	 * The xfs_free_eofblocks() is called by fs-verity when building is
+	 * complete but fsverity_is_building() is still not cleared.
 	 */
-	if (ip->i_diflags & (XFS_DIFLAG_PREALLOC | XFS_DIFLAG_APPEND)) {
-		if (ip->i_delayed_blks) {
+	aligned_size = round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize);
+	if (fsverity_is_building(VFS_I(ip))) {
+		if (ip->i_delayed_blks)
 			xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
-				round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize),
-				LLONG_MAX, NULL);
-		}
+					aligned_size, LLONG_MAX, NULL);
+		bmapi_flags |= XFS_BMAPI_UNWRITTEN;
+	} else if (ip->i_diflags & (XFS_DIFLAG_PREALLOC | XFS_DIFLAG_APPEND)) {
+		/*
+		 * For preallocated files only free delayed allocations.
+		 *
+		 * Note that this means we also leave speculative preallocations
+		 * in place for preallocated files.
+		 */
+		if (ip->i_delayed_blks)
+			xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
+					aligned_size, LLONG_MAX, NULL);
 		xfs_inode_clear_eofblocks_tag(ip);
 		return 0;
 	}
@@ -620,7 +646,7 @@ xfs_free_eofblocks(
 	 * bug).
 	 */
 	error = xfs_itruncate_extents_flags(&tp, ip, XFS_DATA_FORK,
-				XFS_ISIZE(ip), XFS_BMAPI_NODISCARD);
+				XFS_ISIZE(ip), bmapi_flags);
 	if (error)
 		goto err_cancel;
 
diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
index de8be344e987..ca74c9b4f8d3 100644
--- a/fs/xfs/xfs_icache.c
+++ b/fs/xfs/xfs_icache.c
@@ -28,7 +28,7 @@
 #include "xfs_da_format.h"
 #include "xfs_dir2.h"
 #include "xfs_metafile.h"
-
+#include <linux/fsverity.h>
 #include <linux/iversion.h>
 
 /* Radix tree tags for incore inode tree. */
@@ -1260,6 +1260,15 @@ xfs_inode_free_eofblocks(
 	if (xfs_can_free_eofblocks(ip))
 		return xfs_free_eofblocks(ip);
 
+	/*
+	 * The above xfs_free_eofblocks() is skipped for inodes with fsverity
+	 * tree is being built. However, we don't want to clear EOF tag in this
+	 * case. If building the tree fails, inode will have EOF blocks which
+	 * needs removal.
+	 */
+	if (fsverity_is_building(VFS_IC(ip)))
+		return 0;
+
 	/* inode could be preallocated */
 	trace_xfs_inode_free_eofblocks_invalid(ip);
 	xfs_inode_clear_eofblocks_tag(ip);
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
