Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC06B606A69C
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DAbMvOj0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OfiFjCCc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DmfFYqLV;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McThHPPk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TLA0L8mxQJbYCkskoAlytZS7ASEicPw3DWYU3oR0I0I=; b=DAbMvOj0Cg2iBmhQopmbZyHzcL
	i9qw1wWaUUAllY6hjrPmuKA6j9iFVzX3T1WMmxz3QLtN3TvUIPWw/nEFkCaYsCR8o17bBauOmqHTX
	NVrigyelenSGhFlojASBJP3Mzjh7xZwLlhd5mNcBUXTSt+QTjxY6vKOInm653cenoJEk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfqW5-000000003ge-20dz;
	Tue, 22 Dec 2026 03:26:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xfqW4-000000003gP-0b9V
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 03:26:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YS3loSoN+NrWIJgMHf+VdqGYrSn92jcTAFbHzOJ1C2E=; b=OfiFjCCcakEDoO1Fm81JfxjYms
 pdThvTC1XcxvAV8iw6FHpXXZtpJie72A3WoUU3l9dF3tTGLYLOrtTl+FAUbZR96aOTihldgCSeedg
 HJU1204kNdwoVO3Gt8kC0eDN4V6ZhcJO0qM08QOWrydsGodrLJnHFHWj6gK0v3JaLubQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YS3loSoN+NrWIJgMHf+VdqGYrSn92jcTAFbHzOJ1C2E=; b=DmfFYqLVLzNxxUH+y3H5I46Q7i
 vPhTWJzazqnQf8utQDRN49ujaT7KNrjyxzuKFmvQ0rU7ntBUwuxZWXPb5YnAUvoi1+1fnDTMsoWO0
 JcKbM5a568oybvmR90O4tY1Sac428+6UXTfvyfMF2R29CdixcTP8t8s2TIcISCX0cuHo=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfqW2-0000000059h-30hv
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 03:26:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2A1DA60107
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 03:26:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59F11F000DC;
 Tue, 22 Dec 2026 03:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797909972;
 bh=YS3loSoN+NrWIJgMHf+VdqGYrSn92jcTAFbHzOJ1C2E=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=McThHPPkVpNlptELz6sS2nJzIGEwmtExtD1lHehOOfeX0aP5INXCnrbkEzD7Ff1zy
 mi4hjjyGBd5JlMSN2EPgU5SOIN+lu3BkaQyz53X2auOSCf5eWFPEcnrExZZGOPzn5M
 lDwhw8TCc4M80wIO3uxR5v2rB7mDC/PcIUIJ18MZIxPx9mEOrcOKlaI/4ZLiwl3zKF
 XSqgGW92v6JRBgGDHCeUK60ieV7YUubGHIBSgZGNOCdJtdD9iNRyQ8MCoPneCsHFSQ
 TRrC5eopYw/bTnj1BM3lwRQgGelEW8Nu0ltV3+MA9Dfl52NB4o9c/aHF2VLdy+racY
 AgH5FIrweyaCg==
To: jaegeuk@kernel.org
Date: Tue, 22 Dec 2026 11:25:58 +0800
Message-ID: <20261222032558.481855-3-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261222032558.481855-1-chao@kernel.org>
References: <20261222032558.481855-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfqW2-0000000059h-30hv
Subject: [f2fs-dev] [PATCH 3/3] f2fs: reject segment_count_nat that
 overflows total node count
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

Both init_sb_info() and init_node_manager() compute the total number of
NAT entries in 32-bit unsigned arithmetic from raw_super->segment_count_nat
without checking for overflow. For example, with 4 KiB blocks (455 NAT
entries per block, 512 blocks per segment) and segment_count_nat set to
36874, 18437 * 512 * 455 = 4295083520 wraps to 116224:

    mount
    - f2fs_fill_super
     - init_sb_info
       : sbi->total_node_count wraps from 4295083520 to 116224
     - f2fs_build_node_manager
      - init_node_manager
        : nm_i->nat_blocks = 9439744, nm_i->max_nid wraps to 116224
      - init_free_nid_cache
        : allocates 9439744 free_nid_bitmap slots for the huge NAT area
        : while f2fs_check_nid_range() rejects valid nids >= 116224

Mounting such a crafted 4 KiB image succeeds while allocating ~2.3 GiB
(under KASAN) for the 9439744 free_nid_bitmap slots. Probing the wrapped
max_nid boundary via open_by_handle_at() accepts 116223 (0x1c5ff) past
f2fs_check_nid_range() (returning -ESTALE) and rejects 116224 (0x1c600):

[   95.784876] F2FS-fs (loop0): f2fs_check_nid_range: out-of-range nid=1c600, run fsck to fix.

Compute the NAT entry count in 64-bit arithmetic inside
sanity_check_raw_super() and reject superblocks whose count exceeds
U32_MAX (so both sbi->total_node_count and nm_i->max_nid, as well as
nm_i->nat_blocks, stay within 32 bits, while read_raw_super_block() can
still fall back to the backup superblock).

Fixes: aff063e266cb ("f2fs: add super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/super.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index cf0fbcee080e..d72369f45e61 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4139,6 +4139,7 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 	block_t segment_count_nat, total_sections, blocks_per_seg;
 	struct f2fs_super_block *raw_super = F2FS_SUPER_BLOCK(sbi, folio, index);
 	size_t crc_offset = 0;
+	u64 total_node_count;
 	__u32 crc = 0;
 
 	if (le32_to_cpu(raw_super->magic) != F2FS_SUPER_MAGIC) {
@@ -4220,6 +4221,15 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 		return -EFSCORRUPTED;
 	}
 
+	total_node_count = (u64)(segment_count_nat >> 1) * blocks_per_seg *
+			   (BIT(le32_to_cpu(raw_super->log_blocksize)) /
+			    sizeof(struct f2fs_nat_entry));
+	if (total_node_count > U32_MAX) {
+		f2fs_info(sbi, "NAT segment count (%u) overflows total_node_count (%llu)",
+			  segment_count_nat, total_node_count);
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
