Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36292606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VkyrTpqk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=krEisxT2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Xk0QYvrT;
	dkim=neutral header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=bQNdu/AN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JUm/KQm83K+BuM6E2wMUMVzLkZGtImbi0vqONlTS72g=; b=VkyrTpqklHDiJX1ohu2tpsjTVj
	thvHU3IJE8HHqRiCDR/hfibAVrLpj3G1txK/3lWsupA06GpYr5+5DRxP1/bnuho3hxrS2aWncAXdy
	JpoZg4iVocYY3N05+nrEOAFNBOdpfsydNkRM24+l4D3s0qMbN3mX5Ayh+ZerjWRJBukg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaSy1-000000005IS-2UJe;
	Mon, 07 Dec 2026 07:16:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <Zhiguo.Niu@unisoc.com>) id 1xaSxz-000000005IJ-47cj
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 07:16:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/jJDnq4wqRC7CUB0lb5eqY+3sdlda0lwLnxUDWIu84k=; b=krEisxT2hNn5Jf5FukSKPQxIhd
 UxNk/PcVQ6T8GxkkqzE5FbodbysWSSsYy6z+gg2Nb40890seDRwZjZaZS+arc4xR63qt2LkLEaTJJ
 dbaioXwgf6Aw+C1wIh8fnavNXagOIh68iOdcGr5nUkTuZf7f4mCpLRLo/MhImh2OA7nQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/jJDnq4wqRC7CUB0lb5eqY+3sdlda0lwLnxUDWIu84k=; b=Xk0QYvrTil+XiJvIVDwvTme1cn
 mxb0p/Mhr8pQGCcas6xBNImhoZYOlGMUgUlgoBjswff3x1/jmAl6aSQ644tQnWaYzukahD4SNbAbu
 2JaYZMXjwXPeMoEZ7GNhS1mMGpyscALbhB+4xLXruREoPWeKuqxj66/OQZvfgD758twI=;
Received: from mx1.unisoc.com ([222.66.158.135] helo=SHSQR01.spreadtrum.com)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaSxx-00000000178-3ZzA
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 07:16:55 +0000
Received: from SHSQR01.spreadtrum.com (localhost [127.0.0.2] (may be forged))
 by SHSQR01.spreadtrum.com with ESMTP id 6B76gnlt009520
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 7 Dec 2026 14:42:49 +0800 (+08)
 (envelope-from Zhiguo.Niu@unisoc.com)
Received: from dlp.unisoc.com ([10.29.3.83])
 by SHSQR01.spreadtrum.com with ESMTPS id 6B76g6tT002761
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Mon, 7 Dec 2026 14:42:07 +0800 (+08)
 (envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
 by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jjXZM3Vcbz1VVX;
 Mon,  7 Dec 2026 14:41:47 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Mon, 7 Dec 2026 14:42:06 +0800
To: <jaegeuk@kernel.org>, <chao@kernel.org>
Date: Mon, 7 Dec 2026 14:41:41 +0800
Message-ID: <20261207064142.1590339-2-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207064142.1590339-1-zhiguo.niu@unisoc.com>
References: <20261207064142.1590339-1-zhiguo.niu@unisoc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: SHCAS01.spreadtrum.com (10.0.1.201) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL: SHSQR01.spreadtrum.com 6B76g6tT002761
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
 s=default; t=1796625748;
 bh=/jJDnq4wqRC7CUB0lb5eqY+3sdlda0lwLnxUDWIu84k=;
 h=From:To:CC:Subject:Date:In-Reply-To:References;
 b=bQNdu/ANrM7qEy7qxJct/TYtF0f8duY6eM6JRxr912fwPeA9FmD1djh98iWJaqa7/
 gVcDeXEOgRQnyRpef+tyWaJuCWJzzg4EKGRMyFNYKYoxjH7kSZJv+nByaNR6ZfsUbW
 QwjL8LUqVFt61bEJjXERxGOzPRXefrFk/Q5epzk+6IblxWnniZp8o+Kp1dRknhfEuR
 pfwjLoEBywa9LJBEKDw07KqAQBM37+vluYFqwmC9EVb/2Svt0htc+sQtfUNr76zpE6
 U1GMhqIAuAhKqfTB0K6d9oXkXsu1Bgxk4AuTX9xEzafOOLLbzHGQ7k8zINn0QLpGud
 U3NUSk6xLAiSw==
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaSxx-00000000178-3ZzA
Subject: [f2fs-dev] [PATCH 2/3] f2fs: fix atomic block accounting on write
 retry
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

A short copy on a non-uptodate large folio makes f2fs_write_end()
return zero copied bytes. generic_perform_write() then calls
f2fs_write_begin() again for the same append position. Since retried is
a local variable, the new call resets it to false, so the append fast
path skips the COW lookup and accounts the existing reservation again.

The simplified failing flow is:

generic_perform_write()
  f2fs_write_begin()
    prepare_atomic_write_begin(retried=false)
      __reserve_data_block()
      inc_atomic_write_cnt()          /* first reservation */
  copy_folio_from_iter_atomic()       /* short copy */
  f2fs_write_end(copied=0)
  f2fs_write_begin()                  /* retried=false again */
    prepare_atomic_write_begin(retried=false)
      __reserve_data_block()          /* existing NEW_ADDR */
      inc_atomic_write_cnt()          /* counted twice */

The COW block is reserved only once, but atomic_write_cnt and
current_atomic_write are incremented twice, inflating the committed or
revoked atomic block statistics later.

Always look up the COW inode before reserving and accounting an atomic
block. An existing NEW_ADDR now sets cow_has_reserved_block for both
internal retries and retries from generic_perform_write(). Remove the
retried variable, which is no longer needed.

Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Fixes: 8ac2add73d76 ("f2fs: support atomic file large folios buffered write")
Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
---
 fs/f2fs/data.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index aecedd3a4298..8f3c39a342e0 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5341,8 +5341,7 @@ static int __reserve_data_block(struct inode *inode, pgoff_t index,
 
 static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
 			struct inode *inode, pgoff_t index,
-			block_t *blk_addr, bool *node_changed,
-			bool check_reserved)
+			block_t *blk_addr, bool *node_changed)
 {
 	struct inode *cow_inode = F2FS_I(inode)->cow_inode;
 	int err = 0;
@@ -5350,14 +5349,6 @@ static int prepare_atomic_write_begin(struct f2fs_sb_info *sbi,
 	bool cow_has_reserved_block = false;
 	bool append = F2FS_BLK_TO_BYTES(sbi, index) >= i_size_read(inode);
 
-	/*
-	 * On the first attempt, an append write can skip the COW lookup and
-	 * reserve directly.  On retry, check the COW block first so the same
-	 * block is not reserved and accounted twice.
-	 */
-	if (append && !check_reserved)
-		goto reserve_block;
-
 	/* Look for the block in COW inode first */
 	err = __find_data_block(cow_inode, index, blk_addr);
 	if (err)
@@ -5545,7 +5536,7 @@ static int prepare_large_folio_write_begin(struct inode *inode,
 
 static int prepare_large_folio_atomic_write_begin(struct inode *inode,
 		struct address_space *mapping, struct folio *folio, loff_t pos,
-		unsigned int len, bool retried)
+		unsigned int len)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	size_t ori_off = offset_in_folio(folio, pos);
@@ -5571,8 +5562,7 @@ static int prepare_large_folio_atomic_write_begin(struct inode *inode,
 		size_t off = f2fs_folio_byte_offset(sbi, folio, index);
 
 		err = prepare_atomic_write_begin(sbi, inode, index,
-						&blkaddr, &node_changed,
-						retried);
+						&blkaddr, &node_changed);
 		if (err)
 			return err;
 
@@ -5629,7 +5619,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 	struct folio *folio;
 	pgoff_t index = pos >> PAGE_SHIFT;
 	bool need_balance = false;
-	bool retried = false;
 	block_t blkaddr = NULL_ADDR;
 	fgf_t fgp = FGP_LOCK | FGP_WRITE | FGP_CREAT;
 	unsigned int blen;
@@ -5733,13 +5722,13 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 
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
@@ -5748,7 +5737,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
 	}
 	if (err) {
 		if (err == -EAGAIN) {
-			retried = true;
 			f2fs_folio_put(folio, true);
 			goto repeat;
 		}
@@ -5756,7 +5744,6 @@ static int f2fs_write_begin(const struct kiocb *iocb,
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
