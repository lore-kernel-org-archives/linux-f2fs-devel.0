Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B87606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Hgthz7N2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QJIqYlky;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TpFOPQh6;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBx9ur1j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PwGMYOqeBgWvbMDrkiUQ0RMSoSiFCkBW0mnc7nJJ6mI=; b=Hgthz7N2DQI94EHhyBZSuH949U
	RwHlQoDK4hB25/hXtjFBfYH0GWWeAXpTRK8BhY6y94wMCywUC7nVWHpFV/mY1sL0SZhgw56t+Xbtq
	lgLZf25sH44r9TV9qMvyOUjfMVmgQqPRjENWhrM6hJzlKw/Rc2UIGPg23j6tcvQYl+kE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiN0A-000000008N3-3hA6;
	Tue, 29 Dec 2026 02:31:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xiN09-000000008Ml-1L2Z
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 02:31:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dg5uZo07pN5UKGoXErqis66hkquHsj2qDx1OPdwMZFA=; b=QJIqYlkyZq6wU9ttZjqDkmyPR9
 qr3AlPHEw50kmJQ4v9hs9BHzvCT79pboNlUa4FsQGldIAQy8b5/L0gF7X+7H3GaMDNqep9qv6WT9+
 NTKYpfOaFNHaSiMG9XUWWCGnqPzXIFDqzlWfNA0zxPa/sB4fgpi3WUc8Vsxo31YlxQ6A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dg5uZo07pN5UKGoXErqis66hkquHsj2qDx1OPdwMZFA=; b=TpFOPQh6NxrxAfo48E7kxqsJqI
 sibi1pi2tYEfN5xLmrGFmLYyk84ItWUqEHrnwm7SsffvEfHWt3vbVFigSGIMiUI5/F1nDXbn8VvhQ
 Z4RfydtsL0wtTda2NnQzHPpOu/V4mpZLVLBvI/nwsB5jFQIQ9yzyiDdSofI6EIRsER7s=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiN08-000000002uq-3Du2
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 02:31:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 75A6743AD0;
 Tue, 29 Dec 2026 02:31:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586B01F000DC;
 Tue, 29 Dec 2026 02:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798511503;
 bh=dg5uZo07pN5UKGoXErqis66hkquHsj2qDx1OPdwMZFA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dBx9ur1j3n4UqzyeohOtjZEmEChQvFkuTXDZiYXwZ6bvFdM0Ivv2oyBnlevfhUjIZ
 y6w3b43Uq2wBwCgvp71lUkk5RpxMos7eN2Y5tiQvWyJ8ie5g3MfjBqKLoXwAoVnhcN
 wtmPFZ6Jnp0XfUZK7PRblY/gd90pd/77BBzFahUNIO49RXhuU8lMQI7MfPYgY6J2Pj
 5EI+sbytPJabqr9ZL/ZUstBAUoI6z4uAvTL7Hh1KPnqgLc2ggjpd/5w296+tVhkiSu
 Cv97FfUtiKvZnd2BNjj8GePkJfIhu9OmsvR3koZFEGOMEN0gUYAM/X7/ZshKIFS6Di
 igslUCb90YgLw==
To: jaegeuk@kernel.org
Date: Tue, 29 Dec 2026 02:31:36 +0000
Message-ID: <20261229023131.2696015-11-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229023131.2696015-7-chao@kernel.org>
References: <20261229023131.2696015-7-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiN08-000000002uq-3Du2
Subject: [f2fs-dev] [PATCH v2 5/6] f2fs: fix to avoid dropping dirty node
 cache on footer check failure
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
Cc: syzbot+8a7eea50810efde15b0a@syzkaller.appspotmail.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

syzbot reported hung tasks in f2fs_issue_checkpoint():

  INFO: task f2fs_writeback-:1649 blocked for more than 60 seconds.
  Call Trace:
   <TASK>
   rwsem_down_write_slowpath+0x509/0x1820
   down_write+0x1ab/0x1e0
   f2fs_down_write_trace+0xaf/0x320
   f2fs_issue_checkpoint+0x393/0x5b0
   f2fs_balance_fs_bg+0x4c8/0xe10
   f2fs_write_node_caches+0xd1/0x360
   f2fs_cache_writeback_kthread+0x4c4/0x910
   </TASK>

This happens as follows:

Thread A (repro)                       Thread B (f2fs_writeback)
- open("./file1", O_CREAT)
 - f2fs_create
  - f2fs_new_inode_cache               (nid=10, dirty, uptodate, NEW_ADDR)
  - f2fs_mark_inode_dirty_sync         (set FI_DIRTY_INODE, in DIRTY_META)
- ioctl(".", FS_IOC_SETFLAGS)          (set FS_DIRSYNC_FL on parent dir)
- ftruncate(fd)
 - f2fs_setattr
  - __get_node_cache(nid=10)
   - read_node_cache                   (LOCKED_CACHE -> goto entry_hit)
   - f2fs_sanity_check_node_footer
    : injects FAULT_INCONSISTENT_FOOTER on dirty in-memory node cache
    : returns -EFSCORRUPTED -> goto out_err
   - f2fs_drop_cache_dirty             (clear uptodate & dirty on nid=10)
   : cp_error is NOT set; nid=10 still has NEW_ADDR and FI_DIRTY_INODE
- unlink("./file1")
 - f2fs_unlink
  - f2fs_sync_fs                       (IS_DIRSYNC(dir))
   - f2fs_issue_checkpoint             (lock gc_lock, cp_global_sem)
    - f2fs_write_checkpoint
     - block_operations
      : F2FS_DIRTY_IMETA > 0
      - f2fs_sync_inode_meta
       - f2fs_update_inode_cache
        - read_node_cache              (!uptodate, NEW_ADDR -> -ENOENT)
        : returns without clearing FI_DIRTY_INODE
      : loops forever on goto retry_flush_quotas while holding gc_lock
                                       - f2fs_cache_writeback_kthread
                                        - f2fs_write_node_caches
                                         - f2fs_balance_fs_bg
                                          - f2fs_issue_checkpoint
                                           (wait for gc_lock, hung!)

The same drop can also occur without fault injection if a corrupted image
cross-references a dirty node nid with a mismatched node_type on cache
hit, causing out_err to drop the innocent dirty node cache.

An entry under writeback has a similar issue: it's clean, but if its
uptodate flag is cleared, next lookup will read it again, then
f2fs_bio_add_cache() resets entry->next_entry, which still links the entries
of the inflight write bio, so that writeback of the rest entries will never
be finished.

Fix this by:
- Skipping FAULT_INCONSISTENT_FOOTER injection on node caches which are dirty
  or under writeback in f2fs_sanity_check_node_footer().
- Only clearing uptodate on entries which are neither dirty nor under
  writeback at out_err in __get_node_cache(), instead of dropping a dirty
  node cache entry.

Reported-by: syzbot+8a7eea50810efde15b0a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8a7eea50810efde15b0a
Fixes: 1788971e0bfa ("f2fs: introduce FAULT_INCONSISTENT_FOOTER")
Fixes: 5b86eab84ac8 ("f2fs: fix to clear dirty flag on folio in error path")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- handle node cache under writeback as well, add one more Fixes tag.

 fs/f2fs/node.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 49cb52b87b1a..b00b5d6153ca 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1581,7 +1581,9 @@ int f2fs_sanity_check_node_footer(struct f2fs_sb_info *sbi,
 	default:
 		break;
 	}
-	if (time_to_inject(sbi, FAULT_INCONSISTENT_FOOTER))
+	if (!f2fs_cache_test_dirty(entry) &&
+	    !f2fs_cache_test_writeback(entry) &&
+	    time_to_inject(sbi, FAULT_INCONSISTENT_FOOTER))
 		goto out_err;
 	return 0;
 out_err:
@@ -1643,7 +1645,9 @@ static struct f2fs_cached_block *__get_node_cache(struct f2fs_sb_info *sbi, pgof
 	if (!err)
 		return entry;
 out_err:
-	f2fs_drop_cache_dirty(entry);
+	/* the entry can not be reread until it is persisted */
+	if (!f2fs_cache_test_dirty(entry) && !f2fs_cache_test_writeback(entry))
+		f2fs_cache_clear_uptodate(entry);
 out_put_err:
 	/* ENOENT comes from read_node_folio which is not an error. */
 	if (err != -ENOENT)
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
