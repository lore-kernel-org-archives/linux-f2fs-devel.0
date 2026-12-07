Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2823E606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B0BeomuE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=idxjGWcw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O3cL3brO;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E7wAZfd5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iyMbzc6gMyXjYCeu1pTPMtMv86Ri6rJJI3jp2Zg+ebs=; b=B0BeomuEhOd97vgTxB44grdp30
	TSjpXw0/A66BMyk+E9Nm0PgAz64bHyapxlIxbgu6wiaAI1y2GMeivZZUNho8PB3xd56DxptD3lBYk
	qGms0eAXpX+HagS2VKFORjJoyW05C5TtsNSRogVYDbo18oQ4x5KDj0cG3eOig4uEADMY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZb7-000000007PK-3g3S;
	Mon, 07 Dec 2026 14:21:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3AL8WawwKADkekmpnVfjrnfdbjjbgZ.Xjh@flex--jprusakowski.bounces.google.com>)
 id 1xaZb6-000000007PE-3x1D
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:21:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=jwUO6r4BgAfTJV3WCTXZ+gjxMtk/7QeeLUI0kP4Hj+Y=; b=i
 dxjGWcwaCsBze1auiGtVl9lNzuioxXHlBVCPO9T9F/abPCDQ94CDpMVHjrsmRaWmjoShtWcMaMSLv
 LahlpnitUXOkuyLGS4bvrpB0BDHAEn7KKQeTItT2hZc4o+v69X0Uws6a4HEsV6X5JDPGiZbkMxvqo
 IElrt59dpnwBw5VY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jwUO6r4BgAfTJV3WCTXZ+gjxMtk/7QeeLUI0kP4Hj+Y=; b=O3cL3brO3b0SXgLUKIW7hm/W+K
 VcvgKKR+h4ODRz4Dt0CcsGDcp/7n9bSi0WfMgbiVmNzfoTl51yc9CP/th4IvATtdAxjmDwfVK2UDy
 pIXZqBCEpJnEbklMbzzSvp489eCGJRb4cZrpCYXiaFJZUpYXRWCNLAYP/wWBPoNsq1So=;
Received: from mail-ed1-f71.google.com ([209.85.208.71])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZb5-000000002D0-1lBF
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:21:44 +0000
Received: by mail-ed1-f71.google.com with SMTP id
 4fb4d7f45d1cf-6bb082d3146so3744875a12.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653297; x=1797258097;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jwUO6r4BgAfTJV3WCTXZ+gjxMtk/7QeeLUI0kP4Hj+Y=;
 b=E7wAZfd5Vd1Y4b7SRnnQdvhlaoZ0mVKJr8rTPGX4V7luwbb2svGRsEDJFqX6RkD/hn
 pgUI55KyLDWaXG3MhJy0KVMdDujXzSkmLZsbj0BwIgw8aBcs9ADUOdx6egcbDMnKzlW4
 oGi/QpVIIgW6WhElm2g2Vn6x82tgMmTgMnY4mU5QNnt583wCOa6DrD8y5uEa6eb+FSdi
 j1pR0qR79iZzcb2jOFd73+KrOYHx7Z3zZ6asaQUvgLe74Jz05iaQxUsLFw0y1I2QTcsi
 23a1HHc8xjURc0Jwt8vE/RxDxs+iIiBE/quYBnjPFF3WOB0oQUpMe8uueGTD9P5O+YcP
 ZzXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653297; x=1797258097;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jwUO6r4BgAfTJV3WCTXZ+gjxMtk/7QeeLUI0kP4Hj+Y=;
 b=unVAfKY4uVzt0RMaJBUXZPdRQumeIi9RZ8csa0eDPK7W0hnFaNq+Wkwrpdhpf9bC2N
 GeLIuwXSxqUjgLJxieICOdMIXHHTmBKMx5xN7MkydJUp0eClr7fNOPeSj7rnIIhAOYhP
 Ti3uhyxrdn9pDAZeacO2mAavQvySaWz5Mv1fIiIFUbm6MFtdIcPi3Dd2CC1WiMJdfiZ8
 FHoeQDJeV2jmVdZJlaqN8zEU4ANtTnkOxkKYgEpdtt42FEJ36iy2yvdJyOJdwD0f5wi1
 1utJNBMSV2eNl3CsMmJSdoHZ60AtaevlP6/DY49wMTWihpMOTkbwgxkkLbGxBhpzFXiz
 ueGg==
X-Forwarded-Encrypted: i=1;
 AL+hErGP4JNRpAnFOsQRPKjjjz9JtaB8tWw/H1URTZVmYtKoY2AkiJzhaJ5CsTF1kzk6YAccFDVjUuoF2ooUl0fEpaM0@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGt8KnzGvJFS2nCr6BMz9zdd4j3L6to58z8xzsdVnMRL7yoQAHv
 swBLYZ8dcdYbTsslQ8iOSq8/UI8Q0ILYx0dOzJ4/5XFevZ47CKBm2v+PxkMdBvP0cha5xNSsnl8
 8UgmqXRE7khMigwjw1WhKax3+jBJ8+g==
X-Received: from wmpo40.prod.google.com ([2002:a05:600c:33a8:b0:4bb:5dac:6e16])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id
 5b1f17b1804b1-4bbfb6ebb72mr88760535e9.24.1796652800671; 
 Mon, 07 Dec 2026 06:13:20 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:58 +0000
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-6-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZb5-000000002D0-1lBF
Subject: [f2fs-dev] [PATCH 5/5] f2fs: compress: don't update i_compr_blocks
 if the write wasn't submitted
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
Cc: Daeho Jeong <daehojeong@google.com>, Eric Biggers <ebiggers@google.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a raw block overwrites the first block of a compressed cluster,
f2fs_do_write_data_page() and f2fs_write_folio_dirty_range() decrement
i_compr_blocks before they call f2fs_outplace_write_data(). If the block
allocation fails there, the block is not submitted and the node block
keeps COMPRESS_ADDR, but i_compr_blocks was already updated.

Update i_compr_blocks only once the block was submitted.

Allocation only fails after the checkpoint was stopped, so this only keeps
the in-memory state consistent until unmount.

Fixes: 7d009e048d7c ("f2fs: fix to handle segment allocation failure correctly")
Fixes: b5c77585f32c ("f2fs: support subpage blocks in compression")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index aecedd3a4298..6a9d68b7ba7b 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4033,11 +4033,11 @@ int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 		pending_added = true;
 	}
 
-	if (fio->compr_blocks && fio->old_blkaddr == COMPRESS_ADDR)
-		f2fs_i_compr_blocks_update(inode, fio->compr_blocks - 1, false);
-
 	/* LFS mode write path */
 	f2fs_outplace_write_data(&dn, fio);
+	if (fio->compr_blocks && fio->old_blkaddr == COMPRESS_ADDR &&
+	    likely(fio->submitted))
+		f2fs_i_compr_blocks_update(inode, fio->compr_blocks - 1, false);
 	trace_f2fs_do_write_data_page(folio, OPU);
 	/*
 	 * The outplace write path failed to submit this block.
@@ -4193,9 +4193,6 @@ static int f2fs_write_folio_dirty_range(struct folio *folio, int *submitted,
 
 		fio.version = ni.version;
 
-		if (fio.compr_blocks && fio.old_blkaddr == COMPRESS_ADDR)
-			f2fs_i_compr_blocks_update(inode, fio.compr_blocks - 1, false);
-
 		f2fs_outplace_write_data(&dn, &fio);
 		f2fs_put_dnode(&dn);
 		/* The outplace write path failed to submit this block. */
@@ -4203,6 +4200,8 @@ static int f2fs_write_folio_dirty_range(struct folio *folio, int *submitted,
 			err = -EIO;
 			goto skip_block_no_dnode;
 		}
+		if (fio.compr_blocks && fio.old_blkaddr == COMPRESS_ADDR)
+			f2fs_i_compr_blocks_update(inode, fio.compr_blocks - 1, false);
 		local_submitted++;
 		last_idx = data_idx;
 		set_inode_flag(inode, FI_APPEND_WRITE);
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
