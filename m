Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E50606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MWwHMj34;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RWbdUhGu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NeCn/nol;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QFbKLPTC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=N+HfXyIHFtCe11eVEZ7LpqrtpvsfMOPccFUIOUj8zRI=; b=MWwHMj34gSxO/EXCKLesxjJKCY
	C4w6xyIBIwuq6dG27uxrX1+sNzxJ3L9eS5VHSkqf8fH2lk4h70GHgEOiRBvO7U79srJKiVacWmuJK
	A3qdw3k20ah8Tq+8OzJPBX3WrG8CKFgDodW1DWgOOIFeUeF9w9ABpMAse3xF35X7Qz/o=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdnbg-000000000Rr-2Yad;
	Wed, 16 Dec 2026 11:55:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdnbg-000000000Rl-03JP
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:55:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UBrxRDqJPrHcqWd0oMvGgLfX4JFYvoZlT9OgHeGd8DM=; b=RWbdUhGuF/Kj+a3VjfELCZezmc
 dxwONycwUN5vY2nngl86dHTDYh7dkpYgY4SvpvjHZsjRCv2Cojf8UUflK7w8nhuQcB9TKdYoKi8jk
 pjCEiFoYbmB0OV8P+l/Semu2hDETCANczndZksqvP73e3eRtJ1sZmi1HGi+gIdB+yh1I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UBrxRDqJPrHcqWd0oMvGgLfX4JFYvoZlT9OgHeGd8DM=; b=NeCn/nolM1JA+Nhv27Xgp8uTvE
 4DqDrlRYyfEeYhhCE4IOgWDXAEvnCTZGB81xLGcWnX+Tn1MQuet8NpTjp/wpksgWNwpivSz9wl3hd
 rEAjfcg77KFRJYtObKkM/CirDUm6AJJMuXWkL19grKu77NoCIv3235TELZTBYSJ64hkY=;
Received: from mail-qk1-f177.google.com ([209.85.222.177])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdnbe-000000005TY-2RkR
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:55:39 +0000
Received: by mail-qk1-f177.google.com with SMTP id
 af79cd13be357-94a7abed56aso183270985a.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 03:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797422133; x=1798026933;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UBrxRDqJPrHcqWd0oMvGgLfX4JFYvoZlT9OgHeGd8DM=;
 b=QFbKLPTC+bKXkE4KTytSVlD0h6FsX7mUPrlj3ZIpDRkI3XnelAYH9kYgHwNB21bR9F
 k+3m2KlwW8WDxBSReSFNO5zzPCSf8eWnXdvZok6pwyujvx7sN/w3tN6s+IB5wHaLWz4S
 AEtUwqCbU+S8CbLVqmLL58X9mxog9Vv/SnuXEksXybJJDzj7sDmTUZzs5FdFKD4+wCqc
 PR5pqYOnfUH8/l0A5/vZlhHKXJPobPMBz3GjQXPixPM54RHBYQgngicJlR2q4RbRhrDi
 rl+fHdh0you0kZFcW4afFIP56HrptBXyhjupNMF8m6TEL7C7Nd7Ne03X5Gd5/8i4WIF7
 UwAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797422133; x=1798026933;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UBrxRDqJPrHcqWd0oMvGgLfX4JFYvoZlT9OgHeGd8DM=;
 b=gVOFJn1xnBlN9QcdRfig1mM91NsNJO04hPU+8/OAP5hFySCHIdsAs/uCJE/r4dMbwS
 GB4kpbNmxpvZIBNfrRpJXpmwt6DLDdBWBzGoLKWR+oEwFPN+5y88IeZr5GUvpa0i3pi4
 zbGibKDe+z/6HB4B9XDyAzyJ3hKTagiT4F5N3dBncalKta+2vx/QCEFu2yWc16///FGj
 q86m7w2UdjiSsSBfBC8OFbUOz7V4QNLLMt3D88xASlJqe1rBzvbll9wkCMryOh2/4Eba
 FJtcQO0nd3lqgOSZy59K5xGlHOPJ2QehfeCIVIfjyBZNphyQxM0S4DQWhJ65Fls1FLBq
 zm3A==
X-Forwarded-Encrypted: i=1;
 AL+hErFOIjkXkUXXfxnRH/3awibgEyh3A248It0BmOi5baCOo0NeGi208UrQ6jnDF/3q/vHRzcZy3dYmi3+8NNHbG5rs@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFa+yoU+YVtuj5T67smr5Om/pIK+OndfL+GCRuqymzUUVSDzK2X
 hNJtDr3Ld38muJReyU8VMiaeIg3JhdytjMDytnKDdMp8OvUs0Bjoi3k3Sx8E/F7bWv296XeqYQ0
 q+rjrSWkFUA==
X-Gm-Gg: AZFdTZcutxaKekbwtmuo68VLXhs8IX2DMZGyhS9xcUMM7m9yj6Iiv7FOTUGig2SYbhB
 AiO1Q3iJdhqUUilQVifenZhW/5/UOhYuDc4N+GAtmomyI9seGjqiN7m8POoHBXIf00v5lddea2o
 Nd6hEHQ4X5MrvF3cHY6C871xtRX+uS0qmz4p0IUVcQcUHK5Ujq0ZHLbXq0boJsU2F5+xZLPwxDI
 fDZGjpTDjncPQPd2Hgvw/ZstB0Yc5/EkZzz/i9uwqz7ZQ+MNwhjk+IJhfITA/P31b/X83/r9mo4
 zuZ+s5KlGh3Rkd6liVnB3z7Mx+4Weq0q/0j5zECv7jqWpQu4TOVLRsXuFjD/26svYHjcBYIfQNI
 nBPYoTRna4KecmJ9FVoT0YPxi1XKY9twZ+zCAJf5TWrej9LhE4tclQ08Yzn95tzbyO9ZGukyLy1
 SBVDBEUqjuCfM+bRRiW8KXG23DzyKeLmi1tsuCMGhH61RewsM8j34IrECpr4L6FMDvZ29ZXDVDe
 qNkFL+zWFzrTbQhyZ1SEv+1wRrQT5v14YIzqUzknXxBgm3y1HokyNQDKpcDNLmByQWjCjtp/L/y
 XFFgA5xdtkOsI5/9hKoVs4wwGQmMaTtVve4kSOr7NDaBRo8WTRlrh0W4Ib5sgpKVe3jZg1Q6dFi
 DysbK66k8Ftb9h5M=
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id
 98e67ed59e1d1-3b94c96dde1mr1484575a91.22.1797418336562; 
 Wed, 16 Dec 2026 02:52:16 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:52:16 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Date: Wed, 16 Dec 2026 03:47:33 -0700
Message-ID: <20261216105146.1375614-2-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdnbe-000000005TY-2RkR
Subject: [f2fs-dev] [PATCH 1/5] statx: add STATX_PROJID to return the
 project ID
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
 Wang Shilong <wshilong@ddn.com>, linux-api@vger.kernel.org,
 Carlos Maiolino <cem@kernel.org>, Dave Chinner <david@fromorbit.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 David Howells <dhowells@redhat.com>, Jaegeuk Kim <jaegeuk@kernel.org>,
 linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>,
 linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ext4, f2fs and xfs keep a project ID in each inode, which is used to
account and limit the space and inodes used by a directory tree with
project quota.  The only ways to get the project ID of a file are the
FS_IOC_FSGETXATTR ioctl on an open file, or file_getattr() syscall.
Tools that scan a directory tree to report usage by project, or that
back up and restore project IDs, already call statx() on every file
and need a second syscall per file just to get its project ID.

Add STATX_PROJID and stx_projid, using the unused __spare2 slot in
struct statx, and add a projid field to struct kstat that filesystems
fill in from their ->getattr() method.

Report project ID from the initial user ns, like FS_IOC_FSGETXATTR and
file_getattr().  Project IDs are not mapped into other user namespaces
and can only be changed from the initial one, so this keeps the value
the same across all of these interfaces.

Add STATX_ATTR_PROJINHERIT, with the same value as FS_PROJINHERIT_FL,
so statx() can show if new files in a directory inherit a project ID.

The filesystems that support project IDs are wired up in the following
patches.  Overlayfs passes the value through from the real inode.

Signed-off-by: Wang Shilong <wshilong@ddn.com>
Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/stat.c                 | 2 ++
 include/linux/stat.h      | 5 ++++-
 include/trace/misc/fs.h   | 3 ++-
 include/uapi/linux/stat.h | 6 +++++-
 4 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/stat.c b/fs/stat.c
index 3ab98f3486..a985f2ad8c 100644
--- a/fs/stat.c
+++ b/fs/stat.c
@@ -746,6 +746,8 @@ cp_statx(const struct kstat *stat, struct statx __user *buffer)
 	tmp.stx_atomic_write_unit_max = stat->atomic_write_unit_max;
 	tmp.stx_atomic_write_segments_max = stat->atomic_write_segments_max;
 	tmp.stx_atomic_write_unit_max_opt = stat->atomic_write_unit_max_opt;
+	/* FS_IOC_FSGETXATTR and file_getattr() use PROJID from init_user_ns */
+	tmp.stx_projid = from_kprojid(&init_user_ns, stat->projid);
 
 	return copy_to_user(buffer, &tmp, sizeof(tmp)) ? -EFAULT : 0;
 }
diff --git a/include/linux/stat.h b/include/linux/stat.h
index 9c57091328..965fca0d8d 100644
--- a/include/linux/stat.h
+++ b/include/linux/stat.h
@@ -18,6 +18,7 @@
 #include <linux/types.h>
 #include <linux/time.h>
 #include <linux/uidgid.h>
+#include <linux/projid.h>
 
 struct kstat {
 	u32		result_mask;	/* What fields the user got */
@@ -32,7 +33,8 @@ struct kstat {
 	 STATX_ATTR_APPEND |				\
 	 STATX_ATTR_NODUMP |				\
 	 STATX_ATTR_ENCRYPTED |				\
-	 STATX_ATTR_VERITY				\
+	 STATX_ATTR_VERITY |				\
+	 STATX_ATTR_PROJINHERIT				\
 	 )/* Attrs corresponding to FS_*_FL flags */
 #define KSTAT_ATTR_VFS_FLAGS				\
 	(STATX_ATTR_IMMUTABLE |				\
@@ -43,6 +45,7 @@ struct kstat {
 	dev_t		rdev;
 	kuid_t		uid;		/* This is logically a vfsuid_t. */
 	kgid_t		gid;		/* This is logically a vfsgid_t. */
+	kprojid_t	projid;		/* Valid if STATX_PROJID is set */
 	loff_t		size;
 	struct timespec64 atime;
 	struct timespec64 mtime;
diff --git a/include/trace/misc/fs.h b/include/trace/misc/fs.h
index 7ead1c61f0..f4b4a3a135 100644
--- a/include/trace/misc/fs.h
+++ b/include/trace/misc/fs.h
@@ -162,4 +162,5 @@
 		{ STATX_MNT_ID_UNIQUE,	"MNT_ID_UNIQUE" },	\
 		{ STATX_SUBVOL,		"SUBVOL" },		\
 		{ STATX_WRITE_ATOMIC,	"WRITE_ATOMIC" },	\
-		{ STATX_DIO_READ_ALIGN,	"DIO_READ_ALIGN" })
+		{ STATX_DIO_READ_ALIGN,	"DIO_READ_ALIGN" },	\
+		{ STATX_PROJID,		"PROJID" })
diff --git a/include/uapi/linux/stat.h b/include/uapi/linux/stat.h
index b978860590..13ad21f807 100644
--- a/include/uapi/linux/stat.h
+++ b/include/uapi/linux/stat.h
@@ -184,7 +184,9 @@ struct statx {
 
 	/* Optimised max atomic write unit in bytes */
 	__u32	stx_atomic_write_unit_max_opt;
-	__u32	__spare2[1];
+
+	/* Project ID, used for project quota */
+	__u32	stx_projid;
 
 	/* 0xc0 */
 	__u64	__spare3[8];	/* Spare space for future expansion */
@@ -219,6 +221,7 @@ struct statx {
 #define STATX_SUBVOL		0x00008000U	/* Want/got stx_subvol */
 #define STATX_WRITE_ATOMIC	0x00010000U	/* Want/got atomic_write_* fields */
 #define STATX_DIO_READ_ALIGN	0x00020000U	/* Want/got dio read alignment info */
+#define STATX_PROJID		0x00040000U	/* Want/got stx_projid */
 
 #define STATX__RESERVED		0x80000000U	/* Reserved for future struct statx expansion */
 
@@ -256,6 +259,7 @@ struct statx {
 #define STATX_ATTR_DAX			0x00200000 /* File is currently in DAX state */
 #define STATX_ATTR_WRITE_ATOMIC		0x00400000 /* File supports atomic write operations */
 #define STATX_ATTR_MULTIGRAIN_TIMESTAMP	0x00800000 /* File uses multigrain timestamps */
+#define STATX_ATTR_PROJINHERIT		0x20000000 /* [I] Dir: new files inherit project ID */
 
 
 #endif /* _UAPI_LINUX_STAT_H */
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
