Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6E8606A32E
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YK84VXJ5;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fdO/sOEE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RuuZyD0D;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUaWX+ut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hSflvGotLR0Bgc7r6CnQhQz4RvIFRmq5ZV/fWcawQfk=; b=YK84VXJ53jUtAIzlRvcjlFqMly
	Qs3SXYnrmtCPLDnE8itfMBeQmmYUAaCYfm/v5D7FdLu7iF0utrWLfohHCLTtb1izbPMWo38F/CBNu
	PfNyZeHQlu7Peb7bxxNTW7gIM37vPPFQakQNqnTjGK97RU5KVg5BohTBf+iVK0vyhPbc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbUyu-000000003UI-3hfM;
	Thu, 10 Dec 2026 03:38:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbUyi-000000003Sy-0njw
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 03:37:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=; b=fdO/sOEEgdoHPCbE4p20MKzSW9
 OgLpCm8Bv1HfzpleEg5Y1Nn6yYYCLyGCmGinbOt64tPFhrqBbD2pwHxN9kCadoG7uPZjrv+KJcMwG
 S8xzjcvVjZdC8xKg3AkIaFALwJJled3dOxplvA4SgsrTeMAxcOV7i9iyzpETipQ8gbAM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=; b=RuuZyD0D2xCmJYnC0g7jEzwfZZ
 y/PKjnFjnPC8BHqBQvJaw385BR9/62+J44sNqDfFZp6mo4iE/aV+FpAQAUDBlBSn5YHjcdAEU6DC2
 e/iQWH4HUTQL+f00m6aXUre7+0R7wEsiwx1LQoJmknMrlJDYgJlTsBpRKye5jMSQ4fAE=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbUyg-00000000790-3Eti
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 03:37:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 20ADC60D4C;
 Thu, 10 Dec 2026 03:37:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4BAA1F0092B;
 Thu, 10 Dec 2026 03:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796873868;
 bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=;
 h=From:To:Cc:Subject:Date;
 b=EUaWX+utljTnTuU9T2+424HhvZHUsUWmzW1w0Cux4q9bCkgguT6qT/RfvRHQNzpJI
 YQg9Sg9lxbtDJ/BYEZRXoIPZbAW+CE76XLinjJBd/iSDfefY3HllrnQZ4U3VX7v4G+
 yPn0VqnSwTuNkT/LsCK8e/SiVDat5ixZu5/f4GddfUicXbZx5JAziSxFr6wzrLsvIa
 NeJqScUqhz6xmInZvghuXc0l1tMLW0rhReRVBpFoba0zx/XLJ0Zc+34MnuouX7DrXt
 tna7t68OmbCW/XKDb9gblp6AmSLwkagkBUagrrIQk2MrYojMD5tmMQCKAmfvb81hKV
 J8CTGGi/nYitA==
To: jaegeuk@kernel.org
Date: Thu, 10 Dec 2026 11:37:41 +0800
Message-ID: <20261210033741.2932904-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbUyg-00000000790-3Eti
Subject: [f2fs-dev] [PATCH] f2fs: make num_compress_pages independent of
 PAGE_SIZE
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
Cc: Joshua Liu <josliu@google.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

num_compress_pages counts pages, so the same value preallocates 4x more
memory on a 16KB page kernel than on a 4KB one. Android devices can
switch between both kernels at runtime with the same kernel cmdline,
so the value tuned for 4KB pages wastes memory on 16KB pages.

Let's make num_compress_pages count 4KB units instead. Nothing changes
on 4KB page kernels.

Reported-by: Joshua Liu <josliu@google.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
 Documentation/filesystems/f2fs.rst |  2 +-
 fs/f2fs/compress.c                 | 10 +++++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
index 08cafd6d558a..9e296f187369 100644
--- a/Documentation/filesystems/f2fs.rst
+++ b/Documentation/filesystems/f2fs.rst
@@ -469,7 +469,7 @@ max_write_bio_folio_cnt	 Maximum number of pagecache folios in a write bio whose
 max_write_bio_entry_cnt	 Same as max_write_bio_folio_cnt, but for write bios of
 			 cached metadata blocks.
 			 Default: UINT_MAX, i.e. disabled.
-num_compress_pages	 Number of pages preallocated in the mempool for the
+num_compress_pages	 Number of 4KB pages preallocated in the mempool for the
 			 intermediate pages of compression and decompression, i.e.
 			 the compressed pages of a cluster being written back, and
 			 the temporary pages of a cluster being read. Only available
diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index b8001953be15..84cd5c686d5c 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -577,14 +577,18 @@ bool f2fs_is_compress_level_valid(int alg, int lvl)
 }
 
 static mempool_t *compress_page_pool;
-static int num_compress_pages = 512;
+/* in units of 4KB, so the mempool size doesn't depend on PAGE_SIZE */
+static unsigned int num_compress_pages = 512;
 module_param(num_compress_pages, uint, 0444);
 MODULE_PARM_DESC(num_compress_pages,
-		"Number of intermediate compress pages to preallocate");
+		"Number of 4KB intermediate compress pages to preallocate");
 
 int __init f2fs_init_compress_mempool(void)
 {
-	compress_page_pool = mempool_create_page_pool(num_compress_pages, 0);
+	unsigned int nr_pages = DIV_ROUND_UP(num_compress_pages,
+					     PAGE_SIZE / SZ_4K);
+
+	compress_page_pool = mempool_create_page_pool(nr_pages, 0);
 	return compress_page_pool ? 0 : -ENOMEM;
 }
 
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
