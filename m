Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D058606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=daQ/tIaN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kv9nbcEY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mQG7N3Fh;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBaQEPBk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4ay5Nlp3ihQg70scWUpPMw5jAaH1YWzjLSisYiqjvZI=; b=daQ/tIaNGM0r5ciGTY5qlS/+sR
	ru8asGQkjeFVTyCKWA1b2dqG+bu1b8e2YBa3ePcvhtip+H82TcUeia2j1vanELqJ2w2+I5jndzYfz
	0xYhIHURrn6S8at1Htfq5p1f2kpfUdnG+Y45B+hEIrsR03B201SfGN2wWg+OxwKqcTec=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbULw-000000008Rp-2tKt;
	Thu, 10 Dec 2026 02:57:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbULU-000000008RU-2Ga1
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 02:57:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KlwP58Me0vOVi05Sewhj0nPpBzhFOYr9XmCvVDbmaEo=; b=kv9nbcEYhDaefCV9TuqK111wF9
 amYdwflh10Xf8zbfvgNYIoWLQIWPbMtLWUKEn1FobKE9V7onrTxmSkbLidChcTb5s5Ck+8ZO1EOQr
 pyDftQALa/RoMUVuAz58ORkfsUhv1H1ghFR+lU7Z5oYJRVlFYbmcLluq9847yGl0Yiv0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KlwP58Me0vOVi05Sewhj0nPpBzhFOYr9XmCvVDbmaEo=; b=mQG7N3FhsysWtClewnULG7wSNp
 Z9OgAuxTxYXxD8UmePL7QodCaGly8JtAUstaG1Kir3gc1IyakFHfyUw+zMYu6NElwKRl8h0IcSJdU
 sY0mo4ipjDtm7QTOKBo48HIA3qB9Dhzaf2x42aMvTe0xomWGMsxTnB86/BlQtnW507nU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbULU-000000005qO-0mLD
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 02:57:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D4D5A44132
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 02:57:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C541F00A04;
 Thu, 10 Dec 2026 02:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796871438;
 bh=KlwP58Me0vOVi05Sewhj0nPpBzhFOYr9XmCvVDbmaEo=;
 h=From:To:Cc:Subject:Date;
 b=iBaQEPBkwkNrRTSLqf1n6WgGgalqENFUSCOCUvHWQpIL/NgaYiDZl6O/HDnlCYqhb
 pgbxH6ZbShk/juRlWCKxFJ5k5FX5rY+8ANlza9CpwcR/CSqXEj71dpD8JbaBblMUkt
 2qBdiCAbVmqVi9DsulKgk1Oivdzb/KnNTcIj+lLnJolowkbSFbQn5ydI5z5DiFcAG/
 AfOdu79ymcQg3sIholfht7S1c5YmOyghuoxA7QMC6oSI4PqPuOfyryLhi4Gve2rfxO
 bHHU3qrGG+i1fQcCFuXoqteqV7H2ARvQ8bj5Q6gZGYNXiYTIT8CUvjTK0iiOwk2qP9
 t9shd97BeQm3w==
To: jaegeuk@kernel.org
Date: Thu, 10 Dec 2026 10:57:11 +0800
Message-ID: <20261210025711.2901842-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbULU-000000005qO-0mLD
Subject: [f2fs-dev] [PATCH] f2fs: drop obsolete f2fs_compress_aops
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

Commit 6a78d0488116 ("f2fs: cache: use compress cache") has dropped
f2fs_compress_aops definition, let's remove obsolete declaration.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/inode.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/fs/f2fs/inode.c b/fs/f2fs/inode.c
index e69e76fc4db6..ec34da863202 100644
--- a/fs/f2fs/inode.c
+++ b/fs/f2fs/inode.c
@@ -21,10 +21,6 @@
 
 #include <trace/events/f2fs.h>
 
-#ifdef CONFIG_F2FS_FS_COMPRESSION
-extern const struct address_space_operations f2fs_compress_aops;
-#endif
-
 #define NUM_PREALLOC_EVICT_INODE_WORK 8
 
 static struct kmem_cache *evict_inode_work_cache;
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
