Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BAD606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KuTcAJTq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HlqF5OP2;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QJy+ljpO;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZPgiLq3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=843lf5/7z62J46KZhQObhh4yLUY+NrSZB/BgL9Glaog=; b=KuTcAJTqwdBQUanLpltBu6lE5j
	CowQRf4nzbzFlday+ncEqMRf2baHSIatuMq0/YTqzktKB9U30SFZUpZ5N/Xc5Tm+U96sdBaoVVdII
	ZQR2ryvtrPTwpth9uShBDFuU2pTv9Bgh1w1YpG1St9V+rNzt48CTlIvMwfkgAdrtV9Ps=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xif5X-000000005g0-1aaa;
	Tue, 29 Dec 2026 21:50:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xif5I-000000005fm-0Jz6
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 21:50:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CK3n2vZbs8oxOgvUnCh6yOMXatTVcCod7RX7q7A/wYA=; b=HlqF5OP2t7mYHF85rm5eIn7pia
 CWyEzR0zD6E7qcm8lFIJXMP7sjBDKbqzmQoT26dsS1dw0otb2CuDvXgyLyq4gd1om7b1Q9X8vnwOo
 p8GoOjFj6PnrLteMIkFR9+tre23hbbo/Sczzx7Msf+Dkk9qt3j+u7MYcl+yzVlXxgvTU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CK3n2vZbs8oxOgvUnCh6yOMXatTVcCod7RX7q7A/wYA=; b=QJy+ljpOtqCIlxYiREzgZmGa9x
 ayQhCpbZ/3zQNC8KCinIOu38X6dUmSzkMTjJ9Cd9RQS9wZV7l+51acJvGLhthltlBr8OkzeOug7xq
 loAdMwOXJVJ9VMSin20F7TO8pozkh703V6hGpV0kV9zWsCL5rE27t3QpA3bDbrKnRdBw=;
Received: from mail-pj2-f10.google.com ([74.125.227.138])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xif5H-0000000069l-29x2
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 21:50:20 +0000
Received: by mail-pj2-f10.google.com with SMTP id
 d9443c01a7336-2f72a58aebaso2343945ad.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 13:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798581014; x=1799185814; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CK3n2vZbs8oxOgvUnCh6yOMXatTVcCod7RX7q7A/wYA=;
 b=WZPgiLq3UFNpfpyV8e+BhoFAhzNJQhgmGMCyWy8SqSxRhVCFgT3pSPcjXIr5y2OqKt
 uY40WgGEIbPmgdidwj4z5LLs/W6/GzI5cDHQjdwTMFHICHtX2jmBBVhe7GF3ujDnC1JX
 8NtMH8v7lcfgUa+gB5cWK8aDl5xvki0hswrv8UMeGCjFQEGftlkMJANnfHR7BBtVJTz5
 ImGUorcBathtDSEwH9rGMPACbGAzCVhZsaMqiupedUgbGVoT/h7M8hJVMhdcIr0DPFWL
 81ia8hcp/Y5+LN+yE80WnsjY2n6yEniVF4Fur5gpKSu9TtdBJSgIBIKn0A88LI6ZMWwK
 U4yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798581014; x=1799185814;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CK3n2vZbs8oxOgvUnCh6yOMXatTVcCod7RX7q7A/wYA=;
 b=di8WOFEsvMQjSdZjOUiEIh4RZJ7FmBKW+5MnQ8NGSDI/CEcr5bpEjKsyNScLIz3q7c
 5ubI9k8zsqVN35TWSmsHCb4H5V3UZ1ReLJ+2CPuObOKIzqlnkZk+Os6t3JDfZxfuRngJ
 87sRhIqvOvLGyhKq2wBXUh2ccCLNmD8HVBV+HfPNmITWffYPkLEHwTqzTmv4qsaTTfHq
 C/HU1xBhDW+r3AkLFwlI26Cizxeq9tSRsXYQ/kbNsBdMofuA3Gj6zxAsQthwkjt9Jywv
 RkjagDKVuDZjSvgtko/F9caFXngEIsc0b3bUAX76EFqOQswS/phlgsP4me1Tbz4Z9KLU
 gYZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGU01dhgMkpONagvdT6GSJAkAIbtSu5UREeb24nl58AXrRUyjd216GPRQQpn+fTCD6GJqT0q7yekJity6sZhTtg@lists.sourceforge.net
X-Gm-Message-State: AB4q+uErXPXTL5u/MLbU2Ov57kVXrkkt7x7PMpvGxOjnW3ISO9j6drdn
 t4TEFQRqBoqw4FxmeIryRoRko0a6Gkw+v9EPZPuTZk2/fJHCOK1Mez6z
X-Gm-Gg: AZFdTZcYOG8uJpf6ILrRqmN2OjcVmGpVLGdx+dSpXvcp3AHwKEfvCgKUte2p/RdD3XA
 YEB9ktsDXZJCdvUKqUmsPSqIdNOB42z39K0P1WBbpI4f+fCjV8PE5rWm5RnDJaCgStbHWihjsRR
 d89ZDJmuvbn88jEyPjLMakqduHzgSi74NqfD4AW8u/XXxtdkdDNujl/tHkNARmhMqqCfxIwNbnw
 rL0QTt/kfLNppGdhqlGlAkyNLOoS2O+5VJqpB3FSjmLcoqyNJwBd0GwbXkv+jZeLHe7xMuGyhXx
 58mp8gdpsnmgDlxVYN/jhw2Xf1B0e1PpI84ePqEiRydEbCaSYG40xQqxvJYxbfW9G9iYn29Z8AX
 pm3cNNqdM37MctBqDbWvhGb0yJYEP35qDRLKrr+sN/dsco2A4IcfaDITjCkt5N8d7I3uiMTUiNg
 RkhGDV/LqH61i3uilyYOOPyvjKp9JGL+70roQ6flqTDAkLBnywcNerNmULY6MDNpMP+uZ2MJ04/
 /DxCzDtDL9wxu6wQP53WKsBJhtkiy2MPKwx20AB7c/wEGZt52ciY6WjjD24D7YlLkrfIVyHNPk3
 Gzs1H1eEKqaaGwmKGciDmy1H0V2gsJsdx+/MF9tQxGbgZ7hOsMnQnA+Qc32KqAd/MNXhZeP7X9s
 cTREC+KIMUoKLo6ltaZhlBxGp3/5byLSKWx1+OtS8zENCbFGRzCWerBO0UfdRhf51dLoTLxYzSJ
 j50JrN1RyH+0P3e7VUGF8vtyLMYNeCTN/j2fH/znIf1Xm6WRabOEdKcK/NEmiXEpvM
X-Received: by 2002:a17:902:c943:b0:2f1:7ce0:9f41 with SMTP id
 d9443c01a7336-2f772374c69mr193578915ad.35.1798581013742; 
 Tue, 29 Dec 2026 13:50:13 -0800 (PST)
Received: from localhost.localdomain (111-242-155-113.dynamic-ip.hinet.net.
 [111.242.155.113]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f809ace54asm68394215ad.41.2026.12.29.13.50.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:50:13 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Tue, 29 Dec 2026 21:50:03 +0000
Message-ID: <20261229215003.15880-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xif5H-0000000069l-29x2
Subject: [f2fs-dev] [PATCH v3] f2fs: read atomic replacements through the
 COW inode
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, dennylin0707@gmail.com, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Starting an atomic replacement drops the page cache and resets i_size,
but keeps the original block mappings so the operation can be aborted.
After a sparse write extends the replacement, buffered reads still use
those original mappings for the skipped range and cache the old data.
Commit removes the old gap mappings, but the cached data remains visible
even after reopening the file. A subsequent partial write to the gap can
write those stale bytes back to disk.

Resolve buffered reads through the COW inode during atomic replacement,
in both f2fs_read_single_page() and f2fs_read_data_large_folio(), so
unwritten ranges are read as holes. Keep using the original inode for
the read bio and its encryption context. Once FI_ATOMIC_COMMITTED is set,
use the newly committed original mappings again.

f2fs_commit_atomic_write() sets FI_ATOMIC_COMMITTED before it removes
the old gap mappings. Hold the mapping invalidate lock while committing,
as f2fs_abort_atomic_write_locked() does, so that buffered reads cannot
map those blocks in between.

A backport to a kernel without commit d848dac0ab70 ("f2fs: support
subpage blocks in atomic writes") also needs the invalidate lock in the
abort path. Without it, a read racing with an abort can map the COW
blocks after truncate_inode_pages() and bring the aborted data back into
the page cache. After a commit, f2fs_abort_atomic_write() clears
FI_ATOMIC_COMMITTED before FI_ATOMIC_REPLACE, and a read in between can
map the emptied COW inode and cache zeroes for committed blocks.

Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@kernel.org # see patch description, needs adjustments for <= 7.4
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Daeho Jeong <daehojeong@google.com>
---
v2 -> v3:
- Note what a backport needs, as asked by Daeho.
- Add Daeho's Reviewed-by.
- Rebase onto the f2fs dev branch. No code change.

v1 -> v2:
- Rebase onto the f2fs dev branch.
- Also map through the COW inode in f2fs_read_data_large_folio().
- Drop the invalidate lock from f2fs_abort_atomic_write(); the callers
  take it since "f2fs: support subpage blocks in atomic writes".

v2: https://lore.kernel.org/linux-f2fs-devel/20261120110213.68391-1-dennylin0707@gmail.com/
v1: https://lore.kernel.org/linux-f2fs-devel/20261104191621.89561-1-dennylin0707@gmail.com/

 fs/f2fs/data.c    | 14 ++++++++++++--
 fs/f2fs/segment.c |  2 ++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 404d0b08cc71..3f1f8cf5b239 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -2711,6 +2711,14 @@ static inline blk_opf_t f2fs_ra_op_flags(struct readahead_control *rac)
 	return rac ? REQ_RAHEAD : 0;
 }
 
+static struct inode *f2fs_read_map_inode(struct inode *inode)
+{
+	if (is_inode_flag_set(inode, FI_ATOMIC_REPLACE) &&
+	    !is_inode_flag_set(inode, FI_ATOMIC_COMMITTED))
+		return F2FS_I(inode)->cow_inode;
+	return inode;
+}
+
 static int f2fs_read_single_page(struct inode *inode, struct fsverity_info *vi,
 				 struct folio *folio, unsigned int nr_pages,
 				 struct f2fs_map_blocks *map,
@@ -2756,7 +2764,8 @@ static int f2fs_read_single_page(struct inode *inode, struct fsverity_info *vi,
 	map->m_lblk = block_in_file;
 	map->m_len = last_block - block_in_file;
 
-	ret = f2fs_map_blocks(inode, map, F2FS_GET_BLOCK_DEFAULT);
+	ret = f2fs_map_blocks(f2fs_read_map_inode(inode), map,
+			      F2FS_GET_BLOCK_DEFAULT);
 	if (ret)
 		goto out;
 got_it:
@@ -3551,7 +3560,8 @@ static int f2fs_read_data_large_folio(struct inode *inode,
 		map.m_lblk = index;
 		map.m_len = max_nr_blocks;
 
-		ret = f2fs_map_blocks(inode, &map, F2FS_GET_BLOCK_DEFAULT);
+		ret = f2fs_map_blocks(f2fs_read_map_inode(inode), &map,
+				      F2FS_GET_BLOCK_DEFAULT);
 		if (ret)
 			goto err_out;
 got_it:
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 6f4bdaec2470..0d43f6ec5f08 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -417,11 +417,13 @@ int f2fs_commit_atomic_write(struct inode *inode)
 		return err;
 
 	f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
+	filemap_invalidate_lock(inode->i_mapping);
 	f2fs_lock_op(sbi, &lc);
 
 	err = __f2fs_commit_atomic_write(inode);
 
 	f2fs_unlock_op(sbi, &lc);
+	filemap_invalidate_unlock(inode->i_mapping);
 	f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
 
 	return err;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
