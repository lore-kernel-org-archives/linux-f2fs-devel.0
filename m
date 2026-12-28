Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28E6606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bB2teios;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RxKkicAH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MYgAfuKe;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLOfrWK1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M81+r3+JgpdiFbaz9RSSbOVJdXOUjKP/dUgHzbtOV+A=; b=bB2teiosfJPFQwJUbHjQxHqQOd
	/c/Ku8PmhkKQ0XYDl/Ki2l9+A81AXHo/h2onnFy4eV84X12cBtgPW5pbcsLa0MXW+Rgv3YtDwCT4w
	jwb/LBRvVjiwjgI2hiUJZMWkpIZLcL5+0jjB9Dlb7M6z6RhogLt/W3lQFPEt8eAU/6bE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC7x-000000001qm-22Yc;
	Mon, 28 Dec 2026 14:55:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC7v-000000001qV-2WYs
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=; b=RxKkicAHTW/JWq2lO8SUj2gv7F
 LbQgeC/ffblUFBYZmR6jPtoz4LHMiq1OTnesfCUjFMb44c8Ydbn23qk7tqZfQ+zbQkyt4/es1CcrJ
 VelkXZ+N3F5E34sM9xGJj3W/oIRtozmwyXa2/DGeGSmxvROMnu66UIonN3Q244pklI24=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=; b=MYgAfuKetjoimbjAenp7b1arQr
 /66bpECVGvGgtS7p5DVgsuRU92kXswwCsnd05x1jiYZEo2p/rU1E2JrelX+T4wqCOAfgcguwdQ61/
 XnanekQ39VJE2knszBo9yyAX4N46V+Wzrrm/OTATYy+SsStSNJWXoFWpdwkWnGuqsk9g=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC7u-000000003jH-0q9W
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8ABB061303
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:55:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFFE91F000DC;
 Mon, 28 Dec 2026 14:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469700;
 bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=VLOfrWK1UbnM1R59/7r0qWb/xszjzf73XKLKcXyUHAwIkwAI+Zpbkk0atKPmMC5c9
 ELfYg/C5TSb8BBgNOKCMbXiDPhbdXie2lEx6kNsAWpJhD52cJ2mJjyu4/6s0vSR/sr
 GRHDRHkq2DXMtzScWcyu9VcJPLTRegdk4oeY69EIHc1v8JNVvx2FUdGnJO2X/r5sts
 iE4udlmub3XZSJ3u5ZAeutlyQss+dOd6teOg2FYF0VGrYytgyPiRiwjd1y6y7DfC70
 mMZhseIbmh79MXmkvXtrMAhHUhshICiiq+dHY4MuPtxur+9CxaE5XfNHeqDn9azhDr
 Qx3OsGbVfbwGg==
Date: Mon, 28 Dec 2026 22:54:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-4-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=732; i=asj@kernel.org;
 h=from:subject:message-id; bh=nIkZshHbt3MKNDVvOkQrLzTx6+vumanQm1kGiOipc5k=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKkwiFK1+p8q3OHcqvJc6lin09MT9s7NSTrMnzFj0/
 IrG4n33OkpZGMS4GGTFFFnmfjSOf9czo9Hq/MQbMHNYmUCGMHBxCsBEju5gZHiis99FdY3odJ/O
 SW7G2bHdouUaKdN3vrkpulNMb8ppmQSG//XlR37zupjavNKZrGHxpfmXiIFtU55JUbboI99cZ6O
 v/AA=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiC7u-000000003jH-0q9W
Subject: [f2fs-dev] [PATCH v4 04/19] fstests: add FSNOTIFYWAIT_PROG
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
