Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AFF606A691
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M1BAGzlM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JRmiQ2bm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c8FtUxEc;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed0toVMZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fzo/MS5soRJ8gmF85f/Jk2qLeJcoVedHyYarl9ZKbcI=; b=M1BAGzlMttWnKufEt6P2SzNpw0
	3eKLkwZH4jmGbxziPbzQxyWxm0K4WUk7cx+PmWcwpXV3KfpevVEU8G2qyRiIDQLy7DB7VodEwlPOP
	f+FJ1VmU+ndMGqlssg/wQ8i+1uHTlY3ALA2aEbftG5dpZoFcIOO2HQGxEvm6Iin9vEJs=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcABx-000000003q8-08xf;
	Fri, 11 Dec 2026 23:38:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcABb-000000003oR-3hsb
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PJJKaE6iYB0R6EQ3+Ik+wHtXNFEGdfngbGbUlF1hQXk=; b=JRmiQ2bmtRUItzPnmQcRT00ADz
 IGWEeDlvgI+1QNpElk9cd1zwEm1yN9HpY703jhJSzbfxEejplxao3mJw6LlUodLHvs2uDof/T27Vw
 1HylcxW5phxOhdM8n2rx+3+D2l5BCKLnqFjngSFGhT4KkIq5gC/0nVPPV+HiAmB+TxSQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PJJKaE6iYB0R6EQ3+Ik+wHtXNFEGdfngbGbUlF1hQXk=; b=c8FtUxEcKVaLq7CulzIhU7tcxy
 WrW41phaeFNVW0AnxAYFfZEgMY93JRqDQoz9r0lSTG6wLUOJWZiIA80syqqQIe6c1/Ph++InDbmHL
 dkhH13JyoGKi09KknJ3aLNu+skevH2G/wH+xKrPZ9zbPHLzmEa+zdgjon/ArRpmPEwKw=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcABZ-000000005Vu-0eRi
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D7A0442B1C;
 Fri, 11 Dec 2026 23:37:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00DE31F01569;
 Fri, 11 Dec 2026 23:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032271;
 bh=PJJKaE6iYB0R6EQ3+Ik+wHtXNFEGdfngbGbUlF1hQXk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Ed0toVMZRsotRNcg3DmTNEqAkj+MCMFSafJHh7HsraLll1Tfm5HRHILvK6pcik+ur
 5/R1YogoXgqzVzxZJo5N/Ztrfzgr0Dx39usi1r3ZEZJU6GRfUsfGlFsEiBGwyW9LKK
 X4SYzhMxVnE4jbCbzC74n59zjdFbqEbEFyCORgKvwpaX3rpPgVMBG7r05fop3KanM+
 r/MMlzTJj576au1aZNlV7q67uxdNCGXFVW5PmAmKMuaKXiTgWU9ZK/TKcI3NL7DkF2
 2fjVK0rfAKWlzX/RpZn2j4qY/GdVSRbu+JzR0FLgUXKNlMMf58bBtZaixQN1MUjUCk
 BhE95WL3XOCNw==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:16 +0100
Message-ID: <20261211233232.76047-11-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcABZ-000000005Vu-0eRi
Subject: [f2fs-dev] [PATCH v22 10/26] fsverity: hold shared invalidate_lock
 over metadata reading
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: david@fromorbit.com, Christian Brauner <brauner@kernel.org>,
 Andrey Albershteyn <aalbersh@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reading of fsverity metadata, such as fsverity descriptor and
ioctls, should be done under invalidate lock held. The
read_cache_folio() expects mapping->invalidate_lock to be held. Even
though, fsverity inodes are read-only and should not be changed, future
integration with XFS will have repair features which could strip
fsverity metadata. This will require truncating the page cache under
invalidate lock.

Let's hold the lock to serialize it with other inode users.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/verity/pagecache.c     | 16 +++++++++++-----
 fs/verity/read_metadata.c |  2 ++
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/fs/verity/pagecache.c b/fs/verity/pagecache.c
index 85dac3840194..ed42562f984a 100644
--- a/fs/verity/pagecache.c
+++ b/fs/verity/pagecache.c
@@ -92,14 +92,19 @@ EXPORT_SYMBOL_GPL(fsverity_fill_zerohash);
 int fsverity_pagecache_read(struct inode *inode, void *buf, size_t count,
 			  loff_t pos)
 {
+	struct address_space *mapping = inode->i_mapping;
+	int err = 0;
+
+	filemap_invalidate_lock_shared(mapping);
 	while (count) {
 		struct folio *folio;
 		size_t n;
 
-		folio = read_mapping_folio(inode->i_mapping, pos >> PAGE_SHIFT,
-					 NULL);
-		if (IS_ERR(folio))
-			return PTR_ERR(folio);
+		folio = read_mapping_folio(mapping, pos >> PAGE_SHIFT, NULL);
+		if (IS_ERR(folio)) {
+			err = PTR_ERR(folio);
+			break;
+		}
 
 		n = memcpy_from_file_folio(buf, folio, pos, count);
 		folio_put(folio);
@@ -108,6 +113,7 @@ int fsverity_pagecache_read(struct inode *inode, void *buf, size_t count,
 		pos += n;
 		count -= n;
 	}
-	return 0;
+	filemap_invalidate_unlock_shared(mapping);
+	return err;
 }
 EXPORT_SYMBOL_GPL(fsverity_pagecache_read);
diff --git a/fs/verity/read_metadata.c b/fs/verity/read_metadata.c
index 6694149f7b46..dbae8bf88854 100644
--- a/fs/verity/read_metadata.c
+++ b/fs/verity/read_metadata.c
@@ -54,7 +54,9 @@ static int fsverity_read_merkle_tree(struct inode *inode,
 		struct page *page;
 		const void *virt;
 
+		filemap_invalidate_lock_shared(inode->i_mapping);
 		page = vops->read_merkle_tree_page(inode, index);
+		filemap_invalidate_unlock_shared(inode->i_mapping);
 		if (IS_ERR(page)) {
 			err = PTR_ERR(page);
 			fsverity_err(inode,
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
