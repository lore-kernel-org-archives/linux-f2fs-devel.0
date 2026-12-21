Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03604606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=C90NyZsm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h7u9IobO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AfQ6aczA;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEj7Hj+H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=uZuzmhWA43R+Ag3eOpXNOHNeQrAnLBih1aX6nqqxf7w=; b=C90NyZsmjeGNKPfbmzDvM88YXL
	bcGspVlXkLhuNSuB3caXCBKwTUwQ3guxAM1L2dR1GIjXZEggFi4iRYbEVwgpWl69PJcjj2Q+kJfIm
	8Ey3z0SvHMiKjwsCILJFNXI90My0JGpQMsJiuHAgQfhZMDXFrQNyh2Kd1kzK9zn+rSPM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfWnQ-000000003mK-3i9C;
	Mon, 21 Dec 2026 06:22:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <nzzhao.sigma@gmail.com>) id 1xfWnP-000000003mA-11q8
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 06:22:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=; b=h7u9IobOYbyBOF/qlWn6aAEvEf
 1W5BI6rYbxTGrRbCX1i4DJND6UqtQmWSjUlcGJqpifLkkfpjBTUi/xERGN2HgjSpYNCzOzKQhG6VG
 j/ukGPngkoV6xblAXcKbL8O3l2kirR4CTbvidBm6l7bFmi00v1KqjmZXYidgNUmTsS2M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=; b=AfQ6aczAyME5kNdCMdi5r0awcv
 9pIDxo7SevC+pcVFoNDr0gzdK4xN1AxSKSWkGflml0yO25SOQEzN3hjA+TE1NYj5bYw2/0ED2JleL
 NxEM2Z5GB2/RcAUbBykPGJNOk2c7k0+GTJIjrohpZDiX3TX4rzBawj6UpLs1K+I+hfuQ=;
Received: from mail-pi2-f7.google.com ([74.125.227.199])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfWnN-0000000067O-3gyY
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 06:22:55 +0000
Received: by mail-pi2-f7.google.com with SMTP id
 41be03b00d2f7-ce1babedddaso1600463a12.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 22:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797834167; x=1798438967; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=;
 b=NEj7Hj+HGvoXzs27A3dfCcF9127ucm/OJCIS7LGypD9NCzHZAg+Cd9dCuufQ9Tm7YS
 XSxzsE0pyTQ+OqHuR7bO0jUxUEgWpAK7H4neBUI/oHDz1F34eAfabsNofzazWP4Xu2rE
 gVSrrUr3Bm7nhJFOKGrnZFSkhCx+kCqwcsAWdb9yim7oiw8eM0qcPYsRE0kBA/CHlliz
 Sci/tpf0udwEfjm1XYZmLJOgAnayKCI8Ke90Z8eZZK5e/zZ5WUsKVx/fTYf/I0IbtOgO
 PJ2ZIESULLj0pKFRjCnwrarlL3PNplflbYThHpWrLdD7BBKsGOKZLlmC81jviNY8mbzj
 7ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797834167; x=1798438967;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=;
 b=gYhctUuvZZi/9949P721/BgZHKLjElBNorZjgHJchQyZlxPJuvyxbHt5LA+9i0g5DG
 yv7FMxapTfKDwrsidCwuwZQjC3eTNcg9yAgnXewUApjlkB0nL0XpF7xvnLIGielihoQK
 B4jmE6FNy7kDjaz6rQZNKLCzOUD+ACY5z29CYq26ZHp6+GTLAdUE0AlgNiv2rrWmk0s0
 xWhWsbRbEvKubFAuXHln9s1XssqVXveivgS09MaxZuM/4mpkIZcHCxXfAxhKCfFuo+MF
 CclprdzilbdEaITMaVNC3ERP53cxoXpfRwhy9FmdP2q4Tf9lPpClKQhf4WZxWI4vJu3H
 3Bvw==
X-Forwarded-Encrypted: i=1;
 AL+hErHGYY+g7JF3l00CYSMQ0PUbhvxIx6AsERf+Tmk/5Ud4aZf1c7RwJwqc5Da0PnMhsTBeDyZcGnkI9zbtNgKt8+pH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEtyUK7PLAJnIfNTVagNnmlRCiiVGn4ibUCGL7k+0XWzie+Xs3B
 Gy5Tj/nT5EFL+NEmcFh3Jpsf1Fpcc2KDqtTl7oA1jsvU7cKgW4c698/9TGUx+VBFM4U=
X-Gm-Gg: AZFdTZf0RFaqY9N8YIAFWy5y1sBKAO4WF7R4dNI+it5SXy07tpdcdAkWqg2umCNL8vk
 k57E9uGzFfAblSPhxTpuGqsB63DqbmHcQ6cKEXKuB33MNY1DdPvoCLsd5d/cIaWGtLIgveCgIry
 IzKpiuVWhpo62TfoGiuR4FgxZR3iO8R+xhZh9S2W6GrV7/IECCrgUSq8nuATu2s86UZhejz1Z6G
 OvA025fnryYUR7ZA7y4WOSObsQr1UWL/3yBQ72RB2ILAioiKWouCh+9RkhZrbP8yW/ZqEfN242e
 WVcDE1gQBWcy8a2flMSPc8mB8kMgZ0Rh7G/z0WO7TnZaS2JvqmvcBb6gyytU/fKPtI5WZRdhMfF
 6C0/iaKxBJETMocRvlR3oH7t74wiZ8W9zIwYKb5Fm/LPbwanmk+6aYR2bpRwcF2bL6y/q6Mn6XR
 1d/oBhGO/21de4mohnFxMNeUgZwybFMovxkcg3SKtsZN3Eoql9WYXlmdnSQfMPylwKtycLoe++L
 fL9sAZFBC+NTUvojJvA4DJqFJSpqEAvjJKCKBUlTDPk1b3qPDkzNY/5p7BDBmCoNnCS60xbsMgZ
 0ViOdhnQ4HwUh1Onp90h4bZj33SRomoj6syMPBLLkfCejHVvOotppZw18j2cPFwT7DjwV9libkJ
 1Ir8YvSgkVBKD2lAVnAroi3aMsB9dzOUrNA==
X-Received: by 2002:a05:6a00:1390:b0:89d:eb23:4e83 with SMTP id
 d2e1a72fcca58-8f246da4d47mr4718575b3a.30.1797834166891; 
 Sun, 20 Dec 2026 22:22:46 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623b244sm4507346b3a.12.2026.12.20.22.22.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 22:22:46 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
Date: Mon, 21 Dec 2026 14:22:27 +0800
Message-ID: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212163756.2906324-1-luojiahao.fs@bytedance.com>
References: <20261212163756.2906324-1-luojiahao.fs@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfWnN-0000000067O-3gyY
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject fallocate() on compressed files
 with released blocks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, Jaegeuk Kim <jaegeuk@kernel.org>,
 Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

Hi Jiahao,

Thanks for the patch.

The new check only relies on FI_COMPRESS_RELEASED.
However, this flag is not cleared when compression is disabled on a file.
In f2fs_disable_compressed_file():

	fi->i_flags &= ~F2FS_COMPR_FL;
	stat_dec_compr_inode(inode);
	clear_inode_flag(inode, FI_COMPRESSED_FILE);
	f2fs_mark_inode_dirty_sync(inode, true);

FI_COMPRESS_RELEASED is left set even after FI_COMPRESSED_FILE has been
cleared. Therefore, this patch will make fallocate() return -EOPNOTSUPP
on what is now an uncompressed file.

Maybe we should also check f2fs_compressed_file(), for example:

--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2373,7 +2373,8 @@ static long f2fs_fallocate(struct file *file, int mode,
 	 * without the accounting F2FS_IOC_RESERVE_COMPRESS_BLOCKS maintains,
 	 * leaving i_compr_blocks stale, so refuse it like a write.
 	 */
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+	if (f2fs_compressed_file(inode) &&
+	    is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
 		ret = -EOPNOTSUPP;
 		goto out;
 	}

Thanks,
Nanzhe


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
