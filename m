Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38389606A320
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IJH3/t6u;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h4ALMPBt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IiQ4Opkn;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNTBCY/8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=DwiTOzuLyrZb3wnuwv+FMKygsYyS6uI5df/L/a2ktX4=; b=IJH3/t6uR8QU9V69JF4UQ1SrKw
	DOYCbnuSp+2R6gH0iZVfQP1yDzfFlbj2RJlQtWOXzbByl27b0X4y0nE4qgmmCwHV+Gz07evuRivzX
	RoUeDAuNNaRej4uASOA9CIkNNQeoMXeISrW3g5vNDKmB4ChaJfYEmO2izYbi3F7Ik17U=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xb78O-0000000024e-1MVb;
	Wed, 09 Dec 2026 02:10:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zhanxusheng1024@gmail.com>)
 id 1xb78G-0000000024T-1m6I
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 02:10:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=; b=h4ALMPBtaayKbdtoh+REG/DXeP
 2+tnpySeHg9hZlChNX9RSsWjBx6w0czNAvfkB8S1Wi+e/aA/TDTY3OD1zoU8Tr0jCqWPOJNnK7siS
 h1gi1UkDxMWEhknUWUBKLp+Al3mCjG+rPi4yHO/wY6IG9CoVFDut694aGpaxbcsL91ro=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=; b=IiQ4OpknBBSr2xhXbYSRmLgc5z
 LYLjqciEuWPsF73o75eL8zsouQOXv9y4GYSHz8p3kgojyULNjzvgBxEHtSe5GlKBq72BAnpzv8bW8
 BrXeMBGMTtrDUYommX/3kHtmnTG4LGGp9fUwe5GFotAg/+aVc2UXjU3yHCtzoLoI3BMU=;
Received: from mail-pf1-f181.google.com ([209.85.210.181])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xb78E-000000004mS-3WS2
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 02:10:12 +0000
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8e18dfa8957so368030b3a.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 18:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796782205; x=1797387005; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=;
 b=uNTBCY/87bcYdgMlkupTJ6fA294cHP64W2d/QUwuge0i+msgPotHti4kOXMzgO41/6
 NENBvEYSEKNkDx43H2XmT9/09ZpJJb9+iraVOxqkOBskd13qnlTox0vvqktKXvHTEZje
 UGx49eK7qG2CqVB3npguE1Obtk80qgR58KlA4hBeh+S84PYoDEU0PB/zCjG/QY9PdNSC
 Se6WNRVJI74ZnKgwGrC2xEpYMtDgalFnixnLxitMEBUSGgdXsWENcoJAmhOYSn24oWBS
 5gZXo4ZXzDNnSjKPcBdX79x58V2Hu+WZ4zAvo/1t8Wkci7bcp8SJssXrNgw+XDB1SnrN
 haCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796782205; x=1797387005;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=;
 b=fk3VvJNKLOdnpeJCIcNJMWfHbYd/ULKbi6j7PQSZD/El8llea3ON3Bjd3X4m0laHwH
 WzbRK48mWXKPAIMT/XG/UkdS/x7RnumHThX4l2uc2yix5CE9I47uFimHox/IEAu251K6
 ofWQfyHwLk+KeXtqxmUHsWYEzKiCQ19LobUYo0eoqfl1fzI9ob5VIUoq1M4ID2THMd5F
 13fjeRAGp5WVQSPo3hY6iJdBYTxbaX9R/HkZzFxZjgu5Mqb3F6qm84CafCzekQGesE8X
 Se+xO7SL9d156qefjsu3ZewsTSoQ51YAh5i8LYXyZiUuPQ/zIuaJsQnxyDWJLOZMqluL
 aXKw==
X-Gm-Message-State: AB4q+uFqYZTHcd9jWg1GjVKJ+IIbetGOkw3B1Ke+K0Dbjqu+lZMcGWfW
 Cghvzk/Gvx6nIu24OVype2CGiij8N5Ciccxz+o77r8oBk6IDDeDcv/V9
X-Gm-Gg: AZFdTZfaKz6UgX0fZRLUIoy6m+gGD6/ZG8N/HRcCrCrxL3GZ/NidBsYmF+7gRH2szs2
 bn9VnRoKERm0bVfpQ3GP0PMuvTTS5z5m2+lv5/PL4iDFT8rtWEhm1L6adSF48cyH6+3L85zPjhG
 2l86zB+MoORptlWNLbi5Oo9c1W5Z2O0R+G3XOq/X223Xe6pkF4v1AiVbcY7dtwZDJDH2V1OvA1U
 j9SvJAitvMehIHov4OKt61hiFNxf97Mq25nrqFFbs1v93KiUrSestyv0KgAH6UXkJEhZT6owgWO
 u4oLi7BRHj8Ua6cKDGPN9v3eVrUUKQqAWNYA7Ffyrp8fs0jyti5wNZ1+zTa4OL4eCWzh5VCervy
 AOMKuQprr4n9xa7TQGoichbrINvJ7UVnftO+2C2wpIF2Bq9flUzgp1x6KuLOSAfFHMwj5ys7lAU
 1jC33YeddV0/vIM6InRpYEs1j3O0aXrxoJQ1Sri0cD7JAqYZdcUqGjNFg0c1gBB8fhOGAFPdf0j
 t2RgF+Ctjch9z99ZxKvFnDOBKwyxcVA1wzAwwfpqAuxEyKvX0FuMg/skEdzGSVFrqUz15i/+z63
 +sMoRbTnWQ+XJK3LFTvllLYytchDKrKGSmCUnUN06Cq55w==
X-Received: by 2002:a17:90a:dfc8:b0:3ac:7556:8ee6 with SMTP id
 98e67ed59e1d1-3b86f3cc614mr1585484a91.16.1796782205106; 
 Tue, 08 Dec 2026 18:10:05 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fea19d4bsm656760b3a.17.2026.12.08.18.10.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 18:10:04 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Wed,  9 Dec 2026 10:09:59 +0800
Message-ID: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xb78E-000000004mS-3WS2
Subject: [f2fs-dev] [PATCH] f2fs: don't WARN on a dentry of a missing inode
 in roll-forward recovery
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Guikun Yang <yangguikun19@qq.com>, zhanxusheng@xiaomi.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

When roll-forward recovery puts back the name of an fsynced inode,
recover_dentry() looks the name up in the parent directory and, if
another inode has it, loads that inode to unlink it.  If that inode
fails to load, for example because its NAT entry is missing on a
corrupted image, the WARN_ON(1) fires at mount, which panics a machine
booted with panic_on_warn.  The error is already returned and recovery
fails.

To reproduce, create a file, sync, remove it, create and fsync another
file with the same name, crash, and clear the block address of the old
inode in the NAT journal of the checkpoint pack.  The next mount gives:

  WARNING: fs/f2fs/recovery.c:231 at f2fs_recover_fsync_data

Print a warning instead.

Reported-by: Guikun Yang <yangguikun19@qq.com>
Closes: https://lore.kernel.org/all/tencent_BB8EEFED1178A776D3B5A8151FED28F55407@qq.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
Tested on f2fs/dev-test c1253b638859 with CONFIG_F2FS_CHECK_FS and
KASAN.
With the block address of the old inode (ino 4) cleared in the NAT
journal:

  unfixed  WARNING at recovery.c:231, recovery fails with -EEXIST
  fixed    "recover_dentry: name of ino 5 is taken by ino 4, which fails
           to load, err = -2", recovery fails with -EEXIST

In both cases the mount is then retried without roll-forward and
succeeds.  f2fs_fill_super() already sets SBI_NEED_FSCK when recovery
fails, so the patch does not set it.  The unmodified image recovers the
same way with and without the patch.

 fs/f2fs/recovery.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/recovery.c b/fs/f2fs/recovery.c
index 5205d8f29aa7..122bce473aae 100644
--- a/fs/f2fs/recovery.c
+++ b/fs/f2fs/recovery.c
@@ -228,8 +228,10 @@ static int recover_dentry(struct inode *inode, struct f2fs_cached_block *entry,
 	if (de) {
 		einode = f2fs_iget_retry(inode->i_sb, le32_to_cpu(de->ino));
 		if (IS_ERR(einode)) {
-			WARN_ON(1);
 			err = PTR_ERR(einode);
+			f2fs_warn(F2FS_I_SB(inode),
+				  "%s: name of ino %llu is taken by ino %u, which fails to load, err = %d",
+				  __func__, inode->i_ino, le32_to_cpu(de->ino), err);
 			if (err == -ENOENT)
 				err = -EEXIST;
 			goto out_put;

base-commit: c1253b6388597d9e1ce05c284cd91e932f571af6
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
