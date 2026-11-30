Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E46F606A68F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m5HIn9ha;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZInwuYiH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Prex3XQ0;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5GBUY7Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4jyDDEgyfpDRtmdGrQYbtgMMRLd5u6CyKe4O2bG1R0E=; b=m5HIn9havtyuAwws/8hyKOElfL
	+DxMwn24NVdFcvcanKJXXkTal4X5Tknz6AUnrCssV5C4lVgz5nq67zmflE1oXcwZmpeLkCOpCADaV
	OI2chx+f13KiwIifoCXSii6Bu+bvjBJ3QIM0NU5LK+YlXbZhuMLbv9ZlatWgIqAKHzMs=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXzBK-0000000065P-0jfd;
	Mon, 30 Nov 2026 11:04:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xXzB7-0000000063h-33CC
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:04:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4lbHDAzIPdbM68Bj3R3pHajy9358/LNyvaEAm6jnz8s=; b=ZInwuYiHmi9fr6O9AZgDbVcfng
 g7bH6wWORGBof+AqH99OQii/dHb6t2cIclYdyjdQVcKxjQd30VlgKldnn8FM0E/U+P98gMdKjKS3a
 DmOEtDG3SQdNBcAdqt8wWJaLlY30OMJOsEK/OcW31Ty/vKhYzIKRxZ7mcxMCIsNURHG0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4lbHDAzIPdbM68Bj3R3pHajy9358/LNyvaEAm6jnz8s=; b=Prex3XQ0ko1zwC0BYebVRvtuTw
 FpRPqpzAECe5deCS9f9gVUzOl+TfK6Wdjlgwig6/pedxB4945Tz8fUKlXH2IHYK+Zq71oyXCPTFxY
 LhGZMDajFzxFID6r5+tZ/bNO2pAbPQvC8eI1wM6ilygfftxvj5iU/4gvohA8Onov20Ag=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzB2-0000000031r-1kwz
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:04:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D6284605E7
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 11:04:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A1A1F00899;
 Mon, 30 Nov 2026 11:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796036642;
 bh=4lbHDAzIPdbM68Bj3R3pHajy9358/LNyvaEAm6jnz8s=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=b5GBUY7Qie2BHkUnPuCFsT55SW/wCAqZOinErvBDi0twFhIccuXfmtv3Nam/16bQd
 1Ke6zuWuy3karmvdqxh38Gc/+sVacURZC9HKu1F6KDrJb+vLZR4jlNx0ArX6EH66ez
 d+rq1lizLCErN5yFxrwDiTcZeC1qg3qHKdo7I0LRug6JE1ou1BLzXR99Vzz9c3USVP
 ekzGvnrxGoXD7zaqQlJzvmP5DTVYW2LUaJgjMB790e7xeGne1HIYgrIRNpFm+x8BXv
 VT8cy4BRAgum3lAPw107e3ZWR8BL8oWNW9SCVHN9v8WWLD5DRzqm6ZTEXDNxcs0JwV
 7QENoCzjuo1vA==
To: fstests@vger.kernel.org
Date: Mon, 30 Nov 2026 19:03:12 +0800
Message-ID: <20261130-f_fsid-v2-10-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xXzB2-0000000031r-1kwz
Subject: [f2fs-dev] [PATCH v2 10/20] fstests: add helpers to verify the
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 6f09739c3dba..5d28f6b3b780 100644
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
