Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7EC606A33A
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Dy1/NBV6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AsiQpc5S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eKie/2ta;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcOqvcvr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QzTufPwVMlnGoN+3dBzvpSOgQ730n88yQXtIQ6lg3As=; b=Dy1/NBV6tbyWr5wNZZzADNhOIM
	U9jcEVPjoqzknp5QAw6WLGiDA8LWNE7R7KS0Oo6AkYtzjIdjMzCruZviUa1H0U4qhYeLGUCU3pdZ+
	nfKkgKESqueVxBne3ALs/+TXTjtd9xaaAPqzz4+XKqU7Rby5Ltv0N6jTkOp0sAI5MB/Q=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaWja-000000004xp-12G6;
	Mon, 07 Dec 2026 11:18:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xaWjZ-000000004xi-1koS
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Csj2DHbVBC5+mKQzMj5rXgbVuIix53FXLKq+sDjdHrU=; b=AsiQpc5SiNezlTpse/nhRs8KI/
 Z4CJLJONq906WWsU4w+eLkc3VyhWPNXTztK7qbmhb1E4l881XfEzGynmGA2f/S89vjeBGhu5XelLO
 cfNGWpn9OhIUAWoa+BgAOwR+EYsIz8vwzCkM1Js5JxiQbuUzBU2av/lp5kFu6iIcWyxM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Csj2DHbVBC5+mKQzMj5rXgbVuIix53FXLKq+sDjdHrU=; b=eKie/2tauiQ8G0esft4IKgsTwX
 c0N0YJh4Qhwt7Sr5dLCNe3Rh9sKYPgIbB6cmFbC7zepVvI0Hrm6SDP6Qa+AGivrYdrk4TlTcNju9b
 VJIEFWxxqqcaVz+shGYYYXyhSZZMXfrLX17uM9/+/yIXygW6aOu9OMq4fbC6BOTbIHuE=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaWjX-0000000068P-485f
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 11:18:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 57D1061F8E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 11:18:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307501F00A07;
 Mon,  7 Dec 2026 11:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642290;
 bh=Csj2DHbVBC5+mKQzMj5rXgbVuIix53FXLKq+sDjdHrU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=BcOqvcvro2wKqYmVhPUCcG8DighdtXrgG56zp7jAS4Ll53QIA1nQF1+4xNewFEfCJ
 PcIZuT78PL2up8AE2CjgaEIGncKJTbpO6pBJoY5yZeDsF7IOCcGjV3ol/j+Ql6KsA6
 xanUh5eouF+YtVZ8dTcfDwlmvn0BwoYE9mk89GBRtVPpWJQljLfdh8sTOJF6Jl4A2M
 cd1VRM84faOTPAr8VYcTVUp2wccQwT1NjWmVnAzSJk/WGHRTJ8lK5KZ3HymIJzxFQY
 K5CZuuF7dK8M7D7eiZRIxG9KvGCrUYhD3CqinhlBVLWLiuGR2wL1IFQxk5tG9H/i8B
 56AztX24jQxDg==
To: jaegeuk@kernel.org
Date: Mon,  7 Dec 2026 11:18:03 +0000
Message-ID: <20261207111801.3397360-7-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
References: <20261207111801.3397360-6-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaWjX-0000000068P-485f
Subject: [f2fs-dev] [PATCH 2/5] f2fs: fix to zero post-EOF data on disk in
 move_range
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

f2fs_move_file_range() may extend dst's i_size, but it calls
f2fs_zero_post_eof_page() w/ writeback=false, so post-EOF data in dst's
last block is zeroed only in page cache. If the block isn't cached, e.g.
after a power cut, stale data on disk is exposed:

1. write 4096 bytes of 0x5a to dst; fsync
2. truncate dst to 4080        // [4080, 4096) zeroed only in page cache
3. checkpoint; power cut before data writeback
4. after recovery, F2FS_IOC_MOVE_RANGE from src to dst [4096, 8192)
5. [4080, 4096) of dst reads 0x5a

The same happens when moving to dst [0, 8192) from a src w/ a hole in
[0, 4096): the hole is skipped, so dst's last block is kept.

Let's call f2fs_zero_post_eof_page() w/ writeback=true to zero it on
disk. invalidate_lock is held, so neither page fault nor readahead can
bring stale data back before blocks are exchanged.

Stale post-EOF data may also be left on disk by an old kernel, so it
needs to be zeroed when extending i_size anyway.

Cc: stable@vger.kernel.org
Fixes: 4dd6f977fc77 ("f2fs: support an ioctl to move a range of data blocks")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cfd5ffbfc324..b15b556f4a40 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3618,10 +3618,11 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 	filemap_invalidate_lock_two(src->i_mapping, dst->i_mapping);
 
 	/*
-	 * Zero the cached data past the old EOF of dst, such as mmap stores
-	 * past EOF, before the move extends dst over it.
+	 * Zero post-EOF data in dst's last block and write it back, so that
+	 * stale data on disk won't be exposed once dst is extended, even if
+	 * src has a hole there and dst's block is kept.
 	 */
-	ret = f2fs_zero_post_eof_page(dst, dst_end, false, false);
+	ret = f2fs_zero_post_eof_page(dst, dst_end, false, true);
 	if (ret)
 		goto out_inval;
 
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
