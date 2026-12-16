Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC93606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TGnGoqag;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FrNfPy5O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DLefafvu;
	dkim=neutral header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=bpu2NySK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ef1tRfl+F1pdT6RLMSk/tf956wQC2xySirMbk+lSezc=; b=TGnGoqag2lvMJu8l0S205rpTEK
	d2ycfWZnnspsC0V6eFe1Af48Qz0p/tfrLLLvk+ufnEtXm9d4r5VMYlQO764NzpwMdJ6TQhPL2DZFF
	VhN/8mice+5APN0xCZdiLkCG+dgmTLBTUBFu4O1oxBor6XuOHaRa4yOha1JUy19O0sFE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdhs1-000000003Si-3zJm;
	Wed, 16 Dec 2026 05:48:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <Zhiguo.Niu@unisoc.com>) id 1xdhrp-000000003SE-0wkW
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:47:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2h9zsKfvQc4EMjrhS+CYmOADdn9+r4/5yaslej3tYPE=; b=FrNfPy5OVRb3lz9Lhsu7hu9WLu
 5AQFfRwOQtvBdnS+pmLmL1yR6HVPR8vTujrRi7ZaeQhdDYaBMldLA8eC6+97JKKR/W9zmMTNRvCV9
 GGtl9c5IY1/KBwLymmZz0l0S15C4DqGLwEoyRY6+8+59gvHNVdVoYp6PWAi+F9LF9I+4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
 Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2h9zsKfvQc4EMjrhS+CYmOADdn9+r4/5yaslej3tYPE=; b=DLefafvuRBv6irwmLA6nNiL0T3
 7jmF1XEnWigJ1R4OQDECNekc5ki72/BIatYcvMaVhwSB4A4DpyrrHlr7Ri2uMM1LyIBEpX3MbOzdI
 1K9x8yQLo6cLOvjlNqVIPzAbLL76CNMaaMan6khZzuvaGIoa+DPWawjFZ31ymrqG2/h4=;
Received: from mx1.unisoc.com ([222.66.158.135] helo=SHSQR01.spreadtrum.com)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdhrm-0000000013P-3ovE
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:47:57 +0000
Received: from dlp.unisoc.com ([10.29.3.83])
 by SHSQR01.spreadtrum.com with ESMTPS id 6BG5l2Xa016412
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Wed, 16 Dec 2026 13:47:02 +0800 (+08)
 (envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
 by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jq2wJ1pdPz1VVX;
 Wed, 16 Dec 2026 13:46:24 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Wed, 16 Dec 2026 13:47:01 +0800
To: <jaegeuk@kernel.org>, <chao@kernel.org>
Date: Wed, 16 Dec 2026 13:46:27 +0800
Message-ID: <20261216054627.153037-1-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: SHCAS03.spreadtrum.com (10.0.1.207) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL: SHSQR01.spreadtrum.com 6BG5l2Xa016412
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
 s=default; t=1797400037;
 bh=2h9zsKfvQc4EMjrhS+CYmOADdn9+r4/5yaslej3tYPE=;
 h=From:To:CC:Subject:Date;
 b=bpu2NySKjD3peW/VpZgbnkI2H+iFiyD+0r01KR8oRm0WV29rNKN14kINJsaZV9V8t
 uqXS1Jy1lGlhGB+pEjKo7gD1YiPq/zJo3b3DhJaAXJkuQlAtYba5e/J4VGMSMNJEYW
 qUc0axR1GNPkgxmg3Eh6zvuHa4UsLOo7+Z49eHQXsB48vmV0D0vSYPlLhzMQFIREhP
 3216V7qbH8roW6DFXFpgdVs4G2HpRPa767dkw+wJ9ij6vhs2rp2xGx1uQX59xuL2s9
 sZEtD80AI7bblQBGV991f/gW7vrE2HHIrh2kzPmnC9cxLFp4amNK9Kof1EcWjkRUd3
 d2fIcxocsZ+bg==
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdhrm-0000000013P-3ovE
Subject: [f2fs-dev] [PATCH] f2fs: fix LFS remount failure with
 ipu_policy=NOCACHE
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Zhiguo Niu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Zhiguo Niu <zhiguo.niu@unisoc.com>
Cc: ke.wang@unisoc.com, zhiguo.niu@unisoc.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

commit ae87b9c2dc98 ("f2fs: allow F2FS_IPU_NOCACHE for pinned file")
allowed ipu_policy = BIT(F2FS_IPU_NOCACHE) to be set via sysfs in LFS
mode, as NOCACHE is only a modifier that disables the IPU bio cache:
in-place updates of a pinned file are done regardless of ipu_policy,
and the NOCACHE bit itself triggers no IPU.

However, the remount check still assumes any non-zero ipu_policy means
IPU is enabled in LFS mode. As a result, every remount (e.g. ro <-> rw)
fails with "LFS is not compatible with IPU" after setting the policy:

  mount -o mode=lfs /dev/sdX /mnt
  echo 64 > /sys/fs/f2fs/sdX/ipu_policy
  mount -o remount /mnt

Check the policy bits that can actually trigger IPU instead, so that
a policy consisting of only F2FS_IPU_NOCACHE passes remount, matching
the sysfs rule.

Fixes: ae87b9c2dc98 ("f2fs: allow F2FS_IPU_NOCACHE for pinned file")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
---
 fs/f2fs/super.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 830142e1a8ce..c8ed294ed74c 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -1839,7 +1839,8 @@ static int f2fs_sanity_check_options(struct f2fs_sb_info *sbi, bool remount)
 		return -EINVAL;
 	}
 #endif
-	if (f2fs_lfs_mode(sbi) && !IS_F2FS_IPU_DISABLE(sbi)) {
+	if (f2fs_lfs_mode(sbi) &&
+	    (SM_I(sbi)->ipu_policy & ~BIT(F2FS_IPU_NOCACHE))) {
 		f2fs_warn(sbi, "LFS is not compatible with IPU");
 		return -EINVAL;
 	}
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
