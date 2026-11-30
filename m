Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2782D606A33C
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eIXK0nI1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Bp16wtVb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=g9Ya3nhQ;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DadsJCzM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AGOMIwBG9frqMftKu3Z4iU6Qi6Yhb/WgfFNZjZh+4kE=; b=eIXK0nI1GXBvJzGsOA6p0tPBnI
	Wzat/kFeBx1C0E2EV0LI7Zc5v7Rw5WHK3SZPoYB1FqkpcioWXcic0voec6oZTUSYst3SgYn8MMdEA
	8bkDoc9KmCtFnac/3WPnO9mY6QHIYulD3bhlIrS23MlnbP9vHGR8vGC5ApLW8LIXw/uo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXzAi-000000005zS-1Qbq;
	Mon, 30 Nov 2026 11:03:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xXzAh-000000005zM-18jV
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:03:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=; b=Bp16wtVbQ7Mqj5x/O8KdxnOhjW
 8Pz7XtAG4YA8vce0pjOidyyYtLUYEFWnXyLwESz/YiyTeeKxdn1A+haUm6lSHuGK9FKlGzmfJk6/v
 SxG1aikQ2Od6CAUl2mIKXZVGUuiyhS0Xv1TmIHDFG0Bz1VkHQQqlYrdnzZzudgEHNbC0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=; b=g9Ya3nhQOeit+FaKnq1ZIkFlVw
 kw3GTvWHK2Me1L8I3eQRowy0G6oVd+LfrrIsjHeIe/fyPmO8iIYc+n7Sh8yHXW9kBorTsClBXMwhi
 wYGRi4zXZ5MgVmKTgsqOeYPIJTnb24h5Ok4gHWKAGyMbQfoJtXnEtr7MnhUali/i6AM4=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzAg-0000000030y-3ecv
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:03:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7A38A41E9C
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 11:03:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB88C1F00896;
 Mon, 30 Nov 2026 11:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796036621;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=DadsJCzMu7tYnHJLdqE9Dml++YO9CX3hkluJFS9wTuVT6iRNPu9ZDfO/1G+1S/V87
 A+hJgpH8cY3a81/wzQlQMnluI20KRyXresla4KbIioAURbR4dV9FbpLdm2APxrKjXa
 Yo4u21JgHJDt6nfBSGJQO3x4QJBQl/jLaKjrzngKJVZvqzA8SpVHI8BNsFAWNekrAm
 aDFQZczQNiCHJQ3izzWgHGELbFTbRDZyAl2TuzTHaG+WkQqNqPM5jKaa+VXTFS3G50
 XY27hq/QGpO+aCgvgxcnQZs4w0a0tbU7NSDb0vWNNxuRx6IfySXqFoZzfTQcTkJvrm
 mp0lpLGX89SgQ==
To: fstests@vger.kernel.org
Date: Mon, 30 Nov 2026 19:03:03 +0800
Message-ID: <20261130-f_fsid-v2-1-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXzAg-0000000030y-3ecv
Subject: [f2fs-dev] [PATCH v2 01/20] fstests: introduce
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
