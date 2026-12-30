Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0A9606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fNLs6Fmm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Q/9KZcRb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XuTrDNaF;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKvvcCbI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:MIME-Version:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=jD1hD8QsomgrSQGQzUlRpJzB9leW8RYh/JVg5RXCGMo=; b=fNLs6Fmmipbu+i8kwgLjkoLRjp
	BcosrQsLlcaZFAia8qj/Wluv+e0+yAomOZ/9W4mUzaVtzd2SN+fBCRMJN1wRIi6VwnhUBlcDAlRRW
	/hbfiW6JURg8wipiiL5lDkmROfrOy6jtY74lvHGbZrSZkhu6KrTaX0mIdq9ngBSV+pW0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xixc0-000000003g0-3Bnu;
	Wed, 30 Dec 2026 17:37:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <mengslwyts@gmail.com>) id 1xixbz-000000003fl-1xuS
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 17:37:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QoaRbMaK+Y70raDpx6UB0lA2HdTVa1pe7O3t7nYU7UU=; b=Q/9KZcRbpMEZC4wYy11Zo7K5FW
 lSOyDCGDFUqGtcHa9l7Ak72SJT6kl+9iqlJv/Rb3cn7m7Le6hwKtCqNMgDvWXa0ohcdXBPTwJRJjS
 oAzY2x+kuPcf8h8lzrRxY0l7o7siHDH5Ezu9OPyEPt7ThKYCff5kpARdNn/gVk03k0Gg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QoaRbMaK+Y70raDpx6UB0lA2HdTVa1pe7O3t7nYU7UU=; b=XuTrDNaFLVXYTsFDqP1rjxm83V
 Ol+Qy3lO4m49XOpj2toL+Djq57OLOSb9fwxIu45oHJO/oozjpFMta/kxm0rDAd7g2yOsRCNODuRT+
 xytFuN6yiD5heSFu36iAI9Ct8QxjYNWDkanGREp/k4jLFChvhdVODEBz+WAmX4DrFAig=;
Received: from mail-yx1-f47.google.com ([74.125.224.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xixby-0000000006V-0BWX
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 17:37:19 +0000
Received: by mail-yx1-f47.google.com with SMTP id
 956f58d0204a3-6821040f40bso5214998d50.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 09:37:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652232; cv=none;
 d=google.com; s=arc-20260327;
 b=pdUDE7XRwXsN19DRlthIkUDRzvx3ULoN0t6xssufKGmccFMmgvASXpgpH4XPuvLf78
 o1V2WGgd5NtIurwdVYmVzm9hm0a15t0gh0fOLgqXSb/WTGQr+7FGarlQ4p+84RrqyVcE
 oWIBC8QBDbOdB3aZUmTPspLvFIYv6rwO3hMRqEFBjG0IrYXcPc4FJjbSIMbGUAkagPFh
 5vau+SdYDvl4V7dQCeII/U4EcllI/74FM6cuo+7EDUinzUVAPpmXVEmW+sPsUtrRVzI+
 icPX0qydTPGMA9QfXBmLGxLiDilTkLoklALy1LIYRPglKM0K8rNhpHXIjJ5ig1zIGliU
 mf9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=QoaRbMaK+Y70raDpx6UB0lA2HdTVa1pe7O3t7nYU7UU=;
 fh=x7ylH2awACPlO5K0mIyEEqj95Pbv0jlQ+LEo/QaiugQ=;
 b=P3RTg2BeJYjZqFyZNaFzrcvKzoYsMbjOWAUg+qI77+OHfSOBfgrdIRMdzi/d41v9JQ
 Lp/lba55M/vguA6VSlWZExuwzIZ5eqMCEXiu+cn4+MfhrcBHMgbDY4sJdPKEfDfh1MW0
 Bd8zF65+Psy6ekSDlyw+c6hTBh4vCplgUy3H8heKVKNqk3goDBOxLApy8d0E1HxKz3dr
 kLkHyTqSgRk3Yc3vrFW8MMNi4rXTqny/jDpnGUGwubxQ10LCkJRPGo6rTsIgSL825xnD
 wj0zeRrpAdPDE6D8EUPtbQIqmF05kTKiB9JD+RzQr/hcyQ7MzCrbfQz74F5+wlTOkVes
 gw5g==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798652232; x=1799257032; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QoaRbMaK+Y70raDpx6UB0lA2HdTVa1pe7O3t7nYU7UU=;
 b=BKvvcCbIqH7GCcVS0F3Knqo32GHyH/dDmX/Fj6soiS3rLhFZxK9htkA47W1cmLBajk
 ZMS0MZg4VdfNBszQmiKiLCjbDiT+c0lOn8Yyijb0Su4BbvCPtE7XQN9GVos9Qe3xOxk3
 iUQWpcptjKSf6bShx2lFNKifx45oulAbtF634XbYGMouhwCNN+iXbpnaCsAxfAsUJ213
 DgJ341Z+DnuhEZ3M7GsvX22yAz5MHVYV1xrj8+DBkoPWLr6ceERNNUClRNQG/u1Xd6Ai
 cozKMbxpGJb5X/3qZQPrki/OLv4URwMcF2F32kW6DljKrfLsxPKbTheYSSc4O80hqRl4
 fyGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798652232; x=1799257032;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QoaRbMaK+Y70raDpx6UB0lA2HdTVa1pe7O3t7nYU7UU=;
 b=xIH0OYOvvHxY0GuOSNOvLXWfAkoSz0pODwR8KmRq3bAlLmk8QVUZ/Ze02GNe92FZiG
 2DOmGNNLU9h7I4JH+kYRor5zFPWYcLOVT/A5Z/PLCuShD4Lx+OcWvy/hqZRjVJAA7lHC
 kKsQHzD0smgWsSxuUYHp7q8IBlbU7teCvdbrqa394C3tlt1Va8voy62GN4n85E14AqRB
 0XnxJPYdtWng8mKbUIl7BHzL0d4APVGP3EKYISz67zgOOe7XPu3PHKeP8HBJuERohk5C
 y5U8SHZrLBGbSpdWVssWfpdA8hHSMgwZjq44yTqyUBqYeT50YbRKo+yxZSEGPmd2R/Sk
 nNFg==
X-Gm-Message-State: AB4q+uHFYOjRMrhDwQ7JYETOjLcg8Mj/tQKTReTBxHTQeW1uF5ctwkqi
 EiJMRgbPdBXpkUm/a5OxcXqFhQSu4Cc1pt/o45hu0csIqa1/2ajRgiiGM5lShT2gVmOw7xns8FQ
 kCAZt1o7EVcyiw+Vra3JohSHJD7ZoYTZadbDcb/lOv+e3
X-Gm-Gg: AZFdTZdEhk8LZgtb3Mu5b5M/mHuqV0gr1aM5vh9yhaiNOo7Y4XSZ7n9Q1d7AJrd1vUb
 yVA8IC7mTQ8tV64CrFS0x/af6gMt946t+WmPkIw1yq3GyHbg70yaDs3M0Q9N+HA9PjGBqFTcOsb
 XAkSAnYdzBY+56BlWiP4lQdnrVJ2VY8O2kIOahXkdtnJO/ltDDcQ8kLLsuMXa0NF1xsgBp/EBYe
 AOJtg7oVIwyiwcCuV0DV+Rrj/ro1xlFexFskEHwLT1aXSdfSfVj27cOoy15YqYmjyGB7DRV2M1f
 /dqguxDD79imNHsdAzmGS0B5eTgNp8v2yk0siadEpBfGdUrb0awCbAsiWO4hYJYHJgjdAK11jkz
 qhU5gCN5gEFk/I8f1gsemUuhsgy1dP9UVAbFVnW+WWyhsytwY6xlnUYsxqfW072vetvkwl6tQlL
 +o9oU=
X-Received: by 2002:a05:690e:4791:20b0:680:6420:774e with SMTP id
 956f58d0204a3-6820ebc5439mr4173810d50.105.1798652232111; Wed, 30 Dec 2026
 09:37:12 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 09:37:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Yongyin Meng <mengslwyts@gmail.com>
Date: Wed, 30 Dec 2026 09:37:11 -0800
X-Gm-Features: Aa3M54o9ff5XfmZoQPzS27cdxpzo3JGT7WCPPKEBmTWP_5IhX4iXnzXVNw8Zi8A
Message-ID: <CAGutVTMKg_CoKyENTNrvhZW4ptF7E4pJDAkanMjRwAT01ScRMg@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: 3.8 (+++)
X-Headers-End: 1xixby-0000000006V-0BWX
Subject: [f2fs-dev] [PATCH] resize.f2fs: grow in an existing metadata layout
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an explicit keep-layout growth mode for volumes previously shrunk
online. Verify existing SIT and SSA capacity before writing, retain
NAT/SIT version maps and checkpoint payloads, initialize only new
segment entries, and never migrate file data. Preserve the original
main-area start independently of the block-device partition offset.

Reject backward main-area migration before journal writes in normal
growth. Add a no-write layout check for offline preflight.

Signed-off-by: slwyts <mengslwyts@gmail.com>
---
 fsck/main.c       |  12 ++++-
 fsck/resize.c     | 128 ++++++++++++++++++++++++++++++++++++++++++----
 include/f2fs_fs.h |   2 +
 3 files changed, 130 insertions(+), 12 deletions(-)

diff --git a/fsck/main.c b/fsck/main.c
index 08d38d8..e56c686 100644
--- a/fsck/main.c
+++ b/fsck/main.c
@@ -150,6 +150,8 @@ void resize_usage()
 	MSG(0, "  -g add default options\n");
 	MSG(0, "  -o overprovision percentage [default:auto]\n");
 	MSG(0, "  -s safe resize (Does not resize metadata)\n");
+	MSG(0, "  -k grow within the existing metadata layout without moving
file blocks\n");
+	MSG(0, "  -P check the -k target without writing\n");
 	MSG(0, "  -t target sectors [default: device size]\n");
 	MSG(0, "  -V print the version number and exit\n");
 	exit(1);
@@ -643,7 +645,7 @@ void f2fs_parse_options(int argc, char *argv[])
 #endif
 	} else if (!strcmp("resize.f2fs", prog)) {
 #ifdef WITH_RESIZE
-		const char *option_string = "d:fFg:Hst:o:V";
+		const char *option_string = "d:fFg:HkPst:o:V";

 		c.func = RESIZE;
 		while ((option = getopt(argc, argv, option_string)) != EOF) {
@@ -680,6 +682,14 @@ void f2fs_parse_options(int argc, char *argv[])
 			case 's':
 				c.safe_resize = 1;
 				break;
+			case 'k':
+				c.keep_layout = 1;
+				break;
+			case 'P':
+				c.keep_layout = 1;
+				c.check_layout = 1;
+				c.dry_run = 1;
+				break;
 			case 't':
 				if (strncmp(optarg, "0x", 2))
 					ret = sscanf(optarg, "%"PRIu64"",
diff --git a/fsck/resize.c b/fsck/resize.c
index beb7ce0..f6229eb 100644
--- a/fsck/resize.c
+++ b/fsck/resize.c
@@ -9,7 +9,7 @@
  */
 #include "fsck.h"

-static int get_new_sb(struct f2fs_super_block *sb)
+static int get_new_sb(struct f2fs_super_block *sb, bool keep_meta)
 {
 	uint32_t zone_size_bytes;
 	uint64_t zone_align_start_offset;
@@ -25,6 +25,16 @@ static int get_new_sb(struct f2fs_super_block *sb)

 	set_sb(block_count, c.target_sectors >>
 				get_sb(log_sectors_per_block));
+	if (keep_meta) {
+		u64 blocks = get_sb(block_count);
+		u32 section = get_sb(segs_per_sec);
+
+		if (blocks <= get_sb(segment0_blkaddr) || !section)
+			return -1;
+		set_sb(segment_count, (blocks - get_sb(segment0_blkaddr)) /
+				blks_per_seg / section * section);
+		goto safe_resize;
+	}

 	zone_size_bytes = segment_size_bytes * segs_per_zone;
 	zone_align_start_offset =
@@ -37,7 +47,7 @@ static int get_new_sb(struct f2fs_super_block *sb)
 				zone_align_start_offset) / segment_size_bytes /
 				c.segs_per_sec * c.segs_per_sec);

-	if (c.safe_resize)
+	if (c.safe_resize || keep_meta)
 		goto safe_resize;

 	blocks_for_sit = SIZE_ALIGN(get_sb(segment_count), SIT_ENTRY_PER_BLOCK);
@@ -542,9 +552,9 @@ static void rebuild_checkpoint(struct f2fs_sb_info *sbi,
 			get_cp(overprov_segment_count)) * c.blks_per_seg));

 	if (is_set_ckpt_flags(cp, CP_ORPHAN_PRESENT_FLAG))
-		orphan_blks = __start_sum_addr(sbi) - 1;
+		orphan_blks = __start_sum_addr(sbi) - 1 - get_sb(cp_payload);

-	set_cp(cp_pack_start_sum, 1 + get_newsb(cp_payload));
+	set_cp(cp_pack_start_sum, 1 + orphan_blks + get_newsb(cp_payload));
 	set_cp(cp_pack_total_block_count, 8 + orphan_blks + get_newsb(cp_payload));

 	/* cur->segno - offset */
@@ -581,7 +591,7 @@ static void rebuild_checkpoint(struct f2fs_sb_info *sbi,

 	memcpy(new_cp, cp, (unsigned char *)cp->sit_nat_version_bitmap -
 						(unsigned char *)cp);
-	if (c.safe_resize)
+	if (c.safe_resize || c.keep_layout)
 		memcpy((void *)new_cp + CP_BITMAP_OFFSET,
 			(void *)cp + CP_BITMAP_OFFSET,
 			F2FS_BLKSIZE - CP_BITMAP_OFFSET);
@@ -605,12 +615,16 @@ static void rebuild_checkpoint(struct f2fs_sb_info *sbi,

 	memset(buf, 0, F2FS_BLKSIZE);
 	for (i = 0; i < get_newsb(cp_payload); i++) {
+		if (c.keep_layout)
+			memcpy(buf, (char *)cp + (i + 1) * F2FS_BLKSIZE,
+					F2FS_BLKSIZE);
 		ret = dev_write_block(buf, new_cp_blk_no++, WRITE_LIFE_NONE);
 		ASSERT(ret >= 0);
 	}

 	for (i = 0; i < orphan_blks; i++) {
-		block_t orphan_blk_no = old_cp_blk_no + 1 + get_sb(cp_payload);
+		block_t orphan_blk_no = old_cp_blk_no + 1 +
+					get_sb(cp_payload) + i;

 		ret = dev_read_block(buf, orphan_blk_no++);
 		ASSERT(ret >= 0);
@@ -628,6 +642,8 @@ static void rebuild_checkpoint(struct f2fs_sb_info *sbi,
 		ASSERT(ret >= 0);
 	}

+	ret = f2fs_fsync_device();
+	ASSERT(ret >= 0);
 	/* write the last cp */
 	ret = dev_write_block(new_cp, new_cp_blk_no++, WRITE_LIFE_NONE);
 	ASSERT(ret >= 0);
@@ -635,6 +651,8 @@ static void rebuild_checkpoint(struct f2fs_sb_info *sbi,
 	/* Write nat bits */
 	if (flags & CP_NAT_BITS_FLAG)
 		write_nat_bits(sbi, new_sb, new_cp, sbi->cur_cp == 1 ? 2 : 1);
+	ret = f2fs_fsync_device();
+	ASSERT(ret >= 0);

 	/* disable old checkpoint */
 	memset(buf, 0, F2FS_BLKSIZE);
@@ -667,6 +685,78 @@ static int f2fs_resize_check(struct f2fs_sb_info
*sbi, struct f2fs_super_block *
 	return 0;
 }

+static int check_layout_capacity(struct f2fs_sb_info *sbi,
+				struct f2fs_super_block *new_sb)
+{
+	struct f2fs_super_block *sb = F2FS_RAW_SUPER(sbi);
+	u64 sit_entries = (u64)(get_sb(segment_count_sit) / 2) *
+			c.blks_per_seg * SIT_ENTRY_PER_BLOCK;
+	u64 summary_blocks = get_newsb(segment_count_main);
+	unsigned int i;
+
+	if (c.feature & F2FS_FEATURE_PACKED_SSA)
+		summary_blocks = (summary_blocks + SUMS_PER_BLOCK - 1) /
+					SUMS_PER_BLOCK;
+	if (c.ndevs != 1 || get_newsb(segment_count_main) > sit_entries ||
+	    summary_blocks > (u64)get_sb(segment_count_ssa) * c.blks_per_seg ||
+	    get_newsb(main_blkaddr) != get_sb(main_blkaddr) ||
+	    get_newsb(cp_payload) != get_sb(cp_payload) ||
+	    get_newsb(segment_count_main) < get_sb(segment_count_main) ||
+	    (is_set_ckpt_flags(F2FS_CKPT(sbi), CP_ORPHAN_PRESENT_FLAG) &&
+	     __start_sum_addr(sbi) < 1 + get_sb(cp_payload))) {
+		MSG(0, "Error: Existing metadata cannot cover the target size\n");
+		return -1;
+	}
+	for (i = 0; i < NO_CHECK_TYPE; i++) {
+		if (CURSEG_I(sbi, i)->segno >= get_sb(segment_count_main))
+			return -1;
+	}
+	return 0;
+}
+
+static int grow_keep_layout(struct f2fs_sb_info *sbi,
+				struct f2fs_super_block *new_sb)
+{
+	struct f2fs_super_block *sb = F2FS_RAW_SUPER(sbi);
+	u32 old_main = get_sb(segment_count_main);
+	u32 new_main = get_newsb(segment_count_main);
+	u32 first = old_main / SIT_ENTRY_PER_BLOCK;
+	u32 last = (new_main + SIT_ENTRY_PER_BLOCK - 1) / SIT_ENTRY_PER_BLOCK;
+	struct f2fs_sit_block *block = calloc(F2FS_BLKSIZE, 1);
+	u32 page, set;
+	int ret;
+
+	ASSERT(block);
+	/* Leave every existing entry and every file block at its current address. */
+	flush_journal_entries(sbi);
+	for (set = 0; set < 2; set++) {
+		block_t start = get_sb(sit_blkaddr) +
+				set * (get_sb(segment_count_sit) / 2) * c.blks_per_seg;
+
+		for (page = first; page < last; page++) {
+			u32 base = page * SIT_ENTRY_PER_BLOCK;
+			u32 begin = old_main > base ? old_main - base : 0;
+			u32 end = min(new_main - base, (u32)SIT_ENTRY_PER_BLOCK);
+
+			ret = dev_read_block(block, start + page);
+			ASSERT(ret >= 0);
+			memset(&block->entries[begin], 0,
+					(end - begin) * sizeof(struct f2fs_sit_entry));
+			ret = dev_write_block(block, start + page, WRITE_LIFE_NONE);
+			ASSERT(ret >= 0);
+		}
+	}
+	free(block);
+	ret = f2fs_fsync_device();
+	ASSERT(ret >= 0);
+	rebuild_checkpoint(sbi, new_sb, 0);
+	ret = f2fs_fsync_device();
+	ASSERT(ret >= 0);
+	update_superblock(new_sb, SB_MASK_ALL);
+	MSG(0, "Info: Expanded in the existing layout; no file blocks moved\n");
+	return 0;
+}
+
 static int f2fs_resize_grow(struct f2fs_sb_info *sbi)
 {
 	struct f2fs_super_block *sb = F2FS_RAW_SUPER(sbi);
@@ -677,15 +767,27 @@ static int f2fs_resize_grow(struct f2fs_sb_info *sbi)
 	unsigned int offset_seg = 0;
 	int err = -1;

-	/* flush NAT/SIT journal entries */
-	flush_journal_entries(sbi);
-
 	memcpy(new_sb, F2FS_RAW_SUPER(sbi), sizeof(*new_sb));
-	if (get_new_sb(new_sb))
+	if (get_new_sb(new_sb, c.keep_layout))
 		return -1;

+	if (c.keep_layout && check_layout_capacity(sbi, new_sb))
+		return -1;
+	if (!c.keep_layout && get_newsb(main_blkaddr) < get_sb(main_blkaddr)) {
+		MSG(0, "Error: Cannot move the main area backward; use -k\n");
+		return -1;
+	}
 	if (f2fs_resize_check(sbi, new_sb) < 0)
 		return -1;
+	if (c.check_layout) {
+		MSG(0, "Info: Existing metadata covers the target; no writes\n");
+		return 0;
+	}
+	if (c.keep_layout)
+		return grow_keep_layout(sbi, new_sb);
+
+	/* Layout validation must complete before the first on-disk write. */
+	flush_journal_entries(sbi);

 	/* check nat availability */
 	if (get_sb(segment_count_nat) > get_newsb(segment_count_nat)) {
@@ -739,7 +841,7 @@ static int f2fs_resize_shrink(struct f2fs_sb_info *sbi)
 	flush_journal_entries(sbi);

 	memcpy(new_sb, F2FS_RAW_SUPER(sbi), sizeof(*new_sb));
-	if (get_new_sb(new_sb))
+	if (get_new_sb(new_sb, false))
 		return -1;

 	if (f2fs_resize_check(sbi, new_sb) < 0)
@@ -800,6 +902,10 @@ int f2fs_resize(struct f2fs_sb_info *sbi)

 	/* may different sector size */
 	if (target_blocks < get_sb(block_count)) {
+		if (c.keep_layout) {
+			MSG(0, "Error: -k supports expansion only\n");
+			return -1;
+		}
 		if (!c.safe_resize) {
 			ASSERT_MSG("Nothing to resize, now only supports resizing with
safe resize flag\n");
 			return -1;
diff --git a/include/f2fs_fs.h b/include/f2fs_fs.h
index 4225ffe..39c6158 100644
--- a/include/f2fs_fs.h
+++ b/include/f2fs_fs.h
@@ -1636,6 +1636,8 @@ struct f2fs_configuration {

 	/* resize parameters */
 	int safe_resize;
+	int keep_layout;
+	int check_layout;

 	/* precomputed fs UUID checksum for seeding other checksums */
 	uint32_t chksum_seed;
-- 
2.53.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
