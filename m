Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87604606A337
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lfN4DFeO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YWVd+jHX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ljqSakpe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=BxrSvO0171UBfTiO16lghJqPbANdeLIatSxjkxHKq54=; b=lfN4DFeOmmVwYw26f/8DiccWAO
	q34gLBB+pHauIcDp0PpeEk6V2k9hMSjCXQvn2EjWQDvSwexfVEhqCXfrhcmfSaSKBu1OoeaGX3oSq
	19/lhdt/LVQ0KOzj/AkZJmSylE8wuxzTCJ2sUtLaQnxfXJBc3P52uErwDUOeNWzfbma8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgLFL-000000008K1-159I;
	Wed, 23 Dec 2026 12:15:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yebin@huaweicloud.com>) id 1xgLF6-000000008I4-34Pr;
 Wed, 23 Dec 2026 12:14:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BN6HUK7VB0q5IZUCPcqC7Iod6r84sNpsm0iu025/Kms=; b=YWVd+jHXKs2KYkowInP928QXPM
 sAzADT45kPUnuwxEN08Q/2UGJB8dkYx595yD4ET32ehbK1IKzS3oCS0zTuj0QR9bQsZ5Kq1Z7zFUk
 GTx/LluFeBfhDHVu4ZZvAJrmyvfpxjpKwVlGQuVLr3xji2zGK7FLLKAI7k3K/+DetoNM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BN6HUK7VB0q5IZUCPcqC7Iod6r84sNpsm0iu025/Kms=; b=ljqSakpeemsSmny2oRXiOUa1yR
 0D6C418upPIjiTYFVOAFJK9Nkh+qLzn1KXN8ty8Ln68+S3nyflkNxsRpbgqtLvhWqRzdLmQ2uQ3IG
 dyAo+JymSf9wNhGbTXtDPJB5VyG4I1YCbqxSP0TajEwJILo0fXeRmujyv5OaSPYqPb0s=;
Received: from dggsgout12.his.huawei.com ([45.249.212.56])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLF2-000000005M0-2g5P; Wed, 23 Dec 2026 12:14:50 +0000
Received: from dggmsgout13.his.huawei.com (unknown [172.19.92.155])
 by dggsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jvVnq2JVCzKHMYr;
 Wed, 23 Dec 2026 19:56:15 +0800 (CST)
Received: from mail.maildlp.com (unknown [172.19.163.170])
 by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnD6V0sz1rqdx;
 Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
 by mail.maildlp.com (Postfix) with ESMTP id AD5B14056B;
 Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
 by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S4;
 Wed, 23 Dec 2026 19:56:38 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>,
 Mark Fasheh <mark@fasheh.com>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Dave Kleikamp <shaggy@kernel.org>, Hugh Dickins <hughd@google.com>
Date: Wed, 23 Dec 2026 19:56:24 +0800
Message-Id: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: cCh0CgDnzpX2titrxW_TCA--.10773S4
X-Coremail-Antispam: 1UD129KBjvJXoWxXF1UZF4rGFWUKF4kGrWktFb_yoW5KF1fpF
 ZxC3W3Ja48Jryxur4fJa1fAw1rXF48ua47Jr97CryUXFyDXF1rtFyIy3WFqry8ZrZxtwn8
 WF47t3s3Wr47ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUvYb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
 6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
 vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
 xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
 AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
 j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
 kEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kK
 e7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
 02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_
 WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
 CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
 6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
 j7l19UUUUU=
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgLF2-000000005M0-2g5P
Subject: [f2fs-dev] [PATCH v4 00/12] quota: fix dquot lookup and acquisition
 against freezing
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

This series fixes deadlocks, freeze-snapshot violations and concurrent
dq_dqb initialization races in quota paths that write to the filesystem
while holding s_umount for reading or while the filesystem is frozen.

Patch 1 adds a read-only flag to ->acquire_dquot() and dqget_readonly()
so a dquot can be read without instantiating it on disk.  Patch 2 updates
shmem to report the mount default limits without inserting an rb-tree entry
for read-only lookups.  Patches 3-4 use dqget_readonly() in
ext4_statfs_project() and f2fs_statfs_project(), which can be reached from
ustat(2) with s_umount held for reading.  Patch 7 implements the OCFS2
read-only lookup path and patch 10 uses read-only lookups for quota queries
so all Q_GET* and Q_XGET* commands are truly read-only.  Patch 6 serializes
dq_dqb initialization in qtree_read_dquot(), a race exposed by inactive
read-only dquots.

Patches 5, 8, 9 and 12 protect writable dquot acquisition with
sb_start_intwrite() in f2fs, jfs, ext2 and ext4, since dquot_initialize()
from a writable open is not covered by freeze protection.  Read-only
lookups return before taking it, avoiding a deadlock with thaw_super().
Patch 11 classifies Q_SYNC as a write command and skips frozen superblocks
in quota_sync_all() to prevent a similar freeze deadlock.

Changes in v4:
- Rework read-only dquot lookup to pass a read-only flag to
  ->acquire_dquot(), replacing the format ->read_dqblk() path and
  dqget_cached() helper; build dqget_readonly() on __dqget() and implement
  the OCFS2 read-only path in ocfs2_acquire_dquot().
- Keep Q_GETQUOTA/Q_GETNEXTQUOTA/Q_XGETQUOTA/Q_XGETNEXTQUOTA read-only and
  serve them via read-only lookup instead of forbidding Q_XGETQUOTA and
  Q_XGETNEXTQUOTA on frozen filesystems.
- Add freeze protection for f2fs, jfs and ext2 dquot acquisition.
- Serialize dq_dqb initialization in qtree_read_dquot() and wait for thaw
  for Q_SYNC.

Changes in v3:
- Rework the quota patch to simply forbid Q_XGETQUOTA/Q_XGETNEXTQUOTA on
  a frozen filesystem like Q_GETQUOTA/Q_GETNEXTQUOTA, as suggested by
  Jan Kara, instead of only waiting for the filesystem to thaw.
- Document in the ext4 patch that it depends on the preceding quota
  patch.

Signed-off-by: Ye Bin <yebin10@huawei.com>

Ye Bin (12):
  quota: pass read-only flag to ->acquire_dquot()
  shmem: support read-only dquot lookup
  ext4: use read-only dquot lookup in ext4_statfs_project()
  f2fs: use read-only dquot lookup in f2fs_statfs_project()
  f2fs: protect dquot acquisition against freezing
  quota: serialize dq_dqb initialization in qtree_read_dquot()
  ocfs2: support read-only dquot lookup in ->acquire_dquot()
  jfs: protect dquot acquisition against freezing
  ext2: protect dquot acquisition against freezing
  quota: use read-only dquot lookup for quota queries
  quota: wait for thaw for Q_SYNC
  ext4: protect ext4_acquire_dquot against freezing

 fs/ext2/super.c          | 31 ++++++++++++++++++-
 fs/ext4/super.c          | 39 ++++++++++++++++++++----
 fs/f2fs/super.c          | 22 +++++++++++---
 fs/jfs/super.c           | 35 +++++++++++++++++++++-
 fs/ocfs2/quota_global.c  | 33 +++++++++++++++++++--
 fs/quota/dquot.c         | 57 ++++++++++++++++++++++++++++++-----
 fs/quota/quota.c         | 16 +++++++---
 fs/quota/quota_tree.c    |  4 +++
 include/linux/quota.h    |  2 +-
 include/linux/quotaops.h |  3 +-
 mm/shmem_quota.c         | 64 +++++++++++++++++++++++++---------------
 11 files changed, 256 insertions(+), 50 deletions(-)

-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
