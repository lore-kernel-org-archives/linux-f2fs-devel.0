Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05715606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OuyYI9e3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HcEdgWyH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=L+tUbaPj;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oQaYLkNv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XColUPfZDIq+Rs4Y6kzU8/J5bOW1kFCdNWc+qTyHenA=; b=OuyYI9e3K4zsGlC641fNoGQGVL
	pCley6NN+LL/NNawCbgAstuVYAZ36ZX85mt2GfPe4YC2o4IYamvP880PtrHIHGKcjRVT5cjluCx9F
	c3FSbLagMLA/jq4grmRha+W67umupjM6fC2IB6dbqb9zp5PTqVqHEXS02TqBGMhh69NA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZgr-000000007Y9-35p8;
	Mon, 07 Dec 2026 14:27:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3U8IWawwKAJI5BDGEw6AIE642AA270.yA8@flex--jprusakowski.bounces.google.com>)
 id 1xaZgq-000000007Y3-0NTs
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=8MlCF6S67xk+KqR3Nt1to2xhT2nMa1+1G5i+S/FNTw0=; b=H
 cEdgWyHeL1cC3eJzyOgZNT0w22nxmgJXxFAdyaiMnBkepeN4y/5HXWP6mQiOupUpORpTm4FOa4ian
 JGbUmlyaYhYRyN7yQpUPL9wUNjKrDLyMSPUB4sw4FZH6rOtHZVOUkDcJ01IbDDeT0LEoiCwsIfAxb
 dAFrJzshDBiLqbJM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8MlCF6S67xk+KqR3Nt1to2xhT2nMa1+1G5i+S/FNTw0=; b=L+tUbaPjNXZJjvoQ1XTQep7/7p
 zTZ7/hFHaQiqM4bKohZiM9WqShWPdHoIN3KkIE9x3eP6DtU2dD9wVMNr5E11EB75VRAEyy+I4Jqec
 yiaKMlf5nCe7Z2Im1yDM1h9Sh2UHBoBVLm/l+K4OYmp4UO1LYDKw+i1NZcrgrPgL/kn4=;
Received: from mail-ed1-f70.google.com ([209.85.208.70])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZgo-000000002Ky-2rCA
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:40 +0000
Received: by mail-ed1-f70.google.com with SMTP id
 4fb4d7f45d1cf-6b763d2c2cdso2703077a12.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653652; x=1797258452;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8MlCF6S67xk+KqR3Nt1to2xhT2nMa1+1G5i+S/FNTw0=;
 b=oQaYLkNvVcLPdxpGalvFDgr+xxEja7V7INqn/iJC3lXH5Vs+T3EMMCDufHlCqJOPQF
 7ECNCsbdobiG2Zvgsm5y0vr0XVq4c/vczOm89x9r2aPAKn0OTsEWCMTWwX2ZX3DQjP8b
 tUqPMcEJ/seaIVQew+wKhnJuJcxS1fTKJbMEBl3APKaIA0a94SDvn7QowcXDH+gduv2l
 +dYRXZCa6Qq7XbjXcd096HkDX1q5uJZS1C6npZfxu8neZ5JzLdMXGkPMXAL3zrPXS5gq
 Z1Vm0+MKEaypnVeKURFMcGBTmxMtsNsM7wE+8dlsGxx1Bv8iRKaGp2XykeK4a38LC6EL
 h2MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653652; x=1797258452;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8MlCF6S67xk+KqR3Nt1to2xhT2nMa1+1G5i+S/FNTw0=;
 b=loiKcIIKhcSED9MtslJkNz74w5Dbm6FrnAQx3J0u2yqdUHnBcSoBNDKbGla0ok0D9H
 9GCjCoPWEJ5GnnDygpGVw3O1/ezj1VAKQGM6ABstkEHiSD/9NcbaPkq7JSmyAxELFvKX
 AqtpOdqlMDzgRsK9NZEM8VGTcmXDYq2AiXgw+dIc1IplxlcDs32f0SCEhPuBbyDuNEiq
 F+9OaZLFc4Wcq5uVd68jM+K0wWXCPZRxrugd5ySasSgf6W2kaAbAFCrgazAx7Dn+rfeC
 4uIqUBUyR/WWeRBqaZXZM43x/U9gdXsRETM86VUNC+tb2+VuXGlELCymJotS9Oj8hfDV
 hBTg==
X-Forwarded-Encrypted: i=1;
 AL+hErFOZMc01D3Wx89Gr6p9MbtWCOcLsaup3dlkZHaJJxxz6vxxpGE9CXU6Sl/rwMuYcDimAfMYNWZ+r9UAo/e4a9A7@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFSXt5uAE6vK2HHnn+/IXYD0p/XR2eWGAEQZ9+of2WG5naLeE5I
 pVFjwQ2y9uQ+nkrSLtKYdu+8jkwiBFhAQP7uiC/EbwC2H1Q3n9xoAvSKBVkEYuCB99lVQh5v5Wt
 PnphkcpTp4ojgLM+SG6AqDvHHB5WTGw==
X-Received: from edfg20-n2.prod.google.com
 ([2002:a05:6402:a254:20b0:6bb:6dd:7d04])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:210d:b0:6b3:c089:5806 with SMTP id
 4fb4d7f45d1cf-6bcc04f3d34mr5512814a12.4.1796653651867; 
 Mon, 07 Dec 2026 06:27:31 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:20 +0000
In-Reply-To: <20261207142723.4099745-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-3-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZgo-000000002Ky-2rCA
Subject: [f2fs-dev] [PATCH 2/5] f2fs: don't free or collect segments that
 have in-flight blocks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: Christoph Hellwig <hch@infradead.org>,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Eric Biggers <ebiggers@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An in-flight block is not valid in SIT, so a segment that only has
in-flight blocks looks like a segment without valid blocks: a checkpoint
would make it a free segment, and discard it, while data is written to
it.

Keep such a segment in use: don't make it prefree, and don't discard a
section that still has in-flight blocks. The segment is looked at again
when its last in-flight block became valid or was given up. fsck expects
a segment without valid blocks to be free, so count the segments that
only have in-flight blocks as free segments in the checkpoint, which is
what they are after a sudden power-off.

GC doesn't select a section that blocks are being written to as a victim:
its valid blocks are about to change, and migrating its other blocks
would not free it. Foreground GC doesn't count a segment that still has
in-flight blocks as freed either. SSR can't reuse the in-flight blocks of
a segment, so they count like valid blocks when it selects a victim.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/checkpoint.c |  3 ++-
 fs/f2fs/f2fs.h       |  1 +
 fs/f2fs/gc.c         | 22 +++++++++++++++++++---
 fs/f2fs/segment.c    | 39 ++++++++++++++++++++++++++++++++++++---
 fs/f2fs/segment.h    | 10 ++++++++++
 5 files changed, 68 insertions(+), 7 deletions(-)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 42c70b0c8d06..29bff2fac3b7 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -1822,7 +1822,8 @@ static int do_checkpoint(struct f2fs_sb_info *sbi, struct cp_control *cpc)
 
 	/* start to update checkpoint, cp ver is already updated previously */
 	ckpt->elapsed_time = cpu_to_le64(get_mtime(sbi, true));
-	ckpt->free_segment_count = cpu_to_le32(free_segments(sbi));
+	ckpt->free_segment_count = cpu_to_le32(free_segments(sbi) +
+					f2fs_inflight_free_segments(sbi));
 	for (i = 0; i < NR_CURSEG_NODE_TYPE; i++) {
 		struct curseg_info *curseg = CURSEG_I(sbi, i + CURSEG_HOT_NODE);
 
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 66d448627cb3..db289ff67977 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4369,6 +4369,7 @@ int f2fs_reserve_data_block(struct f2fs_sb_info *sbi, block_t *new_blkaddr,
 void f2fs_commit_inflight_block(struct f2fs_sb_info *sbi, block_t old_blkaddr,
 			block_t new_blkaddr);
 void f2fs_abort_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr);
+unsigned int f2fs_inflight_free_segments(struct f2fs_sb_info *sbi);
 void f2fs_update_device_state(struct f2fs_sb_info *sbi, nid_t ino,
 					block_t blkaddr, unsigned int blkcnt);
 void f2fs_folio_wait_writeback(struct folio *folio, bool ordered, bool locked);
diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index efa62c733e02..38bb53c7f948 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -391,8 +391,10 @@ static inline unsigned int get_gc_cost(struct f2fs_sb_info *sbi,
 			unsigned int segno, struct victim_sel_policy *p,
 			unsigned int valid_thresh_ratio)
 {
+	/* blocks that are being written can't be reused by SSR either */
 	if (p->alloc_mode == SSR)
-		return get_seg_entry(sbi, segno)->ckpt_valid_blocks;
+		return get_seg_entry(sbi, segno)->ckpt_valid_blocks +
+					f2fs_inflight_blocks(sbi, segno);
 
 	if (p->one_time_gc && (valid_thresh_ratio < 100) &&
 			(get_valid_blocks(sbi, segno, true) >=
@@ -654,8 +656,11 @@ static void atssr_lookup_victim(struct f2fs_sb_info *sbi,
 	vblocks = get_seg_entry(sbi, ve->segno)->ckpt_valid_blocks;
 	f2fs_bug_on(sbi, !vblocks);
 
+	/* blocks that are being written can't be reused by SSR either */
+	vblocks += f2fs_inflight_blocks(sbi, ve->segno);
+
 	/* rare case */
-	if (vblocks == BLKS_PER_SEG(sbi))
+	if (vblocks >= BLKS_PER_SEG(sbi))
 		goto skip_node;
 
 	iter++;
@@ -886,6 +891,15 @@ int f2fs_get_victim(struct f2fs_sb_info *sbi, unsigned int *result,
 		if (sec_usage_check(sbi, secno))
 			goto next;
 
+		/*
+		 * The blocks that are being written to the section are about
+		 * to become valid: it is not worth migrating its other blocks
+		 * now, and that would not free it anyway.
+		 */
+		if (p.alloc_mode == LFS &&
+				f2fs_sec_has_inflight_blocks(sbi, secno))
+			goto next;
+
 		/* Don't touch checkpointed data */
 		if (unlikely(is_sbi_flag_set(sbi, SBI_CP_DISABLED))) {
 			if (p.alloc_mode == LFS) {
@@ -2027,8 +2041,10 @@ static int do_garbage_collect(struct f2fs_sb_info *sbi,
 			migrated++;
 
 freed:
+			/* a checkpoint doesn't free it if it has in-flight blocks */
 			if (gc_type == FG_GC &&
-					get_valid_blocks(sbi, cur_segno, false) == 0)
+					get_valid_blocks(sbi, cur_segno, false) == 0 &&
+					!f2fs_inflight_blocks(sbi, cur_segno))
 				seg_freed++;
 
 			if (__is_large_section(sbi))
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index f967947568e9..0c35b24ceda7 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -928,8 +928,16 @@ static void locate_dirty_segment(struct f2fs_sb_info *sbi, unsigned int segno)
 	valid_blocks = get_valid_blocks(sbi, segno, false);
 	ckpt_valid_blocks = get_ckpt_valid_blocks(sbi, segno, false);
 
-	if (valid_blocks == 0 && (!is_sbi_flag_set(sbi, SBI_CP_DISABLED) ||
-		ckpt_valid_blocks == usable_blocks)) {
+	if (valid_blocks == 0 && f2fs_inflight_blocks(sbi, segno)) {
+		/*
+		 * The segment only has blocks that are being written, so the
+		 * next checkpoint must not free it. It is located again when
+		 * the last of them became valid or was given up.
+		 */
+		__remove_dirty_segment(sbi, segno, DIRTY);
+	} else if (valid_blocks == 0 &&
+			(!is_sbi_flag_set(sbi, SBI_CP_DISABLED) ||
+			ckpt_valid_blocks == usable_blocks)) {
 		__locate_dirty_segment(sbi, segno, PRE);
 		__remove_dirty_segment(sbi, segno, DIRTY);
 	} else if (valid_blocks < usable_blocks) {
@@ -2350,7 +2358,8 @@ void f2fs_clear_prefree_segments(struct f2fs_sb_info *sbi,
 		secno = GET_SEC_FROM_SEG(sbi, start);
 		start_segno = GET_SEG_FROM_SEC(sbi, secno);
 		if (!is_cursec(sbi, secno) &&
-			!get_valid_blocks(sbi, start, true))
+			!get_valid_blocks(sbi, start, true) &&
+			!f2fs_sec_has_inflight_blocks(sbi, secno))
 			f2fs_issue_discard(sbi, START_BLOCK(sbi, start_segno),
 						BLKS_PER_SEC(sbi));
 
@@ -2863,6 +2872,30 @@ void f2fs_abort_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr)
 	up_write(&sit_i->sentry_lock);
 }
 
+/*
+ * Segments that only have in-flight blocks are kept in use, but they have no
+ * valid block, so they are free segments for the checkpoint being written,
+ * like they would be after a sudden power-off.
+ */
+unsigned int f2fs_inflight_free_segments(struct f2fs_sb_info *sbi)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+	struct f2fs_inflight_seg *ifs;
+	unsigned long segno;
+	unsigned int nr = 0;
+
+	down_read(&sit_i->sentry_lock);
+	xa_for_each(&sit_i->inflight_segs, segno, ifs) {
+		if (!get_valid_blocks(sbi, segno, false) &&
+				!is_curseg(sbi, segno) &&
+				test_bit(segno, FREE_I(sbi)->free_segmap))
+			nr++;
+	}
+	up_read(&sit_i->sentry_lock);
+
+	return nr;
+}
+
 void f2fs_reserve_device_alias(struct f2fs_sb_info *sbi, block_t addr,
 				unsigned int len)
 {
diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index c33e420f3ff0..a491e8e42599 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -395,6 +395,16 @@ static inline unsigned int f2fs_inflight_blocks(struct f2fs_sb_info *sbi,
 	return count;
 }
 
+/* Is a block of the section being written? */
+static inline bool f2fs_sec_has_inflight_blocks(struct f2fs_sb_info *sbi,
+						unsigned int secno)
+{
+	unsigned long segno = GET_SEG_FROM_SEC(sbi, secno);
+
+	return xa_find(&SIT_I(sbi)->inflight_segs, &segno,
+			segno + SEGS_PER_SEC(sbi) - 1, XA_PRESENT);
+}
+
 static inline void set_ckpt_valid_blocks(struct f2fs_sb_info *sbi,
 		unsigned int segno)
 {
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
