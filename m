Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8FF606A335
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jZYX21lR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=M/xPZrFx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iRMXh0M2;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk25VYkW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ITMe82KDjkXwkjpQ9m2nDP8JxTKPD/ot+ja7fqc7fUE=; b=jZYX21lRyf5oU/GS9cQcdESdTi
	Fd1nrnDg6tjAYk5kdKQ3ejovEh2ih9hTHbudT5x7DlSez4aCfnQw4c0nEfHU3oY2Upgn4SRC1CsD0
	w/JAXvFienviLtorQu+Ie2jwZR2kk0XolPvQhXQ+7gCSFCack4XzQXkAnwXGquP+GfK0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcABE-000000001Ik-3nS4;
	Fri, 11 Dec 2026 23:37:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcABD-000000001Ic-1wSM
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=; b=M/xPZrFxHdjsVv+S+eVTq3ARvf
 fT7wLAbMsDLrVRw4acQBSozm4crdEIRbG3XUngSeCWKVqdpjV2jp6/ZF2jBdocJ8xLH2Wi1BWo3/D
 Kr0ZcS18OstSjMpztdXH/Y1eAhvJiBn3ErgoF3OKqo9cAgsZR4FQ9+V92Qi4VrxwalOQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=; b=iRMXh0M2N2KwzGycV6edQcW6Up
 HEtBr5fWaawdA8piknRRDA5Ym1AZIw0EIrv9ZrgXCx1V0NfEdMaCcYc7CaaXcOpuZWAlHJ1weOjo1
 +oI63jvjOxEUrladEYhO/ahTIdOeIwfMxJRJk7gwDpPrdTXA78B+NURwkp0YwW6SRyWU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcABC-000000005UG-3ZGb
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A8CF4053B;
 Fri, 11 Dec 2026 23:37:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582081F01567;
 Fri, 11 Dec 2026 23:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032249;
 bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=mk25VYkWyuSWsqOMnkUHz/21ms123rANeEVx1QcdB9fag3p28Av4+FCP88Kiscgw9
 Yan5pNYyWhXTnlHxGG+u9AArqm/ttbNPpsRcyDpaN2ustqj3+SliPLPyrMRvXsZCpX
 HPe4IXF+bM8EDk5mIxfsyjnOmj+ijKovdgrbhtKgxVLFAHvJaPqcMv7/NkwcGr0Oa6
 wSHyZkh1Q53ty2MBgQk5HWepb4tHsPEoy5U+SYvO8/mtWlFgeksqPZDu8xqxmP2izX
 IugIaIeZYRDb+OiASog7EJ+uf78jP/3Xzew6LM7CwLTZMACuy6MWuSplzFzNSzlMKE
 493GrJ4R64B1A==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:09 +0100
Message-ID: <20261211233232.76047-4-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcABC-000000005UG-3ZGb
Subject: [f2fs-dev] [PATCH v22 03/26] fs: strip FS_VERITY_FL from
 FS_IOC_SETFLAGS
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
Cc: Boris Burkov <boris@bur.io>, david@fromorbit.com,
 Christian Brauner <brauner@kernel.org>,
 Andrey Albershteyn <aalbersh@kernel.org>, David Sterba <dsterba@suse.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
Filesystems could return verity status with GETFLAGS, attempting to then
pass FS_VERITY_FL to SETFLAGS is not allowed.

The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
doesn't work on BTRFS for fsverity inodes.

Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
file that didn't have it before. This fixes get-modify-set loop for
BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
file_get/setattr() path is fine here as this flag is cleared right
before fileattr_set_prepare(). The future fsverity support in XFS would
also need it.

Cc: Boris Burkov <boris@bur.io>
Cc: David Sterba <dsterba@suse.com>
Fixes: 146054090b08 ("btrfs: initial fsverity support")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/file_attr.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..f4f5ae465f1c 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -199,6 +199,16 @@ static int fileattr_set_prepare(struct inode *inode,
 	if (err)
 		return err;
 
+	/*
+	 * FS_VERITY_FL is settable only via FS_IOC_ENABLE_VERITY; never through
+	 * fileattr
+	 *
+	 * Treat it as a no-op so the FS_IOC_GETFLAGS/SETFLAGS round-trip
+	 * doesn't break for other flags
+	 */
+	fa->flags &= ~FS_VERITY_FL;
+	fa->fsx_xflags &= ~FS_XFLAG_VERITY;
+
 	/*
 	 * Project Quota ID state is only allowed to change from within the init
 	 * namespace. Enforce that restriction only if we are trying to change
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
