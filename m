Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F1B606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SKbTJhhp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=c+ihs3xa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Qee+QKci;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTjPcNHi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AEOQIp8sQvR/1/N+BceDxhLUJgx9yqVHT6D6ZbpnPyA=; b=SKbTJhhpaGul8uxS0AeWedytD3
	9rMX8biCKEdoEM9NeO2c8ezF/Gr39LPy9BWxX4+HaZIxpt4ZSWwyKPDTj5EHDOyueMKDGsJYbC/Cg
	Z6OpNfCY8zgF4JtrsS6F+LIGZSl8eqeq3oxBJj8OjwnZTxoGYNryDgyBINx/vdbl9j48=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaWje-0000000057c-0rYT;
	Mon, 07 Dec 2026 11:18:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xaWjc-0000000057V-2vad
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Odf20+oEuykZ/5q5tTUQY0EqdCeca9EXVG8RDNFovE=; b=c+ihs3xa3ISeuRz6kmLHWHIMfc
 qaC+JHu3eypOOg/59CpEt6ROhHpvoUZfpSCOXhTUBhGxnl7xtt4XgNDPHaIVNErM1DEimsBN3UPMQ
 4Kme7ZHJtvzf1WeNt174XrgN1bFpeol2vpfbSGAoFBvD5bwleN7CezL76XOuNNHrqYhk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Odf20+oEuykZ/5q5tTUQY0EqdCeca9EXVG8RDNFovE=; b=Qee+QKciOfFXCAKak2mu7ihZve
 /PFX3yXTLCqqFe1Wqx25WeMRqGfuKbF+RiEG8N2bU3pikwIxDtdvRDxBrGVFjez3eTGwfqH/GWGMB
 CB3ijXsAKDpgjsNphysx5X/p4/4unQOUuY4h37ZMJHiwaocgCg3j03B3Wvg6zBHeENwQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaWjZ-0000000068T-3ue9
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C1F341210
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 11:18:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5091F00A10;
 Mon,  7 Dec 2026 11:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642292;
 bh=0Odf20+oEuykZ/5q5tTUQY0EqdCeca9EXVG8RDNFovE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=MTjPcNHiyb2WG6LgyWpZoK5dyX7mzMbM0hFXavd0eWK92EHW+YdU9U6/EjHPZTVjb
 /+1sxXmNwl/ORqC2g1T5ETkTdd+HWBUffzi2ZCOO3O/2lUTRgkjFtYUFEhwLohodWg
 HQYbpteDRh5ahZDz7FVHAxb3ayoE9g82WoV/eaVy/BCgrkcmbBO0hRCiz6VlCQEk2l
 K/BSlxUlFgig5tMrJ4Ghbd5g/LmFVMgq1VnTDlk0kPkZ94ksNpDVXSwdPdcNlEi61i
 vXZAXQR2bvNcYyL8pN2SBBx5BPERvkYAlxGti24SpFETJ7MsYPBr0qbrlHRrCv6oFG
 I0J5U/bbfesTA==
To: jaegeuk@kernel.org
Date: Mon,  7 Dec 2026 11:18:05 +0000
Message-ID: <20261207111801.3397360-9-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
References: <20261207111801.3397360-6-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaWjZ-0000000068T-3ue9
Subject: [f2fs-dev] [PATCH 4/5] f2fs: fix to avoid blocking in
 f2fs_write_checks() for no-wait IO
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
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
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

For an IOCB_NOWAIT direct write which extends i_size, f2fs_write_checks()
calls f2fs_zero_post_eof_page(), which takes invalidate_lock, and, if
i_size is not block aligned, zeroes the last block and writes it back
synchronously, so it may block on foreground GC, checkpoint, and read
and write IO. Before commit fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page
for all the time"), it returned early if the file had no page cache, and
only wrote the block back w/ fsync_mode=strict, e.g.:

  xfs_io -f -c "pwrite 0 4096" -c "truncate 4080" -c fsync /mnt/f2fs/file
  echo 3 > /proc/sys/vm/drop_caches
  xfs_io -d -c "pwrite -N -V 1 4096 4096" /mnt/f2fs/file
  pwrite: Resource temporarily unavailable

The write returns -EAGAIN, but only after the last block is written
synchronously.

No-wait direct write can only overwrite allocated blocks within i_size,
see f2fs_dio_write_iter(), so let's return -EAGAIN for it before calling
f2fs_zero_post_eof_page() if it extends i_size.

Also call file_modified() after zeroing post-EOF data, so that a failed
write won't update timestamps or remove suid/sgid.

No-wait buffered write is rejected by generic_write_checks() already, as
f2fs doesn't support FOP_BUFFER_WASYNC.

Cc: stable@vger.kernel.org
Fixes: ba8dac350faf ("f2fs: fix to zero post-eof page")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 376576c1d283..4d7e59408308 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5743,15 +5743,24 @@ static ssize_t f2fs_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (count <= 0)
 		return count;
 
-	err = file_modified(file);
-	if (err)
-		return err;
+	/*
+	 * No-wait direct write can't extend i_size, see f2fs_dio_write_iter(),
+	 * so back off before f2fs_zero_post_eof_page(), which may block.
+	 */
+	if ((iocb->ki_flags & IOCB_NOWAIT) &&
+	    iocb->ki_pos + count > i_size_read(inode))
+		return -EAGAIN;
 
 	err = f2fs_zero_post_eof_page(inode,
 		iocb->ki_pos + iov_iter_count(from), true, true);
 	if (err)
 		return err;
-	return count;
+	/*
+	 * Do it after zeroing post-EOF data, so that a failed write won't
+	 * update timestamps or remove suid/sgid.
+	 */
+	err = file_modified(file);
+	return err ? err : count;
 }
 
 /*
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
