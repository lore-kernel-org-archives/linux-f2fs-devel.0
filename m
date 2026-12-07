Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF38606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EuWE+6JW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SqK24JBv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PuV8sFo9;
	dkim=neutral header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=vgKhvHpg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jKoXLoF87xyCBKSs6i7oSBVHRPguxGUxsmeV0kgNrD8=; b=EuWE+6JWcuItULSfrd0u4Bqv+N
	QUxf5y2YXvf9nTk/cakW7b/uvk3exHENGE9MSnN6XUzgEZaPCO7aS6+SoogJrqDPsFeUSamXp370t
	J75U8kXY6k4NeeWLxbFbPiAJ+QAkSC0p8Z8cDa1CvWVw8RhZ4HhgRrpr+jqlyOYE9SwA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaSye-000000007wX-1kr8;
	Mon, 07 Dec 2026 07:17:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <Zhiguo.Niu@unisoc.com>) id 1xaSyH-000000007w1-0IE5
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 07:17:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=88HjqV2Q3jFcssJ/UXOzSFOwKyT9RcG60cr6PQnxaKI=; b=SqK24JBvNNwE94sLNRdrUzDB6/
 P4NAqbu4SS5EwM5DAUuikX7elUipNjNePhZZAmHaeCHdcNOmzCZTEldL9EyfUY4Qsn5Brd4zO0LJY
 nPEonoqbUT0Kp7CvmPkOYvmQN7yqFb63ab3xD5HG+ylFP7F3O7l51xi2sktxKHYctmug=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=88HjqV2Q3jFcssJ/UXOzSFOwKyT9RcG60cr6PQnxaKI=; b=PuV8sFo9xLayns0qj/FiPaoAj2
 c2PDs86SQ/ea8uwBreLHSwwtgnnGSekRO8xDvQqK0WFDpShW4T7v51gbCXuti8IDeJ3Rb9z2w08vn
 GvDNQLqn4rPo1kcmhdtMsjrNkKZLWTMm18GBf1JyEPoOg1NqJ2yZfy7NSch1ThNOWlCo=;
Received: from mx1.unisoc.com ([222.66.158.135] helo=SHSQR01.spreadtrum.com)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaSyF-0000000017S-13LY
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 07:17:13 +0000
Received: from SHSQR01.spreadtrum.com (localhost [127.0.0.2] (may be forged))
 by SHSQR01.spreadtrum.com with ESMTP id 6B76h13c011469
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 7 Dec 2026 14:43:01 +0800 (+08)
 (envelope-from Zhiguo.Niu@unisoc.com)
Received: from dlp.unisoc.com ([10.29.3.83])
 by SHSQR01.spreadtrum.com with ESMTPS id 6B76gBFU003789
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Mon, 7 Dec 2026 14:42:11 +0800 (+08)
 (envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
 by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jjXZR6wsGz1VVh;
 Mon,  7 Dec 2026 14:41:51 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Mon, 7 Dec 2026 14:42:10 +0800
To: <jaegeuk@kernel.org>, <chao@kernel.org>
Date: Mon, 7 Dec 2026 14:41:42 +0800
Message-ID: <20261207064142.1590339-3-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207064142.1590339-1-zhiguo.niu@unisoc.com>
References: <20261207064142.1590339-1-zhiguo.niu@unisoc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: SHCAS01.spreadtrum.com (10.0.1.201) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL: SHSQR01.spreadtrum.com 6B76gBFU003789
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
 s=default; t=1796625756;
 bh=88HjqV2Q3jFcssJ/UXOzSFOwKyT9RcG60cr6PQnxaKI=;
 h=From:To:CC:Subject:Date:In-Reply-To:References;
 b=vgKhvHpgpNouNnlRiY7upUYS5qRjtSX8U77eWlzFfWWWwvAx+HiNxyXGvIzPzfnhQ
 rTHZDgfLD1eFpncaxcf0eBMrfJLT7TFeS/AALkCxMCrZdOK+mq5IVT3poK0UiwY0ie
 2rOVu/j8auT0AgMDrLH+N1hmj3HTY1+Xvs/nsG9uPkGweheufR5IZkBkSBcaYJg/BV
 N32jweZ4LTSGXty2+EHKkOU/o/FnzBz2eEAUCLFdRaIHgUlxZeWgMYG0przWML8kuN
 lkNkrxEh4J+sE5zg7xIkNGVyeOcB6vT6FH/8RZqsXV7s5YXNfIx8PZGXu86tWtWszy
 FuvUAWDVbOfXQ==
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaSyF-0000000017S-13LY
Subject: [f2fs-dev] [PATCH 3/3] f2fs: simplify f2fs_invalidate_folio()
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
 fs/f2fs/data.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 8f3c39a342e0..14822d560424 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5883,8 +5883,7 @@ void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length)
 	struct inode *inode = folio->mapping->host;
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 
-	if (inode->i_ino >= F2FS_ROOT_INO(sbi) &&
-				(offset || length != folio_size(folio))) {
+	if (offset || length != folio_size(folio)) {
 		size_t clear_start = round_up(offset, F2FS_BLKSIZE(sbi));
 		size_t clear_end = round_down(offset + length, F2FS_BLKSIZE(sbi));
 		size_t clear_length;
@@ -5927,9 +5926,6 @@ void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length)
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
