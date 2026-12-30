Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C156D606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=R9LGHshC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=C+3Fxl4I;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CVSFIHfA;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VinGxCk4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=lDp4e5jOMd26E0Lq5i4Tl1QmnWmTL0NEVuPf06sHkxs=; b=R9LGHshCjwk1A5ZdEBKNc+ytp+
	GdvemCnpaua7xQ3Vu5ZMmG5mtcDepUiuRAVezjKtkVKHuwsatjFJVpaL62tvsl5XCH8yLJvXY+LKu
	7ngB3FXZYxnZle3QIom6NmuaqzNR5GdH+nXgOWe7p2gkNzrbgZe6A78BasKwZQdXYVCg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiqI8-000000005TR-2YsS;
	Wed, 30 Dec 2026 09:48:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zangyangyang66@gmail.com>) id 1xiqI4-000000005TH-2BGV
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 09:48:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WSr+4rug8dRl+Kfmufs+XuvBK1IT9wECJTANX5Byyh0=; b=C+3Fxl4I9ATXIR7AQBzsgPE2ZK
 adiU07CloohX5rZ6/p/Id8MRMxsr2AqDMvVD5XZiLV2kEymzMYME+nMJ3KRo/lA3LNVCci2+KXzIA
 FJfbEQF5mzB+m1jg7bOLespdZo5EbavVau5dX3Fic4lOoSTUD8eqwRI9GMaPzMQXehPU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WSr+4rug8dRl+Kfmufs+XuvBK1IT9wECJTANX5Byyh0=; b=CVSFIHfANYBYyfxEsA3jZnugkh
 OyqR+ciFF77GgUYin+xaa7HdeadYSDfSrURk1RvugUSXFHB/JnSEvRJuTxH4uYnzfcU2GA2SPLvWJ
 zt8me6kCwEZkCcbGAjoTKDP9GfZ8PT9FVhMjtwZJ3F1je3M2rjHpQ6zj8imMC7P1RAso=;
Received: from mail-pl1-f177.google.com ([209.85.214.177])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiqI4-000000006ae-0FWM
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 09:48:16 +0000
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f71330bc20so60572725ad.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 01:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798624090; x=1799228890; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WSr+4rug8dRl+Kfmufs+XuvBK1IT9wECJTANX5Byyh0=;
 b=VinGxCk4/Jjw3Rk2SITOSkOdvoIw0niYj8NqbFzKup0z8BaAOFq+z333SawaHNx7bN
 kS9JiVe0r8iJyysPSavS5IDz49oaAFkalsVX1gT3fWb4/3wDw1ISzYx6Uk8Le4CMxpMQ
 KqfUM5worFhn4xAgJrqUxlIoku1xnyJR/Z2ofMr+VUWjNC0YQ6pNn14tGtq0xsyk9TsH
 NeBzeK1ExCNd6a6LL1cNja8/RoT7bag0E3uORXDjLQomRgywHuQaIxD8cyzCARFzcyp0
 JGa1dg/bDQd4L/U07rRt6/1/j95rDrUyLmXMzV3S9xtLFztOlGDmtaQaPysVOsBoEATF
 LKrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798624090; x=1799228890;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WSr+4rug8dRl+Kfmufs+XuvBK1IT9wECJTANX5Byyh0=;
 b=RsUG5/5zigPgeIR/z05ydrSPCmwV3GlqbbD6pG0ADk1k10ymQ+WzjkKto6GttIJuIF
 awuMWimFKaId+nU/JhElroyakbs6q3Zr8MQ904p1Woao/fnaLvPjSvcEWPReRPCW50z6
 gt5+Eu8FOBAB405BL2mACjLXFkfSEzNkNIDb6EhFgrIFLil8ZE4oe2wvKqEn9vSgAp01
 s+3sTcqXZkeM4VXr9w8TqN5tAIAE/RKK4Lnu3jSspEiuk+gJoyq5QZMO/09/UNWaiMPt
 OePum/F9JrQrFTqX1loNA0nk0hF6TWpQYSUu1zWDFuEY60qJ2dHm5MROrEqOGAl1wLvZ
 7fog==
X-Gm-Message-State: AB4q+uFitV+kA/60edNdxQudqSMWr7Yn7VdcBknvvAMcL6c53srhY+9O
 8Y94e2eF/LsMHX/YUCll5n1ZDyFBGiMHhngNgmdYCIYETF4rJMmyRzRa
X-Gm-Gg: AZFdTZcrh26sy1uge05TdBZYKAFWw3ZiadUvhKSOJBSq6ToICyUv6d0Of4P4pdMqJEp
 qWUsiSgKCQtDTG8w2Lz6FzJovzZh/IKr43Km+gi7QQ8JwwOh3N+jbtfnScn++12vJbpxnkBcCBN
 hhpqsukxxCs2LVer0t3TybWrDoz5PybJ8AOPEV6+/6KoIX8jELa0MOs/9XgdFp7vVrinf5hdetz
 Brq6s+UBZGGTO62BnB5RKOOLvXoJq/LDxJaR3whnYjfHYOblIwH5FDbwHvmrqgVWCRz1IMaQKC2
 t3WI/xjyJ8g9Ae2YXfl+65SPTBjDrVFclsbJIge2NB9lvgwgGVivXTwrdZ5rSj6ZvDcNHbvDP0k
 IStzgftyG++Jb6Oz2jwvn5gPpjqr1f9cfcs136+S/TsbdOUKQHKb/rZP0OtP24hqiZZ9BUWQqhm
 QYNq4oO9254TydVp8iwo5w2Quql0UdZWFleokJzQUVrp1T8Hy8pA2Kmav+TueAOIzkO6CPRUFux
 +RWgdKiXYSTNQzY4xa9A+stYakkiuP3KfOpJ/s7Myyx6kRGUrWe/K/ije8/ZfJuVIy+Cb+xea5n
 /iILcMrpcnCcPnJdueRmTpfqS3ZcH81YpWKUFkfMnGwaq48TEWRWTEKbOAIHq/6ucmZH/x/bDns
 EUKw3uK2oiAKFeH4=
X-Received: by 2002:a17:903:234e:b0:2f7:41d6:7982 with SMTP id
 d9443c01a7336-2f772348dd8mr223395365ad.31.1798624090344; 
 Wed, 30 Dec 2026 01:48:10 -0800 (PST)
Received: from zyy-m760t.mioffice.cn ([2408:8607:1b00:8:9db6:1329:3dfc:d33d])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19dc6bsm224864135ad.10.2026.12.30.01.48.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:48:09 -0800 (PST)
From: Yangyang Zang <zangyangyang66@gmail.com>
X-Google-Original-From: Yangyang Zang <zangyangyang1@xiaomi.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Wed, 30 Dec 2026 17:47:58 +0800
Message-ID: <20261230094759.2013978-1-zangyangyang1@xiaomi.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xiqI4-000000006ae-0FWM
Subject: [f2fs-dev] [PATCH 1/2] f2fs: gc: skip non-disk COW blocks after
 atomic commit
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Yangyang Zang <zangyangyang1@xiaomi.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During phase 4 of data GC, is_alive() can identify a block as belonging
to a COW inode. Atomic commit can then move the block to the original
inode and clear its COW dnode entry. Before GC gets the COW dnode lock,
a subsequent atomic write can reserve that entry as NEW_ADDR.

The race is as below:

GC (phase 4)                        atomic write
- f2fs_gc
 - __get_victim
 : select segno w/ COW blocks
 - do_garbage_collect
  - gc_data_segment
   - is_alive
   : COW dnode points to blkaddr
   - find_gc_inode(cow)
                                    - f2fs_ioc_commit_atomic_write
                                     - f2fs_commit_atomic_write
                                      - __f2fs_commit_atomic_write
                                       - __replace_atomic_write_block
                                        - f2fs_replace_block
                                         - f2fs_do_replace_block
                                         : summary entry -> original inode
                                       - f2fs_update_data_blkaddr(
                                               COW dnode, NULL_ADDR)
                                    - f2fs_ioc_start_atomic_write
                                    - f2fs_write_begin
                                     - prepare_atomic_write_begin
                                     : reserve NEW_ADDR in COW dnode
   - f2fs_down_write_trylock(cow i_gc_rwsem)
   - move_data_block(cow)
    - f2fs_get_dnode_of_data(cow)
    : dn.data_blkaddr is NEW_ADDR
    - f2fs_submit_cache_read(NEW_ADDR)
     - f2fs_is_valid_blkaddr
     : "access invalid blkaddr", SBI_NEED_FSCK

move_data_block() checks only NULL_ADDR, and passes NEW_ADDR to
f2fs_submit_cache_read(). This triggers "access invalid blkaddr" and
sets SBI_NEED_FSCK, although the block simply ceased to belong to the
COW inode and no filesystem metadata is corrupted.

ra_data_block() already treats all non-disk data addresses as absent.
Do the same in move_data_block(). Only clear the original inode folio's
uptodate state for NULL_ADDR: NEW_ADDR means a following atomic write
owns the folio and it must not be invalidated.

Signed-off-by: Yangyang Zang <zangyangyang1@xiaomi.com>
---
 fs/f2fs/gc.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index 6fd3d495ebac..888840359de5 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1421,10 +1421,16 @@ static int move_data_block(struct inode *inode, block_t bidx,
 	if (err)
 		goto out;
 
-	if (unlikely(dn.data_blkaddr == NULL_ADDR)) {
-		f2fs_ffs_clear_subrange_uptodate(folio,
-			f2fs_folio_byte_offset(fio.sbi, folio, bidx),
-			F2FS_BLKSIZE(fio.sbi));
+	/*
+	 * Atomic write commit may have moved the COW block to the original
+	 * inode after phase 4 checked it. A subsequent atomic write can then
+	 * reserve this COW block as NEW_ADDR. It is not a disk address.
+	 */
+	if (unlikely(!__is_valid_data_blkaddr(dn.data_blkaddr))) {
+		if (dn.data_blkaddr == NULL_ADDR)
+			f2fs_ffs_clear_subrange_uptodate(folio,
+				f2fs_folio_byte_offset(fio.sbi, folio, bidx),
+				F2FS_BLKSIZE(fio.sbi));
 		err = -ENOENT;
 		goto put_out;
 	}
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
