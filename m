Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D06606A335
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cGLE55N4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SIW54xdq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V3rHFyDC;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJaGcKqN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aJ5IO967dVuv/4V/sa9TTU7YM1o5Uq5InNPdeLszp5c=; b=cGLE55N4Deg0K0XSfaI0DqhOfp
	pB268sg9cvqvii5G7EGuYfSXgUTOhpoqLDiB7GHk4GPYjRIufqsCSQpfhMbDNIrVQIOBZ43GJmzys
	Pwsqag8XXeTzpc1b7m9fUgPi8EgoRiPkzv7nyFwSR5wXyGbraHStfbZgP9Opl/hBI6pQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXzAu-000000003ES-3drh;
	Mon, 30 Nov 2026 11:04:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xXzAt-000000003EJ-17jG
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:03:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oOy2JWmv3HKTuBVZyMgF3O7K+qh+dmNE9FTxGOFTOWI=; b=SIW54xdqCdw8KA7Ztn+7Wjdfuc
 kCKultwfrWwlKPZSjbIph+LW2d+23psd6aYpA5hg0Fm74RPeigzeA47IzQ7UAqH/6QaN7gEOHS7VP
 yQCKyr/Ja/uk1DKU0yI0TGDXpTn2vWwQPGQqY7wPIqoc0+wMudgxihEDk975/i6xkMlM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oOy2JWmv3HKTuBVZyMgF3O7K+qh+dmNE9FTxGOFTOWI=; b=V3rHFyDC0wHwAieI2GKKQHGAaS
 8ZNTSGCcEjyYcj79SRPhSXzQcrleBka72FjBh17I9fH4Erkrmn+qhhNIyjYjJtFqm+uMNm0EFBH08
 y4oiVQiU9jGGdzfMH5v9ZVgkMPwVMGohqrs3VPCfv4lTGGEAkMqo3zNedSiS3+vMoMaE=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzAp-000000000hb-3TJ5
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:03:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4702361F3A
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 11:03:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854041F0089F;
 Mon, 30 Nov 2026 11:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796036630;
 bh=oOy2JWmv3HKTuBVZyMgF3O7K+qh+dmNE9FTxGOFTOWI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=CJaGcKqNRbzWOwv/9znRRbDFreIhYMlp8gTOP2jBjSR8LxsR0/pvqNEb2ner8czHz
 CbCV3T1F/sVHhs0ll3zmJs7fqDOGiUvrl2lJhW7vZXUWsjqmBYzOjtJNn05Ddxex3A
 JqUEIs586WFObImVEnVsNiOUSfpQS2qQ5HOMYfeaseRbmXrIirAXUz5G5PnOL7lF3C
 rkyb1LWzj+quOziTBGxXYkmrErSthaRYSy63Bb7WPtQM5k4CkSmxzbPV0+xYvZlYpR
 +A3f1t+jELBgeNdbaVV6xRRHX2+tOj69bKESIFR14OKEQimhx8jhsLrAW4dhc1ozcq
 8bGu4UkLgU7oA==
To: fstests@vger.kernel.org
Date: Mon, 30 Nov 2026 19:03:07 +0800
Message-ID: <20261130-f_fsid-v2-5-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xXzAp-000000000hb-3TJ5
Subject: [f2fs-dev] [PATCH v2 05/20] fstests: add _require_fanotify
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

fanotify support may not be compiled into the kernel. Add
_require_fanotify to skip tests when fanotify is disabled.

Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc     | 16 ++++++++++++++++
 src/Makefile  |  1 +
 src/feature.c | 42 +++++++++++++++++++++++++++++++++++++++---
 3 files changed, 56 insertions(+), 3 deletions(-)

diff --git a/common/rc b/common/rc
index 83a371fd7f48..47079bc0c60e 100644
--- a/common/rc
+++ b/common/rc
@@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
 	esac
 }
 
+# this test requires that the kernel supports fanotify
+_require_fanotify()
+{
+	$here/src/feature -F
+	case $? in
+	0)
+		;;
+	1)
+		_notrun "kernel does not support fanotify"
+		;;
+	*)
+		_fail "unexpected error testing for fanotify support"
+		;;
+	esac
+}
+
 _require_fanotify_ioerrors()
 {
 	local x
diff --git a/src/Makefile b/src/Makefile
index a1fc38d88b8a..a6cfafd57878 100644
--- a/src/Makefile
+++ b/src/Makefile
@@ -108,6 +108,7 @@ endif
 
 ifeq ($(HAVE_FANOTIFY_FID),yes)
      LINUX_TARGETS += fs-monitor
+     LCFLAGS += -DHAVE_FANOTIFY_FID
 endif
 
 ifeq ($(HAVE_LIBBTRFSUTIL), true)
diff --git a/src/feature.c b/src/feature.c
index 7df36acf4caf..8f73499bc799 100644
--- a/src/feature.c
+++ b/src/feature.c
@@ -19,6 +19,7 @@
  *
  * Test for machine features
  *   -A  test whether AIO syscalls are available
+ *   -F  test whether fanotify syscalls are available
  *   -r  test whether mount_setattr syscall is supported
  *   -R  test whether IO_URING syscalls are available
  *   -o  report a number of online cpus
@@ -46,6 +47,10 @@
 #include <liburing.h>
 #endif
 
+#ifdef HAVE_FANOTIFY_FID
+#include <sys/fanotify.h>
+#endif
+
 #include "vfs/missing.h"
 
 #ifndef USRQUOTA
@@ -68,7 +73,7 @@ usage(void)
 	fprintf(stderr, "Usage: feature [-v] -<q|u|g|p|U|G|P> <filesystem>\n");
 	fprintf(stderr, "       feature [-v] -c <file>\n");
 	fprintf(stderr, "       feature [-v] -t <file>\n");
-	fprintf(stderr, "       feature -A | -r | -R | -o | -s | -w\n");
+	fprintf(stderr, "       feature -A | -F | -r | -R | -o | -s | -w\n");
 	exit(1);
 }
 
@@ -224,6 +229,30 @@ check_aio_support(void)
 #endif
 }
 
+static int
+check_fanotify_support(void)
+{
+#ifdef HAVE_FANOTIFY_FID
+	int fd;
+
+	fd = fanotify_init(FAN_CLASS_NOTIF, O_RDONLY);
+	if (fd >= 0) {
+		close(fd);
+		return 0;
+	}
+
+	if (errno == ENOSYS) /* CONFIG_FANOTIFY=n */
+		return 1;
+
+	fprintf(stderr, "unexpected error from fanotify_init(): %s\n",
+		strerror(errno));
+	return 2;
+#else
+	/* fanotify support was unavailable at build time */
+	return 1;
+#endif
+}
+
 static int
 check_uring_support(void)
 {
@@ -279,6 +308,7 @@ main(int argc, char **argv)
 {
 	int	c;
 	int	Aflag = 0;
+	int	Fflag = 0;
 	int	cflag = 0;
 	int	tflag = 0;
 	int	gflag = 0;
@@ -295,11 +325,14 @@ main(int argc, char **argv)
 	int	oflag = 0;
 	char	*fs = NULL;
 
-	while ((c = getopt(argc, argv, "ActgGopPqrRsuUvw")) != EOF) {
+	while ((c = getopt(argc, argv, "AFctgGopPqrRsuUvw")) != EOF) {
 		switch (c) {
 		case 'A':
 			Aflag++;
 			break;
+		case 'F':
+			Fflag++;
+			break;
 		case 'c':
 			cflag++;
 			break;
@@ -355,7 +388,7 @@ main(int argc, char **argv)
 		if (optind != argc-1)	/* need a device */
 			usage();
 		fs = argv[argc-1];
-	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
+	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
 		if (optind != argc)
 			usage();
 	} else
@@ -383,6 +416,9 @@ main(int argc, char **argv)
 	if (Aflag)
 		return(check_aio_support());
 
+	if (Fflag)
+		return(check_fanotify_support());
+
 	if (rflag)
 		return(check_mount_setattr_support());
 

-- 
2.43.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
