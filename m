Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191E0606A32A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Vsoafxnw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=afmKz5EK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AIrkRU9x;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4rs10Oa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8DbEXGCpPPIH6E0lVQXPmE41nfr5fMk7RVlPTf7Nj2A=; b=VsoafxnwqnULQ2+poPSEWxeHnz
	Z7OWSxMLqgO9YnmYjYktscBti0MZcCFuRUsOq16RSjBSVMbqraMYU61/uotpOS3KI6cmsVmSn71V9
	EHTCjCwniyppXsVcP12WtMyYvj0EigAgVQ2gHYpFjM4jftr1DHiSebpoLVpcH/YS/gwc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYLja-000000008SA-3PBs;
	Tue, 01 Dec 2026 11:09:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xYLjH-000000008Rf-0rfg
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 11:08:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RtKej1zV8U3E0L1FmGazOkEhPSjmHhIc+b5K+8jkmsw=; b=afmKz5EKYuRwK3AMmECjvA965L
 HEDIbe4gat+snfjdO5VJ7NcsKhwP2wh+QDm2rryrhGbLS0i786pl+r5Rw/9Umx5TJAVVTHWDqOpAS
 zqIK7V8zQF3cnVHIV8PEZpeNZ6eYL5eGMpMk18OZX/6qEc92c5BZhs3fhglJzRqTZPh8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RtKej1zV8U3E0L1FmGazOkEhPSjmHhIc+b5K+8jkmsw=; b=AIrkRU9x0KG4avZcNHCyBOPnc2
 ugon0H4g2l/qCzQsn8K/AZO6d3XtVSbo7Ailb+lJ8v4cQZf/mbIMvgri/cCG/smwp4rTZrKitZ7Jl
 UOPlMIEunt6cFiWks7xbiz7KtLn0nEpKyVbCYqfrC+OMnXcVXstaMCJHxBSWd5o/EZ4k=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYLjF-000000005YS-2Y6Y
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 11:08:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 33B7043B06
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue,  1 Dec 2026 11:08:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317C71F00898;
 Tue,  1 Dec 2026 11:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796123332;
 bh=RtKej1zV8U3E0L1FmGazOkEhPSjmHhIc+b5K+8jkmsw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=W4rs10Oa5tN4a+RckIgOY+PNsZdBHJ6NCxvPBoRQU98aTtVPKnQo+752mAd86TGqF
 gRi4LqsdkQnhnKzaA6HCMzkfZMLSCgLCji0UvWcnfsgGa1Cb5Ajhk4kErsmNHL2bFT
 qtP/Ui+RQ11aH07ZUvmRPm8HY7NAyLFNb3pd2AVToAOZQAS+49nI99G+vg1EbjyByg
 nYNkeONKvEM/FXqlFecsqk3ts73VIc0QTpVA8Kl4QtEr1eSZesRaCMSmiJd4LSnFwl
 VFXiNQ3J+hTBU5A4OMRlbutA/V3z6GLfvoSHEfSVktwWw4zj22KSO3hv8LgPVeZAKY
 y3RAdyv2pTssA==
To: jaegeuk@kernel.org
Date: Tue,  1 Dec 2026 11:08:44 +0000
Message-ID: <20261201110842.1825797-8-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201110842.1825797-7-chao@kernel.org>
References: <20261201110842.1825797-7-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYLjF-000000005YS-2Y6Y
Subject: [f2fs-dev] [PATCH 2/6] f2fs: quota: fix to recheck quota flush
 after taking node_change in checkpoint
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

block_operations() flushes quota until __need_flush_quota() returns
false, then takes node_change and rechecks F2FS_DIRTY_IMETA. However,
block allocation w/ F2FS_GET_BLOCK_PRE_AIO only holds node_change, so
it can dirty quota in between, and the F2FS_DIRTY_IMETA recheck misses
it once the inode is synced:

checkpoint                          write (F2FS_GET_BLOCK_PRE_AIO)
block_operations
 f2fs_lock_all
 __need_flush_quota
 : return false
                                    prepare_write_begin
                                     f2fs_map_lock(node_change)
                                     f2fs_reserve_block
                                     : dirty dquot, update i_blocks
                                     f2fs_map_unlock(node_change)
                                    f2fs_write_inode
                                    : clear F2FS_DIRTY_IMETA
 f2fs_down_write(node_change)
 F2FS_DIRTY_IMETA is 0, go on
do_checkpoint
: persist new i_blocks w/ stale quota,
  CP_QUOTA_NEED_FSCK_FLAG is not set

After a sudden power-off, fsck.f2fs reports "Quota file is missing or
invalid quota file content found." w/o quota_need_fsck flag in the
checkpoint. It was hit by f2fs consistency test (fault injection +
fsstress/fio/atomic write + periodic shutdown).

Fix it by rechecking quota after taking node_change, and retrying the
quota flush if quota is dirty, or quota_sem is held, e.g. quota file
is written by f2fs_dquot_acquire(). The retry is still bounded by
DEFAULT_RETRY_QUOTA_FLUSH_COUNT, and the recheck is skipped once
SBI_QUOTA_SKIP_FLUSH is set.

Cc: stable@vger.kernel.org
Fixes: db6ec53b7e03 ("f2fs: add a rw_sem to cover quota flag changes")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/checkpoint.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index a8c98a2acc53..a5efc2a82224 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -1522,6 +1522,29 @@ static bool __need_flush_quota(struct f2fs_sb_info *sbi)
 	return ret;
 }
 
+/* Like __need_flush_quota(), but don't clear SBI_QUOTA_NEED_FLUSH. */
+static bool __quota_flush_pending(struct f2fs_sb_info *sbi)
+{
+	bool ret = false;
+
+	if (!is_journalled_quota(sbi))
+		return false;
+
+	/* we gave up flushing quota, don't retry */
+	if (is_sbi_flag_set(sbi, SBI_QUOTA_SKIP_FLUSH))
+		return false;
+
+	/* quota is being updated, e.g. by f2fs_dquot_acquire() */
+	if (!f2fs_down_write_trylock(&sbi->quota_sem))
+		return true;
+	if (!is_sbi_flag_set(sbi, SBI_QUOTA_NEED_REPAIR) &&
+	    (is_sbi_flag_set(sbi, SBI_QUOTA_NEED_FLUSH) ||
+	     get_nr_caches(sbi, F2FS_DIRTY_QDATA)))
+		ret = true;
+	f2fs_up_write(&sbi->quota_sem);
+	return ret;
+}
+
 /*
  * Freeze all the FS-operations for checkpoint.
  */
@@ -1574,7 +1597,12 @@ static int block_operations(struct f2fs_sb_info *sbi)
 	 */
 	f2fs_down_write(&sbi->node_change);
 
-	if (get_nr_caches(sbi, F2FS_DIRTY_IMETA)) {
+	/*
+	 * F2FS_GET_BLOCK_PRE_AIO allocates blocks w/ node_change only, so it
+	 * may have updated i_blocks and quota since the checks above.
+	 */
+	if (get_nr_caches(sbi, F2FS_DIRTY_IMETA) ||
+	    __quota_flush_pending(sbi)) {
 		f2fs_up_write(&sbi->node_change);
 		f2fs_unlock_all(sbi);
 		err = f2fs_sync_inode_meta(sbi);
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
