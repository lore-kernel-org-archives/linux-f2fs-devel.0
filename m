Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3EA606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dy93cHbD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Jz7EPJQI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ivsYaDtO;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk1mWawb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SaVfVWLm0g4C0cXv8zashwFWbZLPXY95R8+uFetCRSk=; b=dy93cHbDA63/zXHyy2xaCdVx+X
	eZZmr6STnfTIwXgMxBDoFJXawMbCu6RIskRGPZJaNoMzKPog9WPNQZB+3iFVxIG9RA/1LhOQY7SJB
	1US4OPhp4yjGMnmC+UupFzEKfBZaGtbfMmsjVY5qaKHlgLZZEMnICAdZ7YQeuD4PVSw0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC8Y-000000001uw-3SHz;
	Mon, 28 Dec 2026 14:55:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC87-000000001rd-3OA8
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2KMRiHN8eyOXiCicc2RT2YEgrGd3k5dbBXbJL75P93M=; b=Jz7EPJQIo99b4oN/nLNosjM381
 Hh89LbTskMsfOjawkj3+GhyZT0WLd9iafjm8IFJ6rrUF2IXTi9s9NwzJijiQw9KwbfFjYgFaB9QBQ
 Rz/hyQZmvnh9plrrpG6CEL1amKJYD3k+Qptrl2fdjaOilw32SZ7Aakiq9G1chcBRrscI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2KMRiHN8eyOXiCicc2RT2YEgrGd3k5dbBXbJL75P93M=; b=ivsYaDtOalkECxnBIGsflc2dM/
 Wf22vwMkBicLc09Fu6O9B0EiCh0imUfZE8fEllINNs/xDUqj9vNucOA7XzkX7Re55cONcocqYj27J
 BwvnOPcw2DLFh09NHavY7usZlL/8o8Y4a/sr/LBCsBWPCHXO5Fn6c60CUQ7O5zFvBRNo=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC81-000000003hT-0Ibf
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C1A9540101
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:55:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501351F000DA;
 Mon, 28 Dec 2026 14:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469707;
 bh=2KMRiHN8eyOXiCicc2RT2YEgrGd3k5dbBXbJL75P93M=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=Bk1mWawb0HauBWzoVnIptdkdcOUmQ2d3CDuhmq3yR2X8pG3XSGwyPjvu8kpDnjVYx
 kM874Q8fAT2Lkir4kHHRO7ZYLtIDLukMJ2Q0ZTAiaCtU4TziqrullEiCjxmgLjLD+S
 ZTjc5vAmfjXgM0STZt8q8HDMEXiH74BCpIw02Sb0atiJx+Mgs1rvMfeOuouRKl/k/N
 0EnppANazbRoJLaILiIzzu5MX6wlOsoaUuyGYZa1NT8+a95owWsOLloZVwg0IeuTv2
 KUpcVXYWMCoNirF67n1vEZV6/yIgw5WOAWl/7ebsBKXA1NVHXD8f4UJMvunbeZp/xF
 gbGAqcLHTCQBA==
Date: Mon, 28 Dec 2026 22:54:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-8-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1367; i=asj@kernel.org;
 h=from:subject:message-id; bh=sbrpC76llF7OUy5tmbewah/78qfA05QT4U798/Qf3tE=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKsxUFH/s73Jx/1XeOKPjr7BbnIP5lOjOj3Gztxdfr
 fXYby3UUcrCIMbFICumyDL3o3H8u54ZjVbnJ96AmcPKBDKEgYtTACZSkcLIMNdwwqlVt9ZEpk7T
 2ff2U9XJ+tnb97MU6oeZ7erNPCPH7sLIMMkmneXBvaM289ZPtVyoeF/szOcz+xcF9f7ZyCGeK7x
 SihEA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiC81-000000003hT-0Ibf
Subject: [f2fs-dev] [PATCH v4 08/19] fstests: introduce helper
 _scratch_mkfs_uuid()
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

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/common/rc b/common/rc
index 066d20a0440c..b0fb401a6afb 100644
--- a/common/rc
+++ b/common/rc
@@ -1449,6 +1449,36 @@ _scratch_mkfs_sized()
 	_try_scratch_mkfs_sized "$@" || _notrun "_scratch_mkfs_sized failed with ($*)"
 }
 
+# mkfs filesystem with a known uuid
+# Input argument : none
+_scratch_mkfs_uuid()
+{
+	case $FSTYP in
+	f2fs|ext4)
+		if echo "$MKFS_OPTIONS" | grep -E -q "-U"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" -U 12345678-1234-1234-1234-123456789abc"
+		;;
+	xfs)
+		if echo "$MKFS_OPTIONS" | grep -E -q "uuid"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" -m uuid=12345678-1234-1234-1234-123456789abc"
+		;;
+	btrfs)
+		if echo "$MKFS_OPTIONS" | grep -E -q "uuid|-U"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" --uuid 12345678-1234-1234-1234-123456789abc"
+		;;
+	*)
+		_notrun "can't mkfs $FSTYP with uuid"
+		;;
+	esac
+	_scratch_mkfs
+}
+
 # Emulate an N-data-disk stripe w/ various stripe units
 # _scratch_mkfs_geom <sunit bytes> <swidth multiplier> [optional blocksize]
 _scratch_mkfs_geom()

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
