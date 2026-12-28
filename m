Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A756F606A6B5
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jgY5ItL/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=l3GopXBq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZOQFQ8ha;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esCgGtUq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xlr5Rx8s8RJ/Ew+no6oZ0Ei7az3Bhgabv/fuob3qmOA=; b=jgY5ItL/dRmHQe8W0c861p6oZa
	YbtIB1HxlAijHwMNE1APVCdutudALv5ib8QX0YAKLrJr5LhMgfOQsSqad6ryYRWDU8bp/szcq0pPU
	/M/UYJT2zyGJGohwVOpHGbE9rx6aFNeYTexcea53kHVWyHuQ6k+9SaxAsJnytwz+hZWA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC7p-000000000Kn-3HgU;
	Mon, 28 Dec 2026 14:55:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC7o-000000000Jt-2EGK
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=; b=l3GopXBqaBle/GQAK2v3Ub61qk
 2ObV2hC5A6EEDKzufXM7fR0OfA1Rm2nn5ItYupIsNUMBuwTZx0fKnbTVEjpep+oIBMgVpxptvJV7L
 CUin7txRyrXVwc3I1wGGy4g1GsD8oxgFxJ4DtIHZGkcvv0i4PWLn+m3aZjQyp9NLuAvc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=; b=ZOQFQ8haXslvMAaN/9p8mVrJMW
 c9qhjGdx1o1/3JBjjZGGkA9e6/bRmoJ7V99W/q8v/XTZY1bU10OlQQpi87q0e0s8BRlKv1oktCxEV
 4yJNV8d/B7wCA6yChr3vaxSU9rVuBYWrQULEXd4waVanWF1gpf5/pswfpZOs89dodONQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC7o-000000003gI-0gfG
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D39CB422BB
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:54:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625071F000DC;
 Mon, 28 Dec 2026 14:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469694;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=esCgGtUqxbLTarqA7FHG5eiW+T5153gK+eTOlUMFRTdG1yvFVQzgX58aIF4fMQNZx
 VvRsAfoqIwzvBuqkRjJCPqInfOHVyxoxsVTQhZVXenrVudrr8z1SxdfySuB8E+6Xck
 NWKla3QTaULKaQRqx3lHeqiH38E5Q/RWOqaAAWFPbCSSnw4R8gj+dp9Q3NOG4dD/8G
 +QsvKz1U/Yxh58QCfJ/poaZ9XxsBlQ2VDPPdoOjM/lANcvu//4m1MoZbyI4NgfMivp
 tuZf1eq6OEaZNFiwaI9V2yWaPu+H+QXT2cKYSeXvy+eW3Nq2LiaAh8TBT+zL9l/V74
 F64XfxCtsXAuw==
Date: Mon, 28 Dec 2026 22:54:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-1-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1059; i=asj@kernel.org;
 h=from:subject:message-id; bh=lqOoXplgAXW0fsKf9XDSfuRu3vMZmdyEhh4xBlGQzZM=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKow7Z70RE3SeYhLLK9jNJXV+hcvhuWrXLnW/3S//a
 0cUwxTBjlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjARGUNGhhNTc5Xd99zv2KvW
 bTv7MJttdOeHrgXBZdM1ePbpuJXlbmL4X7Zpuvb7/CkvElaqHWudYmIvl976Oennva3vQ+oKN2S
 G8QAA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiC7o-000000003gI-0gfG
Subject: [f2fs-dev] [PATCH v4 01/19] fstests: introduce
 _require_clone_mount() helper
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

Add _require_clone_mount() to common/rc to check whether the filesystem
supports mounting cloned block devices simultaneously. For Btrfs, it
verifies kernel support for the temp_fsid feature, while skipping
unsupported filesystem types with _notrun.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/common/rc b/common/rc
index 750a8d836ccd..e6d2acf84dc6 100644
--- a/common/rc
+++ b/common/rc
@@ -6193,6 +6193,21 @@ _force_inplace_writes()
 	esac
 }
 
+_require_clone_mount()
+{
+	case "$FSTYP" in
+	xfs|ext4|f2fs)
+		# No kernel-side restriction; always supported
+		;;
+	btrfs)
+		_require_fs_sysfs_feature_attr temp_fsid
+		;;
+	*)
+		_notrun "$FSTYP does not support mounting cloned devices simultaneously"
+		;;
+	esac
+}
+
 # Test that a filesystem can do writes to a file in place (without allocating
 # new extents, without Copy-On-Write semantics).
 _require_inplace_writes()

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
