Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E56D606A68F
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YomSI89e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BiVHl/yX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EXeakNkL;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYW5sLRT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M81+r3+JgpdiFbaz9RSSbOVJdXOUjKP/dUgHzbtOV+A=; b=YomSI89eVeRZJ1xg5DdvPjgUvl
	FO5N27EzAb0VKj/fi4K/tw+9a/3IOOtoGDnIjyP0urbS/tNHKmW/maTscjQcuneQtL6m7omr1TzGn
	f0D8SA4u4uWHP/mNInnMNrT0qoadSh3w0OKwUi8mxYHUmW5iXTIYtbwq9o8RkwVfyEUI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcnis-000000003gK-0Ski;
	Sun, 13 Dec 2026 17:50:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcniq-000000003gD-1EbK
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:50:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=; b=BiVHl/yX/PrI0qATFcKzfhjPYY
 6fJlzUQJpNQiu0HWEi0DO4FNfJllcXgq02Y4KHtmy4dsYUH9GiyZx+B47atgxguVmDdfgE3uc+XRr
 5sjX3YvyMbeQxz0tgRVNzjIJ+akR3Ld8ujp/Aza81Xk05l5UPCJphmpwrx9IiRSmDqqs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=; b=EXeakNkLGI+PmK48LiU8AX3pRJ
 V4lPuYqu01POorIzASpGu7KzFJeBX7bTryVmzyGsCb6LQHTMxQ4ll/S+0ShYWGG0k1w2c0PhKXOzB
 sZQr3hyZEBnT+ZFbnv7N6/azDzKZqmdBfTSL8LKAbnr8DXuOWw+AjP/ZQOEwlE+8CFwQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnip-000000000L2-3Zni
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:50:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4809960DEC
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 17:50:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243DB1F01562;
 Sun, 13 Dec 2026 17:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184250;
 bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=VYW5sLRTexZSWgt0fGiSUtPwChwYGWRtDT+NvyDsysZOrxPF8z87F0UkMxtF0mqwQ
 fZYLr3WUY7jCSa+Lz1WQiIRhClUo9DGhxJfzGcxOD4If8bqGETGUybmvXXhtrlISTi
 Da5tisVbhXrefd8Xo0R+GKq83YcG9k1v96z+1AUvcjCipTIeM9Bb0b2VPoZxFPETrq
 QYtel0srwRP0VWSSYzBrppsDLZo3j5Hq9mB/J2cPa1vvFWJyI0Y5SJj+5So2RJbPdi
 RMNJYWzgyh5vcLkzztRVzH7xIFQWDgDR7MN6487JnzERg5IFHDd+5Iohqu87FdUBly
 Bt4q6BnzHUinA==
Date: Sun, 13 Dec 2026 23:20:07 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-f_fsid-v3-4-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=732; i=asj@kernel.org;
 h=from:subject:message-id; bh=nIkZshHbt3MKNDVvOkQrLzTx6+vumanQm1kGiOipc5k=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj1Pk0vLWMGxSn0+31XNE+LyXPdqAjwMD99Izg3wL
 Hm2Z/2KjlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjCRdXsZGX5UxXRJZEqeOJxw
 3rQ3W3XmrxJflmnWlq8YKkSZJX+KX2P4w7Ewr9hrw1WrRXu3sf6Z87ema0PzjELVYI9fnUetrzB
 /YwIA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcnip-000000000L2-3Zni
Subject: [f2fs-dev] [PATCH v3 04/20] fstests: add FSNOTIFYWAIT_PROG
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org, zlang@kernel.org,
 linux-btrfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Define `FSNOTIFYWAIT_PROG` for an upcoming test case that uses `fsnotifywait`.

Reviewed-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/common/config b/common/config
index 69e5d83319b8..76b43b8c6ad9 100644
--- a/common/config
+++ b/common/config
@@ -242,6 +242,7 @@ export BTRFS_MAP_LOGICAL_PROG=$(type -P btrfs-map-logical)
 export PARTED_PROG="$(type -P parted)"
 export XFS_PROPERTY_PROG="$(type -P xfs_property)"
 export FSCRYPTCTL_PROG="$(type -P fscryptctl)"
+export FSNOTIFYWAIT_PROG="$(type -P fsnotifywait)"
 
 # udev wait functions.
 #

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
