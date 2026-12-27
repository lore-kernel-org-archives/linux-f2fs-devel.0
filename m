Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6B6606A336
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 27 Dec 2026 08:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dd4YDmsr;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aDbvpCTb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hfONWzTx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=Fr5mksU2AeGgSHh3+azUrMaXpuLkk3Wgyhp8Fex685c=; b=dd4YDmsrN9ofWeQ8FArshn7AFu
	HQWDVRaRV5ndmlLtyaqZydow7SSF70pC1gqsEyky2RtSECBwM0vWpXNMSe07wLrJOSidBJjLfVwsD
	yNgi+gagV60PzOAs7i1t9m0ih4SjcGi81+fGGLQyKQsjy67sz8YVAWZuwu9teo8mEIQc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhk1B-000000006Ki-1Uao;
	Sun, 27 Dec 2026 08:54:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xhk19-000000006KY-49ga
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 08:54:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yv1vYN1SQyq6FWA5pDwrq/dkOUGplQaqp0Kex7HgTAU=; b=aDbvpCTbvIwTK9l4SA9BR0eWrX
 DEt16cvU2FJK9kWJl8XBARhiiPqhgsnNCp9OjY5RIB+6FDv7ToJKlLhBQSmzH596ut0YNiT+an13/
 zd5T1j3Q0rcTBWUp+cjP7Tw4/kxP4x+u6Q6pERxPPlsrkc3HW95PH2tAt4hNsvuM0Ahc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
 Subject:Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yv1vYN1SQyq6FWA5pDwrq/dkOUGplQaqp0Kex7HgTAU=; b=hfONWzTxl49NhXHX6A6bYDOEby
 UJMo1bomv8NeYa1w9OZrSdlJTmvHCvM5P5uOeah+kO4HgExIcQ3lQMUnISPkB3pSYPP5yhRr19Zqk
 1zBc3N5Q6hUPNY92IB0huthhD+CzWWe7lhbEGNIYte0SfJRyCBqOjYnuw/g5F9NY19k8=;
Received: from mail-pj2-f8.google.com ([74.125.227.136])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhk19-000000006Tr-2S4h
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 08:54:15 +0000
Received: by mail-pj2-f8.google.com with SMTP id
 d9443c01a7336-2f596e11047so17432025ad.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 00:54:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798361650; x=1798966450;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yv1vYN1SQyq6FWA5pDwrq/dkOUGplQaqp0Kex7HgTAU=;
 b=MxfhDbsPYcCA8h1abPOIltg0blu6wEVDQoJB5INkNq+eUUbA3M1Rm571Ja/oB0t6IM
 tVJJOOXzFnqh3SUIWolQi6roJJayjPN6xBS/fgGldOas6pIgQmdC0UCKPx9yGFoURZqi
 91+i/VvqCReiWEhG1UUj7V5IyyeR3ZIhY3Wexo0UQFTfRDg6rgb8vYJqJg/v8YoylXLD
 Q0n3iGhiZZYz0xdGp8luHuvSVT2/kBu3Y5HWlIC20OIqTzcX7WbbG4MdgtkLTbztAybm
 7DfxD0M2bGvdWY0hnvw0E7UjU6zSjKf1fg7tH3CiQWLij2S8SoSxhqWH/Uuj9qrHivOk
 hKrg==
X-Gm-Message-State: AB4q+uF9ZTyP2P+CjKk+gvkCwGdUX8rutnq6kirIAgiPrdaG1rIdXo2a
 QE25IegCOxdBQBGxx7mFfVQ8eW3Amxsvum5e/fzmQpV8+Pw8D6dBv+ueG5KZWxKL7dA=
X-Gm-Gg: AZFdTZeA4O9WD0DlD0mZQ0jZc89pueerls/LSxP+6GOVrRRVvskhe6klzhwL9OGvfgS
 J1XZe5Gddo3FSwfoPRWIeJsF4PTfeu5ezq+yfIDpM3h+76PqGRunyXQp0lzWg6LHzgiKw+L9zjG
 ZvA1LWazL2TjbojtidA6lgqNGxxbA3JtX8yGIvEa4df9bcRDTgahHt1MuDfQzrDDduNoOLkBP5u
 v/HvplxeYBWwbIOZ5McH69vkKphrEmVCJoNQD25OQ1LJ4fAkj8yR7tylFp/5/lVqg/KO05ca9c4
 eFXLfbtWmfe+DCclY1V2+Y8ZikyWBBt8JbyDyC988wZyL8+uipltKBT1hORJu4453gO1+TQidSX
 JiUJbBZFdK2pmCH9EHbLxsjbXAmpKXdcbbMqfSmBvVAaGt9OxzAdEFQ1Y5fvodU5PonteAzgaZ+
 g7QxFmtYQ/ywDsMl+JCkFZmOqRu+40SkRtwfq2iIKTt2NsJiCOtIdLk/4rqmJjx6sZLxPMZsxEc
 YV/4/QQm1xBJhlolPAukiGcUWRtcP8461ns0ehdhxj4KPcEbJR4tmVgcTLhI5PY8Uv4F5TgUmMs
 t0NETxdLf8k0yrgkNNZ3P5+kmQXiUuvvRM/4+JhRbRb6KQDEiWQq
X-Received: by 2002:a17:903:19cf:b0:2ef:dc42:10a9 with SMTP id
 d9443c01a7336-2f771d48158mr143096175ad.7.1798361649691; 
 Sun, 27 Dec 2026 00:54:09 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a21297asm107284935ad.18.2026.12.27.00.54.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 00:54:09 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
Date: Sun, 27 Dec 2026 16:54:05 +0800
Message-ID: <20261227085405.3001686-1-yifeichu24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.4 (+)
X-Headers-End: 1xhk19-000000006Tr-2S4h
Subject: [f2fs-dev] [PATCH] f2fs: reset compression level with algorithm
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During remount, default_options() restores the default compression
algorithm to LZ4 before applying the new mount options.  It does not
reset compress_level, though.  If the previous configuration selected a
Zstandard level, the resulting options pair LZ4 with that level.

New compressed inodes copy both values from the mount options and store
them on disk.  On reload, sanity_check_compress_inode() rejects an LZ4
inode carrying a nonzero compression level as corrupted.  This can make
files created after a remount inaccessible, and configurations without
LZ4HC support can also fail compressed writeback.

Reset the level to zero along with the default algorithm.  Zero is the
LZ4 default and leaves the level unset, so explicitly supplied options
can still override it when they are applied after defaults.  This keeps
the algorithm and level consistent on initial mount and remount.

Fixes: 3fde13f817e2 ("f2fs: compress: support compress level")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/f2fs/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 52ce49c128aa..d505a761276d 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -2623,6 +2623,7 @@ static void default_options(struct f2fs_sb_info *sbi, bool remount)
 	F2FS_OPTION(sbi).s_resgid = make_kgid(&init_user_ns, F2FS_DEF_RESGID);
 	if (f2fs_sb_has_compression(sbi)) {
 		F2FS_OPTION(sbi).compress_algorithm = COMPRESS_LZ4;
+		F2FS_OPTION(sbi).compress_level = 0;
 		F2FS_OPTION(sbi).compress_log_size = MIN_COMPRESS_LOG_SIZE;
 		F2FS_OPTION(sbi).compress_ext_cnt = 0;
 		F2FS_OPTION(sbi).compress_mode = COMPR_MODE_FS;
-- 
2.43.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
