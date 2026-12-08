Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8CB606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=esMN4FRa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XEAEnmgG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F57h4xQn;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCgw644i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+x0Qi33dodaGPctnLLQs9CdfnggzKY+AKfaN2ODdTY4=; b=esMN4FRaDWtBidAI9znlYj5U3Z
	HcqGh8QlkUo+0eIOjUPB3pYMVO3RJvokN1RXkxjuZMDPyyseBXC3fyjXKWb43xowhhP/Bot5WaZDj
	w0ig/2cmwMUwRP7V+HipPzL5jdUVQgAvAt+mNeBIrQx9M6t5IJcC3S1NvaztxpCeacjw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xar1r-000000003oR-32Fb;
	Tue, 08 Dec 2026 08:58:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xar1q-000000003o6-27lr
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V0VFDbBlXkcTMkEo+dcGxYOw8J/3lJFhw9Nlh+fRaHY=; b=XEAEnmgGLEOwMmW3vo2pffvmG9
 TSZlQFPBDWkxiZqjz9I0OBzwR6rvpz2kpBuV3Pc4m5+fNauMg5Ks8Bd9eWiahChJ09QNcKdN+Z0at
 Ol/qxDM22yOxMG55kZHJTH6naM/9X8IP+D7qMKfw3BcTKvwne8xTH9/0sFERbQMckQXE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V0VFDbBlXkcTMkEo+dcGxYOw8J/3lJFhw9Nlh+fRaHY=; b=F57h4xQnlgNRJZ8GapC93maHoU
 dSjw/iu5d5UNXMExj4JdK3aMSGElHYelrWIKg+RAkekmAJYkjMcDwWtUuxo+9Ym+9idO5gv/tuxIJ
 PjhrGpOxoTDijxTsmfu39JOZD4o47tbVE9Vfww0MqKXSiuyA1yWMNoAua6fKQypQW0Pw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xar1p-000000000ud-3Vtp
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 46A5B6239B
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue,  8 Dec 2026 08:58:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E7A1F0092B;
 Tue,  8 Dec 2026 08:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796720304;
 bh=V0VFDbBlXkcTMkEo+dcGxYOw8J/3lJFhw9Nlh+fRaHY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ZCgw644i4vH6tXb0ppmLoRXEIIXShFm8pn6KcBHM+f/le1Ui4kT9zmi3+pYLcXTGa
 AhNb+LAxVAz58C00KQIW7Bl1ffTF2foWBbSVHHVERlhYD/CZsdO3OyxdTs1ybhxU3+
 UjnRZBP5cBdpoiZeZ7xf4UX2icYAaOT2O80sIuOleWlUoDnMK1NqT76R9EcyDCaLtd
 2hEUsAwzrOGjzZldb4z3rYh6NBMvw/xRSUCpm6cfGEcdvjpcnaxBWrmxKBkFkrHz/2
 GAc3LD7x/PkncrW4bUHyeJzAYoDxHjQtg2UlxOxylQ65dH7l79m9wcuIUOcf/tObQA
 o2SPxTPsksVaw==
To: jaegeuk@kernel.org
Date: Tue,  8 Dec 2026 08:58:17 +0000
Message-ID: <20261208085814.1779213-9-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
References: <20261208085814.1779213-7-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xar1p-000000000ud-3Vtp
Subject: [f2fs-dev] [PATCH v2 3/6] f2fs: cache: fix to submit cached DATA
 bio when waiting writeback of meta cache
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

GC migrates data blocks of post-read and atomic files via meta cache
entries, and writes them w/ DATA bios in move_data_block(), however,
f2fs_cache_wait_writeback() only submits cached META bio for a meta
cache entry, so it may wait forever for a DATA bio which GC has not
submitted yet, e.g. an ABBA deadlock found by consistency test w/
atomic write workers and gc_urgent:

- lock A: writeback state (F2FS_BLOCK_WRITEBACK) of the meta cache
  entry of new block B, it's cleared only after the DATA bio cached by
  GC is submitted and completed
- lock B: lock of node cache entry N

GC thread                          atomic commit
- do_garbage_collect
 - gc_data_segment (phase 4)
  - move_data_block
   - f2fs_start_cache_writeback(B) (set WRITEBACK of B: lock A)
   - f2fs_submit_cache_write
   : B's DATA bio is cached, not
     submitted until the end of
     do_garbage_collect
                                   - f2fs_commit_atomic_write
                                    - __replace_atomic_write_block
                                     - f2fs_get_dnode_of_data
                                                     (lock N: lock B)
                                     - f2fs_truncate_data_blocks_range
                                      - f2fs_invalidate_blocks(B)
                                       - f2fs_truncate_meta_caches
                                        - f2fs_cache_wait_writeback
                                         - ..._wait_writeback_cond(META)
                                         : submits META bio only
                                          - wait_on_bit_io(WRITEBACK)
                                          (wait for lock A, held by GC)
  - is_alive (next block)
   - f2fs_get_node_cache(N)
   (wait for lock B, held by commit)

Then checkpoint, writeback and all syncs hang behind them.

Before commit 7a1cf2a76b71 ("f2fs: cache: use meta cache"), GC staged
such blocks in META_MAPPING folios, and f2fs_truncate_meta_inode_pages()
submitted cached DATA bio of meta inode before waiting on their
writeback, the conversion to f2fs_truncate_meta_caches() lost it.

Let's submit cached DATA bio as well in f2fs_cache_wait_writeback_cond()
when waiting writeback of a meta cache entry w/ META type.

Cc: stable@vger.kernel.org
Fixes: 7a1cf2a76b71 ("f2fs: cache: use meta cache")
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- no changes.
 fs/f2fs/cache.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/f2fs/cache.c b/fs/f2fs/cache.c
index 6cac7662fc1a..f22acf3e51ff 100644
--- a/fs/f2fs/cache.c
+++ b/fs/f2fs/cache.c
@@ -32,6 +32,12 @@ void f2fs_cache_wait_writeback_cond(struct f2fs_cached_block *entry,
 
 	/* submit cached bio */
 	f2fs_submit_merged_write_cache(entry->cache->sbi, entry, 0, type);
+	/*
+	 * GC writes meta cache entries w/ DATA bio in move_data_block(),
+	 * submit it as well, or we may wait for a bio cached by GC forever.
+	 */
+	if (type == META)
+		f2fs_submit_merged_write_cache(entry->cache->sbi, entry, 0, DATA);
 
 	wait_on_bit_io(&entry->state, F2FS_BLOCK_WRITEBACK,
 					TASK_UNINTERRUPTIBLE);
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
