Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C956606A325
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gQJJugSE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NxblwY20;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FKFSU4H9;
	dkim=neutral header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=gdo9Kbhf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T7nfYt/+qYxvyfuOU0DiKt5A6cFfI7rvIIcz4DBKO8Y=; b=gQJJugSEUAKD7TzV0Zj2sifmCZ
	K0zQq0uhke9OuGyEvu2EMccASAOSlos9QVbgPB3goLwGYTxdR3r6IOIQvE5AznmGocqUkyqSb4I2g
	BaNs8sfB1nmqeySDZXUYXtfHMsMOrr84u3hyStku3RfpqFzH5gsUq0M27UPkyPRnvL/Q=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbqkg-000000005kO-3WsD;
	Fri, 11 Dec 2026 02:52:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <Zhiguo.Niu@unisoc.com>) id 1xbqke-000000005kG-2qDB
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 02:52:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e5KkBbNkjqehypfNCoZnb2fqPmuKEbdiJk3uJUbtgng=; b=NxblwY20mlVJmwTVBdMhsTLvgH
 94vgSgXtl7ihUHC13cTkPoOqt6qkbo3RqYc/whtucfoAA1v0vCeJinZr2qwsxE+k/jMemVfsWCO8b
 UH1ABDDQ+gZqZBAniV8ycD8e+w5lItQSwfYK2AwAiHLYiFYGc2IuVP6Cn/az3GxHNLjI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e5KkBbNkjqehypfNCoZnb2fqPmuKEbdiJk3uJUbtgng=; b=FKFSU4H973aljRN7I5asJJERgd
 1EcNhbelY7X8W/moGtWhzfMxyB/3KlEUe+W0gLpzZAFvmvZ3zjpawf25FMQP2iDUECbDcL4jSK2Dp
 B+sF2mWICjgaEIGiLYtLeVZN4mGLio0yFQ0NjHFofHht49I23i6c3BUkv4fzQo6r0VLs=;
Received: from mx1.unisoc.com ([222.66.158.135] helo=SHSQR01.spreadtrum.com)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbqkd-000000006Fr-410O
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 02:52:52 +0000
Received: from dlp.unisoc.com ([10.29.3.83])
 by SHSQR01.spreadtrum.com with ESMTPS id 6BB2qJUj034242
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Fri, 11 Dec 2026 10:52:19 +0800 (+08)
 (envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
 by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jlvHC69mKz1VVX;
 Fri, 11 Dec 2026 10:51:51 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Fri, 11 Dec 2026 10:52:18 +0800
To: <jaegeuk@kernel.org>, <chao@kernel.org>
Date: Fri, 11 Dec 2026 10:51:57 +0800
Message-ID: <20261211025157.2630393-3-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: SHCAS03.spreadtrum.com (10.0.1.207) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL: SHSQR01.spreadtrum.com 6BB2qJUj034242
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
 s=default; t=1796957556;
 bh=e5KkBbNkjqehypfNCoZnb2fqPmuKEbdiJk3uJUbtgng=;
 h=From:To:CC:Subject:Date:In-Reply-To:References;
 b=gdo9KbhfNolCNaOPDBdoA/aLzDpnfF1cS9W8KNByKAq50BCtWnCJd/p9Q0yd0MsBr
 ESNcooSz9cRTyPMagZ7g4zBxaiyUgCSe/63PujusHY7kWkSzb5lLYjyQGlYrjTABD1
 Tx3jRwEcUJPqNr/E+xtZS97AAyRkCpojWeZ0RNOxvS97XpxkZQycOF9T7bOceI3ucK
 269N2KbDyRrzpElYfu/rDzELacNDK+dLa/9izLSomnIz9PQulV77MYhr/WeptH6DUx
 e3sA0KZgfFIrODPAPYli4ZJV3czHSsLt71oxwU7od4k8u6qo6W5utfXl2bNBc6gwx3
 0y3NUjR4qWbJw==
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbqkd-000000006Fr-410O
Subject: [f2fs-dev] [PATCH v2 3/3] f2fs: simplify f2fs_invalidate_folio()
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

f2fs_invalidate_folio() used to be shared by the data, meta, node and
compress-cache address spaces. The inode number check at the entry
distinguished data inodes from meta/node inodes, and the
partial-invalidation guard before folio_cancel_dirty()/ffs_detach_free()
kept those address spaces from dropping their folio state when only
parts of a folio were invalidated.

The meta and node page caches have since been replaced by internal
block caches, and the compress cache stopped using this callback when
it switched to the cache implementation. f2fs_dblock_aops is now the
only caller of the callback. Its folios always belong to regular data
inodes, so the inode number check is always true, and a partial
invalidation always returns from the subpage-state branch before
reaching the tail of the function.

Drop both stale checks. No behavior changes for the current callers.

Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

---
v2: no change
---
 fs/f2fs/data.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index d52702efc0eb..bc42e9e1015d 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5903,8 +5903,7 @@ void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length)
 	struct inode *inode = folio->mapping->host;
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 
-	if (inode->i_ino >= F2FS_ROOT_INO(sbi) &&
-				(offset || length != folio_size(folio))) {
+	if (offset || length != folio_size(folio)) {
 		size_t clear_start = round_up(offset, F2FS_BLKSIZE(sbi));
 		size_t clear_end = round_down(offset + length, F2FS_BLKSIZE(sbi));
 		size_t clear_length;
@@ -5947,9 +5946,6 @@ void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length)
 		f2fs_remove_dirty_inode(inode);
 	}
 
-	if (offset || length != folio_size(folio))
-		return;
-
 	folio_cancel_dirty(folio);
 	ffs_detach_free(folio);
 }
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
