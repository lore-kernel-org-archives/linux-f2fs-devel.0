Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438F7606A68E
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z2gZMq+f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PXy5SLj3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YKs/JiDX;
	dkim=neutral header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=DOo12+3v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wPZNtOPzpiu0RN/kg+Cc4KBKUzQztONUIAkb5sfbgGo=; b=Z2gZMq+fKnYidpq5ot7dXBnT0W
	1KZzqKau0NFqxtHkU1rx9RdN774mMg4MzhFDekWuZ6pgIIUUIGz6w//Y8fAPrwXDcM6fDCu1maOCF
	UrrGJy2arn/x31YEYXwbQ2z3ATIVpMm2UFNFalLoTyR9oXAn1ElGIkqjRQBZZQhNC9lg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbqkf-000000003FE-3Ksz;
	Fri, 11 Dec 2026 02:52:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <Zhiguo.Niu@unisoc.com>) id 1xbqkd-000000003F7-2g7U
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 02:52:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4F+1qVHDpJTcDB8by7t9ssusHjIQH1SnZw8LDORkkdI=; b=PXy5SLj37lA9aQjUNscHTW+SAu
 lK2FSYGAHl5Df/q6UWgc7R+4BEawUO5Up676oIlkdCOXXaCZt6Z40rMEmg22hWw3xbXJzkeLXPdt5
 sk8tFCkWI3QrX76xkJOrd8r/YztJpfvADizqAY1KWc943sPeGmmp9yiyQpSWa29L5MRY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4F+1qVHDpJTcDB8by7t9ssusHjIQH1SnZw8LDORkkdI=; b=YKs/JiDXgU9xX3URqhGzT2FpHa
 uGAVp8TqenztSxyrfjblaBmpGkD/DwQBGH8fTIdmfwEP9NkzsteMFOvVrGms6lwZo4uKGJ9RpxLnA
 xA45ZZeRzcRsZ6d6P7QN01fzBZMNN47oxsOFEi96b6f8DGN/fU5hG8lmIGF5kC2EQq9I=;
Received: from mx1.unisoc.com ([222.66.158.135] helo=SHSQR01.spreadtrum.com)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbqkb-000000006Fm-07X7
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 02:52:51 +0000
Received: from dlp.unisoc.com ([10.29.3.83])
 by SHSQR01.spreadtrum.com with ESMTPS id 6BB2qF8Y033569
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Fri, 11 Dec 2026 10:52:15 +0800 (+08)
 (envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
 by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jlvH73hT7z1VVX;
 Fri, 11 Dec 2026 10:51:47 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Fri, 11 Dec 2026 10:52:13 +0800
To: <jaegeuk@kernel.org>, <chao@kernel.org>
Date: Fri, 11 Dec 2026 10:51:56 +0800
Message-ID: <20261211025157.2630393-2-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: SHCAS03.spreadtrum.com (10.0.1.207) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL: SHSQR01.spreadtrum.com 6BB2qF8Y033569
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
 s=default; t=1796957551;
 bh=4F+1qVHDpJTcDB8by7t9ssusHjIQH1SnZw8LDORkkdI=;
 h=From:To:CC:Subject:Date:In-Reply-To:References;
 b=DOo12+3vzFLPXt4+qF1KFnfgqcsJCiON3YuadkxS0NpDp9oFvOVC5my8i6E1xi2mp
 SfIkC64NuBLMYZUWlBSwViW3Io6NE30/0VSCUrw1Mo9aTyZBGv+HVPKsmAeNJbLbgL
 RQmLC9MA00vq/V/MIeXdADrxeU6EpgBu/4fXBVfoiM9E3BRbom8SaT3eoP+8gChCuK
 lVK/cQmHKIX0xLRlR+lURTKf8V8Dvbw4K4FDSsLxM4PEKBZisbGd5Dz33NWrPSmbGZ
 R8wPGEUOiJ7HdncPR5ayuvCgnEPk++rNYh2ZY0ueiUxaOo6SM41mF49Scs/rI/b0HX
 5OGFd2p23XLXw==
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbqkb-000000006Fm-07X7
Subject: [f2fs-dev] [PATCH v2 2/3] f2fs: fix atomic block accounting on
 write retry
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Zhiguo Niu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Zhiguo Niu <zhiguo.niu@unisoc.com>
Cc: ke.wang@unisoc.com, zhiguo.niu@unisoc.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A short copy on a non-uptodate folio makes f2fs_write_end() return zero
copied bytes. generic_perform_write() then calls f2fs_write_begin()
again for the same append position. The block was already reserved in
the first attempt, but the append fast path reserves again and counts
the existing reservation a second time.

This is not limited to large folios: a full-page order-0 write also
returns a non-uptodate page from f2fs_write_begin(), so a short copy
rejects the page and hits the same retry.

The simplified failing flow is:

generic_perform_write()
  f2fs_write_begin()                  /* first attempt: append */
    prepare_atomic_write_begin()
      __reserve_data_block()          /* hole: reserve NEW_ADDR */
      inc_atomic_write_cnt()          /* first reservation */
  copy_folio_from_iter_atomic()       /* short copy */
  f2fs_write_end(copied=0)
  f2fs_write_begin()                  /* retry: append again */
    prepare_atomic_write_begin()
      __reserve_data_block()          /* NEW_ADDR: no allocation */
      inc_atomic_write_cnt()          /* counted twice */

The COW block is allocated only once, but atomic_write_cnt and
current_atomic_write are incremented twice, inflating the committed or
revoked atomic block statistics later.

Let __reserve_data_block() report whether a new block was really
allocated, and count the reservation only in that case. The retried
parameter becomes unnecessary and is dropped.

Fixes: f8e2f32bcde5 ("f2fs: introduce sysfs atomic write statistics")
Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

---
Changes in v2 (per sashiko review suggestions):
- keep the append fast path and let __reserve_data_block() report
  whether a new block was allocated, instead of always looking up the
  COW inode first
- point the Fixes tag to the commit that introduced the accounting and
  note that order-0 append retries are affected as well
---
 fs/f2fs/data.c | 59 ++++++++++++++++++++++++++++----------------------
 1 file changed, 33 insertions(+), 26 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index aecedd3a4298..d52702efc0eb 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -1686,7 +1686,8 @@ int f2fs_reserve_new_block(struct dnode_of_data *dn)
 	return ret;
 }
 
-int f2fs_reserve_block(struct dnode_of_data *dn, pgoff_t index)
+static int __f2fs_reserve_block(struct dnode_of_data *dn, pgoff_t index,
+		bool *newly_reserved)
 {
 	bool need_put = dn->inode_entry ? false : true;
 	int err;
@@ -1695,13 +1696,21 @@ int f2fs_reserve_block(struct dnode_of_data *dn, pgoff_t index)
 	if (err)
 		return err;
 
-	if (dn->data_blkaddr == NULL_ADDR)
+	if (dn->data_blkaddr == NULL_ADDR) {
 		err = f2fs_reserve_new_block(dn);
+		if (!err && newly_reserved)
+			*newly_reserved = true;
+	}
 	if (err || need_put)
 		f2fs_put_dnode(dn);
 	return err;
 }
 
+int f2fs_reserve_block(struct dnode_of_data *dn, pgoff_t index)
+{
+	return __f2fs_reserve_block(dn, index, NULL);
+}
+
 static inline struct fsverity_info *f2fs_need_verity(const struct inode *inode,
 						     pgoff_t idx)
 {
@@ -5309,7 +5318,8 @@ static int __find_data_block(struct inode *inode, pgoff_t index,
 }
 
 static int __reserve_data_block(struct inode *inode, pgoff_t index,
-				block_t *blk_addr, bool *node_changed)
+				block_t *blk_addr, bool *node_changed,
+				bool *newly_reserved)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	struct dnode_of_data dn;
@@ -5328,7 +5338,7 @@ static int __reserve_data_block(struct inode *inode, pgoff_t index,
 
 	if (!f2fs_lookup_read_extent_cache_block(dn.inode, index,
 						&dn.data_blkaddr))
-		err = f2fs_reserve_block(&dn, index);
+		err = __f2fs_reserve_block(&dn, index, newly_reserved);
 
 	*blk_addr = dn.data_blkaddr;
 	*node_changed = dn.node_changed;
@@ -5341,21 +5351,17 @@ static int __reserve_data_block(struct inode *inode, pgoff_t index,
 
 static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
 			struct inode *inode, pgoff_t index,
-			block_t *blk_addr, bool *node_changed,
-			bool check_reserved)
+			block_t *blk_addr, bool *node_changed)
 {
 	struct inode *cow_inode = F2FS_I(inode)->cow_inode;
 	int err = 0;
 	block_t ori_blk_addr = NULL_ADDR;
 	bool cow_has_reserved_block = false;
+	bool newly_reserved = false;
 	bool append = F2FS_BLK_TO_BYTES(sbi, index) >= i_size_read(inode);
 
-	/*
-	 * On the first attempt, an append write can skip the COW lookup and
-	 * reserve directly.  On retry, check the COW block first so the same
-	 * block is not reserved and accounted twice.
-	 */
-	if (append && !check_reserved)
+	/* If pos is beyond the end of file, reserve a new block in COW inode */
+	if (append || is_inode_flag_set(inode, FI_ATOMIC_REPLACE))
 		goto reserve_block;
 
 	/* Look for the block in COW inode first */
@@ -5369,9 +5375,6 @@ static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
 	if (*blk_addr == NEW_ADDR)
 		cow_has_reserved_block = true;
 
-	if (append || is_inode_flag_set(inode, FI_ATOMIC_REPLACE))
-		goto reserve_block;
-
 	/* Look for the block in the original inode */
 	err = __find_data_block(inode, index, &ori_blk_addr);
 	if (err)
@@ -5381,12 +5384,20 @@ static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
 	/* Finally, we should reserve a new block in COW inode for the update */
 	if (!cow_has_reserved_block) {
 		err = __reserve_data_block(cow_inode, index, blk_addr,
-					   node_changed);
+					   node_changed, &newly_reserved);
 		if (err)
 			return err;
-		inc_atomic_write_cnt(inode);
 	}
 
+	/*
+	 * Count the reservation only when a new block was really allocated,
+	 * so that a write_begin() retry, either internal or started by
+	 * generic_perform_write() after a short copy, won't account the
+	 * same block twice.
+	 */
+	if (newly_reserved)
+		inc_atomic_write_cnt(inode);
+
 	if (ori_blk_addr != NULL_ADDR)
 		*blk_addr = ori_blk_addr;
 	return 0;
@@ -5461,7 +5472,7 @@ static int prepare_large_folio_write_begin(struct inode *inode,
 			bool node_changed = false;
 
 			err = __reserve_data_block(inode, idx, &blkaddr,
-						   &node_changed);
+						   &node_changed, NULL);
 			if (err)
 				return err;
 			if (balance &&
@@ -5545,7 +5556,7 @@ static int prepare_large_folio_write_begin(struct inode *inode,
 
 static int prepare_large_folio_atomic_write_begin(struct inode *inode,
 		struct address_space *mapping, struct folio *folio, loff_t pos,
-		unsigned int len, bool retried)
+		unsigned int len)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	size_t ori_off = offset_in_folio(folio, pos);
@@ -5571,8 +5582,7 @@ static int prepare_large_folio_atomic_write_begin(struct inode *inode,
 		size_t off = f2fs_folio_byte_offset(sbi, folio, index);
 
 		err = prepare_atomic_write_begin(sbi, inode, index,
-						&blkaddr, &node_changed,
-						retried);
+						&blkaddr, &node_changed);
 		if (err)
 			return err;
 
@@ -5629,7 +5639,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 	struct folio *folio;
 	pgoff_t index = pos >> PAGE_SHIFT;
 	bool need_balance = false;
-	bool retried = false;
 	block_t blkaddr = NULL_ADDR;
 	fgf_t fgp = FGP_LOCK | FGP_WRITE | FGP_CREAT;
 	unsigned int blen;
@@ -5733,13 +5742,13 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 
 	if (f2fs_is_atomic_file(inode) && !f2fs_is_multiblock_folio(sbi, folio)) {
 		err = prepare_atomic_write_begin(sbi, inode, folio->index,
-					&blkaddr, &need_balance, retried);
+					&blkaddr, &need_balance);
 	} else if (!f2fs_is_multiblock_folio(sbi, folio)) {
 		err = prepare_write_begin(sbi, folio, pos, blen,
 					&blkaddr, &need_balance);
 	} else if (f2fs_is_atomic_file(inode)) {
 		err = prepare_large_folio_atomic_write_begin(inode,
-					mapping, folio, pos, len, retried);
+					mapping, folio, pos, len);
 	} else {
 		err = prepare_large_folio_write_begin(inode, folio, pos, blen,
 				false,
@@ -5748,7 +5757,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 	}
 	if (err) {
 		if (err == -EAGAIN) {
-			retried = true;
 			f2fs_folio_put(folio, true);
 			goto repeat;
 		}
@@ -5756,7 +5764,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 	}
 
 	if (f2fs_balance_fs_folio_locked(folio, mapping, need_balance)) {
-		retried = true;
 		f2fs_folio_put(folio, true);
 		goto repeat;
 	}
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
