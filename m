Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3A3606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LAm0NAnc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ees/m5Sk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NrUmpFyu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Fl0HATFhTnDUyt/pcKiM3lzxW8s5N66yIyH7rlDEySw=; b=LAm0NAncPlfkMgqGil6AE6S2uV
	CRf3tKTABjQFqO0Tg5lLWpD2k0IJWDFsLviYMU3XvjRGSV5ScffWhG76h5deWgiYZcB8+NJmaBBLg
	ksXXqUjjQB+JtOYsCsMsOkciGb+FtUV3h1XesY+CHGh7zmJCY9R9RnQIKRGZDY9quh/U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgLFC-000000005J0-2sFs;
	Wed, 23 Dec 2026 12:14:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yebin@huaweicloud.com>) id 1xgLF6-000000005GR-346g;
 Wed, 23 Dec 2026 12:14:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KPKC7t6C4xmQeg1vo8+dPa8jekv31Gqjdavm6+BFcuQ=; b=Ees/m5SkLBm9QAuDVkuD/AZmEn
 Rr52pZZZSot+YtONBKwaAvr96qVRvc9BMpuZRBA91DfJ/fccVRTmJoT16brJE8ZpA1zdakruCk/cg
 SMyTfhDkPjvhJskv7D7McrUSb7qBmJaXu+QLVCTzq1+5AMvfQIC6FzIIEOVqhZpo8ThQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KPKC7t6C4xmQeg1vo8+dPa8jekv31Gqjdavm6+BFcuQ=; b=NrUmpFyuy7ABPXmwLycUshcZoI
 N7Aor3vf+6hrD7xmOQd59GF8Z3B3QXrK2Ui4vdECl3pc5+ixhaRA/wqoZFpxa4TqYBb5E7id25MtY
 OJaKOQN/TPr76UQ1GMgSASWTwrHpyxVvEWynYNZh3f4LlEFOdtvw+21XGBlrAF5mKjpE=;
Received: from dggsgout12.his.huawei.com ([45.249.212.56])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLEv-000000005LV-19kK; Wed, 23 Dec 2026 12:14:42 +0000
Received: from dggmsgout13.his.huawei.com (unknown [172.19.92.155])
 by dggsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jvVnp5LGhzKHMYV;
 Wed, 23 Dec 2026 19:56:14 +0800 (CST)
Received: from mail.maildlp.com (unknown [172.19.163.170])
 by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF2t5sz1rrnp;
 Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
 by mail.maildlp.com (Postfix) with ESMTP id 30EA44056E;
 Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
 by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S9;
 Wed, 23 Dec 2026 19:56:38 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>,
 Mark Fasheh <mark@fasheh.com>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Dave Kleikamp <shaggy@kernel.org>, Hugh Dickins <hughd@google.com>
Date: Wed, 23 Dec 2026 19:56:29 +0800
Message-Id: <20261223115636.275396-6-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: cCh0CgDnzpX2titrxW_TCA--.10773S9
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw43Cry5Aw4xGw18Zry7Wrg_yoW8Cr17pr
 Z3Ca98KFWDGrW8uws3Kan5A3s5trW8W3Z8Gr4S9F1jqw1UXF1rta1ft34Fvry8Cr9Ivrn0
 qF4jkrWrGFW7A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Headers-End: 1xgLEv-000000005LV-19kK
Subject: [f2fs-dev] [PATCH v4 05/12] f2fs: protect dquot acquisition against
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

Writable open reaches dquot_initialize() through dquot_file_open() without
holding any superblock write (freeze) protection.  Quota acquisition may
write the quota file through f2fs_quota_write(), which can dirty quota
file pages after the filesystem reached SB_FREEZE_COMPLETE and violate
the freeze snapshot.

Take sb_start_intwrite() around the writable acquisition in
f2fs_dquot_acquire() before taking quota_sem and dquot->dq_lock, matching
the freeze protection used by other write operations.  Read-only lookups
do not write the quota file and skip the protection.  Also do not mark the
quota file as needing repair when a read-only lookup fails, since such a
lookup cannot modify the quota file.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/f2fs/super.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index f3e2088d8e17..d6b94ecc2daf 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3729,11 +3729,20 @@ static int f2fs_dquot_acquire(struct dquot *dquot, bool readonly)
 	struct f2fs_sb_info *sbi = F2FS_SB(dquot->dq_sb);
 	int ret;
 
+	/*
+	 * Writable open can reach quota acquisition without freeze
+	 * protection.  Take it before quota_sem and dq_lock so writing the
+	 * quota file cannot race with freezing.
+	 */
+	if (!readonly)
+		sb_start_intwrite(dquot->dq_sb);
 	f2fs_down_read(&sbi->quota_sem);
 	ret = dquot_acquire(dquot, readonly);
-	if (ret < 0)
+	if (ret < 0 && !readonly)
 		set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);
 	f2fs_up_read(&sbi->quota_sem);
+	if (!readonly)
+		sb_end_intwrite(dquot->dq_sb);
 	return ret;
 }
 
-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
