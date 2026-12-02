Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43CD606A696
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z2UlHxgF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FJcMo1qi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HFptTsi+;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yr6cieyG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Go9KQ5ZIalBsY8Vsd2SPxa0ctmLfo/O9etzmD76oQB8=; b=Z2UlHxgFAO/YRkw8IHmc6qeIIw
	Il6UJjlHHf6rc7FA19O3ND2Pzy/ja/QnZvvY1un1df/LfSEaKOGLVrvpzOg9m+hMd/zlAVbk6ULdH
	qqEHtFhcU/Yih0r7NWlllbNEyOOIN+Zjydjqq6iYz8yBloMceQF5qJpqup6Lk+PTRCKE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYnee-000000001Kh-2VW7;
	Wed, 02 Dec 2026 16:58:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xYnea-000000001KP-2jS4
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 16:58:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=twzlwyJ23NxxbtcE+HcFeHIhwUR8YWmq3G7IIGYHl9I=; b=FJcMo1qiAvmhN4DUnkH1Bv3SIC
 pPfSEdkPqt6tFzo9kT6twG2+jnZBvTz874TeX3ssOqEFIj3VRW3g0Hz3ENdr4Tk6GKFYdapNXhXWU
 zKj7b5vWu6hbSA5yFUk1fd5vt43A16UVwjYlJh79+QDaNwl386PpUgjX7c8xiVN/gMfE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=twzlwyJ23NxxbtcE+HcFeHIhwUR8YWmq3G7IIGYHl9I=; b=HFptTsi+zTCmSEZSZ31GNGbifV
 E2y8nalbqQK49QshjfvMhGo02oxvr4fcjFWVB9lIP4b/Xzsoyt4nQ3l1i4eznsq3zO2VkM9zreFNf
 9kPrGU4DfUkdlt5DZD40RA75whHeJ7eaQkpAdaglNg3sRZJPXP4J2aC5Y1dnLhyEeQ6g=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYnea-000000002Ib-0a2Q
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 16:58:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D3A79412D0;
 Wed,  2 Dec 2026 16:57:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1F91F00896;
 Wed,  2 Dec 2026 16:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796230674;
 bh=twzlwyJ23NxxbtcE+HcFeHIhwUR8YWmq3G7IIGYHl9I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Yr6cieyG8AwAA+mevNSF1nxzrn7VCpBN6TV9pAStc7p3/es21t4xCeq/1z9VR7h3n
 TP1iM2Xfh6O9hheNhUvAtLDk18EcdwhzzX+JKAa3zP/Xn4jpxxewiJn3R4/9QZFHj9
 SPMYwQxNEd72PmBswYYXnYKY+zBr5i4XRSI6T11DT8J8vVomtHIye2KpZbYE3bd1gd
 J2JvRipR4a+lrxdFcet6f2gmXfJB/Bz8ZoAB/0NXBKJXAENDIr6nn8OpG/ReCLTmDj
 3Jd+AllfgwATIdKF34UAfdhgakXfrevTfMJIdXY4fuikCqZ8ClEgyi2odlxaZFS2lr
 mI7Km/mIsNcHg==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Wed,  2 Dec 2026 17:56:34 +0100
Message-ID: <20261202165653.767961-5-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202165653.767961-1-aalbersh@kernel.org>
References: <20261202165653.767961-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYnea-000000002Ib-0a2Q
Subject: [f2fs-dev] [PATCH v20 04/23] fs,
 fsverity: reject S_APPEND on fsverity inodes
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fs-verity rejects enabling fsverity on append only files. However, there
are two cases when FS_IOC_SETFLAGS can turn inode append only.

The first one is right before the lock is taken in the enable_verity(),
making original check useless.

The second one is after lock in enable_verity() is unlocked, therefore,
when merkle tree is being build and after fs-verity inode is sealed.
This one is not critical, it just sets incompatible flags on inode but
append-only inode will not get any writes anyway.

Fix it by checking S_APPEND again under the lock, serializing this with
vfs_fileattr_set() and reject S_APPEND on fsverity inodes.

Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/file_attr.c     | 13 +++++++++++++
 fs/verity/enable.c |  8 ++++++++
 2 files changed, 21 insertions(+)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 81bf55f9b255..a5e436711008 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -2,6 +2,7 @@
 #include <linux/fs.h>
 #include <linux/security.h>
 #include <linux/fscrypt.h>
+#include <linux/fsverity.h>
 #include <linux/fsnotify.h>
 #include <linux/fileattr.h>
 #include <linux/export.h>
@@ -209,6 +210,18 @@ static int fileattr_set_prepare(struct inode *inode,
 	fa->flags &= ~FS_VERITY_FL;
 	fa->fsx_xflags &= ~FS_XFLAG_VERITY;
 
+	/*
+	 * FS_APPEND_FL is incompatible with fs-verity. FS_IOC_ENABLE_VERITY
+	 * rejects append-only files, also reject turning a verity file
+	 * append-only.
+	 *
+	 * Reject in both cases, after it has been sealed and while its Merkle
+	 * tree is being built.
+	 */
+	if ((fa->flags & FS_APPEND_FL) &&
+	    ((old_ma->flags & FS_VERITY_FL) || fsverity_is_building(inode)))
+		return -EPERM;
+
 	/*
 	 * Project Quota ID state is only allowed to change from within the init
 	 * namespace. Enforce that restriction only if we are trying to change
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index d820c8d348ca..8a469ddf76ba 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -238,6 +238,14 @@ static int enable_verity(struct file *filp,
 		err = -EEXIST;
 	} else if (fsverity_is_building(inode)) {
 		err = -EBUSY;
+	} else if (IS_APPEND(inode)) {
+		/*
+		 * The check in fsverity_ioctl_enable() is done without the
+		 * inode lock, so a concurrent FS_IOC_SETFLAGS could have set
+		 * S_APPEND in the meantime.  Recheck it here, serialized with
+		 * ->fileattr_set().
+		 */
+		err = -EPERM;
 	} else {
 		err = vops->begin_enable_verity(filp);
 		if (!err) {
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
