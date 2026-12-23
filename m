Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A539E606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Qd3cUqYZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FJOvPqmt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FFTRYgJ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=RLMzMsuYPLDiiPA2ZuOBJ44Ebft9y48X8DknJooSCp0=; b=Qd3cUqYZgQColCuG8dzrZDryJr
	b4pN4kw6r9LKZmpo0Os5zABgJsOY+In6AjyQ3AL3pLBN1paTtJTU9FSrOXGTk4w95J33OlKWqKHjw
	4hfw8k60Q/nnEQcthCpqkV26uPWqY7OGqoBIoFwKK3Ctefmenp4qzOF7XOrLchpo6DIA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgLEi-00000000782-1Xko;
	Wed, 23 Dec 2026 12:14:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yebin@huaweicloud.com>) id 1xgLEg-0000000077h-00v3;
 Wed, 23 Dec 2026 12:14:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=COamOnMLujyhAlYby3f+RnEy4Oa0mE19cPr6DIDS7kI=; b=FJOvPqmtwjH03WY/h/fbvtfrR5
 Npzu0tHYn933KpfnsEfrDPVSwmkv7ntuXDQxlhizoB8dyUdA/1NtDp2+8KmK9yvDG0aVk3RZQIhex
 aY9IKCu41ZAt9L2fH8aCAgyC2FZDN5UBz7zPkugcDNvNYuqWnR7AVCkGXGCb4gNvU0Pw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=COamOnMLujyhAlYby3f+RnEy4Oa0mE19cPr6DIDS7kI=; b=FFTRYgJ3JYBCUuTclTszF5nxAZ
 Eh1fU7gKJaVX8jLiZWOhELUd5WlSBzUrwCRjF+r4EO3kmIujCO0IBia09aqjTgU4IIFm9RkOZY+7I
 ZDrMPHNtToxa9/vxVzbmYrixtfV7sjml7ny9tzPRAxcvwKwN9UvpCqb+xLYChCixd/Fw=;
Received: from dggsgout11.his.huawei.com ([45.249.212.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLEb-000000002xn-1rfS; Wed, 23 Dec 2026 12:14:25 +0000
Received: from dggmsgout11.his.huawei.com (unknown [172.19.92.147])
 by dggsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvVnf1NtrzYQv0F;
 Wed, 23 Dec 2026 19:56:06 +0800 (CST)
Received: from mail.maildlp.com (unknown [172.19.163.198])
 by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvVnC2Vq0z1c1py;
 Wed, 23 Dec 2026 19:55:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
 by mail.maildlp.com (Postfix) with ESMTP id E0E5740576;
 Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
 by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S6;
 Wed, 23 Dec 2026 19:56:38 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>,
 Mark Fasheh <mark@fasheh.com>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Dave Kleikamp <shaggy@kernel.org>, Hugh Dickins <hughd@google.com>
Date: Wed, 23 Dec 2026 19:56:26 +0800
Message-Id: <20261223115636.275396-3-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: cCh0CgDnzpX2titrxW_TCA--.10773S6
X-Coremail-Antispam: 1UD129KBjvJXoWxWr4rAFy7Kr4Dur1xur4xXrb_yoWruFW7pF
 sxCrZ8tF4xXFyUWr4xXw17A34avF4vgwnxtrs3CryrtF17Cw1rKr1fK3yjvr9xJFWfuwnx
 WF48KayDWa13Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUPFb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
 6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
 A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
 w2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
 WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
 GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
 0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
 JVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
 W8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
 14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIx
 kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
 wI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
 W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUxeHq
 DUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgLEb-000000002xn-1rfS
Subject: [f2fs-dev] [PATCH v4 02/12] shmem: support read-only dquot lookup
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

Avoid creating a new rb-tree entry for read-only lookups.  Report the
mount default limits instead and do not set DQ_ACTIVE_B, so a subsequent
writable dqget() still creates the entry as usual.

Factor the mount default limit lookup into a small helper shared by
read-only lookups, new quota_id initialization and
shmem_is_default_dquot().

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 mm/shmem_quota.c | 62 +++++++++++++++++++++++++++++++-----------------
 1 file changed, 40 insertions(+), 22 deletions(-)

diff --git a/mm/shmem_quota.c b/mm/shmem_quota.c
index 63f0e797a12d..d6e967cf7261 100644
--- a/mm/shmem_quota.c
+++ b/mm/shmem_quota.c
@@ -162,9 +162,25 @@ static int shmem_get_next_id(struct super_block *sb, struct kqid *qid)
 	return ret;
 }
 
+static void shmem_default_limits(struct shmem_sb_info *sbinfo, int type,
+				 qsize_t *bhardlimit, qsize_t *ihardlimit)
+{
+	if (type == USRQUOTA) {
+		*bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
+		*ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
+	} else if (type == GRPQUOTA) {
+		*bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
+		*ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
+	} else {
+		*bhardlimit = 0;
+		*ihardlimit = 0;
+	}
+}
+
 /*
  * Load dquot with limits from existing entry, or create the new entry if
- * it does not exist.
+ * it does not exist.  For a read-only lookup never create an entry; report
+ * the mount default limits instead.
  */
 static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 {
@@ -172,7 +188,7 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 	struct rb_node **n;
 	struct shmem_sb_info *sbinfo = dquot->dq_sb->s_fs_info;
 	struct rb_node *parent = NULL, *new_node = NULL;
-	struct quota_id *new_entry, *entry;
+	struct quota_id *new_entry, *entry, default_entry;
 	qid_t id = from_kqid(&init_user_ns, dquot->dq_id);
 	struct quota_info *dqopt = sb_dqopt(dquot->dq_sb);
 	int ret = 0;
@@ -194,6 +210,16 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 			goto found;
 	}
 
+	if (readonly) {
+		memset(&default_entry, 0, sizeof(default_entry));
+		default_entry.id = id;
+		shmem_default_limits(sbinfo, dquot->dq_id.type,
+				     &default_entry.bhardlimit,
+				     &default_entry.ihardlimit);
+		entry = &default_entry;
+		goto found;
+	}
+
 	/* We don't have entry for this id yet, create it */
 	new_entry = kzalloc_obj(struct quota_id, GFP_NOFS);
 	if (!new_entry) {
@@ -202,13 +228,9 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 	}
 
 	new_entry->id = id;
-	if (dquot->dq_id.type == USRQUOTA) {
-		new_entry->bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
-		new_entry->ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
-	} else if (dquot->dq_id.type == GRPQUOTA) {
-		new_entry->bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
-		new_entry->ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
-	}
+	shmem_default_limits(sbinfo, dquot->dq_id.type,
+			     &new_entry->bhardlimit,
+			     &new_entry->ihardlimit);
 
 	new_node = &new_entry->node;
 	rb_link_node(new_node, parent, n);
@@ -230,9 +252,11 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 		set_bit(DQ_FAKE_B, &dquot->dq_flags);
 	spin_unlock(&dquot->dq_dqb_lock);
 
-	/* Make sure flags update is visible after dquot has been filled */
-	smp_mb__before_atomic();
-	set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
+	if (!readonly) {
+		/* Make sure flags update is visible after dquot has been filled */
+		smp_mb__before_atomic();
+		set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
+	}
 out_unlock:
 	up_write(&dqopt->dqio_sem);
 	mutex_unlock(&dquot->dq_lock);
@@ -242,16 +266,10 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 static bool shmem_is_default_dquot(struct dquot *dquot)
 {
 	struct shmem_sb_info *sbinfo = dquot->dq_sb->s_fs_info;
-	qsize_t bhardlimit;
-	qsize_t ihardlimit;
-
-	if (dquot->dq_id.type == USRQUOTA) {
-		bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
-		ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
-	} else if (dquot->dq_id.type == GRPQUOTA) {
-		bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
-		ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
-	}
+	qsize_t bhardlimit, ihardlimit;
+
+	shmem_default_limits(sbinfo, dquot->dq_id.type,
+			     &bhardlimit, &ihardlimit);
 
 	/*
 	 * Defaults are zero usage and soft limits, and the mount's hard limits.
-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
