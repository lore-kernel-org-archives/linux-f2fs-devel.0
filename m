Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB29606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lJdW/ieU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L8nSGweW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=U0lJGaQ5;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUGaDFT3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4ZITbuYNmlltP/xpQlnjxk5VUrniJHoO3I2wrVBH/Yo=; b=lJdW/ieUsi0joSuJCqCjBIOc1l
	5y6ttz9qM+0bEKUl3cyERomBxBgNzlYZZOj3JdLs8QXqPyp4nxflgbNdIZPrxP6e2K/4zxKbZek5f
	XCfSjLlD5JEIFp0BAjr+lhlIAnUjrIO4eE38fC89ZBFNlrP4GfXJf86hD6YaqedSh7fk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xar1q-0000000032u-1F83;
	Tue, 08 Dec 2026 08:58:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xar1o-0000000032o-3kdI
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BmSEKSuXEX559msv7Df0PF6fgwcBcaEZrvwx8vH1KLE=; b=L8nSGweWDSdP+ZS52S+gSvbaQI
 NjTBHucmyODFnokc+MEx4JKkjXOsVZZh8CLNLHxReEdtYr9PT8kanSdEMbMLFoYaNB0C5PgYeJq1C
 KCJagWL97iSilZuV4IGVTMnDP8Ke/uI6SetcY7zikrZfRDKcpcAhxulSmYi318tjCtvU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BmSEKSuXEX559msv7Df0PF6fgwcBcaEZrvwx8vH1KLE=; b=U0lJGaQ5kt0Id21ko0IlACYmR4
 DvCe8OCw2753EDvce37zYheOF7JAxBMVlY1pjbnKnsMN031KSxzeAiGtIXqP90/1npJw9WxVrxzc+
 8xD5wA90Sx/WjHtRda1i2CN+dmuXfpdwE+QfiLA8zKHPPLnRBx3yHm5J94fGVEQhk+3I=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xar1o-0000000051b-0tOA
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:58:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D254943BD8
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue,  8 Dec 2026 08:58:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B6D1F00A06;
 Tue,  8 Dec 2026 08:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796720302;
 bh=BmSEKSuXEX559msv7Df0PF6fgwcBcaEZrvwx8vH1KLE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=iUGaDFT3msYDXopSB/T8/Q8dKkKDJahYoLFUygwiye1F8inwV4r9T9U23cZgdgrI8
 YbCcis/w2qHDSCmf2BI0gtYHuuXnYXzIZv+WtNiHIoy8VE+IYXe9vkgJfMdicUZHMQ
 b+I6o5aIng5UVrHCZKbYnlFptaDhk4GlW/+nFu8hKgU9FWLvTwofHmCEiOvKDgMiUN
 MsDeu5VhgjRmBhBj5jItj+s7/TGf2f/NXs2UBZ1118VUCeUd7rEtdd/SV7LaejaXwn
 xChhBi1DRatTZ2a+0X63BQB+Qn4Q4Wi562flFMoXZ6QysbdQ4hLuBmrWRXmcLQ9aK3
 ndrfTB87OntQw==
To: jaegeuk@kernel.org
Date: Tue,  8 Dec 2026 08:58:16 +0000
Message-ID: <20261208085814.1779213-8-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
References: <20261208085814.1779213-7-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xar1o-0000000051b-0tOA
Subject: [f2fs-dev] [PATCH v2 2/6] f2fs: quota: fix to recheck quota flush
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v2:
- no changes.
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
