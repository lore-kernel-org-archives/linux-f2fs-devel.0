Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D996606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RCa3HQjZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cYlQhSwp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l5BqIT7W;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RfvYKoov
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nX4GAf+x7ysJBgypB6gSre8PBNQKnt48D4u9qTOFM+0=; b=RCa3HQjZGP1f+Njm0rJL6BOIGN
	Lmat7CV+gmkbhRBRie/+QKY/aPR24DujZaRbMEeiWHzEjdtVqMqqYg8H/SCI3L4uSCc6aZ7jHQoBq
	xsh+uSyIVGWp4hcnH552e4hzI7pWQKFK3lEuSHQ154ZEZag7iklsyx6gECPBXgeEN3fg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xg0qP-000000001V3-3cmJ;
	Tue, 22 Dec 2026 14:28:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <36IgqawwKAAUouwzxfpt1xpnlttlqj.htr@flex--jprusakowski.bounces.google.com>)
 id 1xg0qO-000000001Uq-3Cjd
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 14:28:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 Mime-Version:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L84k9ipNo3x8P5Ua16pP/IuESv7LuZBwcBKRziADNoM=; b=cYlQhSwpPdyen1wbBSx8cndFkJ
 gpH8o/HfX3HnvHvvRTNzmznJX33Oru3CWo//MVKSHHJuSLRhfDAUaaxsw1X16x9kMUezUrF0nnj3G
 9dW5ciM+oVkALPriEF6Db6Blw/B1cOzxxrAw2R6PqS8LrYSpCN0CAVHSIpgIUfxzNw0w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L84k9ipNo3x8P5Ua16pP/IuESv7LuZBwcBKRziADNoM=; b=l5BqIT7W6CXXnwWJlxEBwQQtYC
 cFww04DyCLskQGxjbEESwDbeZ0l6DFQGs5yK0gr3htOcfnLzJ4GVOdvrRfXfrO6yvngTcLqyOQ/3B
 m0dmnXbBznPVaY5i872V9ElSBnqSMnjgFGlW3W/uxDMAuttTPg3sxk0yIkIfTyew0fCk=;
Received: from mail-ej1-f69.google.com ([209.85.218.69])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg0qN-000000003IP-1E3j
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 14:28:00 +0000
Received: by mail-ej1-f69.google.com with SMTP id
 a640c23a62f3a-c59a227f946so74712366b.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 06:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797949673; x=1798554473;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L84k9ipNo3x8P5Ua16pP/IuESv7LuZBwcBKRziADNoM=;
 b=RfvYKoovLda851Oj1HyCn6THM9lpQwbMxYcIwThImLiE268bRAQdqM0pNbNWAHEwSf
 j577Wq/XOY5WzzF2WJw3kCiCHk3mu2NJfgvPa+jmBN8rcvzHGXZNR4LAVIFDiKBzGGiX
 thJtH1NwSjq+VxZebuamO9Ub4iiZcY8smfIXzjSiraadtiZX8cVoS8r7sHn9NyYZDc5l
 8Yf5KB3n47GZxlC+U3oAjpIM2OAQTKMMjMTvCVI6MqbqltIKeYyEm010jTpY88Zy8Wpd
 QjjZ6KV0dukO0r5EBD7HetewfG5c/6L9I6R34rHeqEFiUW8g4iIuK+bsTXmvfjjMOWBb
 wIDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949673; x=1798554473;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L84k9ipNo3x8P5Ua16pP/IuESv7LuZBwcBKRziADNoM=;
 b=LYA0c+C6aQFlR+CIZioeDN2B7fyBXH3pBIzF6ypqea9fZbkCNFduRNFCJo8jGkur/u
 1NzW/sDlRuz0/P72T/lyelUU75vNvD+/bKAZmoGrpeGzsA14ot0hKb9ABHd4eaiRUlUR
 LU3RlulRUvfSfEbU6XeUzdb7dP4uGFb6LBBaXciUrt5Amaek6eFihmWXJfYdT9F8dR9B
 ow9+QXuqgIrGC51rS1++qnDin3OROVT8sF0oppErAhlL6dWy24AeiSL/auGvHPZJ+aBw
 1d0n9MgnTyuXuHLNCvHQT3Se3sqsIWVjRPT3lEeaDk4BQd9x5lnQTlSLa+gy1NLwujyu
 47xw==
X-Gm-Message-State: AB4q+uHcOR2aQmftA8WKzequs+Dj92qN70nvbDZGWVkS7L52XZ04ovhT
 Ou5r6qfnsbpFP+EF4xjRUv3SkMyNn1YStk2BQRT9/8WW1ChFG2C1Zo8vXkuF7Zz2Sn5vbblsss/
 4gA5mRK4tOY9t40RyIlMknWybe1OynyGoiyeo0WCeatpOubRq/rzpUrjujN9TXKE4AajbGfWvzQ
 oETA3Bb4Gci9yTYimUP8RXcmtJL5dGOla9Q8RTjkoi2NLIrmU7oxYt7YP/vq0YBVGTN4PE8w3yy
 mP30KY3IO6HDmm5hA==
X-Received: from ejbbk14.prod.google.com ([2002:a17:906:b0ce:b0:c56:a888:fc3])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:6620:b0:c59:a485:b511 with SMTP id
 a640c23a62f3a-c59ea957610mr156699666b.49.1797949672402; 
 Tue, 22 Dec 2026 06:27:52 -0800 (PST)
Date: Tue, 22 Dec 2026 14:27:24 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222142725.1771321-1-jprusakowski@google.com>
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xg0qN-000000003IP-1E3j
Subject: [f2fs-dev] [PATCH] f2fs: atomic: reject O_DIRECT before buffered
 fallback
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: jaegeuk@kernel.org, daehojeong@google.com, linux-kernel@vger.kernel.org,
 kaleshsingh@google.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit b2c160f4f3cf ("f2fs: atomic: fix to forbid dio in atomic_file")
intended to reject direct I/O on atomic files with -EOPNOTSUPP, because
atomic writes rely on buffered writes redirected to the COW inode.

However, f2fs_file_read_iter() only checks f2fs_is_atomic_file() inside
f2fs_dio_read_iter(), and f2fs_file_write_iter() only checks it when
f2fs_should_use_dio() returns true. When an IOCB_DIRECT request is
aligned to the device logical block size but not to the filesystem
block size (for example, 4 KiB-aligned O_DIRECT on a 16 KiB block-size
filesystem) or when f2fs_force_buffered_io() applies,
f2fs_should_use_dio() returns false and the I/O silently falls back to
buffered I/O instead of returning -EOPNOTSUPP.

Reject (iocb->ki_flags & IOCB_DIRECT) && f2fs_is_atomic_file(inode)
before f2fs_should_use_dio() in both f2fs_file_read_iter() and
f2fs_file_write_iter(), preserving zero-length I/O behavior (returning
0) and keeping the i_gc_rwsem[READ]-protected check in
f2fs_dio_read_iter() for concurrent F2FS_IOC_START_ATOMIC_WRITE races.

Fixes: b2c160f4f3cf ("f2fs: atomic: fix to forbid dio in atomic_file")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/file.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..517739fabf68 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5722,6 +5722,10 @@ static ssize_t f2fs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (!f2fs_is_compress_backend_ready(inode))
 		return -EOPNOTSUPP;
 
+	/* dio is not compatible w/ atomic file */
+	if ((iocb->ki_flags & IOCB_DIRECT) && f2fs_is_atomic_file(inode))
+		return iov_iter_count(to) ? -EOPNOTSUPP : 0;
+
 	if (trace_f2fs_dataread_start_enabled())
 		f2fs_trace_rw_file_path(iocb->ki_filp, iocb->ki_pos,
 					iov_iter_count(to), READ);
@@ -6155,15 +6159,15 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	bufio_start_pos = iocb->ki_pos;
 
-	/* Determine whether we will do a direct write or a buffered write. */
-	dio = f2fs_should_use_dio(inode, iocb, from);
-
 	/* dio is not compatible w/ atomic write */
-	if (dio && f2fs_is_atomic_file(inode)) {
+	if ((iocb->ki_flags & IOCB_DIRECT) && f2fs_is_atomic_file(inode)) {
 		ret = -EOPNOTSUPP;
 		goto out_unlock;
 	}
 
+	/* Determine whether we will do a direct write or a buffered write. */
+	dio = f2fs_should_use_dio(inode, iocb, from);
+
 	/* Possibly preallocate the blocks for the write. */
 	target_size = iocb->ki_pos + iov_iter_count(from);
 	preallocated = f2fs_preallocate_blocks(iocb, from, dio);
-- 
2.98.0.rc2.307.g244b56dba8-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
