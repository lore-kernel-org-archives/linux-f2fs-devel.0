Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2862606A686
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LW/5mKlJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=C6HI4EHq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NseU3Fzl;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccI2cb5l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pWCQ4sNgvbcYR8BEyK2BUvIMjj1dXMdgSTFwa9PW5yY=; b=LW/5mKlJYE3nD9Lq0d72Zw1kEE
	ACA52IxHPE94gPwFL/vyW1Z4shpnaTBSoPwj/I0YLdb+m5r4Beck1S6zhZXBZ/9k5IFCxvmGpFXY1
	BeJ13DQEQ2WlwL0vrSa0HjKG5nTGRs9ZNvUYFP/z4e1eXSo1kme4dJefAyVgXmk4/2P8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC8R-000000000OC-1bMl;
	Mon, 28 Dec 2026 14:55:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC87-000000000Lz-3NuX
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fP/GPcVvfEsNJsSASkSarsrMMKB/ShWJvcaJr3wYyNQ=; b=C6HI4EHqJcdbkpUgjhUwnqFQ4G
 occvP04as3DXxOFKurbb0rjeuKgNwzkFrmwSELX8kp8ihPYClvN90hsRncyAx89QY61XplAhQraec
 pHkxTN327FgaqXwZqpvDTJREfBin5Jqe3abipHqqDUaU/zl8kTW23ycvaO5J9KTOqqgI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fP/GPcVvfEsNJsSASkSarsrMMKB/ShWJvcaJr3wYyNQ=; b=NseU3FzlWdhDqdVBK9EwX+b+iO
 vzYgh+MRyz8M8nK95/qrp/wo78tgO57erlyxR3YAZ69OqBW/WpyimyIgono1Ic6L3/W13rqD5vktR
 KIHnlHq3mg6LCjlS/mGOUiIXrcJoycSOaO8cXVhGwOYE2lvjS5Lsg+tZ2BCUPDxB40qQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC85-000000003jr-0OMb
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02B8340122
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:55:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8541B1F000DE;
 Mon, 28 Dec 2026 14:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469716;
 bh=fP/GPcVvfEsNJsSASkSarsrMMKB/ShWJvcaJr3wYyNQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=ccI2cb5lL+P8HOxwjRIhqkkknwsMhLD77N5+hZ1+7xRFQC/vDix5u2C2gdLUdp+aH
 XulA3aqZ+FRf9Rpg2hNGwI2aJhwl9kU75Owp5zHTuJalBA0agwX7i8XgU3DumlAdQD
 fmc5Pk0G5Ju5AhapVlZOREUOmm8cFM/YHwM/iARvqQpDDA1UUzBLGWQBQ14eNxxWhE
 ez1Sb9mKdhQgo8m5SwasrHJ+utM/6Rscsqq0Uo7/xtFJvwVY/s6nmm38yr2i8/dQ3p
 adUCqKOmMC3F8L+p4ZQUW8Rc48AghgdBE7eZm8YT7jhI5dDNNtTIwCkX9Aa0e6FVV2
 avGVwrzo4OUmQ==
Date: Mon, 28 Dec 2026 22:54:49 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-13-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1231; i=asj@kernel.org;
 h=from:subject:message-id; bh=b1loG3t8rGlXpM/8Ppd3s0pygPcRyz1Hpwc+9KvJ+a0=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKiwiRH7FM7yautbyYv/zg3lHF3rWeStdj3z5+LazE
 gNn4vVZHaUsDGJcDLJiiixzPxrHv+uZ0Wh1fuINmDmsTCBDGLg4BWAiM/wZGfquzp+99H3qM7mE
 iP6/m5T8r4aJe5TuKa1RmsSVWzm3wY3hf1jcWymObYlTrcv6a7lm6PJM6Fx9aFeDc9zhh+k/Jju
 YcAIA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiC85-000000003jr-0OMb
Subject: [f2fs-dev] [PATCH v4 13/19] fstests: introduce
 _require_metadata_uuid() helper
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

Add _require_metadata_uuid() to common/rc to check for the required
userspace tools (xfs_admin and btrfstune) on XFS and Btrfs, and verify
kernel metadata_uuid feature support on Btrfs before testing filesystem
UUID changes.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/common/rc b/common/rc
index e1ba510e5d28..d6ddd7464dab 100644
--- a/common/rc
+++ b/common/rc
@@ -6582,6 +6582,24 @@ _require_unique_f_fsid()
 	esac
 }
 
+_require_metadata_uuid()
+{
+	case $FSTYP in
+	xfs)
+		# The xfs_admin utility is required to modify the filesystem UUID.
+		# Kernel support for metadata_uuid has been present since 4.16, so
+		# it is assumed to be available.
+		_require_command "$XFS_ADMIN_PROG" "xfs_admin"
+		;;
+	btrfs)
+		_require_fs_sysfs_feature_attr metadata_uuid
+		_require_command "$BTRFS_TUNE_PROG" "btrfstune"
+		;;
+	*)
+		_notrun "Require filesystem with metadata_uuid feature"
+		;;
+	esac
+}
 
 # Computes a percentage of the available space in a filesystem and
 # returns that quantity in MB. The percentage must not contain a percent

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
