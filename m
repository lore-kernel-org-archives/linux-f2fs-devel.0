Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE647606A686
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fdCh/9RY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IESQf6KO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FPhIHPqG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=/2vCI/utOdNbIbUbZE2BAqSPjsR5+F6wx3gFaiyp4Hc=; b=fdCh/9RY4JS3QypUU6gSuYFWk0
	v76naeweFO4NgV30oTc7Dpzu2cwh9GxBlT0Q99VD0BK+8CvXPNNyOyWZCDDGbquxTiTztCHkN/HIs
	pNZHfZgD6SU6vQKPZhaOToRTIA1aiiYAkR5b6FmTod2PnCtPzAyO2j0CcdMGTDcs3JcU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgLF8-0000000085T-2so3;
	Wed, 23 Dec 2026 12:14:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yebin@huaweicloud.com>) id 1xgLF6-00000000843-2iG3;
 Wed, 23 Dec 2026 12:14:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=R/QivKj1Nb7VKaOVd0NsWoHK7cA3bWCAWBxsBmsVUSQ=; b=IESQf6KOVxRwTB8UPjnxeH7VZT
 x5VzugfPBlD+61wFgewhTNtvpaXSPA+sinuAHAPTjNulQCCHJtkaczHfrlWkhDUYRXbNuFbJ+Lb3Z
 TFSlqxpY0pZAhdDfHBVsALWX1nY7IIk0H/TWJeFZiWpAAlW1DKbIwgpj8wWrgK1cfvx4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=R/QivKj1Nb7VKaOVd0NsWoHK7cA3bWCAWBxsBmsVUSQ=; b=FPhIHPqGdT/RGChl0nxhbdsBWY
 faCOfZ0ipozfj8yBtwbYllh5zGNUcOsAupjwtUzZkLECWO6YqKBetUP0k217bFebN7+Uk0fxCnBmK
 DMBLxfTytqQpJu50VJNYa9GLGoReucAGSZPET/wTNP4Uyes3uaALX717+BxE38l/4YRQ=;
Received: from dggsgout12.his.huawei.com ([45.249.212.56])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLEv-000000005LR-1DR5; Wed, 23 Dec 2026 12:14:42 +0000
Received: from dggmsgout12.his.huawei.com (unknown [172.19.92.182])
 by dggsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jvVnr4NzRzKHMYx;
 Wed, 23 Dec 2026 19:56:16 +0800 (CST)
Received: from mail.maildlp.com (unknown [172.19.163.170])
 by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF4qQhz20d8;
 Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
 by mail.maildlp.com (Postfix) with ESMTP id B9DAA4056D;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
 by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S14;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>,
 Mark Fasheh <mark@fasheh.com>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Dave Kleikamp <shaggy@kernel.org>, Hugh Dickins <hughd@google.com>
Date: Wed, 23 Dec 2026 19:56:34 +0800
Message-Id: <20261223115636.275396-11-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: cCh0CgDnzpX2titrxW_TCA--.10773S14
X-Coremail-Antispam: 1UD129KBjvJXoWxArW3ArWxCrWrXF15Xr43KFg_yoW5Aw4rpr
 4kCFsYgayrGF1q939rJa15Xa4Fvws7uFWDGry0kr1jvryDJr4rGFy2kas0yryjvrZxArn0
 qFWI9as7tw43WrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
 W5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
 7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
 v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
 vjxUxrcTDUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgLEv-000000005LR-1DR5
Subject: [f2fs-dev] [PATCH v4 10/12] quota: use read-only dquot lookup for
 quota queries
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

Q_GETQUOTA and Q_GETNEXTQUOTA are read-only queries, but they had to be
treated as write commands because dqget() instantiates a not-yet-cached
dquot, which may allocate a new quota structure and start a transaction.
On a frozen filesystem this deadlocks with thaw_super(): quotactl holds
s_umount for reading while ext4_acquire_dquot() waits for the freeze
protection, which thaw_super() can only drop after taking s_umount for
writing.  The write classification also made quotactl_fd() reject them
with -EROFS on a read-only mount.

Now that dqget_readonly() reads a dquot without instantiating it, use it
for ->get_dqblk() and ->get_nextdqblk() and classify Q_GETQUOTA and
Q_GETNEXTQUOTA as read-only, alongside the Q_XGETQUOTA/Q_XGETNEXTQUOTA
commands that were already handled as reads.  They can be served on a
frozen filesystem without taking write access, and on a read-only
filesystem where quota remains active, matching their documented read-only
semantics.  Filesystems that suspend quotas on remount-ro keep returning
-ESRCH as before.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/quota/dquot.c | 9 +++++++--
 fs/quota/quota.c | 8 +++++---
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
index 9be4206c9271..6c5983924305 100644
--- a/fs/quota/dquot.c
+++ b/fs/quota/dquot.c
@@ -2705,7 +2705,12 @@ int dquot_get_dqblk(struct super_block *sb, struct kqid qid,
 {
 	struct dquot *dquot;
 
-	dquot = dqget(sb, qid);
+	/*
+	 * Queries are read-only operations and may be issued while the
+	 * filesystem is frozen and s_umount is held for reading (quotactl
+	 * holds it), so they must not instantiate the dquot on disk.
+	 */
+	dquot = dqget_readonly(sb, qid);
 	if (IS_ERR(dquot))
 		return PTR_ERR(dquot);
 	do_get_dqblk(dquot, di);
@@ -2726,7 +2731,7 @@ int dquot_get_next_dqblk(struct super_block *sb, struct kqid *qid,
 	err = sb->dq_op->get_next_id(sb, qid);
 	if (err < 0)
 		return err;
-	dquot = dqget(sb, *qid);
+	dquot = dqget_readonly(sb, *qid);
 	if (IS_ERR(dquot))
 		return PTR_ERR(dquot);
 	do_get_dqblk(dquot, di);
diff --git a/fs/quota/quota.c b/fs/quota/quota.c
index 89c3f9f5bb7b..791cb0f766d3 100644
--- a/fs/quota/quota.c
+++ b/fs/quota/quota.c
@@ -767,13 +767,15 @@ static int quota_rmxquota(struct super_block *sb, void __user *addr)
 static int quotactl_cmd_write(int cmd)
 {
 	/*
-	 * We cannot allow Q_GETQUOTA and Q_GETNEXTQUOTA without write access
-	 * as dquot_acquire() may allocate space for new structure and OCFS2
-	 * needs to increment on-disk use count.
+	 * Quota queries read the dquot with dqget_readonly(), which never
+	 * instantiates the structure on disk, so they are safe to run on a
+	 * frozen or read-only filesystem and do not need write access.
 	 */
 	switch (cmd) {
 	case Q_GETFMT:
 	case Q_GETINFO:
+	case Q_GETQUOTA:
+	case Q_GETNEXTQUOTA:
 	case Q_SYNC:
 	case Q_XGETQSTAT:
 	case Q_XGETQSTATV:
-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
