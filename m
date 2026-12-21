Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A991461A8129
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U3gIMg/y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FFbXl3Dd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YpzwJxrx;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uv5HTtmc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7wXQ7wJEt7pH2hjB0StMW1aNe2NE+M6zuJlRUQSZlxc=; b=U3gIMg/yRDzH3LE+lpzUtbFQfS
	/HOuGV4sUWlwxsuID/kMOFwrYP90aSUh+Tw4BtWW1szWrbu4Q+oL1RXVgIJDPho4ETH9Sat6kBiKG
	rmZjvGPBDGmXr66zBCyZhqTT+sDP2IuxnbKqkmpYed7ZyVlAgv9viUkjGR7YmW3ZKH40=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfhVi-000000007mY-1e5o;
	Mon, 21 Dec 2026 17:49:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xfhVh-000000007mO-2cGz
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:49:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mXOGRRwg2krRW/cVNU9B4EGRN8FBTTmi5XFpiFB7te8=; b=FFbXl3DdJRZwr08GKI+9E6NTzi
 mF2hFT+KIiA1hVJwFeTaaPqsFDadRdVI1eU4HC0WAy56qU7X8VnNFWGt+0qKWIRj4LrZyynCV/IWc
 f9KN9dvfRApng1WV6QYcMSTK5q14qh3aNd90w7+waSI6EOqpPn3h+wI6xOT5pM3XwGE8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mXOGRRwg2krRW/cVNU9B4EGRN8FBTTmi5XFpiFB7te8=; b=YpzwJxrxM4PraPp54sPAGHWYFI
 OM8XBbBjQ1d4keIIE6jISIfAeP9gSkK7z48WCCSWh6wAFFeGY41992f8D8F+Xi0q9wjKoIclrEnKF
 PxJ3JFRuRnENVgpbZAUs92yF2M66S3DkFckjN8sUg9y1RaJY4CZH4lKUh8SbmOq4Ovj0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfhUk-000000000aD-0mqZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:49:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DA2CE4590A;
 Mon, 21 Dec 2026 17:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17331F000D9;
 Mon, 21 Dec 2026 17:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875296;
 bh=mXOGRRwg2krRW/cVNU9B4EGRN8FBTTmi5XFpiFB7te8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Uv5HTtmcYAjFCmG+GWBV8t46jE/c2IbTGiUtlYkYEJIwEeQt0T4MeBRp+lZwaibJo
 e9G6OSkuZGW4b8VdKB5o1pjEyV6Tt7mJUTkpQYHkI6nftoT+HuGnOurjQv5vV6Hmd+
 i1gsTkKnT29zd1wmRCmXc2J4VMhke529vAZA168uK9STgoYxBWv6DICgJU+C66XTdg
 r86DFCWVBJatmZavD9eWfz9zImdhPTngeNQipGATFkhH2ve6ijuBkkzpbzuiSE3v9Y
 FWdd2prCgae7N2cx7ZrHzciRbrRrLr+jnlbmU3RTRrEmTz8rJ1LcV8H7DCvDowFeBS
 6F4ddT4xMVPDw==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Mon, 21 Dec 2026 18:46:44 +0100
Message-ID: <20261221174645.47242-27-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfhUk-000000000aD-0mqZ
Subject: [f2fs-dev] [PATCH v23 26/27] xfs: check and repair the verity inode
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make sure that the combination of features, file type, and other inode
flags can actually work on inode with fsverity and try to fix it.

The verity flag also cannot be valid if the file size is too large for
fsverity to store its metadata past EOF. We have to strip fsverity flag
as we don't know how to fix the i_size.

Clearing the flag orphans the Merkle tree and the descriptor that are
mapped past EOF. These inodes are marked with
XFS_SICK_INO_FSVERITY_ZAPPED, so that repair can free metadata blocks.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/scrub/inode.c        | 28 +++++++++++++++++++++++++
 fs/xfs/scrub/inode_repair.c | 41 +++++++++++++++++++++++++++++++++----
 2 files changed, 65 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
index bb8d2bc008e0..1e0b4babd0c0 100644
--- a/fs/xfs/scrub/inode.c
+++ b/fs/xfs/scrub/inode.c
@@ -388,6 +388,34 @@ xchk_inode_flags2(
 	if ((flags2 & XFS_DIFLAG2_NREXT64) && !xfs_has_large_extent_counts(mp))
 		goto bad;
 
+	/* no verity iflag without the filesystem feature or on non-files */
+	if ((flags2 & XFS_DIFLAG2_VERITY) &&
+	    (!xfs_has_verity(mp) || !S_ISREG(mode)))
+		goto bad;
+
+	/* no verity iflag on metadata or internal inodes */
+	if ((flags2 & XFS_DIFLAG2_VERITY) &&
+	    ((flags2 & XFS_DIFLAG2_METADATA) || xfs_is_sb_inum(mp, ino)))
+		goto bad;
+
+	/*
+	 * Verity and DAX do not mix.  We cannot tell from the dinode alone
+	 * which flag is the valid one, so warn here and let the fsverity
+	 * scrub type resolve the conflict after it validates the verity
+	 * metadata.
+	 */
+	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags2 & XFS_DIFLAG2_DAX))
+		xchk_ino_set_warning(sc, ino);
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
diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
index 8e00bff6b704..2210a6e0ecff 100644
--- a/fs/xfs/scrub/inode_repair.c
+++ b/fs/xfs/scrub/inode_repair.c
@@ -90,6 +90,10 @@
  *   fork data is inconsistent.  It is necessary to run the bmapbtd or bmapbta
  *   repair functions to recover the space mapping.
  *
+ * - fsverity flags that cannot be valid are cleared and the inode is marked as
+ *   having orphaned fsverity metadata.  The fsverity scrub type frees that
+ *   metadata once the data fork is known to be intact.
+ *
  * - ACLs will not be recovered if the attr fork is zapped or the extended
  *   attribute structure itself requires salvaging.
  *
@@ -542,14 +546,15 @@ xrep_dinode_nlinks(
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
 
 	trace_xrep_dinode_flags(sc, dip);
 
@@ -589,6 +594,22 @@ xrep_dinode_flags(
 		}
 	}
 
+	if (!xfs_has_verity(mp) || !S_ISREG(mode) ||
+	    (flags2 & XFS_DIFLAG2_METADATA) ||
+	    xfs_is_sb_inum(mp, sc->sm->sm_ino))
+		flags2 &= ~XFS_DIFLAG2_VERITY;
+
+	/*
+	 * The realtime flag cannot be cleared here because the file's data
+	 * is already stored on the realtime device, so the fsverity flag
+	 * has to go.
+	 */
+	if ((flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
+	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
+		flags2 &= ~XFS_DIFLAG2_VERITY;
+		ri->ino_sick_mask |= XFS_SICK_INO_FSVERITY_ZAPPED;
+	}
+
 	dip->di_flags = cpu_to_be16(flags);
 	dip->di_flags2 = cpu_to_be64(flags2);
 }
@@ -665,6 +686,18 @@ xrep_dinode_size(
 	case S_IFREG:
 		/* Regular files can't be larger than 2^63-1 bytes. */
 		dip->di_size = cpu_to_be64(size & ~(1ULL << 63));
+
+		/*
+		 * fsverity cannot store its metadata past an EOF this large,
+		 * but the size is valid for a regular file.  Clear the verity
+		 * flag so that iget can succeed, and let the fsverity scrubber
+		 * remove whatever metadata is left past EOF.
+		 */
+		if ((be64_to_cpu(dip->di_flags2) & XFS_DIFLAG2_VERITY) &&
+		    be64_to_cpu(dip->di_size) > XFS_FSVERITY_MAX_DI_SIZE) {
+			dip->di_flags2 &= cpu_to_be64(~XFS_DIFLAG2_VERITY);
+			ri->ino_sick_mask |= XFS_SICK_INO_FSVERITY_ZAPPED;
+		}
 		break;
 	case S_IFLNK:
 		/*
@@ -1621,7 +1654,7 @@ xrep_dinode_core(
 	if (iget_error)
 		goto write;
 	xrep_dinode_nlinks(dip);
-	xrep_dinode_flags(sc, dip, ri->rt_extents > 0);
+	xrep_dinode_flags(ri, dip);
 	xrep_dinode_size(ri, dip);
 	xrep_dinode_extsize_hints(sc, dip);
 	xrep_dinode_zap_forks(ri, dip);
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
