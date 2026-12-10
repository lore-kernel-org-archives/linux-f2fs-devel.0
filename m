Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AED606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OmquFJGE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mA+Cr+Ny;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WscqQdgA;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdJU4y5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hSflvGotLR0Bgc7r6CnQhQz4RvIFRmq5ZV/fWcawQfk=; b=OmquFJGEZiYR+wAfSztZLdVN/s
	8oXQwzli2e2DG1vI1GrRDr7jJme9yXAJtdR1bgpNVuBmvOSg4BSfM9YG33JijQZA9+aW94vjEXK48
	VyALy2RDYVcEIsF7sFkDj+BA5YYE+8Ed4f5kJhpxT8eELVmqXNXDMiDWQXWwbezqOcEk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZZQ-000000002N9-0MC3;
	Thu, 10 Dec 2026 08:32:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbZZ8-000000002LX-2b9g
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:31:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=; b=mA+Cr+Ny8FZb4L9SGKWe8KrJ+y
 4wVcD6bPr9ZSPBQra5Agf/f145fpwQxeCg6PAHxw8W5ia42NwlAUfzSX6dAbFFaWqKeIBehZDwUiJ
 CzRKZulU7acXbiKvFefPx/1isLQ5uuHpS5t6ZMw7qmfPD+qm62B8eerR0DuNFHFUu7H4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=; b=WscqQdgAWy5cQrAx+QkutgQh7g
 8/sojufs043x/yh3gkqpO8MrGwaWnwiQWblUJImSBPK9kn3jmlNOBEfsbUfARq9ZGYMwZorUbHgly
 PtjCp5ioAhA2oLnae1iB0jKAwsEiuMx/JtJ/uO4QsyfW0sppj0AarajFEIjRfWB1zC3E=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbZZ4-000000006IP-06nr
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:31:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7673260E12;
 Thu, 10 Dec 2026 08:31:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0858E1F0092B;
 Thu, 10 Dec 2026 08:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796891500;
 bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=bdJU4y5+t++LdFTw8Y3gOgP/fhBq5p2lRVv/15J0rzQsQ/oWhGkN3S29g3jA0DMBv
 kvxt8d7hbVpetw6+tfjyA6stnQyUspxm75sHahEa39LyQQmVtQrWLVNYKAr1eaa51P
 +K4tPp0agF5nsqNlZIA20rrM6jmLqXne6HFuTepxY9zjQm8WAOhXzULyRm/kVj1zDQ
 qozqCTVOluoOH2in8tPwxBSQ5aUyQ04LN+QaQJco9+91+RgO+motW/gsfDUr+Kqrx9
 ftxQgUx1r/KUw7JHkISrSUxFMK2ejTFwcdLUp+f5oHlkfZ4d875aOPRa1AC+ZdQevm
 GtbiKpKf99KcA==
To: jaegeuk@kernel.org
Date: Thu, 10 Dec 2026 16:31:30 +0800
Message-ID: <20261210083130.3147508-2-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210083130.3147508-1-chao@kernel.org>
References: <20261210083130.3147508-1-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbZZ4-000000006IP-06nr
Subject: [f2fs-dev] [PATCH v2 2/2] f2fs: make num_compress_pages independent
 of PAGE_SIZE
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
