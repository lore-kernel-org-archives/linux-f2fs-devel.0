Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A91F606A33A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kt5S91KG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QKIq4lQY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=boWKFkss;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N88Vjg1d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=DX1RZBVvh5iKywRj7wXQRbabwBnW+jZb5feB5n2ffCk=; b=kt5S91KGlbI0sySHPrxZiRGUbl
	v/Tl7H2vAwhEBLhF0AxPYHoxqhJByDiv8FlxsZwWr5naysmFhB+ZxFz9lFYrrsptf0LkhRQgsMDy1
	NRq67kd/Qjt1Yk0HX1+kF1CykEtJsYdVOitRPrs66Zo1fvZHpl4u1y23c39a8RpnSiyE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xglPh-000000003ex-24oe;
	Thu, 24 Dec 2026 16:11:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <anmuxixixi@gmail.com>) id 1xglPP-000000003eL-0GDO
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:11:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/d5phVt9GnyfCw3TWxoWK++KIZ0+6JnQ8xCBPCpDw5k=; b=QKIq4lQYZfkYZV59s8cMVjN6Py
 hMiqauZO/nWsLGoXz3UIOtxgRbOOWNh+uurR3+wioLYn1LSKhW26Yq98HAXc5+p+7gBdbN6hEQyI8
 ieULIbLkee3qlQtXxN1kmtrw0ndOJiDnOs2MDaQDGfKrp0HSJAF99WoXIvurtD9N5ITg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/d5phVt9GnyfCw3TWxoWK++KIZ0+6JnQ8xCBPCpDw5k=; b=boWKFkssKgM8XlQg3Mp/OEBjnI
 i37b43Ks0/6mPlBGt1/xMIh+X6AjTcJChAXEzfLDfwJRH1If8L/RHy7MODBAl2HH9qq28jH7JQPNT
 1q0hDHudJRl8pdbg0K+Lb9nHfJZHeafQ0XGFqibOKc+fe+7h9vxW1JuoTj541taR+tXQ=;
Received: from mail-pj1-f50.google.com ([209.85.216.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xglPO-000000001FG-1Bkl
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:11:14 +0000
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b602512f9aso1507473a91.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 08:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798128668; x=1798733468; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/d5phVt9GnyfCw3TWxoWK++KIZ0+6JnQ8xCBPCpDw5k=;
 b=N88Vjg1deXSsITJON2xCHcSMN9iFhuBL1Bp8q6o8f1F3MjTWusFO4RAIhUrN4tA8GD
 rkmRobpOawrRKbULZe5tGRsDKqsbNCJmTHDOylAZADlChIO1uDNfEatu2LVJJHBn5ord
 RvCfPIQwBH8yrbT4asIHjz+FkOsanPd+OHiNYPBEbtgD68AvfRYILvKt7dtI2ED0Nmrp
 8zn/PIRBQNDt/cg0WcXV+EhSgGntZp2hGF+m1yvPl4doz+oDaG+xBY4ZpjZx3In/vqNC
 KhAtLCOIwcGl+cKEyE2eOCHbXbvZ4GQy2a08DPgOf1KDoZa5aR/tOtx+38BN669PapvE
 u+gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798128668; x=1798733468;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/d5phVt9GnyfCw3TWxoWK++KIZ0+6JnQ8xCBPCpDw5k=;
 b=rFW70c1k7fL/2GDFnnhoP9mfT+/Vl1ziE9U0/JaPT+QBdRGqOn7ritJ3OuPAb3/oKr
 0roynpnrHCPIHHGYPOVPdQb3EAlW0wcF0oPWMXBAhOoBvhL8USqW1pk2Qj4lKrzN9ub9
 XrO5cPjzcCsSJqO6p0rKy12SIoOBwdDCWJBKbxLskHxbfrNvZT7kGHsjhn9lV47H6Du9
 O798d/h3kZ+VNRRg+2dCKcWph8npo8vHOm7leWR/2M7R2bA92iHJKr1fhBI6q6SKveLn
 ZcepjMHODDumdho4HAw35h/Ajru5vu9AyA7sfl66qBgD7EW9jZu024kyIuhk2JRI4kAi
 9Lzg==
X-Gm-Message-State: AB4q+uFb9wplgyWFGFEEjIlTlTukpvh0MCocgGIQWLpsxA0ymiI4tcYt
 swplWN6ahYoHZTnCU925xsuAdQwVLkXDYLXQ7RCoVoyFUZMSy6dBsOG935EQWnyj+LI=
X-Gm-Gg: AZFdTZcJtyR13/WbBs4TXUiD6/jPQUA1L3IPo63UmcTn/zPVKe2tbTYzmNtW8TJ8y/b
 NAQNJh9MkxHSq2cyXLuN43vji8/8krnRQ8ZKHeo8B+Y97AgMagwIfbDkGGbpmm1WvonVeULxsKn
 T7eEk1ujcb38Fx/m6s039ENmzvh9FU9L1XfVIHV+d8vtU+kko/I1wwFWBgqeBdx5g91EoRkAXu7
 P5duEbc4zRqhK2AjKv/Pl70GdFeODVXSU2uZzuRCeekf13F/fV+zfgZmam7YpSV+wF5GV2FfZCk
 7SFJQaDKlp9vDA+fWYwuvbLgumzYGBF1vn62trnDdMlIKm9s2AqTm/v8qCDq9nABpwNt9pbS0QI
 gv5y1KnuC32NQyy0W0EvPII4yw++mkm8oISpQxi57suQIXSHPMz/eTEOp5H5n2I88B0johGxkLp
 KwD86Tt6lSKsytiPJgtPi3Yaxiy2G63MhenOPRwuw5Uv0BBjzQpSyvf8wE9V6YajgB/a5jMxvzN
 0AsPldODevPBvsqp+DQhQUMFvJN8Cx74ajfYXAlzPce4vKCOD1j1VfFjqau26NE4Xf57JwZowy+
 YL4mWw7S33ZYbaLKmaBCxq6kEwi3se4+WGv1cpx9wzyLxC12UDaoqz1KNA+fYSoBdw==
X-Received: by 2002:a17:90b:384c:b0:3bb:c4b9:3ae9 with SMTP id
 98e67ed59e1d1-3bbc4b94901mr7633673a91.26.1798128668434; 
 Thu, 24 Dec 2026 08:11:08 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9edd7ac03sm14231946a91.1.2026.12.24.08.11.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:11:08 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri, 25 Dec 2026 00:10:50 +0800
Message-Id: <20261224161050.3261294-1-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xglPO-000000001FG-1Bkl
Subject: [f2fs-dev] [PATCH] fsck.f2fs: improve checkpoint diagnostics
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Yang Wen <anmuxixixi@gmail.com>, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the first and last blocks of a checkpoint pack have valid CRCs
but different versions, fsck silently discards the pack. Read errors
can lead to an assertion without identifying the block, and some
sanity checks only report that the checkpoint is polluted.

Identify the pack, block type and address on read or checksum errors.
Report the block count and both versions on a mismatch. Show which
pack is used if the other is invalid, and log both versions at debug
level 1 when both packs pass validation.

Report the failing segment fields and their limits during checkpoint
sanity checks. Use segment counts for both values when reporting an
inconsistent segment_count_main.

Keep the existing checks, pack selection and error handling unchanged.

Signed-off-by: Yang Wen <anmuxixixi@gmail.com>
---
 fsck/mount.c | 117 ++++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 93 insertions(+), 24 deletions(-)

diff --git a/fsck/mount.c b/fsck/mount.c
index 441122f..63ee9a2 100644
--- a/fsck/mount.c
+++ b/fsck/mount.c
@@ -1315,38 +1315,64 @@ int init_sb_info(struct f2fs_sb_info *sbi)
 	return 0;
 }
 
-static int verify_checksum_chksum(struct f2fs_checkpoint *cp)
+static void print_cp_block_info(block_t addr, const char *type,
+				unsigned int offset)
+{
+	MSG(0, " - Block type          : %s\n", type);
+	MSG(0, " - Block address       : 0x%x\n", addr);
+	MSG(0, " - Checksum offset     : %u\n", offset);
+}
+
+static int verify_checksum_chksum(struct f2fs_checkpoint *cp, block_t addr,
+				unsigned int pack, const char *type)
 {
 	unsigned int chksum_offset = get_cp(checksum_offset);
 	unsigned int crc, cal_crc;
 
 	if (chksum_offset < CP_MIN_CHKSUM_OFFSET ||
 			chksum_offset > CP_CHKSUM_OFFSET) {
-		MSG(0, "\tInvalid CP CRC offset: %u\n", chksum_offset);
+		MSG(0, "Invalid checkpoint pack #%u: CRC offset out of range\n",
+		    pack);
+		print_cp_block_info(addr, type, chksum_offset);
 		return -1;
 	}
 
 	crc = le32_to_cpu(*(__le32 *)((unsigned char *)cp + chksum_offset));
 	cal_crc = f2fs_checkpoint_chksum(cp);
 	if (cal_crc != crc) {
-		MSG(0, "\tInvalid CP CRC: offset:%u, crc:0x%x, calc:0x%x\n",
-			chksum_offset, crc, cal_crc);
+		MSG(0, "Invalid checkpoint pack #%u: CRC mismatch\n", pack);
+		print_cp_block_info(addr, type, chksum_offset);
+		MSG(0, " - Stored CRC          : 0x%x\n", crc);
+		MSG(0, " - Calculated CRC      : 0x%x\n", cal_crc);
 		return -1;
 	}
 	return 0;
 }
 
-static void *get_checkpoint_version(block_t cp_addr)
+static int read_cp_block(void *buf, unsigned long long addr, unsigned int pack,
+			 const char *type)
+{
+	int ret = dev_read_block(buf, addr);
+
+	if (ret < 0)
+		ERR_MSG("Failed to read checkpoint pack #%u (%s block 0x%llx, ret=%d)\n",
+			pack, type, addr, ret);
+	return ret;
+}
+
+static void *get_checkpoint_version(block_t cp_addr, unsigned int pack,
+					const char *type)
 {
 	void *cp_page;
 
 	cp_page = malloc(F2FS_BLKSIZE);
 	ASSERT(cp_page);
 
-	if (dev_read_block(cp_page, cp_addr) < 0)
+	if (read_cp_block(cp_page, cp_addr, pack, type) < 0)
 		ASSERT(0);
 
-	if (verify_checksum_chksum((struct f2fs_checkpoint *)cp_page))
+	if (verify_checksum_chksum((struct f2fs_checkpoint *)cp_page,
+				   cp_addr, pack, type))
 		goto out;
 	return cp_page;
 out:
@@ -1355,29 +1381,35 @@ out:
 }
 
 void *validate_checkpoint(struct f2fs_sb_info *sbi, block_t cp_addr,
-				unsigned long long *version)
+				unsigned int pack, unsigned long long *version)
 {
 	void *cp_page_1, *cp_page_2;
 	struct f2fs_checkpoint *cp;
 	unsigned long long cur_version = 0, pre_version = 0;
+	unsigned int cp_blocks;
+	block_t last_addr;
 
 	/* Read the 1st cp block in this CP pack */
-	cp_page_1 = get_checkpoint_version(cp_addr);
+	cp_page_1 = get_checkpoint_version(cp_addr, pack, "first");
 	if (!cp_page_1)
 		return NULL;
 
 	cp = (struct f2fs_checkpoint *)cp_page_1;
-	if (get_cp(cp_pack_total_block_count) > sbi->blocks_per_seg) {
-		MSG(0, "\tInvalid CP pack block count: %u\n",
-		    get_cp(cp_pack_total_block_count));
+	cp_blocks = get_cp(cp_pack_total_block_count);
+	if (cp_blocks > sbi->blocks_per_seg) {
+		MSG(0, "Invalid checkpoint pack #%u: block count exceeds limit\n",
+		    pack);
+		MSG(0, " - First block address : 0x%x\n", cp_addr);
+		MSG(0, " - Total block count   : %u\n", cp_blocks);
+		MSG(0, " - Maximum block count : %u\n", sbi->blocks_per_seg);
 		goto invalid_cp1;
 	}
 
 	pre_version = get_cp(checkpoint_ver);
 
 	/* Read the 2nd cp block in this CP pack */
-	cp_addr += get_cp(cp_pack_total_block_count) - 1;
-	cp_page_2 = get_checkpoint_version(cp_addr);
+	last_addr = cp_addr + cp_blocks - 1;
+	cp_page_2 = get_checkpoint_version(last_addr, pack, "last");
 	if (!cp_page_2)
 		goto invalid_cp1;
 
@@ -1390,6 +1422,14 @@ void *validate_checkpoint(struct f2fs_sb_info *sbi, block_t cp_addr,
 		return cp_page_1;
 	}
 
+	MSG(0, "Invalid checkpoint pack #%u: version mismatch\n", pack);
+	MSG(0, " - First block address : 0x%x\n", cp_addr);
+	MSG(0, " - Last block address  : 0x%x\n", last_addr);
+	MSG(0, " - First version       : 0x%llx\n", pre_version);
+	MSG(0, " - Last version        : 0x%llx\n", cur_version);
+	MSG(0, " - Total block count   : %u\n", cp_blocks);
+	MSG(0, " - First CRC           : valid\n");
+	MSG(0, " - Last CRC            : valid\n");
 	free(cp_page_2);
 invalid_cp1:
 	free(cp_page_1);
@@ -1407,8 +1447,11 @@ int get_valid_checkpoint(struct f2fs_sb_info *sbi)
 	int ret;
 
 	cp_payload = get_sb(cp_payload);
-	if (cp_payload > F2FS_BLK_ALIGN(MAX_CP_PAYLOAD))
+	if (cp_payload > F2FS_BLK_ALIGN(MAX_CP_PAYLOAD)) {
+		MSG(0, "\tInvalid cp_payload (%u > %u)\n", cp_payload,
+		    (unsigned int)F2FS_BLK_ALIGN(MAX_CP_PAYLOAD));
 		return -EINVAL;
+	}
 
 	cp_blks = 1 + cp_payload;
 	sbi->ckpt = malloc(cp_blks * blk_size);
@@ -1419,11 +1462,11 @@ int get_valid_checkpoint(struct f2fs_sb_info *sbi)
 	 * sets( cp pack1 and cp pack 2)
 	 */
 	cp_start_blk_no = get_sb(cp_blkaddr);
-	cp1 = validate_checkpoint(sbi, cp_start_blk_no, &cp1_version);
+	cp1 = validate_checkpoint(sbi, cp_start_blk_no, 1, &cp1_version);
 
 	/* The second checkpoint pack should start at the next segment */
 	cp_start_blk_no += 1 << get_sb(log_blocks_per_seg);
-	cp2 = validate_checkpoint(sbi, cp_start_blk_no, &cp2_version);
+	cp2 = validate_checkpoint(sbi, cp_start_blk_no, 2, &cp2_version);
 
 	if (cp1 && cp2) {
 		if (ver_after(cp2_version, cp1_version)) {
@@ -1448,6 +1491,12 @@ int get_valid_checkpoint(struct f2fs_sb_info *sbi)
 	} else
 		goto fail_no_cp;
 
+	if (!cp1 || !cp2)
+		MSG(0, "Info: Using checkpoint pack #%d as pack #%d is invalid\n",
+		    sbi->cur_cp, cp1 ? 2 : 1);
+	else
+		MSG(1, "Info: Selected checkpoint pack #%d (pack #1: 0x%llx, pack #2: 0x%llx)\n",
+		    sbi->cur_cp, cp1_version, cp2_version);
 	MSG(0, "Info: CKPT version = %llx\n", version);
 
 	memcpy(sbi->ckpt, cur_page, blk_size);
@@ -1463,7 +1512,8 @@ int get_valid_checkpoint(struct f2fs_sb_info *sbi)
 		/* copy sit bitmap */
 		for (i = 1; i < cp_blks; i++) {
 			unsigned char *ckpt = (unsigned char *)sbi->ckpt;
-			ret = dev_read_block(cur_page, cp_blk_no + i);
+			ret = read_cp_block(cur_page, cp_blk_no + i,
+					    sbi->cur_cp, "payload");
 			ASSERT(ret >= 0);
 			memcpy(ckpt + i * blk_size, cur_page, blk_size);
 		}
@@ -1553,8 +1603,11 @@ int sanity_check_ckpt(struct f2fs_sb_info *sbi)
 	fsmeta += get_cp(rsvd_segment_count);
 	fsmeta += get_sb(segment_count_ssa);
 
-	if (fsmeta >= total)
+	if (fsmeta >= total) {
+		MSG(0, "\tMetadata and reserved segments (%u) >= total segments (%u)\n",
+		    fsmeta, total);
 		return 1;
+	}
 
 	ovp_segments = get_cp(overprov_segment_count);
 	reserved_segments = get_cp(rsvd_segment_count);
@@ -1563,6 +1616,10 @@ int sanity_check_ckpt(struct f2fs_sb_info *sbi)
 		(fsmeta < F2FS_MIN_SEGMENT || ovp_segments == 0 ||
 					reserved_segments == 0)) {
 		MSG(0, "\tWrong layout: check mkfs.f2fs version\n");
+		MSG(0, " - Metadata + reserved : %u (minimum %u)\n",
+		    fsmeta, F2FS_MIN_SEGMENT);
+		MSG(0, " - Overprovisioned     : %u segments\n", ovp_segments);
+		MSG(0, " - Reserved            : %u segments\n", reserved_segments);
 		return 1;
 	}
 
@@ -1589,8 +1646,8 @@ int sanity_check_ckpt(struct f2fs_sb_info *sbi)
 
 			/* validate segment_count_main in sb first */
 			if (seg_cnt_main != get_sb(segment_count_main)) {
-				MSG(0, "Inconsistent segment_cnt_main %u in sb\n",
-						segment_count_main << log_blocks_per_seg);
+				MSG(0, "Inconsistent segment_count_main in sb (%u, expected %u)\n",
+				    get_sb(segment_count_main), seg_cnt_main);
 				return 1;
 			}
 			valid_user_block_cnt = ((get_sb(segment_count_main) -
@@ -1607,13 +1664,25 @@ int sanity_check_ckpt(struct f2fs_sb_info *sbi)
 
 	for (i = 0; i < NR_CURSEG_NODE_TYPE; i++) {
 		if (get_cp(cur_node_segno[i]) >= main_segs ||
-			get_cp(cur_node_blkoff[i]) >= blocks_per_seg)
+			get_cp(cur_node_blkoff[i]) >= blocks_per_seg) {
+			MSG(0, "\tInvalid current node segment\n");
+			MSG(0, " - cur_node_segno[%d]   : %u (must be < %u)\n",
+			    i, get_cp(cur_node_segno[i]), main_segs);
+			MSG(0, " - cur_node_blkoff[%d]  : %u (must be < %u)\n",
+			    i, get_cp(cur_node_blkoff[i]), blocks_per_seg);
 			return 1;
+		}
 	}
 	for (i = 0; i < NR_CURSEG_DATA_TYPE; i++) {
 		if (get_cp(cur_data_segno[i]) >= main_segs ||
-			get_cp(cur_data_blkoff[i]) >= blocks_per_seg)
+			get_cp(cur_data_blkoff[i]) >= blocks_per_seg) {
+			MSG(0, "\tInvalid current data segment\n");
+			MSG(0, " - cur_data_segno[%d]   : %u (must be < %u)\n",
+			    i, get_cp(cur_data_segno[i]), main_segs);
+			MSG(0, " - cur_data_blkoff[%d]  : %u (must be < %u)\n",
+			    i, get_cp(cur_data_blkoff[i]), blocks_per_seg);
 			return 1;
+		}
 	}
 
 	sit_bitmap_size = get_cp(sit_ver_bitmap_bytesize);
@@ -4171,7 +4240,7 @@ int f2fs_do_mount(struct f2fs_sb_info *sbi)
 	c.bug_on = 0;
 
 	if (sanity_check_ckpt(sbi)) {
-		ERR_MSG("Checkpoint is polluted\n");
+		ERR_MSG("Checkpoint is polluted (pack #%d)\n", sbi->cur_cp);
 		return -1;
 	}
 	cp = F2FS_CKPT(sbi);
-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
