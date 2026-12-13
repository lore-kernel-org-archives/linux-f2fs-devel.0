Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBA6606A331
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=c705g3jo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PQOFb7wT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MscfeByr;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2vUBYcS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xlr5Rx8s8RJ/Ew+no6oZ0Ei7az3Bhgabv/fuob3qmOA=; b=c705g3jodUc5T2FIucy61oCO4Y
	2QdKcwCrShXFWJJnwCVGLz4BW+EsoKNT7Mls9nZPj/kUkTlkuyokO9/GYiGqNgpwai+RO7dG0R4hY
	Cut4cWTd69pFTC6GNwiv3aVQAjrjci3DZxjqbmUwMDmBb7s1nsToOFsn8iiGwnOwgLtw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcnij-000000004Ta-2Oit;
	Sun, 13 Dec 2026 17:50:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcnii-000000004TT-2rcs
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:50:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=; b=PQOFb7wT0WrgIkp5sqbIG0OqKm
 02WAXRXs5fYLbBGPyu29d1gnHVW9/z8MopxdyiOFtP+HvZIxXtl/64ZxFJO9GT4vITdrDMfZSiOvu
 c2366nUFKfuR2mGTmw7p057+SN54QT6FVpzq2dFWFD7pvysvh4cMT6J7cawZ9S3v0ah0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=; b=MscfeByrTZrfmle4QPeFH94Tu+
 vUNNAefYiFodxkWf849bE7M9VSh4q3Mzz85OF3WYQ8tGJa2r7HUfS8mcdFvPmtg6jdTOVs0zK4Ea4
 xpX/i51u2LGj7M4xZpYhp9D3NbqiY+/yVSo6/WG94+gEDyAZn9ooWhKF/BQqSDov7vJQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnii-000000003Wl-1GmJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:50:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DDB6F404C1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 17:50:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79401F01567;
 Sun, 13 Dec 2026 17:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184242;
 bh=mdj1eSEl9+KRlSFe+yr0uu43RC28ri1yAjsgzqxpR1c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=d2vUBYcS56Gjrl+u76/3DXU2x4xaJGokqeOiUpe1+evZ3cfT/0SJJ8weNmKMkdROK
 P1nXd/hmdhoom8XsiIey3EmJh52+DnZEisbmzPZdOru5SvvClv3pMurfVbLFTy2V2r
 vCKy+tg5XxtsAe3ctTooVFEIUmc6gB5qNGI5sItoV7CmwEFoE25lH0XJVvSv9cQ43T
 6/gbFReu738RBAhNjoYnhxC6vpDucz/GZtx7ipgbrpq+vMMAgGvM87lVmuVZ4H9Tn7
 NKEQJ+B3B4y9ja5sZd4a41/K6OmKjI6LXCA7mwpamWT4GVA2ISy9dFIn7fwaAZXQd8
 00bIsULzVEHhw==
Date: Sun, 13 Dec 2026 23:20:04 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-f_fsid-v3-1-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1059; i=asj@kernel.org;
 h=from:subject:message-id; bh=lqOoXplgAXW0fsKf9XDSfuRu3vMZmdyEhh4xBlGQzZM=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj3tefjt0gODhr5N38/8qQics0Dm27fGi7wBVjonv
 taYWx1e1FHKwiDGxSArpsgy96Nx/LueGY1W5yfegJnDygQyhIGLUwAmcqKH4X/FSRcfp5jqx5xp
 bzaKV4sk1hU4c0q/tp7W8vf8zN+XXmcx/JX4cf+b0P/q3ibhzX8vH71Tea1kWljLGaUv3evkGpJ
 q3vMDAA==
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcnii-000000003Wl-1GmJ
Subject: [f2fs-dev] [PATCH v3 01/20] fstests: introduce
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
