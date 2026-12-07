Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42092606A6A7
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 23:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fgzdccw7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lvWH8jsR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AtR4s4u+;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjyBKu1k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=jmRb7yZ9HmhtYlohq9fvW3OQEnMgKy4QArcQLgAx6Ks=; b=fgzdccw7eUQenevTpjI8nR4sqt
	IyHQz2DGrafkB5x7ZvbcvK3ozX2i0qdfIaiJWE0CV1cbkuuEvWTUXbm/p1Pty3p1A+KjpXxlC0E+s
	Mcwdc/Zmr7A2nApMiLUWLi+CLjBb6zZ6mCXsl+ehIa+ipTNnzm1/hDo0zdTWrkWnO4oA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaiVo-000000008OI-4B1O;
	Mon, 07 Dec 2026 23:52:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xaiVn-000000008OC-2FiA
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 23:52:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nF0KtzX5lY7X7pCJpkiEL7jZcDqHaKsV3dNNI6QftH4=; b=lvWH8jsRtp+Bt6345X9K1PPEFH
 gi+La+Nt/Y5TwEUMZfz88X/ltqgiujGHPvPh3BbbZ962y+fpl6sJjp0HTQG7ER/1QkCUaf6YjDabN
 T8kbbeVt+8P0N4iHPGjQhEqzyGnAFwbpAC8P4fUqGiubf/V1HfJYZm5tWYqTz9Vz4UTo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nF0KtzX5lY7X7pCJpkiEL7jZcDqHaKsV3dNNI6QftH4=; b=AtR4s4u+gH4Z+cJ8SubftanEYp
 prZ5h1E+JZlQi9ohWbNFPWBIV2qCxt0i9Qx+2GrtR4ab48nzSGRlAdn6Uv/1WjtefA0KNpzTta957
 Z7K9e8chTz0ij4ErXmsWFzuzw8TVuBbrvb8Ts+mtMYpST+XkBQIWdw3h7mk6Z7CwrzBw=;
Received: from mail-dy2-f9.google.com ([74.125.229.9])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaiVm-000000001a8-0qa3
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 23:52:51 +0000
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-38752b8f3c5so2463425eec.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 15:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796687565; x=1797292365; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nF0KtzX5lY7X7pCJpkiEL7jZcDqHaKsV3dNNI6QftH4=;
 b=FjyBKu1k4+7ymScDi2jbak6NWOeg5MnpEgvt7QT4Wz4IVMt+6RDwJ2H210ky2Rxss1
 W0qhk/lJK7Fqh6aoLZBhyy3wQfumppcQfl4pk/ep7h5+mL7glEGrsEmSOFydaYEIal4U
 TtLZI4D8lNkzeNa0LhyGlM91YHfHP/PK34EsF0pvbU1L0sTVmcfcyThNzjp9xJSN+ST9
 ZdYn21+nLF9Qlzkh29XmvkL8kMxcQ+8z56lewUxIylqz343qlQ/1yYKaUpL4wNfpCV84
 HSn01CmKMv0zkTTKXIdr43HZk0PqZA0pHIGi9SJVSwmah3V3qL7slH+YPKiGgSoYq2d5
 Xp0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796687565; x=1797292365;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nF0KtzX5lY7X7pCJpkiEL7jZcDqHaKsV3dNNI6QftH4=;
 b=Hk1ZEI43e2NYPdeBY9fyvGJeI2Q1fdB6M/mgAyzAeV/rl080i+0bDKpVdt0/RyVyI5
 r5Q+m4GAXlx3uWpl/GChAV7kqZod/ad+je6zJ65J+ysSK2BD9wN7WUh7imFJ/dFxEFJ0
 udEC7kGUgXMot6Me7bKyLl6hWRGUeQIbIsu76nG6D2lhjXTb3YvOw6y7m5hMeA4Mcaws
 JxjLVxidB6KgXrDurCi3u8a0oSmly2vVkduSvbmWESGpmQ4Paha6V9AEbLocOpTu0XpJ
 9v+ZaHUjbhsUU6WlgonQEdQPxAu1ISAl0rVTuudwN9KT1mFcIUEiYdYlbSyWUmPsC4kN
 1VFg==
X-Forwarded-Encrypted: i=1;
 AL+hErE6rgVDyYRFj7VxdTVM7M4zRWYQxpb7bLP6tc2Q/NcGFCC7KdBuEuMH5tj8aCgSshKfDGcbMhiaajSpvBGxKNGA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/aILUTFEIaYmW+BVgZWqImHffRfuVoiIZmvSKBYqY5X2Q4/o9E
 oQcjK/EZPHBi2xpjkRXlrg0zuTFkIJ1KQGF4PmjiqgOPcT+TTBZ8ID83
X-Gm-Gg: AZFdTZco7lxKhnZS3D4hxVwxV/1/w9gwOliRZEFW3NBM9qx9bY4R3x881FS9+9Y/TpD
 OPJSXyTCyYXMkaUjDaSN2lgNj1fDaicYk9xVhNMPu1cvVKsaDgSVbqh6sSjfCcY+gNYFr+1ZisU
 cZdXV87KN8+z2rLOat9dQBpTmfvajcj3wabO3p4AaNs1h1Rntg38wts8NxQcz/tjwNA/6g9SK0+
 wTK47IgS5eKb7KvVniygFxSvLv7pb8f0/SubJM4pgi+eCKVOtBatUDL92++JZgOY+c7hcY1zox8
 wXfSMR4DrOP4Qe32YDqNjkFlXfZyOeiD729uYawzQENDsgkP0BWAowIdWS7i3/dSglmUUMsCXQO
 Gt3z07PoRCZ2DEGLDocLbxVRsv4iOdxsAnaRM7NjANEgSvz5mH7PiFm7ECV4Vy4MHxAvDPkaamy
 FLM99Lc4VWSog1fqtS0/5j66NCsxZHec9swOkB2ys0/XZUFrfWxXrNMfTpMIFnoBndEm/aQ9G67
 oLicg/ZaxusYO/I/7nPM6YFaDwP0rezpA6gGF8BT3R9mwvSziViats86EstNo0RFpyFSLZTpaOm
 F0f8taNPmOoIhKgaepu/1ycP0zeBG/TBPJX60HUy/agMkUX799i6I9ih0A9z/Sgx0F3KbDTpe64
 n6t/Mg63NfDEw6pqcou7QPNFtH7tk8FUQxSjFNRe8Ckq3KkCm2KYp7t73oJTJ8Q==
X-Received: by 2002:a05:7022:282:10b0:1b3:aceb:b8dd with SMTP id
 a92af1059eb24-1b5d711d182mr12108387c88.38.1796687564453; 
 Mon, 07 Dec 2026 15:52:44 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm39328319c88.1.2026.12.07.15.52.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 15:52:44 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Mon,  7 Dec 2026 23:52:33 +0000
Message-ID: <20261207235233.26615-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207235233.26615-1-dennylin0707@gmail.com>
References: <20261207235233.26615-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xaiVm-000000001a8-0qa3
Subject: [f2fs-dev] [PATCH v3 3/3] f2fs: require write permission for
 F2FS_IOC_RESERVE_COMPRESS_BLOCKS
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, dennylin0707@gmail.com, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS_IOC_RESERVE_COMPRESS_BLOCKS does not check who the caller is, so
any user who can open a file whose compressed blocks were released,
even read-only, can reserve the blocks again, which consumes free
space.

Require write permission on the inode. inode_permission() does not
depend on how the file was opened, so a caller with write permission
can still reserve the blocks through a read-only file descriptor, as
f2fs_io does.

Fixes: c75488fb4d82 ("f2fs: introduce F2FS_IOC_RESERVE_COMPRESS_BLOCKS")
Suggested-by: Chao Yu <chao@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/f2fs/file.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 93f892b11915..9d09ce597f72 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4436,6 +4436,9 @@ static int f2fs_reserve_compress_blocks(struct file *filp, unsigned long arg)
 	if (f2fs_readonly(sbi->sb))
 		return -EROFS;
 
+	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
+		return -EACCES;
+
 	ret = mnt_want_write_file(filp);
 	if (ret)
 		return ret;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
