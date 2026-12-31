Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44785606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 03:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PjVc4rLI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L4qrqbMD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PECH5zLh;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN3/xR4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6z3i62f4MuWW46bxcfxIOUhZjeNDUQm9OkODLW1PT3g=; b=PjVc4rLIMdTykqEZ/fX+eCihS0
	u/a8PsRwpe1WPYsL3uHAsGAJCj4Ij6htKoxiM/VEpXmuHYK/xDzzP0KDOlpIZ3VkWYqMsWNBoQOA3
	wYCV9tzdXIKgKVvI3mbsszTJZS7wcFni06JclYhJ4usHRe923F5IQG8TKCL7bEBUdfmI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj6bj-000000007Wt-1UDN;
	Thu, 31 Dec 2026 03:13:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xj6bi-000000007Wn-0eq8
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 03:13:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PqHbFDGhsmB9Vkmy1tyo9RvCt2LMQ259CX0rh5LPJTw=; b=L4qrqbMDI5lYk0GPNatCJTmsUa
 LfWxNp/0/rMhCnLfeEEDvsS9VUj5iUUBJ4RiJbphx3ixDl2yhlge2vyLL/a0Zqqd+36i3BhH6gjBE
 Wro6aiWzHu4rcf1BVtGdxh/UKOTf77z1QhWmdk61jQut4/Lsvsj2ezCyYdmSX2ZnUKOg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PqHbFDGhsmB9Vkmy1tyo9RvCt2LMQ259CX0rh5LPJTw=; b=PECH5zLhIzM4HEOR67PRseR8sY
 qPqLefZ3PC8TOqTrLR41WhH1HPbKKAchxbAa9BqYihgFyatb1kArZiv2lkunqOcIJ8a9+Om5OaTk8
 sk/zCbsQ/WtkvomDgFpITbyFe+gxeqFiLVqqOjBhRKzxwGRtyT/CsSmTB89+s7ZouYpk=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj6bh-000000002V6-1zK7
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 03:13:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1954044459
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 03:13:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C22D1F000DA;
 Thu, 31 Dec 2026 03:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798686812;
 bh=PqHbFDGhsmB9Vkmy1tyo9RvCt2LMQ259CX0rh5LPJTw=;
 h=From:To:Cc:Subject:Date;
 b=cN3/xR4U5kph4onBlrDNM0+GSB8f+OmzDm6y3INz7yugmMMzcmg728bWXu+qrCdyZ
 x+366Zyr8S7btGrZy1MkmWRXva2gHPWywsw2UNcYHMVckZkteVfbuMgxxueJxl5ff/
 9cUeYLr5zX+eHjaYjtJ0g7190UMvWiI0MAf6qJpYNfwZWSjnQQGOP4bgxatbA+a9/2
 63PbROhYlzKUQqIwZNhY5klnb89G8SxnTT6FgBOVIiUvU/w11L5cDseEhPKDbi2Bsp
 4afXRAITjpBsJy+7ZVO7kykk8rEx9h/oc0MRP5JR3sM/UZUC7GWlfsfmvTL++ya+XN
 m9iMxsFOZkteg==
To: jaegeuk@kernel.org
Date: Thu, 31 Dec 2026 11:13:18 +0800
Message-ID: <20261231031319.3201008-1-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xj6bh-000000002V6-1zK7
Subject: [f2fs-dev] [PATCH 1/2] fsck.f2fs: fix to record all fsynced data
 blocks of a direct node
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

do_record_fsync_data() walks the data indices of each fsynced dnode with:

	start = start_bidx_of_node(ofs_of_node(node_blk), node_blk);
	end = start + ADDRS_PER_PAGE(sbi, node_blk, NULL);
	for (; start < end; start++, ofs_in_node++)

start_bidx_of_node() parses @node_blk as an inode (ADDRS_PER_INODE(),
ADDRS_PER_BLOCK() on &node_blk->i), but for a direct node those fields
are block addresses, so start is garbage. When start + addrs wraps, the
loop runs zero times and none of the fsynced data blocks in that dnode
are marked in ckpt_valid_map.

Then if fsck allocates blocks, e.g. to rebuild quota files when
CP_QUOTA_NEED_FSCK_FLAG is set, it can reuse those blocks. In the next
mount, roll-forward recovery finds the fsynced data block is valid and
owned by the quota inode in check_index_in_prev_nodes(), truncates that
index of the quota file, and gives the block back to the fsynced file.
The quota file is left with holes, its qtree lookup paths are broken,
and the next fsck reports:

[QUOTA WARNING] Usage inconsistent for ID 105487587:actual (0, 1) != expected (229376, 1)

Only the number of addresses is needed here, so walk ofs_in_node from 0
to ADDRS_PER_PAGE() and drop the start index.

Fixes: de7bcc843a0b ("f2fs-tools: fix to skip block allocation for fsynced data")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fsck/mount.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/fsck/mount.c b/fsck/mount.c
index 441122f..c6e7bb6 100644
--- a/fsck/mount.c
+++ b/fsck/mount.c
@@ -3968,8 +3968,7 @@ static int do_record_fsync_data(struct f2fs_sb_info *sbi,
 {
 	unsigned int segno, offset;
 	struct seg_entry *se;
-	unsigned int ofs_in_node = 0;
-	unsigned int start, end;
+	unsigned int ofs_in_node, addrs;
 	int err = 0, recorded = 0;
 
 	segno = GET_SEGNO(sbi, blkaddr);
@@ -3999,10 +3998,9 @@ static int do_record_fsync_data(struct f2fs_sb_info *sbi,
 		return 0;
 
 	/* step 3: recover data indices */
-	start = start_bidx_of_node(ofs_of_node(node_blk), node_blk);
-	end = start + ADDRS_PER_PAGE(sbi, node_blk, NULL);
+	addrs = ADDRS_PER_PAGE(sbi, node_blk, NULL);
 
-	for (; start < end; start++, ofs_in_node++) {
+	for (ofs_in_node = 0; ofs_in_node < addrs; ofs_in_node++) {
 		blkaddr = datablock_addr(node_blk, ofs_in_node);
 
 		if (!is_valid_data_blkaddr(blkaddr))
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
