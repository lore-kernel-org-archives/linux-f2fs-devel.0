Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837EF606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gxR7Ttvr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=haTKNZWz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tunwp+rs;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8TASiBJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fl05Fw3Abtqrc6WRFFtbd814B++msYmjeG3/m7H/3CI=; b=gxR7TtvruXnBUR/hYOmrBup4SO
	PJzKiscevngVORfeyji6jgUnPg+8sKkfWxeIUls5GuyrVru6wSmXCqn/RK7gX7DKrTbbXsoZharK4
	rrmzu3yr5ZyIppk8WDkTuycwojorlcA4CkJfZb87+wAUypxxvhtozU9dxLPnmdknlMeg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfqW3-000000006wY-150i;
	Tue, 22 Dec 2026 03:26:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xfqW1-000000006wR-3aSI
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 03:26:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lbCLD0+rffrtTTjaLAsLRMMQVSh7h7B+z4qc0rOvGcE=; b=haTKNZWzF4fApW9fE7QquGZ2rH
 O5vrqSs6vIuwAiA+WRapvDvwQJFQKZ4JpGCyJgbPquIFwAK71CcM7MUiXwxPQY7N3CxEzIg6m5shG
 ZvYVXVN1wz80EFodoz4Rd0IViLTrlrxNTpph9Jku5D+fUomLT4mfBcIEV+xvfE9A/ChA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lbCLD0+rffrtTTjaLAsLRMMQVSh7h7B+z4qc0rOvGcE=; b=Tunwp+rsPnCX/X/q2PGILH2mSB
 mEyLl7RG8DHkVkJrkCMkrO7F6/el5zPO3yAZXIHrlj1AnsOrWXY5qe3Xfg3XMfFN1LofUFaqZ8WL5
 DRcnLs7vQJXhHmLNp7Z6Np1Zmn9M8VJvSfPeKYdXKj0EvfwobHGRrbcAhLIt2H/eJ2ps=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfqW1-0000000059b-12Og
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 03:26:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 82215611A9
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 03:26:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C451F000DB;
 Tue, 22 Dec 2026 03:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797909971;
 bh=lbCLD0+rffrtTTjaLAsLRMMQVSh7h7B+z4qc0rOvGcE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=R8TASiBJBoEaNKwxazgxnwb2lLWnwLBRkI/1Mw5Xj2YGy9wJ/RM3TPjJu+FHTgZLm
 WR1iq7c2zbcS4ASnlz0ooxFNttGi7gA9hsRvXj6n+vfshMGyFEKmv961xyXeeekCCK
 GIl3GiDPSwUR26reUedybB6sCkqL9QDCxAdx8rIebmiwNpnM5OW/ZGlRzERT4/kn9W
 mFplapabALRXxY2Swyn6HVzHT3iDu5Jpt0oIuJPk8Y3uopaUu3vslV16j4fW/z1B/r
 XqOkPUwzjbwdAlyRs7aYfZQnK9B4K4YjbgS2bzoaqIo5JoNyk9TbzCSYk1gwSTaJBk
 eW2ggg9Y0HD8w==
To: jaegeuk@kernel.org
Date: Tue, 22 Dec 2026 11:25:57 +0800
Message-ID: <20261222032558.481855-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261222032558.481855-1-chao@kernel.org>
References: <20261222032558.481855-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfqW1-0000000059b-12Og
Subject: [f2fs-dev] [PATCH 2/3] f2fs: reject superblock with
 segment_count_nat less than 2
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

The NAT area consists of paired segments, so both init_sb_info() and
init_node_manager() divide raw_super->segment_count_nat by 2. However,
sanity_check_raw_super() never checks that segment_count_nat is at least
2, so a crafted image with segment_count_nat set to 0 or 1 slips through
and crashes during mount:

    mount
    - f2fs_fill_super
     - init_sb_info
       : segment_count_nat < 2, so total_node_count = 0
     - f2fs_get_valid_checkpoint
      - f2fs_sanity_check_ckpt
        : avail_node_count = 0 - 3 wraps to 0xfffffffd
        : nat_bitmap_size == 0 matches checkpoint header
     - f2fs_build_node_manager
      - init_node_manager
        : nat_blocks = 0, max_nid = 0, bitmap_size = 0
        : kmemdup(..., 0, GFP_KERNEL) returns ZERO_SIZE_PTR (0x10)
      - f2fs_build_free_nids
       - __f2fs_build_free_nids
        - f2fs_ra_meta_caches
         - current_nat_addr
          - f2fs_test_bit
            : dereferences nm_i->nat_bitmap (0x10), causing GPF oops

[   24.475708] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
[   24.479253] KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
[   24.481612] CPU: 0 UID: 0 PID: 346 Comm: mount Not tainted 7.4.0-rc1+ #102 PREEMPT(full)
[   24.487081] RIP: 0010:f2fs_ra_meta_caches+0x2c8/0xb20
[   24.513935] Call Trace:
[   24.514770]  <TASK>
[   24.519858]  __f2fs_build_free_nids+0x20c/0x1020
[   24.528477]  f2fs_build_node_manager+0x1fbc/0x3210
[   24.531284]  f2fs_fill_super+0x28eb/0x9120
[   24.544385]  get_tree_bdev_flags+0x328/0x610
[   24.550162]  vfs_get_tree+0x8b/0x2f0
[   24.552635]  fc_mount+0x18/0x220
[   24.554761]  path_mount+0x87f/0x21c0
[   24.565384]  __x64_sys_mount+0x20c/0x270
[   24.568122]  do_syscall_64+0xeb/0x660
[   24.606037]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   24.627883]  </TASK>

Reject segment_count_nat < 2 in sanity_check_raw_super() so mount fails
cleanly before init_sb_info() sets total_node_count to 0 and
f2fs_sanity_check_ckpt() underflows avail_node_count, while still
allowing read_raw_super_block() to fall back to the backup superblock if
only the primary copy is corrupted.

Fixes: aff063e266cb ("f2fs: add super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/super.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c8ed294ed74c..cf0fbcee080e 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4136,7 +4136,7 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 					struct folio *folio, pgoff_t index)
 {
 	block_t segment_count, segs_per_sec, secs_per_zone, segment_count_main;
-	block_t total_sections, blocks_per_seg;
+	block_t segment_count_nat, total_sections, blocks_per_seg;
 	struct f2fs_super_block *raw_super = F2FS_SUPER_BLOCK(sbi, folio, index);
 	size_t crc_offset = 0;
 	__u32 crc = 0;
@@ -4200,6 +4200,7 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 
 	segment_count = le32_to_cpu(raw_super->segment_count);
 	segment_count_main = le32_to_cpu(raw_super->segment_count_main);
+	segment_count_nat = le32_to_cpu(raw_super->segment_count_nat);
 	segs_per_sec = le32_to_cpu(raw_super->segs_per_sec);
 	secs_per_zone = le32_to_cpu(raw_super->secs_per_zone);
 	total_sections = le32_to_cpu(raw_super->section_count);
@@ -4213,6 +4214,12 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 		return -EFSCORRUPTED;
 	}
 
+	if (segment_count_nat < 2) {
+		f2fs_info(sbi, "Invalid NAT segment count (%u)",
+			  segment_count_nat);
+		return -EFSCORRUPTED;
+	}
+
 	if (total_sections > segment_count_main || total_sections < 1 ||
 			segs_per_sec > segment_count || !segs_per_sec) {
 		f2fs_info(sbi, "Invalid segment/section count (%u, %u x %u)",
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
