Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7976E606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GsI1/znp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JMaIpOrG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RzbUOoRV;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TF8dIQWJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-Id:MIME-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3WdxmA+9W49UUbnGRzd54MLUmsKdeT1u3zy8l7XnBOM=; b=GsI1/znpU3+Swix9iQSZiOq04I
	KsP8sDkE9XwsncS/+NMpT3QerbV8gyuHX0FPn4RH21hJKNbe3fF6GYxjJF+p8E/gdvU6s84Nszlwz
	HnT1wk0WH7dRhMXCJHeHgB6LC0GtPlhCHupkh0YbcBi6mBJDok5c5jk6PGadWTqQC1nQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xggNe-0000000032N-0kcN;
	Thu, 24 Dec 2026 10:49:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xggNP-0000000031u-2Uzh
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id
 :Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uMj8CyhlkLnOtZVxJrd+nQxivseEs81ZXx94YwQpnvg=; b=JMaIpOrGrM9YX2jmNjVtEHBCzW
 fFCN19vJiHWua6hTY843jFF8jjX9wBWJQQoPa8Rk1YAQM2rp4RflZaoBIooRByGY31C8mt6SyfhsT
 D85v5Op1UmvcNoRRRyZ6DgYUiRxSmfXAUKxIgK6Pc+Gu2ABQ1+oHCYbFXjhjGzLEdHlU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Reply-To:Cc:To:Message-Id:Content-Type:
 MIME-Version:Subject:Date:From:Sender:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uMj8CyhlkLnOtZVxJrd+nQxivseEs81ZXx94YwQpnvg=; b=RzbUOoRV+/B/IqiDD301hyxsZa
 Pmh80fIuEyLGF1cgOy6VPxbeTNRJ//k+HXaIGoPH9Px0CRucFJj6dCJQpYxWZjBqaYnSC4Sx6Qrtp
 bY1YQRCUrMiXVQ2urtXTn6RgymzrW4R+9U/G6CmOM2uSYAN84ME7hGvfQgnx2x7Nh9Tg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xggNP-000000006Yy-0auC
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D500244D13;
 Thu, 24 Dec 2026 10:48:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798109325;
 b=VSck5aUuccI7I+61EwnB37ZY+XdraJs+/Ab+INKDk25tRMQKA0o0WmRtF5FIUmezGILU
 MpUl7BxKGQYRXQODBP5dS5eKqfQofNTrNPh0w92VVMozddWzkwzSRxyMN5a2QNGXDe6oK
 PkipKjmuhvBIi8v+hBorvWP4IH3TGRDxKlT6xHgwPAHfA/fnRHGwfHb4gnP1NjIbkV6wE
 p/1j4FNwJQlqBVtshCpSlYW/A+Jl6RvAzg6WeMRASfq4OyLRV3OZ//aUAxfVsiNyqPtoD
 mD8O2axUrnFupIO9iBYc61J0lmGsfPPyRV19bVJCaKXe8GSk64dXk8b3txQxi264sOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798109325;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=uMj8CyhlkLnOtZVxJrd+nQxivseEs81ZXx94YwQpnvg=;
 b=NY0yr9+tC5L+wgkxZBjkxV8XGRUt52697tTfvWXj5PXTTnwP2V18nD1PN82kkevj2Vf4
 nsvPRx2Bq1hhVgtRp96txaMZCiT7wUImi7bChNgme62QwBPrH2+dU2XeADUlCvhFd9tab
 +7cfIdc2cvi6dyg8GyUAnketRBpS+9gapKeQ+fZuUQGVooUHuRMSgEKQ04RpTHr1XUT9g
 7b4namlIOsS3V3RgTDPdYsnqVxFI+/SPSYoQVmrTP8GVGycJlW+NPWxpGBzpMWveMPHWF
 L9qhiYP9zSr4QCzJnpsb3xZ9zTg+vBN9alX0NiD7eT59i5wynb0grl7U55M4BZ3pM6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4894E1F000E7;
 Thu, 24 Dec 2026 10:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798109325;
 bh=uMj8CyhlkLnOtZVxJrd+nQxivseEs81ZXx94YwQpnvg=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=TF8dIQWJ9m0CxF1UvM0hJytwIUCXGtX/LTDtVuj6oLcPwF63mCxLjMJ9K470JWtNX
 VWuB3vNVanOm6OfpUpm4w4i4fSozQbYl38afLvnzLgCxa+nsbUVU2qCeC8tvIz9vPh
 bUxT6G6z9bHeKxaqkgb7wywA8tiEhqzBMz/CQgrNHMxbvzKj3y21poSY0P5pYQf8I4
 Tnrt810oApYzYiyGZ5HGvG+h4wTfieicBymsFcRYAdqyNkh5UlH3iW1Lo9UzcPQq1B
 sHWB807pdTtv6+olRh2TUZfuftYt7C13FzBYEleV2OGlH0izzneKxB8EUEhSEPSh7h
 74jUzpP/vC9bQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id CCC94574C3;
 Thu, 24 Dec 2026 10:48:44 +0000 (UTC)
Date: Thu, 24 Dec 2026 19:48:45 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-f2fs-gc-mark-device-v1-1-468f612d80dd@samsung.com>
X-B4-Tracking: v=1; b=H4sIAIz4LGsC/x3MSwqAMAwA0atI1gZqlApeRVyUNqlB/NCCCNK7W
 1zO4s0LmZNyhql5IfGtWc+jRtc24Fd3REYNtYEM2Y5oQCHJGD3uLm0YqvCMI4+mN16cpQBVXol
 Fn/86L6V8cdSU6GUAAAA=
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109324; l=2028;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=RjOCCW/B2l1wCIJ/i/aK4MW6g30XWx+gLwr27CeHF8Q=;
 b=2U8uz+cgYRLzTn9MVUJzz9pASCXIfCLZJb3E1mDtJTXguULWRfRiAUo80ffjBDfyHfbesM6gv
 IxIbNNODbEbAdm41le//wIgGR8Nwo8qHzuA2PTnyD/KvgyFaklhZpsA
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xggNP-000000006Yy-0auC
Subject: [f2fs-dev] [PATCH] f2fs: mark the device of blocks moved by
 move_data_block()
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
 pdaejun@gmail.com, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

On a volume with several devices, fsync() and a checkpoint flush a
secondary device only if it is marked dirty. move_data_block(), which GC
uses for encrypted, verity, compressed and atomic files, sets no mark.

If GC moves such blocks to an unmarked device, a power cut after fsync()
or sync() can lose data that was safely on disk before.

Set the marks as do_write_block() does. fsync() with fsync_mode=strict
and the commit of an atomic write do not use the marks, so there only
sync() is fixed. fsync() also still does not wait for a write that GC
has not finished.

Fixes: 39d787bec4f7 ("f2fs: enhance multiple device flush")
Fixes: 1228b482c4ee ("f2fs: fix to flush multiple device in checkpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Two null_blk devices with volatile caches, an encrypted file of 1,598
blocks on the first one. GC moved 960 of them to the second one. fsync()
or sync() followed 0.5 s later, then a power cut of both devices after
another second. Before, the 960 blocks read back as garbage in 6 of 6
runs. With the patch, no block was lost in 6 runs.

fstests in the default mode, with mode=lfs and with fsync_mode=strict show
no new failure. They ran with my other pending f2fs fixes applied.
---
 fs/f2fs/gc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index 2d2d26eb60..6fd3d495eb 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1527,6 +1527,9 @@ static int move_data_block(struct inode *inode, block_t bidx,
 	fio.new_blkaddr = newaddr;
 	f2fs_submit_cache_write(&fio);
 
+	/* fsync() looks up the atomic file, not its COW inode */
+	f2fs_update_device_state(fio.sbi, mapping->host->i_ino, newaddr, 1);
+
 	f2fs_update_iostat(fio.sbi, NULL, FS_GC_DATA_IO,
 					F2FS_BLKSIZE(fio.sbi));
 

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261224-f2fs-gc-mark-device-7e7030cfa62d

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
