Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA13606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LCZR9SdY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Sj4dqCSm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MEh8hUOE;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COHa34bC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=69XmRV+Ouz5d2TpfNP14f+PQ4yX9eLFjA945mqJDqHc=; b=LCZR9SdY1KxnLnBiSFdvSI5PTn
	veIyz5j6jg90Wfv6Fzf8UCCYBMQegHLInW+MFkKmOLFSBsXPsfQRU4MyZ9kHtLC30PYv6SrzkIA12
	f8YGTrwc0cLEdCb7vW+WouS+qr9xwB6m4z1dP3B2IE7NYyuWa0Q+GdBYoMrULXDuLpog=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdK0y-0000000005Y-098h;
	Tue, 15 Dec 2026 04:19:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xdK0w-00000000055-2hLW
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:19:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Mo8PWI2UXhFSdbbMcdPUSIb8rymL6Tj23ZMd0adzCn0=; b=Sj4dqCSmTp/z0GQkT7/Aj+JtB8
 VAPdQRnbPFqXIGiD8nJWM1grzZ2G3N3G/9z6yxnlULxuEODgY3rAQo+dFAoSqReRWf9C5hP5DdL7H
 xMLE104LUFaKpfcbyuzXohheGbbbuqZN31iefjZETGPiwTsDExoP64/RTksaoDgASVAI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Mo8PWI2UXhFSdbbMcdPUSIb8rymL6Tj23ZMd0adzCn0=; b=MEh8hUOEuHXLqWOOJ+E6d1G7Nv
 erJkCSKPEBSRXdah/kN8f/ooaWZL4cosGVDvoh9r3g0kK0J828PuA6qUvnNM9TatwSc6oRstXsOFo
 gxn4UwdvephG1WISq7SwQIp2qt4djloDwSgOVte8OgNTjD1DhrQXuOLVBiXJJ+XVKsxA=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdK0v-0000000039t-3yXP
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:19:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6011C60D6E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 04:19:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE141F00936;
 Tue, 15 Dec 2026 04:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797308380;
 bh=Mo8PWI2UXhFSdbbMcdPUSIb8rymL6Tj23ZMd0adzCn0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=COHa34bCNWZ/ToK9E20pvz92DyCujcHYf8SPxKqNjA0iugYYpa7vbRzgnSKN3uzTZ
 WPWI1sIjp7bPVTiZBUqCdAcapE8FTyafYKNC3Lh4EnpQaAMIbvHmt4Dl5v5DcDaq8S
 UXUc8JFscrwLNT+7qSujTwFEokRwqUkigYK03La5nek0GmslzSuQwWiAwdF+KM5DWH
 oTXqhjq2qXuYu4/vCsD28DYz/eue4z3ctEsM6eiSL+tbiFaoi1/v3ZitXOnuXNjf6V
 x0X6V/oe8/jS2NdF1rgyVEW0g2FE0McdutNDHt1rAM4Jfh/K+5rAxX6ty32153UC1Q
 XH8naOH9/zhkQ==
To: linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Date: Tue, 15 Dec 2026 04:19:36 +0000
Message-ID: <20261215041936.1504826-2-jaegeuk@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215041936.1504826-1-jaegeuk@kernel.org>
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdK0v-0000000039t-3yXP
Subject: [f2fs-dev] [PATCH 2/2] f2fs: flush dirty nodes on FG_GC -ENODATA
 when free sections are low
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On small F2FS volumes under heavy small-file creation (such as xfstests
generic/204 on 16KB-page / 4KB-block configs with compression or
encryption where small files are not inline), f2fs_write_checkpoint()
can hit f2fs_bug_on(sbi, !pinning) in get_new_segment() during umount
or sync:

1. Creating ~8,145 non-inline files fills user_block_count with ~8,146
   inodes and ~8,144 delayed-allocated data blocks.
2. An initial checkpoint flushes all ~8,146 inodes into checkpointed
   CURSEG_WARM_NODE segments while leaving the data blocks dirty
   (dirty_segments == 0, prefree_segments == 0).
3. Subsequent data writeback (e.g. sync_inodes_sb() during umount or
   sync) consumes physical data sections while re-dirtying all ~8,144
   inodes in the node cache.
4. Once free_sections(sbi) drops below reserved_sections(sbi) +
   __get_secs_required(sbi), f2fs_balance_fs() invokes FG_GC. Because
   prefree_segments(sbi) is 0 (entry checkpoint skipped since commit
   8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")) and
   dirty_segments(sbi) is 0 (old checkpointed node segments still appear
   100% valid until the re-dirtied nodes are flushed), __get_victim()
   returns -ENODATA and f2fs_gc() exits without reclaiming anything.
5. Data writeback keeps draining free sections until
   f2fs_write_checkpoint() tries to flush all ~8,144 dirty nodes
   (~16 sections) with fewer free sections remaining, hitting
   f2fs_bug_on(sbi, !pinning).

When FG_GC gets -ENODATA from __get_victim() with insufficient free
sections, enough free sections to safely absorb one section of node
writes across node logs (> NR_CURSEG_NODE_TYPE), and at least one
section of dirty nodes cached, flush one section of dirty nodes via
f2fs_writeback_node_caches() (at most once per f2fs_gc() call). If
flushing invalidates old node blocks and produces prefree or dirty
segments, loop back to gc_more so existing FG_GC logic can reclaim them
via checkpoint or GC.

Also pass io_type == FS_CP_NODE_IO (instead of !do_balance) as
checkpoint_context to f2fs_get_node_info() in __write_node_cache(), so
non-checkpoint callers with do_balance == false do not take
curseg->journal_rwsem while holding nat_tree_lock concurrently with a
checkpoint.

Root-cause analysis, patch drafting, and testing were assisted by an AI
coding assistant (Jetski). Verified with W=1 compilation and an arm64
16KB-page / 4KB-block QEMU reproducer matching xfstests generic/204
across 10 mount configurations plus sync-without-umount and
scattered-overwrite stress runs (16/16 passing with clean fsck.f2fs).
The full xfstests suite on GCE was not run directly.

Fixes: 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
---
 fs/f2fs/gc.c   | 31 +++++++++++++++++++++++++++++++
 fs/f2fs/node.c |  2 +-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index d2d62a18856f..b18836661596 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -2066,6 +2066,7 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 	};
 	unsigned int skipped_round = 0, round = 0;
 	unsigned int upper_secs;
+	bool node_flushed = false;
 
 	trace_f2fs_gc_begin(sbi->sb, gc_type, gc_control->no_bg_gc,
 				gc_control->nr_free_secs,
@@ -2121,6 +2122,36 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 	}
 	ret = __get_victim(sbi, &segno, gc_type, gc_control->one_time);
 	if (ret) {
+		/*
+		 * Re-dirtied nodes in the node cache can keep old checkpointed
+		 * node segments 100% valid, causing FG_GC to see -ENODATA with
+		 * no dirty or prefree segments to reclaim:
+		 * - ret == -ENODATA && gc_type == FG_GC: only when FG_GC finds
+		 *   no victim segment.
+		 * - !node_flushed: flush at most once per f2fs_gc() call to
+		 *   prevent looping when remaining dirty segments are pinned
+		 *   or concurrent writers keep dirtying nodes.
+		 * - has_not_enough_free_secs(): only intervene when free
+		 *   sections are actually below the required threshold.
+		 * - free_sections() > NR_CURSEG_NODE_TYPE: ensure writing one
+		 *   section of nodes across up to 3 node logs cannot exhaust
+		 *   free sections in get_new_segment().
+		 * - F2FS_DIRTY_NODES >= CAP_BLKS_PER_SEC(): batch at least one
+		 *   full section so repeated FG_GC calls do not issue tiny 4KB
+		 *   sync node writes on every file operation.
+		 */
+		if (ret == -ENODATA && gc_type == FG_GC && !node_flushed &&
+		    has_not_enough_free_secs(sbi, 0, 0) &&
+		    free_sections(sbi) > NR_CURSEG_NODE_TYPE &&
+		    get_nr_caches(sbi, F2FS_DIRTY_NODES) >=
+		    CAP_BLKS_PER_SEC(sbi)) {
+			f2fs_writeback_node_caches(sbi, CAP_BLKS_PER_SEC(sbi),
+						   true, false, FS_GC_NODE_IO,
+						   NULL);
+			node_flushed = true;
+			if (prefree_segments(sbi) || dirty_segments(sbi))
+				goto gc_more;
+		}
 		/* allow to search victim from sections has pinned data */
 		if (ret == -ENODATA && gc_type == FG_GC &&
 				f2fs_pinned_section_exists(DIRTY_I(sbi))) {
diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7adffe..f843a41b18ec 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1821,7 +1821,7 @@ static bool __write_node_cache(struct f2fs_cached_block *entry,
 		goto redirty_out;
 	}
 
-	if (f2fs_get_node_info(sbi, nid, &ni, !do_balance))
+	if (f2fs_get_node_info(sbi, nid, &ni, io_type == FS_CP_NODE_IO))
 		goto redirty_out;
 
 	f2fs_down_read_trace(&sbi->node_write, &lc);
-- 
2.56.1.987.g2ec0ab4260-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
