Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2BA606A688
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ABo7wrcP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cq47b8Yj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lRZJdm8N;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYGwzrWJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KtapH5HQMVPeO0WFrHW7MSL+sdTX2qVUgS1a2pXHELE=; b=ABo7wrcPvpgKZv4Ruz9Dl2lqr5
	I0lP+58y+KyuCI3yoExG7GNgjWdmW/cnOuNHxAr6zb7g+PSY5bduKDzh9Zi9GqDdmKwNuUMiZ2hnN
	8lrVWbvCuuC07PD3OPV2xYCXPLanh+NK2mznfrT9Ax8cSBHiKb21lZxXNN16qNZeV2WY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcABv-000000005Gw-1WNN;
	Fri, 11 Dec 2026 23:38:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcABt-000000005F4-3aNv
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:38:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U7PlcQXNG2y/uBqo8rArugE4nJyORMnVKkbLQQEQYa4=; b=cq47b8YjWQlFBEJLt4yUYYwUEH
 NHejgtbzyDpZ+FeE0Sx81DlYgmciX5H0YOsj187m8gn+Sh+QOE2iXUfIHGpwse8SDUVtguHO4YX6w
 AkZEyqiiWtltvtICyWk1Pq+IkzRTeR3thL9DhLWoJr4bDWUoxNynpmtPyXJwEIILoUek=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U7PlcQXNG2y/uBqo8rArugE4nJyORMnVKkbLQQEQYa4=; b=lRZJdm8NngQrkdWtJlEcVQKgiV
 oaUhY+gn4SA04Mk1zbEkaVHGh1bLu2vXKSGyr2IPXCayWpS91+/21c4MHwPUfMSn7S2/4qpVeJOnw
 7e0CmL/jAkev1Ts5yWyJ84HWEhvbj8roKljm0ixwDl8PDBUZUTw/yduotmBVLl6TcyzA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcABf-000000007b3-1riH
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:38:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 270BC419AA;
 Fri, 11 Dec 2026 23:37:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622661F0156F;
 Fri, 11 Dec 2026 23:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032278;
 bh=U7PlcQXNG2y/uBqo8rArugE4nJyORMnVKkbLQQEQYa4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VYGwzrWJI//RUcD5n873V9L57j50ORqFj/7HT9171AerBTaA/ZMkpFE3DNfPalmKi
 LPxjeVPOz3NYcZ2swVepxIt5zitMbLOM3tXjMp//j/HOlvnbyX06IVyL0wV0To2nlA
 JLU44vqN9cf8o+Mj6l7tbwwnxHeOQtEcVFSjfx9Y5qstFerFj8N/NdTekj1kGBFG84
 vjbwOYIqsTjBL5CXyKxhRxIPMLbC+C456DEqrw84o17UthgHUo540XtcyG4INvJfOa
 femCknMLBGsH38XT6NyK+Qt6b9t2GI0w8WscvAPPbeVDZIlB6tElGfSr/v9NBamHkf
 UDpekmvkmS8Kw==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:18 +0100
Message-ID: <20261211233232.76047-13-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcABf-000000007b3-1riH
Subject: [f2fs-dev] [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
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

Introduce XFS_DIFLAG2_VERITY for inodes with fsverity. This flag
indicates that inode has fs-verity enabled (i.e. descriptor exist,
tree is built and file is read-only).

Introduce XFS_SB_FEAT_RO_COMPAT_VERITY for filesystems having
fsverity inodes. As on-disk changes applies to fsverity inodes only, let
older kernels read-only access. This will be enabled in the further
patch after full fsverity support.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_format.h     | 34 +++++++++++++++++++-
 fs/xfs/libxfs/xfs_inode_buf.c  | 58 ++++++++++++++++++++++++++++++++++
 fs/xfs/libxfs/xfs_inode_util.c |  5 ++-
 fs/xfs/libxfs/xfs_sb.c         |  2 ++
 fs/xfs/xfs_iops.c              | 13 +++++++-
 fs/xfs/xfs_mount.h             |  2 ++
 6 files changed, 111 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
index 469e879149ac..e6711a486883 100644
--- a/fs/xfs/libxfs/xfs_format.h
+++ b/fs/xfs/libxfs/xfs_format.h
@@ -374,6 +374,7 @@ xfs_sb_has_compat_feature(
 #define XFS_SB_FEAT_RO_COMPAT_RMAPBT   (1 << 1)		/* reverse map btree */
 #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
 #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
+#define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
 #define XFS_SB_FEAT_RO_COMPAT_ALL \
 		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
 		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
@@ -1234,16 +1235,21 @@ static inline void xfs_dinode_put_rdev(struct xfs_dinode *dip, xfs_dev_t rdev)
  */
 #define XFS_DIFLAG2_METADATA_BIT	5
 
+/* inodes sealed with fs-verity */
+#define XFS_DIFLAG2_VERITY_BIT		6
+
 #define XFS_DIFLAG2_DAX		(1ULL << XFS_DIFLAG2_DAX_BIT)
 #define XFS_DIFLAG2_REFLINK	(1ULL << XFS_DIFLAG2_REFLINK_BIT)
 #define XFS_DIFLAG2_COWEXTSIZE	(1ULL << XFS_DIFLAG2_COWEXTSIZE_BIT)
 #define XFS_DIFLAG2_BIGTIME	(1ULL << XFS_DIFLAG2_BIGTIME_BIT)
 #define XFS_DIFLAG2_NREXT64	(1ULL << XFS_DIFLAG2_NREXT64_BIT)
 #define XFS_DIFLAG2_METADATA	(1ULL << XFS_DIFLAG2_METADATA_BIT)
+#define XFS_DIFLAG2_VERITY	(1ULL << XFS_DIFLAG2_VERITY_BIT)
 
 #define XFS_DIFLAG2_ANY \
 	(XFS_DIFLAG2_DAX | XFS_DIFLAG2_REFLINK | XFS_DIFLAG2_COWEXTSIZE | \
-	 XFS_DIFLAG2_BIGTIME | XFS_DIFLAG2_NREXT64 | XFS_DIFLAG2_METADATA)
+	 XFS_DIFLAG2_BIGTIME | XFS_DIFLAG2_NREXT64 | XFS_DIFLAG2_METADATA | \
+	 XFS_DIFLAG2_VERITY)
 
 static inline bool xfs_dinode_has_bigtime(const struct xfs_dinode *dip)
 {
@@ -2031,4 +2037,30 @@ struct xfs_acl {
 #define SGI_ACL_FILE_SIZE	(sizeof(SGI_ACL_FILE)-1)
 #define SGI_ACL_DEFAULT_SIZE	(sizeof(SGI_ACL_DEFAULT)-1)
 
+/*
+ * fs-verity stores the Merkle tree in the data fork past EOF, so the file data
+ * blocks and the tree blocks share the inode's xfs_fileoff_t address space.
+ * Cap a verity file at half of the addressable file-offset range (in filesystem
+ * blocks) so the Merkle tree always fits in the other half.
+ */
+#define XFS_FSVERITY_LARGEST_FILE_FSB(mp) \
+	(XFS_B_TO_FSBT((mp), MAX_LFS_FILESIZE) >> 1)
+
+/*
+ * Largest di_size, in bytes, that an fs-verity inode can have on disk.
+ *
+ * fs-verity stores the Merkle tree and descriptor in the data fork past EOF,
+ * so reserve half of the signed 64-bit file offset space for them.
+ */
+#define XFS_FSVERITY_MAX_DI_SIZE	(LLONG_MAX >> 1)
+
+/*
+ * Alignment of the fsverity metadata placement. This is largest supported PAGE
+ * SIZE for fsverity. This is used to space out data and metadata in page cache.
+ * The spacing is necessary for non-exposure of metadata to userspace and
+ * correct merkle tree synthesis in the iomap.
+ */
+#define XFS_FSVERITY_START_ALIGN	(65536)
+
+
 #endif /* __XFS_FORMAT_H__ */
diff --git a/fs/xfs/libxfs/xfs_inode_buf.c b/fs/xfs/libxfs/xfs_inode_buf.c
index 8c9d296ebfe9..3037089299a5 100644
--- a/fs/xfs/libxfs/xfs_inode_buf.c
+++ b/fs/xfs/libxfs/xfs_inode_buf.c
@@ -587,6 +587,60 @@ xfs_dinode_verify_metadir(
 	return NULL;
 }
 
+static xfs_failaddr_t
+xfs_dinode_verify_verity(
+	struct xfs_mount	*mp,
+	xfs_ino_t		ino,
+	struct xfs_dinode	*dip,
+	uint16_t		mode,
+	uint16_t		flags,
+	uint64_t		flags2)
+{
+	uint64_t		di_size;
+
+	if (!(flags2 & XFS_DIFLAG2_VERITY))
+		return NULL;
+
+	if (!xfs_has_verity(mp))
+		return __this_address;
+
+	if (!S_ISREG(mode))
+		return __this_address;
+
+	/*
+	 * fsverity is only allowed on user regular files, exlude
+	 * metadata inodes
+	 *
+	 * Pre-metadir filesystems do not mark quota and rt metadata
+	 * inodes with XFS_DIFLAG2_METADATA, so reject them by inumber.
+	 */
+	if (flags2 & XFS_DIFLAG2_METADATA)
+		return __this_address;
+	if (xfs_is_sb_inum(mp, ino))
+		return __this_address;
+
+	di_size = be64_to_cpu(dip->di_size);
+	if (di_size > XFS_FSVERITY_MAX_DI_SIZE)
+		return __this_address;
+
+	/*
+	 * fs-verity stores the Merkle tree past EOF, so it cannot
+	 * coexist with a realtime allocation unit larger than a single
+	 * filesystem block. This is because we remove any unwritten
+	 * extents beyond EOF for fs-verity inodes. The realtime inode
+	 * with larger extents could have EOF in the middle of the
+	 * extent. Enabling fsverity on such inode could lead to removal
+	 * of data before EOF.
+	 */
+	if ((flags & XFS_DIFLAG_REALTIME) && mp->m_sb.sb_rextsize > 1)
+		return __this_address;
+
+	if (xfs_has_zoned(mp) && (flags & XFS_DIFLAG_REALTIME))
+		return __this_address;
+
+	return NULL;
+}
+
 xfs_failaddr_t
 xfs_dinode_verify(
 	struct xfs_mount	*mp,
@@ -758,6 +812,10 @@ xfs_dinode_verify(
 	    !xfs_has_rtreflink(mp))
 		return __this_address;
 
+	fa = xfs_dinode_verify_verity(mp, ino, dip, mode, flags, flags2);
+	if (fa)
+		return fa;
+
 	if (xfs_has_zoned(mp) &&
 	    dip->di_metatype == cpu_to_be16(XFS_METAFILE_RTRMAP)) {
 		if (be32_to_cpu(dip->di_used_blocks) > mp->m_sb.sb_rgextents)
diff --git a/fs/xfs/libxfs/xfs_inode_util.c b/fs/xfs/libxfs/xfs_inode_util.c
index f486b23a9b52..a717b19558af 100644
--- a/fs/xfs/libxfs/xfs_inode_util.c
+++ b/fs/xfs/libxfs/xfs_inode_util.c
@@ -73,7 +73,8 @@ xfs_flags2diflags2(
 	uint64_t		di_flags2 =
 		(ip->i_diflags2 & (XFS_DIFLAG2_REFLINK |
 				   XFS_DIFLAG2_BIGTIME |
-				   XFS_DIFLAG2_NREXT64));
+				   XFS_DIFLAG2_NREXT64 |
+				   XFS_DIFLAG2_VERITY));
 
 	if (xflags & FS_XFLAG_DAX)
 		di_flags2 |= XFS_DIFLAG2_DAX;
@@ -125,6 +126,8 @@ xfs_ip2xflags(
 			flags |= FS_XFLAG_DAX;
 		if (ip->i_diflags2 & XFS_DIFLAG2_COWEXTSIZE)
 			flags |= FS_XFLAG_COWEXTSIZE;
+		if (ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+			flags |= FS_XFLAG_VERITY;
 	}
 
 	if (xfs_inode_has_attr_fork(ip))
diff --git a/fs/xfs/libxfs/xfs_sb.c b/fs/xfs/libxfs/xfs_sb.c
index ce44123c98ce..7629fc3f499f 100644
--- a/fs/xfs/libxfs/xfs_sb.c
+++ b/fs/xfs/libxfs/xfs_sb.c
@@ -164,6 +164,8 @@ xfs_sb_version_to_features(
 		features |= XFS_FEAT_REFLINK;
 	if (sbp->sb_features_ro_compat & XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
 		features |= XFS_FEAT_INOBTCNT;
+	if (sbp->sb_features_ro_compat & XFS_SB_FEAT_RO_COMPAT_VERITY)
+		features |= XFS_FEAT_VERITY;
 	if (sbp->sb_features_incompat & XFS_SB_FEAT_INCOMPAT_FTYPE)
 		features |= XFS_FEAT_FTYPE;
 	if (sbp->sb_features_incompat & XFS_SB_FEAT_INCOMPAT_SPINODES)
diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index 8e387b748fdb..65943c2f2a4a 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1398,6 +1398,15 @@ xfs_inode_should_enable_dax(
 	return false;
 }
 
+static bool
+xfs_inode_should_enable_verity(
+	struct xfs_inode *ip)
+{
+	if (ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		return true;
+	return false;
+}
+
 void
 xfs_diflags_to_iflags(
 	struct xfs_inode	*ip,
@@ -1420,9 +1429,11 @@ xfs_diflags_to_iflags(
 	if (xflags & FS_XFLAG_NOATIME)
 		flags |= S_NOATIME;
 	if (init) {
-		mask |= S_DAX;
+		mask |= (S_DAX | S_VERITY);
 		if (xfs_inode_should_enable_dax(ip))
 			flags |= S_DAX;
+		if (xfs_inode_should_enable_verity(ip))
+			flags |= S_VERITY;
 	}
 
 	/*
diff --git a/fs/xfs/xfs_mount.h b/fs/xfs/xfs_mount.h
index cbcfb89c67a4..700964048587 100644
--- a/fs/xfs/xfs_mount.h
+++ b/fs/xfs/xfs_mount.h
@@ -403,6 +403,7 @@ typedef struct xfs_mount {
 #define XFS_FEAT_EXCHANGE_RANGE	(1ULL << 27)	/* exchange range */
 #define XFS_FEAT_METADIR	(1ULL << 28)	/* metadata directory tree */
 #define XFS_FEAT_ZONED		(1ULL << 29)	/* zoned RT device */
+#define XFS_FEAT_VERITY		(1ULL << 30)	/* fs-verity */
 
 /* Mount features */
 #define XFS_FEAT_NOLIFETIME	(1ULL << 47)	/* disable lifetime hints */
@@ -460,6 +461,7 @@ __XFS_HAS_FEAT(exchange_range, EXCHANGE_RANGE)
 __XFS_HAS_FEAT(metadir, METADIR)
 __XFS_HAS_FEAT(zoned, ZONED)
 __XFS_HAS_FEAT(nolifetime, NOLIFETIME)
+__XFS_HAS_FEAT(verity, VERITY)
 
 static inline bool xfs_has_rtgroups(const struct xfs_mount *mp)
 {
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
