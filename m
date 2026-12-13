Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532B8606A339
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LtPy7rfG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GLO8pHn2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OeFnqd2A;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iC1LF1u8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tKgTE+DeMghibtq39X9TsmtWdEF+ZOBOWCXA0Y0+z4o=; b=LtPy7rfGaQZ11IUUymfKFjs9q+
	OUQntHOW1rQC73lvFFoPl67lsMH/tcXZIrtxg/V0P1ZpSfTWxAwEmd2FuyW2qhr40yfEEvZ3oHYCR
	LwZQ3N7+NOUL/WMmmUXHp6+eWdoIuUVE5PCfGtqGimGSTpw+GT8HuGLHUP5vRO14Ruh8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcnj6-000000006K1-0Fub;
	Sun, 13 Dec 2026 17:51:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcnj4-000000006Jr-14XY
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:51:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U0Mc18Ksg94vwIwcyHe0KybBQBC6Ia+9doCdH8bIe+U=; b=GLO8pHn2AA4ORUb71dhYvFIyeK
 aNI5abbww2RQVSzNjtvqWskKUDVpqb8znJ47C2M1gkszbYE/HWVtcoFDwXccvFhqX+ZoCA/c3Ts8Z
 A92YGXovjYXyZ1ftc/1IvJvuZU76qgLX1P2mDT3ZNQuqwndrA2prK9stA8/9WMoPNol4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U0Mc18Ksg94vwIwcyHe0KybBQBC6Ia+9doCdH8bIe+U=; b=OeFnqd2At3p9NsgmFlP5y/GsEx
 aa8h9ThjM6MuznZMmnRylSMizbr6EST98p6oULvx/A+NacXnOQpM87q8TVABcgTIQRwAPiRJdtkAh
 yOAp0p7XHla6egSt5Ird4+53lBsiyoPwSdZczBItBfZjngFkaKut/umVl0q3o9zSkOLE=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnj3-000000000M4-3QAN
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:51:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7DA5640B1E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 17:51:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F981F0156F;
 Sun, 13 Dec 2026 17:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184264;
 bh=U0Mc18Ksg94vwIwcyHe0KybBQBC6Ia+9doCdH8bIe+U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=iC1LF1u8fJn7B6EXpKeFmZwwkNeca/K4IBhs4T7Nnnv5xRA+iSMQTLgWlTK1ov93s
 R5iq5wllvw0V/xam7mT+IyLif+7lZY/5yLlTgLzirK9oyLyAXgaC/ncBY5XlSRAcgA
 FOrgXe9KQ+5CCtT0KBtAx6guhDArkJQD5GlCqvMnWhl9khNIWf6dz3h7voKsouePOU
 2d2HDIMJcbUss8sgjiZ7z7TqIaeuAsjPKX8sLrTa08cQXHPqJ2kAm4CRQefxLE3BR/
 Wiek64FOhCw0j6/dtcT5KMK7Mw1YY+w8pcbaz0I0pnljsE3idnSUg9dp3IJMxArSGi
 sCHxRSbSevY+Q==
Date: Sun, 13 Dec 2026 23:20:13 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-f_fsid-v3-10-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1540; i=asj@kernel.org;
 h=from:subject:message-id; bh=w61Gwq7xB3EalVUM3AEZNg9cJHnt3TNuDnrIompmOA4=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr28Lapw5GCiZ/Cv3ctm9vanXJlx9BKb0YurLzI+d
 x5NO18V1FHKwiDGxSArpsgy96Nx/LueGY1W5yfegJnDygQyhIGLUwAmcmguw3/vdadMDJvuinZf
 OaE7JXLe3OU+crO/Ffw8eWj2q1/bD75yYmQ4u+tf7I3Pt7UVZt46/Ijvq+M+3YxHDZq7TIKE519
 MunadBQA=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcnj3-000000000M4-3QAN
Subject: [f2fs-dev] [PATCH v3 10/20] fstests: add helpers to verify the
 expected f_fsid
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

Add two helpers to common/rc:

_require_uuid_based_fsid() skips the test unless the filesystem derives
statfs f_fsid from the UUID alone (currently btrfs and ext4).

_scratch_expected_fsid() prints the f_fsid expected for a filesystem
created with the fixed test UUID.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/common/rc b/common/rc
index 77b9b1530767..1d085a9b4228 100644
--- a/common/rc
+++ b/common/rc
@@ -6134,6 +6134,37 @@ hexdump()
 	_fail "Use _hexdump(), please!"
 }
 
+# Require a filesystem whose statfs f_fsid is derived from the filesystem
+# UUID only, so that it is stable across devices and mounts.
+_require_uuid_based_fsid()
+{
+	case $FSTYP in
+	btrfs|ext4)
+		;;
+	*)
+		_notrun "Require a filesystem that derives f_fsid from the UUID only"
+		;;
+	esac
+}
+
+# Print the statfs f_fsid expected for a filesystem created with the test
+# UUID 12345678-1234-1234-1234-123456789abc.
+# Must be guarded by _require_uuid_based_fsid.
+_scratch_expected_fsid()
+{
+	case $FSTYP in
+	ext4)
+		echo "4c44000088884c44"
+		;;
+	btrfs)
+		echo "444c444c888d"
+		;;
+	*)
+		return 1
+		;;
+	esac
+}
+
 # Try to create a file with inode->i_blocks >= (length / blocksize).
 # There may be some small overhead, e.g. ext2 filesystem allocates a
 # substantial number of blocks to store block mappings. Those are accounted

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
