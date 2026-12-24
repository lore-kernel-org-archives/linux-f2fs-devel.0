Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE456606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BDfPvOgu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=btDZYXCl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nF9zISCk;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw8ffQMD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jdAKtBb30rvNvxEeq6W+HhNjNgpaCH4SkJqM3SNnqUQ=; b=BDfPvOgu/6b0hfiDuQkKLYK+eQ
	ZyR5Oq+pyRzQ13kkqBdXRvqdvpYmv71mSdy6Wtj86sAvxIps0T91DY1XM/smqte3YbXqpGkmqDy0P
	S/qXI98UwLUfVKuKj6p40VJPRYKFB6i5H5/9VtxPh+rEd+0lYFuQNSkLvhpmsJpsdih4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xggNV-000000003bp-27fr;
	Thu, 24 Dec 2026 10:48:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xggNI-000000003bb-30qf
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Reply-To:Cc:To:
 In-Reply-To:References:Message-Id:Content-Type:MIME-Version:Subject:Date:From
 :Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qGLg4Q3vzSpMg6Fot9xNKgbWcFtgmejnOnTt+1XEnNs=; b=btDZYXClDtIp+Cf+8vZ/uni0dN
 CFBXz9s/QkN/ymeUdHQBMOrHSWZwk9x493t2/7oOyx39sbkVNHYDxdW9mdGa46Ms6mVk21zK21yyL
 ghHlpOPTfupL5ACqe+ZVIOQBLnDdszVbFLA1qg7gQoxLt04pBlFhsQ39OGrF5CQOZgb0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Reply-To:Cc:To:In-Reply-To:References:
 Message-Id:Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qGLg4Q3vzSpMg6Fot9xNKgbWcFtgmejnOnTt+1XEnNs=; b=nF9zISCkbeC26aWi+iVE85rAYL
 a5HU3e0xRneE7Dj2Ovb0PPDSsAYOeYDId91reyeqqA0kn6aoKBiBIEaBNIE7Lb3S+HCvKOn9mAKEG
 IgElZfdiT7bzds8e1vIIZEeYyBiUT0Dkmm+B7UhGKBz9qFYUhnDmMfpAWqBJ3JScErnY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xggNH-000000001ch-0e72
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D14774077F;
 Thu, 24 Dec 2026 10:48:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798109317;
 b=lKASfZv0AvjwG/aN/fPYQhm9ODPlicR0H+FHcb90rEjx0MOWclacB9g6FMfNOfSIyZfi
 HLrSoSC7lxwvEl+l7upbzQQv+7dXZdxsDL1OctFg6/28wegBxm9AL268ZWS1NNh+Gd4jJ
 RHPgBKbmFNBlU3yOZp68ky5B4pFs12gi2KAOQTgZGq/a3zIjG00YipAvIm4jri6g5q7YK
 wuwdD31qeNy0c8QziwDeO5ffJ989tmxLWaLRCsRrP8yOZ9xTqpDVkRvnVgmWcldw/pG0g
 GUCXyeNHwj9AZijw28Btld0E00QDqCm40dNKXt/heL5X12Bw/EQp+mUPkfWFZnQhOVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798109317;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=qGLg4Q3vzSpMg6Fot9xNKgbWcFtgmejnOnTt+1XEnNs=;
 b=N+0DpDHyEOMIgMCeCBInMSRklwKQPCLQHJErMrCtvfd1gcUZ88UcSHdqr4UizetWF0nR
 E3ffWwazlW4SUFVyIWlD+RVVtpWTKXuN5tJNdpR65nhn8ArhI26GfRv+JIrGiM7am1Pze
 asQLBRz+do87g1yELjt6Q0GLDaE/NnTJtnrgt50Dj5rJ/pkHxqkvpLUSkua0MQVcPdBm3
 2q13gJxEG5Pe2uhiDy1oKgBfVYj+nDhMcpr8RVUUz30XLS+NZjHTeFH+ELNSy//t/Kc4F
 mfnuupmkNPxgHpqKqJuXsXaI1A0bJaYqd+XjUaLrLBmEXXrh50UPdiZrRBwlBgVFG2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2B3F11F000DC;
 Thu, 24 Dec 2026 10:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798109317;
 bh=qGLg4Q3vzSpMg6Fot9xNKgbWcFtgmejnOnTt+1XEnNs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=jw8ffQMD/KS0a9pAbXDm25nloMW2mqNoT9VAI1MzCkfbc7eC5o0XViCSeZb+z4jxA
 sskI2Koi2MDX6tCCD1/pMB8wAfgKGDPOl9Fi5Vdz4wOmPxTtIRLtdHqGbPb1eV3MpZ
 6gcKQwNMt3ElxRHaftVeBs7V+cTOhzd+KXM0tD1L4kCoUQl9oyxgmmhGlGmFSy4iCW
 Zch2yWqXWxoGgtXdy9YCNq3tj0WabbPjN7zN8e65ryrVDWb9AvVwGktjuhn8fDkXGi
 6YzeYCvbUkWVgjFUdOmI28qsCNKj5id94EeDxNDydLWuNIXCtTgdtsNASyU4wdhhxv
 WQlbCfD0T/znA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AAB0E574D1;
 Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
Date: Thu, 24 Dec 2026 19:48:37 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-f2fs-flush-devices-v1-3-f3429df74774@samsung.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
In-Reply-To: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109314; l=1789;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=GCinYUNRKVQJff1z0YFeHZha/fmOyqLXA5j0IFu1EO0=;
 b=2XvP6MhrjCzvw/dM3ciQS6Kgp5iXVa6D3PjcMYWPuhFPmiVtpUmc4ATuiyXkmm6Fj/SqDEi0W
 DcsoeaqswgrACBiztaI7ORwKp0Eq7CtElTvbxkIF5ux3oYd3XuxpGmg
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xggNH-000000001ch-0e72
Subject: [f2fs-dev] [PATCH 3/3] f2fs: keep PREFLUSH and FUA when merging
 node writes
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daejun Park via B4 Relay via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, pdaejun@gmail.com,
 Jingbo Fan <fanjingbo1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

The last node block of an atomic commit carries REQ_PREFLUSH | REQ_FUA.
io_type_is_mergeable() ignores both flags, so the block can join a bio
that was opened without them, and they are lost.

A power cut can then drop a commit that returned seconds ago, or keep its
node blocks without the data. fsync() with fsync_mode=strict can lose its
flush the same way.

Set the flags on the bio when such a block joins it. On several devices
this needs "f2fs: flush all devices before an atomic commit" and "f2fs:
flush all devices before a strict fsync of new blocks".

Fixes: 44749759d5e6 ("f2fs: merge FUA command with the existing writes")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Of 100 atomic commits that write 4 node blocks each, 100 sent no PREFLUSH
or FUA before, and 0 after.

In a QEMU guest on an NVMe SSD, back to back commits of this kind took
58 us each before, because they did not flush, and 1.4 ms after. With one
node block they take 1.4 ms in both. With 20 ms between commits, both take
about 0.1 ms before and after.

f2fs_submit_cache_write() is new in v7.4-rc1. v6.18 to v7.3 need the same
lines in f2fs_submit_page_write().
---
 fs/f2fs/data.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c952c526aa..0e76f20150 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -1530,6 +1530,9 @@ void f2fs_submit_cache_write(struct f2fs_io_info *fio)
 	f2fs_bio_add_cache(fio, io->bio);
 	F2FS_BIO(io->bio)->entry_cnt++;
 
+	/* io_type_is_mergeable() lets a flush/FUA block join a plain bio */
+	io->bio->bi_opf |= fio->op_flags & (REQ_PREFLUSH | REQ_FUA);
+
 	io->last_block_in_bio = fio->new_blkaddr;
 
 #ifdef CONFIG_BLK_DEV_ZONED

-- 
2.43.0




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
