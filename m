Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412FA606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eh/yvKzh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=nFQxxFxT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TkcUsOnw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=SYRnXe7A0+Mb0uO0Q0As2WzesSkvLmlcs4Svam5t7+c=; b=eh/yvKzhaN9QpGU+AAuRnR3SC1
	bQB67ppkhRsPEsRTzil6JB9Mg8DUCrhL1IJxLIOVgo37gT7iAPKVOZpRQCj8RYogNzG4othkI8nZo
	YxVNZnEqA1z02Wpd7U7gsr5/DzH7UfVDYthDTauUIfFPuq08+GLNCYFtF5Ukagk7bmuw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgLEh-00000000827-05QD;
	Wed, 23 Dec 2026 12:14:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yebin@huaweicloud.com>) id 1xgLEa-0000000081i-2lK6;
 Wed, 23 Dec 2026 12:14:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I1C8H8zsg1+xUovslIC0ez2HlO3BkrNKxzUA4A8pPUY=; b=nFQxxFxTnhYDbnJFKltg0nWWu9
 u8sl9mYkv3UoFhaXWNwF1a+nnlk33U+CoqSBWPN03o8JFgaVvnNt3t2/+Ho5vHyREySF1jRTGx447
 Fa9kX+i4YLBkn9kjIOXu7CkCw6mPbU86x5S9wEAaV5dZNCTvjcF8sQl+kreVqdRRNuSU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I1C8H8zsg1+xUovslIC0ez2HlO3BkrNKxzUA4A8pPUY=; b=TkcUsOnwUzSumdV/HLkY1xfEVn
 t7ULpdoHLzYOzZoYFT/Y/3PhFof1Ey2/IL48B1lArpI/p7Wb9cqMvWpfCE6RxG1euRZdzBa9lXeGV
 gk28/o4njnSdOlaIyvnJ68K7C4oFdKtMpbYVhRo0y3ZotYc26dyuiRx4WjDDfFkVod2Q=;
Received: from dggsgout11.his.huawei.com ([45.249.212.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLEY-000000005KP-3OUI; Wed, 23 Dec 2026 12:14:20 +0000
Received: from dggmsgout11.his.huawei.com (unknown [172.19.92.147])
 by dggsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvVnn5cKyzYQth6;
 Wed, 23 Dec 2026 19:56:13 +0800 (CST)
Received: from mail.maildlp.com (unknown [172.19.163.198])
 by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvVnD1rbfz1c1wd;
 Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
 by mail.maildlp.com (Postfix) with ESMTP id D2FFD40578;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
 by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S15;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>,
 Mark Fasheh <mark@fasheh.com>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Dave Kleikamp <shaggy@kernel.org>, Hugh Dickins <hughd@google.com>
Date: Wed, 23 Dec 2026 19:56:35 +0800
Message-Id: <20261223115636.275396-12-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: cCh0CgDnzpX2titrxW_TCA--.10773S15
X-Coremail-Antispam: 1UD129KBjvJXoW7uw45uryUAF1xKFW3ZFyxZrb_yoW8Cr4DpF
 srCF4rKFWvkF47uwsrJasxXa4fW3sru3W7Ary5ur12qr98tFW8tFy29345tF18ZrsxAw4r
 XFWFga93Ar1fWrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Headers-End: 1xgLEY-000000005KP-3OUI
Subject: [f2fs-dev] [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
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

Q_SYNC may write dirty dquots and invoke ->sync_fs() and sync_blockdev().
It was classified as a read-only quota command, so quotactl(2) for a
device and quotactl_fd(2) could run it on a frozen filesystem while holding
s_umount for reading.  If the sync then blocks on the filesystem freeze
(e.g. in a transaction or filesystem specific sync code), thaw_super()
that needs s_umount for writing deadlocks.

Classify Q_SYNC as a write command so quotactl_block() waits for the
filesystem to thaw and quotactl_fd() takes mnt_want_write().  Also skip
frozen superblocks in quota_sync_all() used by Q_SYNC without a device,
since there is no safe way to wait for thaw while iterating superblocks
and a frozen filesystem was already synced before freezing.

Fixes: dcdbed853d9f ("quota: Fix deadlock with suspend and quotas")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/quota/quota.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/quota/quota.c b/fs/quota/quota.c
index 791cb0f766d3..60c8476e5f68 100644
--- a/fs/quota/quota.c
+++ b/fs/quota/quota.c
@@ -55,6 +55,13 @@ static void quota_sync_one(struct super_block *sb, void *arg)
 {
 	int type = *(int *)arg;
 
+	/*
+	 * A frozen filesystem was already synced before freezing and must not
+	 * be written to.  There is no way to wait for thaw while iterating
+	 * superblocks with s_umount held for reading.
+	 */
+	if (sb->s_writers.frozen != SB_UNFROZEN)
+		return;
 	if (sb->s_qcop && sb->s_qcop->quota_sync &&
 	    (sb->s_quota_types & (1 << type)))
 		sb->s_qcop->quota_sync(sb, type);
@@ -776,7 +783,6 @@ static int quotactl_cmd_write(int cmd)
 	case Q_GETINFO:
 	case Q_GETQUOTA:
 	case Q_GETNEXTQUOTA:
-	case Q_SYNC:
 	case Q_XGETQSTAT:
 	case Q_XGETQSTATV:
 	case Q_XGETQUOTA:
-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
