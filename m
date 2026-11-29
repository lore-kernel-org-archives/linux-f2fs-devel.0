Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3B6606A69F
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 29 Nov 2026 01:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SGvb8f3q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jWXL++mt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lH2UjcJQ;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbEbOWZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=TO0wnsDZkaas4nVcYCIUIEgLuqT8oM2VIlBMF1Z33/U=; b=SGvb8f3qcejgG9O39+wM5noorg
	EsLB4jgIARZpZfV7jAB7PPP8LHrSplQwios87DRhIZsgme/y+v/ZUv8hckL2OTxaEK3roaQIhq/fX
	nLJcNI0A8pHI0i2zEFtTUsaEtq22kHcUSgfynTSPiwa5TXwwkaAX6m3sLlPhsdSLSg1M=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXTun-000000000MT-1skA;
	Sun, 29 Nov 2026 01:41:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ndokutovich@gmail.com>) id 1xXTul-000000000MM-3taT
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 01:41:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aToYTOfyZ89ty7oaS9xHHC/iXydcNT7iNghHCfQTYZM=; b=jWXL++mtYvZKpQK8Lpxb2JpjIb
 3e+8rABrbDlHAiQQWuflm86b8jZTwYsYMeUvpi613Z12eO7mdhMefJVAClJ2RrzdqMSROtVEEL2gs
 TkYMjN2fm2r/eYBpRjRavBPIiLll1FVkA4lUwa/uJdc/aLY7rq3n1hv/0X43fMx9pXSs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aToYTOfyZ89ty7oaS9xHHC/iXydcNT7iNghHCfQTYZM=; b=lH2UjcJQzcRlW8SbpzB5LhtM2R
 h408qdWLN9YTf76Zol3KwBVU4oyHop+9u11sx9CnpEKqiPi7vXiSRU84kKb6hjOycxoUqpPbtLY/r
 mQO3Pll6jICxLLUrR56DeMtwSn0zRjqBYUvbqofXJJBf/6Gyxv0wxGx7LokMhYpVLIrM=;
Received: from mail-qt1-f170.google.com ([209.85.160.170])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXTul-0000000088e-24G5
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 01:41:15 +0000
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-55ade1de0b4so105570371cf.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 28 Nov 2026 17:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795916469; x=1796521269; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aToYTOfyZ89ty7oaS9xHHC/iXydcNT7iNghHCfQTYZM=;
 b=SbEbOWZhE+2dvbT11oyrJ8FQYQvBFzl1DpN1fkweO3I3hR3K05Qxw+nWJOXsWLT26B
 dCs4MBr7agdz34pYcp54+49CreBPKX/To4uKfnG7fL1MnJvZ24sVxz/im30FTA6Zq40r
 vvo2vSQTcUaLzBNDfr8augyAxfPfQePI/AAXnAccWHDkwY7thAJIha/gcSfvMvWfK9mr
 cG5oMXSgBZhOvEbSetd0Mzx7vqVvciJrv8XqvAMvK52vXO/T/LenkaRG5NID9KUTwy+2
 GViIBvlb/a6zQLzpLoz2wI1ut36KcK60ygaBmae05orkyMyBFUVXDRXzaw5yPJ7wDSqW
 Q20Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795916469; x=1796521269;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aToYTOfyZ89ty7oaS9xHHC/iXydcNT7iNghHCfQTYZM=;
 b=l7eF3E7KOXZ8uHN/O+mM+bjMvAHLYKAHb3jcVvHuFdEjI1En5PFZQVKl6Mg6vjaxls
 XLzKV1dYger6aNFBVZoO3BH2Hyfiy3TfCx984ck+bYlFFX7DX1rrBZ4sLRx+6uzRDB5X
 pZQb+QfjSF59+vlAycazHWwge1mH1+NncNUjZsZ+wiQX/b6M6ujDB6RLfIVVi+getUNd
 UTnwgQ17W6gI3mL1RwQt5w4u537pxiTg3ogbucgfoREurFgKpYxq9wXdoMw4gujStXF8
 BzsJafqqqX7UkIsAfkoDIJSCl8cTniGRp+4J/s5DpWQGw/sojlYtbwNYMhh4UjZ2bboL
 QpyQ==
X-Gm-Message-State: APuU4Z++/wOzcFwMUzbvXqu2lF4EL0IBDdtH9W4N/UH47JEt6wRCVafk
 GdavvFulof9OnM7+X1YwJqc49GcMmzHj951V/735lWHkv750uS+Pc86WWJTrmeXGLSFv5A==
X-Gm-Gg: AZFdTZf/k4yLv5baiNnAYS0wYTnZjkpnahYmIADz6yN7qeJPPLIpvpSJgCdCgzlQsDT
 3RHJJwz4ylqVctQPIz4vWG5bUc3777U/dISPUTeABaDqgFsSZ4rv23p+aCjObAuBEZph0vRkuKp
 3uVcnfhhjNicjELTRzUKaeK8d/9r1vrg0RSoT714Irp8naISijj3jH2u5PW7icozGT/4EaSHR6N
 ii25pO8//RB+0XHCL3jbW9MXJxPB3FVa/SPNIfd57vxQ34W/zre/d/V0ZEvU115zk3w42nXfnGt
 O4zfAfqheX271KyWz65OMqaSiLZzpMdRrTYdUOqOKyn/zv212mxKtloAjZ59sVAa1VZmTaR/AOT
 bx/hrFwZy0nglX4osYl99XQd0yj/xvhLnsjIEx2QzRbdNpPpaqDccISLdn+kMuFXLB8jEzROKvn
 hdgUyPU6ckCYwJu+xyH9Hc4ejy4d9n/6o3oKj7WA0R/IlHA4FXRGLUTOSJCxZXp59pugz0GMjkG
 5oIO9jQQCdlAAZkIjDxD/3/BUiOJfkPT2zujSsWys9rwMw4AVOtLJ85JkU406YAQv0kTd1SfjYU
 JR110k4b/CewIvLKZapsc5rNflzyHyA9tI1fPzeHUgYcvElIZhVNnp/C5c+uXrjq63hlLBwpOsk
 zF3i9
X-Received: by 2002:a05:622a:1f09:b0:54d:812b:ac2 with SMTP id
 d75a77b69052e-55ddbaf14a6mr72382661cf.28.1795916469519; 
 Sat, 28 Nov 2026 17:41:09 -0800 (PST)
Received: from localhost ([138.197.109.108]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d7887bec2sm245599711cf.22.2026.11.28.17.41.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 17:41:08 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Sun, 29 Nov 2026 04:41:06 +0300
Message-ID: <20261129014106.57296-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xXTul-0000000088e-24G5
Subject: [f2fs-dev] [PATCH] f2fs: reference F2FS_IOC_SHUTDOWN in the
 going-down flags comment
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Nikolai Dokutovich <ndokutovich@gmail.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comment above the F2FS_GOING_DOWN_* flags claims they are used by
FS_IOC_GOINGDOWN.  There is no such ioctl: the flags are consumed by
F2FS_IOC_SHUTDOWN, which shares the _IOR('X', 125, __u32) encoding with
the generic FS_IOC_SHUTDOWN, while XFS_IOC_GOINGDOWN is the XFS ioctl
the line above refers to.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/f2fs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/linux/f2fs.h b/include/uapi/linux/f2fs.h
index 4409ada2fecb..f0a885ccde1f 100644
--- a/include/uapi/linux/f2fs.h
+++ b/include/uapi/linux/f2fs.h
@@ -51,7 +51,7 @@
 
 /*
  * should be same as XFS_IOC_GOINGDOWN.
- * Flags for going down operation used by FS_IOC_GOINGDOWN
+ * Flags for going down operation used by F2FS_IOC_SHUTDOWN
  */
 #define F2FS_IOC_SHUTDOWN	_IOR('X', 125, __u32)	/* Shutdown */
 #define F2FS_GOING_DOWN_FULLSYNC	0x0	/* going down with full sync */
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
