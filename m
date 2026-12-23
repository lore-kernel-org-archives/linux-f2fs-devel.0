Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB2E606A33B
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ya1502hp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PhpD55G2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Kknh70vs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=MTm4dr3kQP8Pze/c/kIUmOMj2EeTen5sCJnInOQzUlw=; b=Ya1502hpbDNOS0A9fXuxFylAbe
	pVID1t5B/xeR8OquLKsELQ+lxl9jmrIW/jQtceRj4+dPB8f5+RHhbGDGjJ7qvzcX4J/j8+Ya1dvXg
	s2k8+OGAOISKnQSbuMENqoaREXth/Pj6zd+5CgasI25eM04ZnBMGk2pT0+6YEFsEGkUw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgLFA-000000007D0-3DfP;
	Wed, 23 Dec 2026 12:14:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yebin@huaweicloud.com>) id 1xgLF6-000000007B2-376Q;
 Wed, 23 Dec 2026 12:14:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hKkYL/MwSuuMWNWLnE46MpYQ5/u+FOWJCw5ef2hFbEg=; b=PhpD55G2VP1jC6mCCZGLQG3CqW
 fjoJ2CSM228tyNTb458NVFP6kkQt7NiHusM2ZugmvEq6cZ5RR0UsV/M5W0uDQIIrSHJFmDG7CEue1
 /2OS0Bf6qhOo8Rup81RQw8GZamaXzxz+WE2Ky4LCqmPuLbVAAG84qcveGsm3TYr4dWTk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hKkYL/MwSuuMWNWLnE46MpYQ5/u+FOWJCw5ef2hFbEg=; b=Kknh70vsyBn5LJXJrBfEg3PzTW
 if0wtrlL3P800bybRUU3RoQk6IvcUsr1PO7zHpOgFYlnqZioHQPK07TPUC+n7b3VwOG7oP5ZWGKyC
 QfwkSIuWt9pJSdLkKLy5ODB8vJ6HBhJ8w7qwOy0H17FoZc/QQxp+oTp7Upbqz687KiVQ=;
Received: from dggsgout12.his.huawei.com ([45.249.212.56])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLEv-000000002yn-246b; Wed, 23 Dec 2026 12:14:43 +0000
Received: from dggmsgout11.his.huawei.com (unknown [172.19.92.147])
 by dggsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jvVnr2R6BzKHMYx;
 Wed, 23 Dec 2026 19:56:16 +0800 (CST)
Received: from mail.maildlp.com (unknown [172.19.163.177])
 by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvVnC6bkxz1c1pL;
 Wed, 23 Dec 2026 19:55:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
 by mail.maildlp.com (Postfix) with ESMTP id 83DCF40B29;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
 by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S12;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>,
 Mark Fasheh <mark@fasheh.com>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Dave Kleikamp <shaggy@kernel.org>, Hugh Dickins <hughd@google.com>
Date: Wed, 23 Dec 2026 19:56:32 +0800
Message-Id: <20261223115636.275396-9-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: cCh0CgDnzpX2titrxW_TCA--.10773S12
X-Coremail-Antispam: 1UD129KBjvJXoWxGry7tFykAFyfXw4rJFy8Grg_yoW5tr1xpF
 sru3Z5tF4UGF17uws3Ja1kA34F934kZ3y2yr4Iq34Sq3WYqw18tF1Ut34YvryfCrZ3Jrn8
 XF40gry2grW7CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUPvb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
 6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUAV
 Cq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0
 rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267
 AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E
 14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7
 xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Y
 z7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2
 AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
 x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6r
 W5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF
 7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
 v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
 vjxUxrcTDUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgLEv-000000002yn-246b
Subject: [f2fs-dev] [PATCH v4 08/12] jfs: protect dquot acquisition against
 freezing
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
 jfs-discussion@lists.sourceforge.net,
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org,
 Al Viro <viro@zeniv.linux.org.uk>, linux-f2fs-devel@lists.sourceforge.net,
 Christoph Hellwig <hch@infradead.org>, ocfs2-devel@lists.linux.dev,
 Andreas Dilger <adilger.kernel@dilger.ca>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Heming Zhao <heming.zhao@suse.com>,
 linux-fsdevel@vger.kernel.org, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, linux-ext4@vger.kernel.org,
 Joel Becker <jlbec@evilplan.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

Writable quota acquisition may need to extend the quota file.
jfs_quota_write() calls jfs_get_block(..., create=1), which for a new
quota entry enters extAlloc() -> txBeginAnon().  txBeginAnon() sleeps on
log->syncwait while log_QUIESCE is set by jfs_freeze() until
jfs_unfreeze() clears it, and the acquisition path already holds
dquot->dq_lock and dqio_sem at that point.

A read-only quota query on a frozen filesystem holds s_umount for reading
and waits for dq_lock/dqio_sem, while thaw_super() needs s_umount for
writing, so the blocked quota acquisition and thaw_super() deadlock.

Protect non-read-only quota acquisition with sb_start_intwrite() before
dquot_acquire() takes dq_lock, matching the freeze protection added to
ext4.  If the filesystem is already frozen, the task now blocks before
taking any quota locks; otherwise freeze_super() waits for the acquisition
to finish before calling jfs_freeze() and setting log_QUIESCE.  Read-only
lookups skip the protection as they do not write the quota file.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/jfs/super.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/super.c b/fs/jfs/super.c
index e7b43c2860a3..176b32ed66a0 100644
--- a/fs/jfs/super.c
+++ b/fs/jfs/super.c
@@ -42,6 +42,9 @@ static struct kmem_cache *jfs_inode_cachep;
 
 static const struct super_operations jfs_super_operations;
 static const struct export_operations jfs_export_operations;
+#ifdef CONFIG_QUOTA
+static const struct dquot_operations jfs_dquot_operations;
+#endif
 static struct file_system_type jfs_fs_type;
 
 #define MAX_COMMIT_THREADS 64
@@ -510,7 +513,7 @@ static int jfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_export_op = &jfs_export_operations;
 	sb->s_xattr = jfs_xattr_handlers;
 #ifdef CONFIG_QUOTA
-	sb->dq_op = &dquot_operations;
+	sb->dq_op = &jfs_dquot_operations;
 	sb->s_qcop = &jfs_quotactl_ops;
 	sb->s_quota_types = QTYPE_MASK_USR | QTYPE_MASK_GRP;
 #endif
@@ -821,6 +824,36 @@ static struct dquot __rcu **jfs_get_dquots(struct inode *inode)
 	return JFS_IP(inode)->i_dquot;
 }
 
+static int jfs_acquire_dquot(struct dquot *dquot, bool readonly)
+{
+	int ret;
+
+	if (readonly)
+		return dquot_acquire(dquot, true);
+
+	/*
+	 * Quota acquisition may extend the quota file and start a JFS
+	 * anonymous transaction in extAlloc().  Take freeze protection
+	 * before dq_lock so we either finish before jfs_freeze() sets
+	 * log_QUIESCE or block before holding any quota locks.
+	 */
+	sb_start_intwrite(dquot->dq_sb);
+	ret = dquot_acquire(dquot, false);
+	sb_end_intwrite(dquot->dq_sb);
+	return ret;
+}
+
+static const struct dquot_operations jfs_dquot_operations = {
+	.write_dquot	= dquot_commit,
+	.alloc_dquot	= dquot_alloc,
+	.destroy_dquot	= dquot_destroy,
+	.acquire_dquot	= jfs_acquire_dquot,
+	.release_dquot	= dquot_release,
+	.mark_dirty	= dquot_mark_dquot_dirty,
+	.write_info	= dquot_commit_info,
+	.get_next_id	= dquot_get_next_id,
+};
+
 static int jfs_quota_on(struct super_block *sb, int type, int format_id,
 			const struct path *path)
 {
-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
