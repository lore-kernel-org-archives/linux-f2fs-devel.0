Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6C1606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LLKFh6p1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WbJwoInA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gMz/CTay;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsw5vOvK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AnJRZ01U3yas7vUAbCoUruuymc5aFwSZ2JwdHGOSPlo=; b=LLKFh6p1EIp3fibuUc5dt1YTh5
	znPdCVHL8Bul3k7yOVWlidI5a0q2AlOtLj89gi2CD5HafC6JzP1s+FR4/2nl1jDnbcTck+psK8L2Z
	cDzSCRm4TiYcI9SGak6E5Lrfj0XL3k9MotdC55riwzp1fH5KWv0ICYGNf33/72DwErN4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xacGI-000000008Kx-2bjF;
	Mon, 07 Dec 2026 17:12:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xacGI-000000008Kq-0G09
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:12:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=c1Q1hgBHUHfj/jyl89B76U8NsTX9EPYWDJjQ9qF0efg=; b=WbJwoInAtHeOskit/Tf9U0kOdY
 ntj/59hp6kB3NIj25R8gYeOAS5KQHTpVtYUsYmje4WZRXH0rLcbQKaXmxf8P2KsI6/knCJaZj6CQx
 pgBibqPMUfIMRO4B46pgimnJ4wyrbRhqYPrcGm8TtiPv0JTGoJ2EsWf2OlxFJfk5qlpE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=c1Q1hgBHUHfj/jyl89B76U8NsTX9EPYWDJjQ9qF0efg=; b=gMz/CTaybsSWmblFAeI8lr1vYN
 7ArPhdQcAzLczsl1ky4K8cVLQqwvsKH5bX5td3wgjmi3WHZ2ApyFukuX3ldXFakWxXWxnB68OTyjv
 bdBzvA5xdAfSirF334WanuAp87250IzqcTezyHCIR8EdA+hY6O/p3nFJETBZt5HXgigI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xacFz-0000000023b-1Lah
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:12:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F06F843903;
 Mon,  7 Dec 2026 17:12:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1FED1F00A13;
 Mon,  7 Dec 2026 17:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796663521;
 bh=c1Q1hgBHUHfj/jyl89B76U8NsTX9EPYWDJjQ9qF0efg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Vsw5vOvKnycvDDb1ZbHQp5Q9Yav3ZVI9ezTPyZ9G+iKkxt6SR4y/tb0C/iiEbitXq
 NLAz3ZOcu/IRUBnz5+EPZjLRnpkSs3o8iD66xWGBVXueoVGnILR56HQ8bC0VdhTDyn
 YDVpDdAMQvgfULyCVtkXSfgvAzFRbAMM/9o6vLxHp7ul/mi85CkpBaFh5+2eWzrKvC
 8u3Q0e8GlwNMFx/kGQ770mCB7uwv08ozvXgMqOWZiXbbQ5blYO6Ls4tMw/kDaxOHZ/
 QvUaYZRrrLK1vqIQz2UHa7lYO7bEFpLPddKyAdowEukraYDnjbs02lG+JLx5O6RIgg
 +2sXRjZmbVueg==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon,  7 Dec 2026 18:10:28 +0100
Message-ID: <20261207171031.147822-22-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xacFz-0000000023b-1Lah
Subject: [f2fs-dev] [PATCH v21 21/23] xfs: check and repair the verity inode
 flag state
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Darrick J. Wong" <djwong@kernel.org>

If an inode has the incore verity iflag set, make sure that we can
actually activate fsverity on that inode.  If activation fails due to
a fsverity metadata validation error, clear the flag and delete
fs-verity metadata. The usage model for fsverity requires that any
program that cares about verity state is required to call statx/getflags
to check that the flag is set after opening the file, so clearing the
flag will not compromise that model.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/scrub/common.c       |  65 ++++++++++++++++
 fs/xfs/scrub/common.h       |   2 +
 fs/xfs/scrub/inode.c        |  44 +++++++++++
 fs/xfs/scrub/inode_repair.c | 150 +++++++++++++++++++++++++++++++++++-
 4 files changed, 257 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/scrub/common.c b/fs/xfs/scrub/common.c
index cbfe5e6f779d..8a3ab531e341 100644
--- a/fs/xfs/scrub/common.c
+++ b/fs/xfs/scrub/common.c
@@ -45,6 +45,8 @@
 #include "scrub/health.h"
 #include "scrub/tempfile.h"
 
+#include <linux/fsverity.h>
+
 /* Common code for the metadata scrubbers. */
 
 /*
@@ -1765,3 +1767,66 @@ xchk_inode_count_blocks(
 	return xfs_bmap_count_blocks(sc->tp, sc->ip, whichfork, nextents,
 			count);
 }
+
+/*
+ * If this inode has S_VERITY set on it, read the verity info. If the reading
+ * fails with anything other than ENOMEM, the file is corrupt, which we can
+ * detect later with fsverity_active.
+ *
+ * Callers must hold the IOLOCK and must not hold the ILOCK of sc->ip because
+ * activation reads inode data.
+ */
+int
+xchk_inode_setup_verity(
+	struct xfs_scrub	*sc)
+{
+	int			error;
+
+	if (!S_ISREG(VFS_I(sc->ip)->i_mode) || xfs_is_internal_inode(sc->ip))
+		return 0;
+
+	if (!fsverity_active(VFS_I(sc->ip)))
+		return 0;
+
+	error = fsverity_ensure_verity_info(VFS_I(sc->ip));
+	switch (error) {
+	case 0:
+		/* fsverity is active */
+		break;
+	case -EFBIG:
+	case -EINVAL:
+	case -ENODATA:
+	case -EMSGSIZE:
+	case -EFSCORRUPTED:
+	case -ERANGE:
+	case -EBADMSG:
+		/*
+		 * The nonzero errno codes above are the error codes that can
+		 * be returned from fsverity on metadata validation errors.
+		 *
+		 * EINVAL and EFBIG are not always mean corruption. For example,
+		 * missing hash algorithm could mean kernel doesn't support it
+		 * or fsverity descriptor has corrupted value. Let's clear it.
+		 */
+		return 0;
+	default:
+		/* runtime errors */
+		return error;
+	}
+
+	return 0;
+}
+
+/*
+ * Is this a verity file that failed to activate?  Callers must have tried to
+ * activate fsverity via xchk_inode_setup_verity.
+ */
+bool
+xchk_inode_verity_broken(
+	struct xfs_inode	*ip)
+{
+	if (!S_ISREG(VFS_I(ip)->i_mode) || xfs_is_internal_inode(ip))
+		return false;
+
+	return fsverity_active(VFS_I(ip)) && !fsverity_get_info(VFS_I(ip));
+}
diff --git a/fs/xfs/scrub/common.h b/fs/xfs/scrub/common.h
index 181028f0c655..b59d4792a805 100644
--- a/fs/xfs/scrub/common.h
+++ b/fs/xfs/scrub/common.h
@@ -261,6 +261,8 @@ int xchk_inode_is_allocated(struct xfs_scrub *sc, xfs_agino_t agino,
 		bool *inuse);
 int xchk_inode_count_blocks(struct xfs_scrub *sc, int whichfork,
 		xfs_extnum_t *nextents, xfs_filblks_t *count);
+int xchk_inode_setup_verity(struct xfs_scrub *sc);
+bool xchk_inode_verity_broken(struct xfs_inode *ip);
 
 bool xchk_inode_is_dirtree_root(const struct xfs_inode *ip);
 bool xchk_inode_is_sb_rooted(const struct xfs_inode *ip);
diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
index bb8d2bc008e0..64d7c8e6ee37 100644
--- a/fs/xfs/scrub/inode.c
+++ b/fs/xfs/scrub/inode.c
@@ -33,9 +33,28 @@ xchk_prepare_iscrub(
 	struct xfs_scrub	*sc)
 {
 	int			error;
+	struct xfs_inode	*ip = sc->ip;
 
 	xchk_ilock(sc, XFS_IOLOCK_EXCL);
 
+	error = xchk_inode_setup_verity(sc);
+	if (error)
+		return error;
+
+	/*
+	 * If we're going to repair a file whose fsverity descriptor cannot be
+	 * activated, drop the stale Merkle tree folios. Once the
+	 * post-EOF Merkle extents are freed during repair, those uptodate
+	 * folios would otherwise sit over a hole and could be exposed as file
+	 * data by a later extending write or truncate.
+	 *
+	 * The lock would be unlocked by global scrub machinery.
+	 */
+	if (xchk_could_repair(sc) && xchk_inode_verity_broken(ip)) {
+		xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
+		truncate_inode_pages(VFS_I(ip)->i_mapping, XFS_ISIZE(ip));
+	}
+
 	error = xchk_trans_alloc(sc, 0);
 	if (error)
 		return error;
@@ -388,6 +407,28 @@ xchk_inode_flags2(
 	if ((flags2 & XFS_DIFLAG2_NREXT64) && !xfs_has_large_extent_counts(mp))
 		goto bad;
 
+	/* no verity iflag without the filesystem feature or on non-files */
+	if ((flags2 & XFS_DIFLAG2_VERITY) &&
+	    (!xfs_has_verity(mp) || !S_ISREG(mode)))
+		goto bad;
+
+	/* no verity iflag on metadata inodes */
+	if ((flags2 & XFS_DIFLAG2_VERITY) && xfs_is_internal_inode(sc->ip))
+		goto bad;
+
+	/* verity and DAX do not mix */
+	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags2 & XFS_DIFLAG2_DAX))
+		goto bad;
+
+	/*
+	 * no verity iflag on realtime files that cannot support it, i.e.
+	 * zoned files and files with a realtime allocation unit larger
+	 * than a filesystem block
+	 */
+	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags & XFS_DIFLAG_REALTIME) &&
+	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1))
+		goto bad;
+
 	return;
 bad:
 	xchk_ino_set_corrupt(sc, ino);
@@ -833,6 +874,9 @@ xchk_inode(
 	if (S_ISREG(VFS_I(sc->ip)->i_mode))
 		xchk_inode_check_reflink_iflag(sc, I_INO(sc->ip));
 
+	if (xchk_inode_verity_broken(sc->ip))
+		xchk_ino_set_corrupt(sc, sc->sm->sm_ino);
+
 	xchk_inode_check_unlinked(sc);
 
 	xchk_inode_xref(sc, I_INO(sc->ip), &di);
diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
index a9ccf763c059..d63591388c42 100644
--- a/fs/xfs/scrub/inode_repair.c
+++ b/fs/xfs/scrub/inode_repair.c
@@ -136,6 +136,13 @@ struct xrep_inode {
 	/* Must we remove all access from this file? */
 	bool			zap_acls;
 
+	/*
+	 * Did we have to clear the fsverity flag while repairing the ondisk
+	 * inode?  If so, free the orphaned Merkle tree after reloading the
+	 * inode.
+	 */
+	bool			zap_verity;
+
 	/* Inode scanner to see if we can find the ftype from dirents */
 	struct xchk_iscan	ftype_iscan;
 	uint8_t			alleged_ftype;
@@ -542,14 +549,17 @@ xrep_dinode_nlinks(
 /* Fix any conflicting flags that the verifiers complain about. */
 STATIC void
 xrep_dinode_flags(
-	struct xfs_scrub	*sc,
-	struct xfs_dinode	*dip,
-	bool			isrt)
+	struct xrep_inode	*ri,
+	struct xfs_dinode	*dip)
 {
+	struct xfs_scrub	*sc = ri->sc;
 	struct xfs_mount	*mp = sc->mp;
 	uint64_t		flags2 = be64_to_cpu(dip->di_flags2);
 	uint16_t		flags = be16_to_cpu(dip->di_flags);
 	uint16_t		mode = be16_to_cpu(dip->di_mode);
+	bool			isrt = ri->rt_extents > 0;
+	bool			is_meta = xfs_dinode_is_metadir(dip) ||
+					xfs_is_sb_inum(mp, sc->sm->sm_ino);
 
 	trace_xrep_dinode_flags(sc, dip);
 
@@ -577,6 +587,23 @@ xrep_dinode_flags(
 		dip->di_nrext64_pad = 0;
 	else if (dip->di_version >= 3)
 		dip->di_v3_pad = 0;
+	if (!xfs_has_verity(mp) || !S_ISREG(mode) || is_meta)
+		flags2 &= ~XFS_DIFLAG2_VERITY;
+
+	/*
+	 * fs-verity does not work on zoned inodes or on realtime inodes
+	 * with a realtime allocation unit larger than a filesystem block.
+	 * The realtime flag cannot be cleared here because the file's data
+	 * is already stored on the realtime device, so the fsverity flag
+	 * has to go.  Free the orphaned Merkle tree past EOF once the inode
+	 * can be loaded again.
+	 */
+	if ((flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
+	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
+		flags2 &= ~XFS_DIFLAG2_VERITY;
+		if (xfs_has_verity(mp) && S_ISREG(mode))
+			ri->zap_verity = true;
+	}
 
 	if (flags2 & XFS_DIFLAG2_METADATA) {
 		xfs_failaddr_t	fa;
@@ -665,6 +692,17 @@ xrep_dinode_size(
 	case S_IFREG:
 		/* Regular files can't be larger than 2^63-1 bytes. */
 		dip->di_size = cpu_to_be64(size & ~(1ULL << 63));
+
+		/*
+		 * A verity inode with an impossible size cannot have valid
+		 * metadata.  Clear the flag so that iget can succeed, and let
+		 * xrep_inode_verity free the orphaned metadata.
+		 */
+		if ((be64_to_cpu(dip->di_flags2) & XFS_DIFLAG2_VERITY) &&
+		    be64_to_cpu(dip->di_size) > XFS_FSVERITY_MAX_DI_SIZE) {
+			dip->di_flags2 &= cpu_to_be64(~XFS_DIFLAG2_VERITY);
+			ri->zap_verity = true;
+		}
 		break;
 	case S_IFLNK:
 		/*
@@ -1621,7 +1659,7 @@ xrep_dinode_core(
 	if (iget_error)
 		goto write;
 	xrep_dinode_nlinks(dip);
-	xrep_dinode_flags(sc, dip, ri->rt_extents > 0);
+	xrep_dinode_flags(ri, dip);
 	xrep_dinode_size(ri, dip);
 	xrep_dinode_extsize_hints(sc, dip);
 	xrep_dinode_zap_forks(ri, dip);
@@ -1659,6 +1697,22 @@ xrep_dinode_core(
 	if (iget_error)
 		return iget_error;
 
+	error = xchk_inode_setup_verity(sc);
+	if (error)
+		return error;
+
+	/*
+	 * If verity activation failed, the descriptor read above may have left
+	 * uptodate post-EOF folios in the page cache.  Drop them before
+	 * xrep_inode_verity frees the Merkle tree, as xchk_prepare_iscrub does
+	 * for the normal setup path.
+	 */
+	if (xchk_inode_verity_broken(sc->ip) || ri->zap_verity) {
+		xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
+		truncate_inode_pages(VFS_I(sc->ip)->i_mapping,
+				XFS_ISIZE(sc->ip));
+	}
+
 	error = xchk_trans_alloc(sc, 0);
 	if (error)
 		return error;
@@ -1893,6 +1947,19 @@ xrep_inode_flags(
 	/* DAX only applies to files and dirs. */
 	if (!(S_ISREG(mode) || S_ISDIR(mode)))
 		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
+
+	/* DAX and fsverity do not mix. */
+	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
+
+	/*
+	 * fsverity only applies to regular user files; remove fsverity flag
+	 * (corruption) but these inode should not have merkle tree
+	 */
+	if (!S_ISREG(mode) || xfs_is_internal_inode(sc->ip)) {
+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
+		inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
+	}
 }
 
 /*
@@ -2198,6 +2265,72 @@ xrep_inode_reset_dquots(
 # define xrep_inode_reset_dquots(sc)		(0)
 #endif
 
+/*
+ * Disable fsverity on this file and free the Merkle tree, which XFS stores
+ * in extents beyond EOF.  The stale Merkle tree page cache must have been
+ * dropped before calling this function.
+ */
+STATIC int
+xrep_inode_zap_verity(
+	struct xfs_scrub	*sc)
+{
+	struct inode		*inode = VFS_I(sc->ip);
+	struct xfs_mount	*mp = sc->mp;
+	int			error;
+
+	/*
+	 * Only user regular files have a Merkle tree in the data fork beyond
+	 * EOF.  Metadata inodes may also be S_IFREG (quota) but use the data
+	 * fork for dquots or metadata btree blocks, so never unmap anything
+	 * there; just clear the stale verity state.
+	 */
+	if (S_ISREG(inode->i_mode) && !xfs_is_internal_inode(sc->ip)) {
+		error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
+				XFS_B_TO_FSB(mp, XFS_ISIZE(sc->ip)),
+				XFS_MAX_FILEOFF);
+		if (error)
+			return error;
+	}
+
+	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
+	inode_set_flags(inode, 0, S_VERITY);
+
+	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
+	return 0;
+}
+
+/*
+ * If this file was a fsverity file, xchk_prepare_iscrub or xrep_dinode_core
+ * should have activated it.  If it's still not active, then there's something
+ * wrong with the verity descriptor, so turn verity off and free the orphaned
+ * Merkle tree that XFS keeps in extents beyond EOF.  We also free the Merkle
+ * tree if dinode repair had to clear the verity flag.
+ *
+ * Metadata inodes are handled by xrep_inode_flags, which clears the flag
+ * without touching the data fork.
+ */
+STATIC int
+xrep_inode_verity(
+	struct xfs_scrub	*sc)
+{
+	struct xrep_inode	*ri = sc->buf;
+
+	/*
+	 * If we had to clear the fsverity flag while repairing the ondisk
+	 * inode or we failed to activate the fsverity descriptor, clear the
+	 * fsverity flag and free the orphaned Merkle tree that XFS stores
+	 * past EOF.
+	 */
+	if (!xchk_inode_verity_broken(sc->ip) && !(ri && ri->zap_verity))
+		return 0;
+
+	/*
+	 * The post-EOF verity folios were dropped by xchk_prepare_iscrub or
+	 * xrep_dinode_core before we got here.
+	 */
+	return xrep_inode_zap_verity(sc);
+}
+
 /* Repair an inode's fields. */
 int
 xrep_inode(
@@ -2247,6 +2380,15 @@ xrep_inode(
 			return error;
 	}
 
+	/*
+	 * Disable fsverity if it cannot be activated.  Activation failure
+	 * prohibits the file from being opened, so there cannot be another
+	 * program with an open fd to what it thinks is a verity file.
+	 */
+	error = xrep_inode_verity(sc);
+	if (error)
+		return error;
+
 	/* Reconnect incore unlinked list */
 	error = xrep_inode_unlinked(sc);
 	if (error)
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
