Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7E5606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YwGplYE+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XzpENejB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V+lRvdY6;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Krci9CeZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=buFQNRgzX7nobL4s7ElrjNkV0zA61WWz2PHjavTYuIM=; b=YwGplYE+dN3AWtjlWoJS6x30TM
	QK7AFN9zFGKoQp9LSHgWqhCUrX7AidwsMplFWiClSYmJjlI5ZeWRzOTvFqlhPYHW+jCAxn9DlLQur
	gSG368NPLpxjYXOQITq1rslCe9LGWm/CADs2c5F5RziQ+ZA+1HG4bQKy3/CGM/0t96N4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdn62-000000006FL-3o1G;
	Wed, 16 Dec 2026 11:22:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdn62-000000006FF-0gTP
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:22:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=; b=XzpENejBNE9g14yJ2BsVUWYOBJ
 E6zu5goV1BT8PFaElJwflGXpdLqOc6RT+cYGcwIlTcZHBnXsmVTYyeJiZdxFMphY3ia7Qkid3z7P/
 dVC3gUc9H8ueUBjsh9r071exgqgzSkudZYNyA28YjZouy1TDMhT7u/mAMjWto8HCHafQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=; b=V+lRvdY61aY8UtSAWhGjM57Ufu
 EpR5AlM8sCn9B/Fu8bXKThDnJ8IKK8Mm3DnwZIyns5GnrwmntVvS7bvvPa0xC7mbBJdiZ4DXeOikA
 b2ivpzLq3EdfxdtxjgjuAWZKVSxHgoFZID+CiBSlppohNnn/jn7Rw2wgfvDgguIT4Lp4=;
Received: from mail-oi1-f170.google.com ([209.85.167.170])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdn5z-0000000044o-2hQD
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:22:58 +0000
Received: by mail-oi1-f170.google.com with SMTP id
 5614622812f47-57e49de1d8bso992234b6e.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 03:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797420170; x=1798024970;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
 b=Krci9CeZJ/QUu2mN9RnB0XIVDk4aYmIsWUsuCqNNhPRurL3Y3m/6RRM/BVDCeAiEYw
 HgLyuG0aUUW0QUFNSbWBaEChX8qFy67AFBfkyfAfB1yfXgSUtQddNx9GHs+DnFHFZqiq
 8MVPBBzWHWFRijtmH+DhJtdeTanTuTT1By3tbttUi7y2ZBlc8oaH5ewalhLrPki0dALk
 yn/Fs1rWXXBflSchabBUrIOkEY4gBlCL8gaODI82Im9Vi5Vv6jwDQd1ksvDszTYlw3a8
 XzHIHdpG18AwVQYPMZ4CwOwqM2HUgnnQtZJ+2/ogZBrbRBNpAcgRXFkMVbXLzJyaGLbX
 Z4mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420170; x=1798024970;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
 b=O1SYw5cFthrWvb90ta8cKt5Xrc7jQNCR908lU5McuusEOQN5VOJyFAHVnRN/T60Ebt
 znFYC42VyplHtRNq1L1WjK8YVqx0MAn04ySEkz2hsUlY3PO/PHAbMxqU57VMPk9Is5Ct
 YjsPQJ86NU4u+NfL7kH+CxdWZPnlvmjT7YN/+aHtn3xp38kPUujVLRSFvy1wtuabJTKP
 UC2uhqN9ofl0jQUhdZchMqOw6kbzueZ21JbmOxaCXQQZMxacBP4lY3Zq4Eg0p+n/x4FE
 2AXFOBIJS9ZvMmifhheRTdIhGwvnJ3zikWPNGVyku5QyUrPxk8OkKMgNbpepljC4SWnX
 Kpjw==
X-Forwarded-Encrypted: i=1;
 AL+hErEQq7s6jBtWubmnbw5zwLj8PeIXW67uLgUgVeUvCr4ef9a9MCV6VOhFGx9/OGdD1J2pN8Y5seYHbLeQLoVtFlHB@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFEbk+ubRSeQFYr9EmuYa6ocUr8vRjj7LlikNQU9o4Wt+TATNQo
 2wcpy5Lq/kKrJ/70pKnOv9+xNv7+bZKDrz/t4yPIxQ8dXAJCBDoAWCJNTnG2Qzye2dIWYB82rki
 1vjqOvyKU6w==
X-Gm-Gg: AZFdTZcOAs7WJjTeyvPfm2tyT3nOMRg4O9XHGwodXwJ2bebbmyvVPMgrc3hx/Pz5FwB
 4k59QXs7ayfm0FDw866oxyk7Pk/aGupCBF4XxmDbfokuN6GIbIJAyWctd2YQJTnN9UdhuCtOoNv
 cJi7c/Bcij2oM/ku9gOnBmaKy+hn98mkSiA1HgpOWL7yezga/if4mojxWAxJXyhUEJPtvP1wScV
 e8YpHo7GPwdW3e5LmRpR8exVj3NHx5KmXJtfC+r3ivlt6autzM8jIs8ZTRer0vZcRKc5M1GJpxK
 F1dv0P9PQ4XiD6uyJT6YNoC5DQJDD5gN4WnjMOVX7ZN9ZuuXiO5C0OGNZZbYv/F2h/+pcrRm2mH
 57ZL42px9DpmU3Ou/i6zHykQJf3DTjHIAp3mVpgBJyAeI7w5lxh10h0ZpwXTgAOXJYgv+gVYHEy
 MSPYTZUunrMnSxt4oY1D23MM3rxnxrzeLjasGbb3uef1oMWu0USPAkcCGrj9rDBRBlL7fCTGJx/
 4PM7/UN/nCDKFm6KhcSg7r070+rT3th6JAkf0gFkkxHCScoC4R3Fflp+w4b58JGkc3RHcJbjBM0
 8sAe6qAJQsXr9JAdCXUMnfcKQ5uz71pmmS2aSJ1Nmz4l6Uq534MxMyra2J3M3NDvyA1xwHMTQRu
 jBTo1f0y4TnQhbX8=
X-Received: by 2002:a17:90b:51:b0:3b3:fd13:683d with SMTP id
 98e67ed59e1d1-3b946061b1amr1952156a91.55.1797418339199; 
 Wed, 16 Dec 2026 02:52:19 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:52:18 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Date: Wed, 16 Dec 2026 03:47:35 -0700
Message-ID: <20261216105146.1375614-4-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdn5z-0000000044o-2hQD
Subject: [f2fs-dev] [PATCH 3/5] xfs: report the project ID and PROJINHERIT
 in statx()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-xfs@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 linux-api@vger.kernel.org, Carlos Maiolino <cem@kernel.org>,
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, David Howells <dhowells@redhat.com>,
 Jaegeuk Kim <jaegeuk@kernel.org>, linux-fsdevel@vger.kernel.org,
 Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the inode project ID for STATX_PROJID, and report the
XFS_DIFLAG_PROJINHERIT inode flag as STATX_ATTR_PROJINHERIT.

All XFS inodes have a project ID, so STATX_PROJID is always returned
when it is requested.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/xfs/xfs_iops.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index d307ec97fa..aef1e9bb24 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -734,6 +734,11 @@ xfs_vn_getattr(
 		}
 	}
 
+	if (request_mask & STATX_PROJID) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = make_kprojid(&init_user_ns, ip->i_projid);
+	}
+
 	/*
 	 * Note: If you add another clause to set an attribute flag, please
 	 * update attributes_mask below.
@@ -744,10 +749,13 @@ xfs_vn_getattr(
 		stat->attributes |= STATX_ATTR_APPEND;
 	if (ip->i_diflags & XFS_DIFLAG_NODUMP)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (ip->i_diflags & XFS_DIFLAG_PROJINHERIT)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_IMMUTABLE |
 				  STATX_ATTR_APPEND |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	switch (inode->i_mode & S_IFMT) {
 	case S_IFBLK:
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
