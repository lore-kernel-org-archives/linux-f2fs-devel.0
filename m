Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5EC606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GHHY60tD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OOhl6KaK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hznpKr/9;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWg3kO6/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f6JcvLTJdKNtjgPE7xyotB4tyed5RpG5fKzex81r6Sw=; b=GHHY60tDhDk6cXwb+5m2W+ar+H
	CAqRY4T0Tcs01suaO1DSHtQGjRf8rAitCWyCD78s8+eSNcn9fdWf3Wvg8EI/6h/HbJIa7xhbu9Iu7
	6h8bXAtyW9BmlhSr9KOXLw2XeTSs09ncXNW727LSBEZ5v7UVqDz+AUsl3FQ+IpB5H9JQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgJnI-0000000069v-3qPU;
	Wed, 23 Dec 2026 10:42:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgJnH-0000000069p-2aBL
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gtaRDJ4iW7C+/DlPl+tZjDOZo3a+jV471gm49ZKJtJs=; b=OOhl6KaK2s2Yn1V9exRp59x+7H
 GY90N9IdUCphkyaKrRo4/iAPWbFFJKXdUHr+mqDwuTX5egFmG7+/p8cVdVtj1VpOifv7i7H4+K82F
 nIZYhd03OmDqmB3cnw11E2gLDYsEb1WYOP4O0ZtL3YxPkdj7yW//FyNn7FxVCEdQugjk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gtaRDJ4iW7C+/DlPl+tZjDOZo3a+jV471gm49ZKJtJs=; b=hznpKr/9SIUj+SPVLM/xvBIulz
 +p616M+ZkEmkrn6XpWdULXCTgoIiCj0F8EnM2sE92KhjLcXQL5VJIt7IF7EVhm1kAksN77Pli1x2C
 aMZk+iYAr+cWtfoEvDLJrwbXTubj9//9+4css/lo5tEDji8Bnv+9ygTpVn7Aj8ND35og=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgJnG-000000002ea-0ss4
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E7D6B44E69
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 10:41:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05B31F000E7;
 Wed, 23 Dec 2026 10:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798022516;
 bh=gtaRDJ4iW7C+/DlPl+tZjDOZo3a+jV471gm49ZKJtJs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VWg3kO6/lzGNBhicq5I//uDbiEP4o5VmephdkDmE2+VLCZjmEyE6ukto5qNNYtyHx
 1gn03ZmE+nYgs9KZYdeVlel4AtZsPZM+JUVxXA2J15eNVuiP1m3068ZDYjZCqdFD2v
 oyMCw+k36iRrhNPSZ1la34DfeWs+Z/059WoxVtsCV9afsrkTNciln/XDfP4dlfK5d7
 6KN1e1YboeLGb6MJcrB4ODnJ8fqATO3gvAX9oUfyIRV/3/SD51b/89dfWMQB4yUmaV
 0XS8MKACE8G+FpJobgi4X2hOrRS84Mbiz3KWdvyXiNKlLeOP3c2VnffoCw1XVMr6mA
 s3hedDUlD8DcQ==
To: jaegeuk@kernel.org
Date: Wed, 23 Dec 2026 18:41:38 +0800
Message-ID: <20261223104141.1472321-3-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223104141.1472321-1-chao@kernel.org>
References: <20261223104141.1472321-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xgJnG-000000002ea-0ss4
Subject: [f2fs-dev] [PATCH 3/6] f2fs: fix to avoid dirtying inode when
 precaching read extents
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
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

f2fs_precache_extents() is called from non-write paths that do not hold
mnt_want_write(), such as F2FS_IOC_PRECACHE_EXTENTS, f2fs_fiemap(),
f2fs_file_mmap(), and swapon. Inside f2fs_map_blocks() under
F2FS_GET_BLOCK_PRECACHE, f2fs_update_read_extent_cache_range() updates the
read extent tree and calls f2fs_mark_inode_dirty_sync() whenever the
largest extent changes.

Because these callers do not hold mnt_want_write(), they are not blocked by
sb_prepare_remount_readonly() (s_readonly_remount) during RW -> RO remount:

  Thread A (remount RO)            Thread B (precache on O_RDONLY fd)
  ---------------------            ----------------------------------
  reconfigure_super()
   sb_prepare_remount_readonly()
    // s_readonly_remount = 1
    // SB_RDONLY is NOT set yet
   __f2fs_remount()
    sync_inodes_sb(sb)
    f2fs_sync_fs(sb, 1)
     // writes CP w/ CP_UMOUNT_FLAG
                                   f2fs_ioc_precache_extents()
                                    f2fs_precache_extents()
                                     f2fs_map_blocks(PRECACHE)
                                      f2fs_update_read_extent_cache_range()
                                       __update_extent_tree_range()
                                        // et->largest_updated == true
                                        f2fs_mark_inode_dirty_sync()
                                         // f2fs_readonly(sb) is false
                                         f2fs_inode_dirtied()
   __f2fs_remount() returns 0
   WRITE_ONCE(sb->s_flags, ...|RO)

Without this patch, FI_DIRTY_INODE is left set on a read-only superblock
after remount completes. When the filesystem is later unmounted
(sync_filesystem() is skipped because sb_rdonly(sb) is true) or the inode
is evicted under memory pressure (kswapd / drop_caches),
f2fs_post_evict_inode() hits f2fs_bug_on(sbi, FI_DIRTY_INODE):
- with CONFIG_F2FS_CHECK_FS=y, this triggers a kernel BUG/panic:

  ------------[ cut here ]------------
  kernel BUG at fs/f2fs/inode.c:1010!
  Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
  CPU: 1 UID: 0 PID: 335 Comm: precache_extent Not tainted 7.4.0-rc1+ #46
  RIP: 0010:f2fs_evict_inode+0x14bf/0x1f20
  Call Trace:
   <TASK>
   evict+0x354/0x900
   dispose_list+0xeb/0x1d0
   evict_inodes+0x397/0x600
   generic_shutdown_super+0xc2/0x330
   kill_block_super+0x43/0x130
   kill_f2fs_super+0x2a4/0x450
   </TASK>

- with CONFIG_F2FS_CHECK_FS=n, this triggers WARN_ON(1) and falsely marks
  a healthy filesystem with SBI_NEED_FSCK.

Precaching read extents is a pure in-memory optimization and should not
dirty the inode. Introduce f2fs_precache_read_extent_cache_range() which
updates the in-memory extent tree without calling
f2fs_mark_inode_dirty_sync().

Fixes: c4020b2da4c9 ("f2fs: support F2FS_IOC_PRECACHE_EXTENTS")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/data.c         |  4 ++--
 fs/f2fs/extent_cache.c | 28 +++++++++++++++++++++-------
 fs/f2fs/f2fs.h         |  2 ++
 3 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c952c526aa04..948119f12b02 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -2362,7 +2362,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 		if (map->m_flags & F2FS_MAP_MAPPED) {
 			unsigned int ofs = start_pgofs - map->m_lblk;
 
-			f2fs_update_read_extent_cache_range(&dn,
+			f2fs_precache_read_extent_cache_range(&dn,
 				start_pgofs, map->m_pblk + ofs,
 				map->m_len - ofs);
 		}
@@ -2408,7 +2408,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 			unsigned int ofs = start_pgofs - map->m_lblk;
 
 			if (map->m_len > ofs)
-				f2fs_update_read_extent_cache_range(&dn,
+				f2fs_precache_read_extent_cache_range(&dn,
 					start_pgofs, map->m_pblk + ofs,
 					map->m_len - ofs);
 		}
diff --git a/fs/f2fs/extent_cache.c b/fs/f2fs/extent_cache.c
index 5a944428aca0..e77ce27992f8 100644
--- a/fs/f2fs/extent_cache.c
+++ b/fs/f2fs/extent_cache.c
@@ -661,7 +661,8 @@ static unsigned int __destroy_extent_node(struct inode *inode,
 }
 
 static void __update_extent_tree_range(struct inode *inode,
-			struct extent_info *tei, enum extent_type type)
+			struct extent_info *tei, enum extent_type type,
+			bool dirty_inode)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	struct extent_tree *et = F2FS_I(inode)->extent_tree[type];
@@ -829,7 +830,7 @@ static void __update_extent_tree_range(struct inode *inode,
 	if (is_inode_flag_set(inode, FI_NO_EXTENT))
 		__destroy_extent_node(inode, EX_READ);
 
-	if (updated)
+	if (updated && dirty_inode)
 		f2fs_mark_inode_dirty_sync(inode, true);
 }
 
@@ -970,7 +971,7 @@ static void __update_extent_cache(struct dnode_of_data *dn, enum extent_type typ
 		if (__get_new_block_age(dn->inode, &ei, dn->data_blkaddr))
 			return;
 	}
-	__update_extent_tree_range(dn->inode, &ei, type);
+	__update_extent_tree_range(dn->inode, &ei, type, true);
 }
 
 static unsigned int __shrink_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink,
@@ -1078,8 +1079,9 @@ void f2fs_update_read_extent_cache(struct dnode_of_data *dn)
 	return __update_extent_cache(dn, EX_READ);
 }
 
-void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
-				pgoff_t fofs, block_t blkaddr, unsigned int len)
+static void __update_read_extent_cache_range(struct dnode_of_data *dn,
+				pgoff_t fofs, block_t blkaddr, unsigned int len,
+				bool dirty_inode)
 {
 	struct extent_info ei = {
 		.fofs = fofs,
@@ -1090,7 +1092,19 @@ void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_READ))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_READ);
+	__update_extent_tree_range(dn->inode, &ei, EX_READ, dirty_inode);
+}
+
+void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
+				pgoff_t fofs, block_t blkaddr, unsigned int len)
+{
+	__update_read_extent_cache_range(dn, fofs, blkaddr, len, true);
+}
+
+void f2fs_precache_read_extent_cache_range(struct dnode_of_data *dn,
+				pgoff_t fofs, block_t blkaddr, unsigned int len)
+{
+	__update_read_extent_cache_range(dn, fofs, blkaddr, len, false);
 }
 
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
@@ -1128,7 +1142,7 @@ void f2fs_update_age_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_BLOCK_AGE))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE);
+	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE, true);
 }
 
 unsigned int f2fs_shrink_age_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index cdc603ff8c0a..93455b0415eb 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4922,6 +4922,8 @@ bool f2fs_lookup_read_extent_cache_block(struct inode *inode, pgoff_t index,
 void f2fs_update_read_extent_cache(struct dnode_of_data *dn);
 void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 			pgoff_t fofs, block_t blkaddr, unsigned int len);
+void f2fs_precache_read_extent_cache_range(struct dnode_of_data *dn,
+			pgoff_t fofs, block_t blkaddr, unsigned int len);
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi,
 			int nr_shrink);
 
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
