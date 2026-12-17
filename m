Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D741606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=chWyRdKC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JkXUYfOp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jY5LzsDx;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luzDWyjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eR8tVXRINuMDQ9wVE/JFZ0v5ODKtdgk59P3TC3OYknM=; b=chWyRdKCcJBzJu1ZgXW+RsGlDf
	WBVfF34fZpSGbjbCfV9EJVbsC8K3QpPga9vbDL0gaOL8vLiQUuECMKYXHQxOpm31xJji3p3fVHgC3
	Ed/NrXNiqu0S1Yh2pppciBBL4MMtNYJjq8/aWLx5vsIYpd3oUhvMvRBJhF0iCW98ZApc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe9be-000000005aa-35h6;
	Thu, 17 Dec 2026 11:25:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xe9bJ-000000005ZP-1ejE
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 11:24:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Qqj8CecuULvGjJ0SoQUuqETE9RiLvjn1ubQb9qu+Il8=; b=JkXUYfOpdKXmr7YmupKX645S3n
 oikwD0lkCwYgGbTUL4sMP+fYAvIx1qF95YOfu4fhHy09XSx1/7XjGlCdA+jMPAvDhqHBHj4QQvaNe
 axTcleVhFVNwMq8EcQEqbIzkEr4DE0PuxKMbnqDvWThnQ0C5me0gpKLOc5NXDEkORiTc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Qqj8CecuULvGjJ0SoQUuqETE9RiLvjn1ubQb9qu+Il8=; b=jY5LzsDxo1rkh2Gwic26sem4+K
 9/cT+lgvZrvfKAs8vtpgVXHFSVaihhl3yIWRijubFn59PjBuYDBw8l+UI2zwALS2Fnf5QLJH+xwiO
 YuMy9IckRSXoSmu7X86ooaN+4KmdgdUBviYIeXyuYNmlQYUjYfC6ol03RUPHe8bQK2sg=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe9bB-000000006OQ-1Cle
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 11:24:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B5A0F623CB
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 11:24:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D921F00936;
 Thu, 17 Dec 2026 11:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797506671;
 bh=Qqj8CecuULvGjJ0SoQUuqETE9RiLvjn1ubQb9qu+Il8=;
 h=From:To:Cc:Subject:Date;
 b=luzDWyjl8C8TtQy5Y0JlBn4dgb2w4hN2QjkA+SUReBTRIlVqlS06fMwyy11E+NFxH
 PiEsYullX8Gl7/SVThCen4Opm/mz7jFAiHClSltpUqcBTLQltf/DKdsIHn77TLnCFN
 rGDc5j7ZR0FJJZ5ISeZxLmqsDk5m806DKSERNaW8hV36f9hDtRi1YVifrA/LpG/xmw
 GIqx70ZaTEZQ5GUUDaycwcPBlOb+Doqej/EbkP7YI2wODkPNz0znGndE9uSfgO2Jzp
 ZwFawGUVSTScuAcLmGrPLXohYG5okraXotag4CFJGtjCk+LsUXYgxDpV1km2CkFSNJ
 bcc5PA+RvaanQ==
To: jaegeuk@kernel.org
Date: Thu, 17 Dec 2026 11:24:28 +0000
Message-ID: <20261217112427.3621260-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xe9bB-000000006OQ-1Cle
Subject: [f2fs-dev] [PATCH] mailmap: update entry for Chao Yu
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

Update my last two email addresses in mailmap, it helps to let people
find me w/ different email addresses signed-off in commits.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 .mailmap | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.mailmap b/.mailmap
index 0d05be949eff..5f40c527e3b6 100644
--- a/.mailmap
+++ b/.mailmap
@@ -204,6 +204,8 @@ Carlos Bilbao <carlos.bilbao@kernel.org> <bilbao@vt.edu>
 Changbin Du <changbin.du@intel.com> <changbin.du@gmail.com>
 Chao Yu <chao@kernel.org> <chao2.yu@samsung.com>
 Chao Yu <chao@kernel.org> <yuchao0@huawei.com>
+Chao Yu <chao@kernel.org> <chao.yu@oppo.com>
+Chao Yu <chao@kernel.org> <chaseyu@google.com>
 Charlie Jenkins <thecharlesjenkins@gmail.com> <charlie@rivosinc.com>
 Chen-Yu Tsai <wens@kernel.org> <wens@csie.org>
 Chester Lin <chester62515@gmail.com> <clin@suse.com>
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
