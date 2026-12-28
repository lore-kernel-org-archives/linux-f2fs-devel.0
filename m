Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7409F606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cuGkwnMR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U8yOebGX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JewpVNf5;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij7h6KhY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/7s4ydXuTghRi5vHaATCWiJ1PypAFMuHGE2VLkFIBes=; b=cuGkwnMR38g50ovttzPrXYnDBU
	FlrrpMAhd0AqjvTxTCQeqr0eL5Lkcvq7++btPxuBQYdvjNT27Gcnj7pnpJz6i3jfyXmSnWpw61ckf
	uXxomlDYPlH9MUrC9QZWj4yydnhkB316IyhjXX9nZnuSeT+Afv+KEcZvGYpbkH+lp05g=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC7x-000000005MB-0TYi;
	Mon, 28 Dec 2026 14:55:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC7s-000000005Li-12S5
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=; b=U8yOebGXNRXo2VOP1Q4YivRDH0
 5VH3coxskJoe5X2aPhemmBsy7rrLgTC5tEPhnX18M32Tp+/ri/Daqa6VDAt7hD0zM0tFJmY4ieUNn
 zXiIxc/Z6WyobYbBulL1T2SZ7io2WeAlOgNbgz5PrkYMftiXFMl/bDFeSHGOx3qIOETA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=; b=JewpVNf5tlsOpwsSKL9kQKTHBw
 qTyoKBWVnZjgBgPHm0T4V2jdnZ8zWxFotK5ta9kS315Y9zUms/bZF3+P20pU4vA/Joy9/+WZQ9+Yi
 SH4c6vUceZH7K72Jz8dVKgEgFhx0+rPQIjOyD2rlrleb5k7dmmGMcqOXax75yTOKxd0U=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC7r-000000003gj-3VM5
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 857AB413D0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:54:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133311F000DA;
 Mon, 28 Dec 2026 14:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469698;
 bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=ij7h6KhYOn/bS3JgEGVYpjQrjCsffgnYknMnmUNSu1iiV495iR+NhPyvJkKepmes6
 ifMFGTbO3XHuzQNFGu/7Zj2TrUfyvzMPWMyB0VoO5towGpKdwDhnewlOzw4wAY6KF4
 8VjThnRnZGCA850afGZWlFKdkqbEXd1O8nXU/APZfppUiBMQWFvxghody9/deek/sq
 Qx6gWnIPCzNIULn5GdzjoUbyjyK3xZ7049BteAUf61x/p9nJgaYuo0tt7JCS+BqtPr
 SYmGxsngT5FeclTXRe67vZkXONPul5Z/1VXc0GqEKQNyo+Vk8Fwp7hHF8jA1v+ar9t
 naZweyReCv6ig==
Date: Mon, 28 Dec 2026 22:54:39 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-3-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=892; i=asj@kernel.org;
 h=from:subject:message-id; bh=5MC7frQHs8R3R43LpZn0jdLfALF/h6SuusvNmeeqUwk=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKkx21fhPFKh6uML2vELzilUNs887mWsLirfEmD3Yn
 hXKv6Wgo5SFQYyLQVZMkWXuR+P4dz0zGq3OT7wBM4eVCWQIAxenAExk6i9Ghu6Okh/XZ0Z+Pt99
 3JgtZdXTFRZaluV7WTWu90XdXsr37jLDX/lNkbMKdqZLPgkuKueKkuRjX/Fefv3SPxbtl183mO6
 dyAIA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiC7r-000000003gj-3VM5
Subject: [f2fs-dev] [PATCH v4 03/19] fstests: add _clone_mount_options()
 helper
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

Adds _clone_mount_options() helper function to handle filesystem-specific
requirements for mounting cloned devices. Abstract the need for -o nouuid
on XFS.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/common/rc b/common/rc
index 02d9a3562c3d..83a371fd7f48 100644
--- a/common/rc
+++ b/common/rc
@@ -428,6 +428,19 @@ _scratch_mount_options()
 					$SCRATCH_DEV $SCRATCH_MNT
 }
 
+# Return filesystem-specific mount options required for mounting clone/snapshot
+# devices.
+_clone_mount_options()
+{
+	case "$FSTYP" in
+	xfs)
+		# Allow mounting a duplicate filesystem on the same host
+		echo "-o nouuid"
+		;;
+	*)
+	esac
+}
+
 _supports_filetype()
 {
 	local dir=$1

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
