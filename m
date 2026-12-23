Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DA7606A33D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OIiP39A0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kU+1Hxg/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fQJhM3UH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=e/WE7AYFgdGV9k+rJurrdDZu74E92KssHW0nfkrBXiE=; b=OIiP39A0Dhy4Lvo/LxttW4kWRO
	Mt54WjMGMVy5fipLVf6YS9EhmPC5EQi1nvzPzZ5cdL+PrErg5JKWn29TUbbC/5zUHv/r7za5ivtfC
	v+yUDhOxkJMDmhdn+0hondW0BcXFFG/Xyh7GK0XAZjsivbJ3hxPWr7/ytCjqeXYMbM6M=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgLEe-0000000076s-0CYQ;
	Wed, 23 Dec 2026 12:14:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yebin@huaweicloud.com>) id 1xgLEa-00000000764-338s;
 Wed, 23 Dec 2026 12:14:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pLQKXhK7RZ1ZzsK37QTtDR4BR1nmXag1QrXAYtherEU=; b=kU+1Hxg/ERDcAgaGEkJ581ExdE
 dX7HpR6s/tEP1YsHK73gVa1aqUKYvip9ChPbAqQbxOaUNq/7E7L3jFEWUS+uQzBRjfdDUroxmf06H
 yheSD2asn3hxIqkueDWO4qz+Bti8Tus81YQTnlo2lraQYPRsIcnLsUriato8p1welX14=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pLQKXhK7RZ1ZzsK37QTtDR4BR1nmXag1QrXAYtherEU=; b=fQJhM3UHHb0BBPHgnPd71UIqiK
 CBryhvqfPLp/3J8Q47GOPlJ4//ayEeueQ1auLYnDBVurtLbEopyo8mPfNdS199WwRullzShRdkEb+
 P4u8YdMa1Xdq7YY2+gJ6GHQRBMgglHr6e0O91bfchZwpphm6pTSagz9TagePd3xMNWus=;
Received: from dggsgout11.his.huawei.com ([45.249.212.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLEY-000000005KN-2HgH; Wed, 23 Dec 2026 12:14:20 +0000
Received: from dggmsgout13.his.huawei.com (unknown [172.19.92.155])
 by dggsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvVnf4QRCzYQv1Z;
 Wed, 23 Dec 2026 19:56:06 +0800 (CST)
Received: from mail.maildlp.com (unknown [172.19.163.198])
 by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF4Xfbz1rrmc;
 Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
 by mail.maildlp.com (Postfix) with ESMTP id 68E2C40574;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
 by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S11;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>,
 Mark Fasheh <mark@fasheh.com>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Dave Kleikamp <shaggy@kernel.org>, Hugh Dickins <hughd@google.com>
Date: Wed, 23 Dec 2026 19:56:31 +0800
Message-Id: <20261223115636.275396-8-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: cCh0CgDnzpX2titrxW_TCA--.10773S11
X-Coremail-Antispam: 1UD129KBjvJXoWxGFWUWry3JFykWw1DXw1xAFb_yoW5Cr1kp3
 95Ca1YyF1kJF17uryfJw48u34S9w4vgF9rZrn7A34fJF1UKwnYqrn5t3WYqFW5t3yfAFn8
 XF1jqry5Wan7CrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Headers-End: 1xgLEY-000000005KN-2HgH
Subject: [f2fs-dev] [PATCH v4 07/12] ocfs2: support read-only dquot lookup
 in ->acquire_dquot()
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

The VFS read-only dquot lookup now passes the read-only flag to the
filesystem's ->acquire_dquot() callback so each filesystem can handle its
own locking and on-disk state.  OCFS2 only implements acquire/release
operations and currently returns -EOPNOTSUPP for read-only lookups, which
would make quota queries fail.

Handle the read-only case in ocfs2_acquire_dquot(): read the structure from
the global quota file under the shared global quota file lock and the qinfo
lock, exactly like the read part of the normal acquire path but without
updating the on-disk use count or instantiating anything.  Drop the cached
offset before reading because another node may have deleted or relocated
the entry while the dquot sat on the free list.  Since the dquot stays
inactive, ocfs2_release_dquot() will not run to clear dq_off, so reset it
again before returning; a later normal acquire will then search for the
entry from scratch as well.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ocfs2/quota_global.c | 33 ++++++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/quota_global.c b/fs/ocfs2/quota_global.c
index 3ac33ce14aeb..bcfacf42e795 100644
--- a/fs/ocfs2/quota_global.c
+++ b/fs/ocfs2/quota_global.c
@@ -818,7 +818,9 @@ static int ocfs2_release_dquot(struct dquot *dquot)
 /*
  * Read global dquot structure from disk or create it if it does
  * not exist. Also update use count of the global structure and
- * create structure in node-local quota file.
+ * create structure in node-local quota file.  When @readonly is true, only
+ * read the structure without updating the on-disk use count or instantiating
+ * anything.
  */
 static int ocfs2_acquire_dquot(struct dquot *dquot, bool readonly)
 {
@@ -834,9 +836,34 @@ static int ocfs2_acquire_dquot(struct dquot *dquot, bool readonly)
 
 	trace_ocfs2_acquire_dquot(from_kqid(&init_user_ns, dquot->dq_id),
 				  type);
-	if (readonly)
-		return -EOPNOTSUPP;
 	mutex_lock(&dquot->dq_lock);
+	if (readonly) {
+		status = ocfs2_lock_global_qf(info, 0);
+		if (status < 0)
+			goto out;
+		status = ocfs2_qinfo_lock(info, 0);
+		if (status < 0)
+			goto out_global_ro;
+		/*
+		 * The global quota structure may have been deleted or relocated
+		 * by another node while this dquot sat on the free list.  Drop
+		 * the cached offset so qtree_read_dquot() searches for the entry
+		 * again instead of trusting a stale offset.
+		 */
+		dquot->dq_off = 0;
+		status = qtree_read_dquot(&info->dqi_gi, dquot);
+		/*
+		 * The dquot stays inactive, so ocfs2_release_dquot() will not
+		 * clear the cached offset.  Reset it so a later normal acquire
+		 * searches for the entry again instead of trusting a stale
+		 * offset.
+		 */
+		dquot->dq_off = 0;
+		ocfs2_qinfo_unlock(info, 0);
+out_global_ro:
+		ocfs2_unlock_global_qf(info, 0);
+		goto out;
+	}
 	/*
 	 * We need an exclusive lock, because we're going to update use count
 	 * and instantiate possibly new dquot structure
-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
