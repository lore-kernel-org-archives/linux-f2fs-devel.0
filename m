Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65CE606A337
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kbqwtBfK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lZJ3jgb1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hL81ECdG;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PS1d8aVV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KPb1IwAM7TPgM3RKNCP0ijfBqjucFTIk0Sr9YanrkaE=; b=kbqwtBfKg/EoWSpIxQ5okp2VWq
	Hxn5qWyZ+vG0f9s5FGfjKCvriGXNhhVBzze3GGoysHW8Q14cMtwJSfqEwakOvU8fm7pBaz2HGwhPO
	ZurjXvuHt6v3x6Qu7+SD34pq1wcffZ/p8tv31JD5Qo9GAMqLL3ix3dUcCYrNEECdybRg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgJnO-000000005Vv-1ho8;
	Wed, 23 Dec 2026 10:42:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgJnM-000000005Vn-26V8
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l7i7/mz+/7hMv8rfuCYCofEjLWmtKQsVt/Yd77l88zU=; b=lZJ3jgb1XioP9sNKqV/wI0SEN9
 Y3d2HmIFfaEktfiU/xpYRqtC8pUjY4RZ2Nbj40G3ZV9C9Gdu9EHriC6CdcZfcnFGoosSsHWgZtrl5
 lM6AaYLI05ajTmpPnzJMdO8XBLjdVuZt8W3pkFplGxg2VrRgBP7+hpqw+3x5R1WWug9k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l7i7/mz+/7hMv8rfuCYCofEjLWmtKQsVt/Yd77l88zU=; b=hL81ECdG66UPXLj4nytvX+zbMB
 1wqZeCkbHyJUhO9dlp3Fh2iedFfJlaEZyylCxCLR9DyHuunrFOBjUbhOT4oQqzarNVBYJiCMsjlz+
 NmjMXSAWFptL6VCFxtb382NC2OyPM2sbRb9laTHan1Tw8PHJfrOgkPpMRaJpwTHnP9gc=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgJnJ-000000002ee-3pBM
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 10:42:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 97DC64088E;
 Wed, 23 Dec 2026 10:42:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E270B1F000DB;
 Wed, 23 Dec 2026 10:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798022520;
 bh=l7i7/mz+/7hMv8rfuCYCofEjLWmtKQsVt/Yd77l88zU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=PS1d8aVVXNSSkC5Go/BwAtgGDtgCygCX74nZwwj8HVwaPM2aJIyWWxoZlRSNBP+N9
 BbNZM9wPbnPCTukvmRNA33jtgv+ML8l4zEHQcfHLkewNAAIMUyudVwL+d0Y7QWyeNI
 u11fXSz0btETDsWuZykpFGuqIcrrcCxjHwTrBdMmerb1bsmU8pHyuWOO+r9wVERqYk
 EYT+++YQPAvZVctPJeaMOfJnACYrlwg57Mt7gHy6we2lNxSa192D2IoPcsJy1lMdk7
 bED9Pe+SfxyqsW6mAGvzy9c+wDL58aSHBVlrPNwINzZMFC/UDtznMNNlNKRbkEK6C1
 rdXK0Auf8QjPg==
To: jaegeuk@kernel.org
Date: Wed, 23 Dec 2026 18:41:40 +0800
Message-ID: <20261223104141.1472321-5-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223104141.1472321-1-chao@kernel.org>
References: <20261223104141.1472321-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xgJnJ-000000002ee-3pBM
Subject: [f2fs-dev] [PATCH 5/6] f2fs: fix to avoid dropping dirty node cache
 on footer check failure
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Fix this by:
- Skipping FAULT_INCONSISTENT_FOOTER injection on dirty node caches in
  f2fs_sanity_check_node_footer().
- Only clearing uptodate on clean entries at out_err in
  __get_node_cache(), instead of dropping a dirty node cache entry.

Reported-by: syzbot+8a7eea50810efde15b0a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8a7eea50810efde15b0a
Fixes: 1788971e0bfa ("f2fs: introduce FAULT_INCONSISTENT_FOOTER")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/node.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 49cb52b87b1a..79afc0f07101 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1581,7 +1581,8 @@ int f2fs_sanity_check_node_footer(struct f2fs_sb_info *sbi,
 	default:
 		break;
 	}
-	if (time_to_inject(sbi, FAULT_INCONSISTENT_FOOTER))
+	if (!f2fs_cache_test_dirty(entry) &&
+	    time_to_inject(sbi, FAULT_INCONSISTENT_FOOTER))
 		goto out_err;
 	return 0;
 out_err:
@@ -1643,7 +1644,8 @@ static struct f2fs_cached_block *__get_node_cache(struct f2fs_sb_info *sbi, pgof
 	if (!err)
 		return entry;
 out_err:
-	f2fs_drop_cache_dirty(entry);
+	if (!f2fs_cache_test_dirty(entry))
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
