Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8E3606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lh3+cizp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JjM4y8KC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gN6i/Fjp;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aF3CbX9t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yj2IlcOiAH+Bp7ZLVmjcXmBGocgOiqupgwRMQ+KW3t8=; b=lh3+cizpbCIl9kWHBfU/79yM3x
	fgXo5udqs5lbB28w1nzNisYmvO8bxWQ+/L54R+Bpe+ia+erliPRIxhZdBmqay5GSOXigHKtyCMAK4
	u2iuoV92h6uUYE4SgiDEuzVdPbMzX2lGdpBzcXNLcLjKr/8t+WiC1aISIzMLX4SR3bAI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcABx-000000001Lv-06vG;
	Fri, 11 Dec 2026 23:38:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcABt-000000001Kj-3aGm
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:38:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BEnDNVMpGkWqKFUcOvEjwn5kMfVphSmGysv52yrwjDg=; b=JjM4y8KCsbuSk/c5Ce1Lkk5ZRl
 6X2bg6VQ5dFaEZdfI0niFPxInKcbunFYjWdV8sK95a4ULU5NU3B1hpbCgwEbjZ2l4oUEu7q22wvOB
 CmBLC5cOjmJykQMX9sy6Y9b7dz6bB4l9xVLKQuptRIKSDQ0jIR22K7rdKoyi/SoPIA5Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BEnDNVMpGkWqKFUcOvEjwn5kMfVphSmGysv52yrwjDg=; b=gN6i/Fjpstq49U71LhRSlW7G5O
 s571FMCH/g4pzYUsQZ+RewnrKYcm7asZLuT9W7GgKpVL3PSYmVI5e3K4TlZDmJEukA338Gs2OCsfP
 g+gcCnCqhcLRsZlIY7Vnb9X+n79UXbBG9LoeXkbS6w4WmdnnfXOjrHVOaFom8/F+uTpI=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcABc-000000005WC-3IKJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:38:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3599B620AB;
 Fri, 11 Dec 2026 23:37:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D6A1F01563;
 Fri, 11 Dec 2026 23:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032274;
 bh=BEnDNVMpGkWqKFUcOvEjwn5kMfVphSmGysv52yrwjDg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=aF3CbX9t5wCGdms83lCQ7fFl2OgTX4NuVdl8Udi3QPnaOPEyPrB2Hb/ZrgN6U7ijj
 i/Cr8nmo6UCu9wjYuOXEL2bpChSM4V7XRHzZwRA7QYcn5444iFuc4h+V5oMQzI8Crr
 ryWn1W/wEP41gQG5RZBU6ZmyTLV2JTahnIrNJ3dYxy0tYmme/yXIDorkWNLfBShCM+
 xID5NAei0URBVEj3667xriK9FarvTniOlFpFdaTsl4K2O93NPR/MkAsk5/YmBaEQKE
 q16d47phJOmg9z6qcjI7xb8QK+2zxQYA3nmKnUW/krym5NFT946OPmK7DQ6N3dkqnA
 ZavEBUg24QB0Q==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:17 +0100
Message-ID: <20261211233232.76047-12-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcABc-000000005WC-3IKJ
Subject: [f2fs-dev] [PATCH v22 11/26] xfs: don't read-modify inode flags
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: david@fromorbit.com, Christian Brauner <brauner@kernel.org>,
 Andrey Albershteyn <aalbersh@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The read-modify without lock and inode_set_flags() is racy. Other
threads can modify flags in between.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_iops.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index e04b7d9d212d..8e387b748fdb 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1406,6 +1406,8 @@ xfs_diflags_to_iflags(
 	struct inode            *inode = VFS_I(ip);
 	unsigned int            xflags = xfs_ip2xflags(ip);
 	unsigned int            flags = 0;
+	unsigned int            mask =
+		S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME;
 
 	ASSERT(!(IS_DAX(inode) && init));
 
@@ -1417,15 +1419,17 @@ xfs_diflags_to_iflags(
 		flags |= S_SYNC;
 	if (xflags & FS_XFLAG_NOATIME)
 		flags |= S_NOATIME;
-	if (init && xfs_inode_should_enable_dax(ip))
-		flags |= S_DAX;
+	if (init) {
+		mask |= S_DAX;
+		if (xfs_inode_should_enable_dax(ip))
+			flags |= S_DAX;
+	}
 
 	/*
 	 * S_DAX can only be set during inode initialization and is never set by
 	 * the VFS, so we cannot mask off S_DAX in i_flags.
 	 */
-	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
-	inode->i_flags |= flags;
+	inode_set_flags(inode, flags, mask);
 }
 
 /*
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
