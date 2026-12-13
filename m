Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062FE606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cwxSBHAR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mnpjDiG/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YUMy8FR8;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6uLj4ol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SaOltkXvfWYjseaHL8X2ICIjmaYjqX4ksRGw3LFDt88=; b=cwxSBHAR3RpVitGg3K7xLkuWoE
	cvbiCaNkI+PNAim/u7rapLIBvHWWXvo2HdVq1s5q9y2zhYdIj1zte+KH6emrdp1m7f5OyAIQZoaGH
	BikTtzdh/LPDRURo/+jKXI5HAn15RayyCKIxiI++RDt1Png9/wKS2qA3kKV1gEHXD3gY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcniu-000000004Um-36tt;
	Sun, 13 Dec 2026 17:51:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcnis-000000004UR-3ks4
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:50:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Rd8SrHx6V1qiSQxCzTMNR68NsxC+bq2x/GwkLlBTCwc=; b=mnpjDiG/F87Kr7SssCUT3o7+PY
 rcKokiHQ7xaebjFZgN+NPLaPe5U1Y8FC0GYw7DuVReg0gEEneuT4FZKsDU1ZniCFUxfBmCEXYZsMS
 YxFkyavJtSH2lSwy9/Oj8rph7NzJsvDSqrpqC6K2bp1JDJhSmJs48b0i4OPixC7RPnaQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Rd8SrHx6V1qiSQxCzTMNR68NsxC+bq2x/GwkLlBTCwc=; b=YUMy8FR8/ISVoTh0Jjl7FHpQA8
 xw5c4hUCF8EGRN+e23z0WFQgE92RS/7TmjdzpX6ybMGK/cjX3lC3l/WEZQlJWw7D8duhoIlou6oxk
 zN7SkEj2fDiLYPIQFelUAIu3YiU6l0o9SbMXTwT5w7u7ZY/IQNsWmZrvQhMINXkcv5u8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnis-000000003XP-1ELW
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:50:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B1DE1611BF
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 17:50:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5871F01572;
 Sun, 13 Dec 2026 17:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184252;
 bh=Rd8SrHx6V1qiSQxCzTMNR68NsxC+bq2x/GwkLlBTCwc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=f6uLj4olcep8jLPYSBf/yC5yD2dblpdWvjdwgeNwj4Dyg0VgTNsMhBkmkz9HPf7SQ
 XTvqQNZVBCsIFXXxhfwqGntbixnbP8tm/nFCL4EBolKeVxHuZWCql4pY70LAa0+U+s
 RamZWTlFgwW9z6xrwUycIpPW25YjtQ0LAvFGaSGbuRXZGbXM8tShgUxT+bW5zOnV74
 j0pFV9+5ULbzWK2VPefjcFvBbs1Ol7EWTUs6MV+BmTj391bz/W4QzGuBxZIqwQ/4BQ
 x2E2KWVU9P4jftI1csePM1HUsvPOQXTRPey2kdCkMaRSpoU5PQe7xV/c4YGoMz6PXE
 Nb5JsAjqFRN0Q==
Date: Sun, 13 Dec 2026 23:20:08 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-f_fsid-v3-5-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3965; i=asj@kernel.org;
 h=from:subject:message-id; bh=w3RffZE43ghBoohBOJbKju1Pxb4WSJGMolvzBX9cxAk=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj3v3tsX5FXrFyqe7cF0eo2ys7n9+lYj6xzN4rbYI
 7MONOl1lLIwiHExyIopssz9aBz/rmdGo9X5iTdg5rAygQxh4OIUgInkMTL8T1Qt2/POcIKLtKVi
 /7wltw5ufal6ZJlJk9iRe86JSi+/OTD8z9y558vNRGFVv8ypvpWXl7je7jdJEq6yfm906zxDoaw
 bHwA=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcnis-000000003XP-1ELW
Subject: [f2fs-dev] [PATCH v3 05/20] fstests: add _require_fanotify_fid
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

fanotify fid support may not be compiled into the kernel or older
kernel (<5.1). Add _require_fanotify_fid to skip tests when fanotify
fid is disabled / unsupported.

Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc     | 16 ++++++++++++++++
 src/Makefile  |  1 +
 src/feature.c | 46 +++++++++++++++++++++++++++++++++++++++++++---
 3 files changed, 60 insertions(+), 3 deletions(-)

diff --git a/common/rc b/common/rc
index 83a371fd7f48..7380572f4d54 100644
--- a/common/rc
+++ b/common/rc
@@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
 	esac
 }
 
+# this test requires that the kernel supports fanotify
+_require_fanotify_fid()
+{
+	$here/src/feature -F
+	case $? in
+	0)
+		;;
+	1)
+		_notrun "fanotify FID not supported"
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
index 7df36acf4caf..ac546d408cb0 100644
--- a/src/feature.c
+++ b/src/feature.c
@@ -19,6 +19,7 @@
  *
  * Test for machine features
  *   -A  test whether AIO syscalls are available
+ *   -F  test whether fanotify FID syscalls are available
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
 
@@ -224,6 +229,34 @@ check_aio_support(void)
 #endif
 }
 
+static int
+check_fanotify_support(void)
+{
+#ifdef HAVE_FANOTIFY_FID
+	int fd;
+
+	fd = fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY);
+	if (fd >= 0) {
+		close(fd);
+		return 0;
+	}
+
+	/*
+	 * Catch CONFIG_FANOTIFY=n and older kernel < 5.1 where FAN_REPORT_FID
+	 * is not supported.
+	 */
+	if (errno == ENOSYS || errno == EINVAL)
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
@@ -279,6 +312,7 @@ main(int argc, char **argv)
 {
 	int	c;
 	int	Aflag = 0;
+	int	Fflag = 0;
 	int	cflag = 0;
 	int	tflag = 0;
 	int	gflag = 0;
@@ -295,11 +329,14 @@ main(int argc, char **argv)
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
@@ -355,7 +392,7 @@ main(int argc, char **argv)
 		if (optind != argc-1)	/* need a device */
 			usage();
 		fs = argv[argc-1];
-	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
+	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
 		if (optind != argc)
 			usage();
 	} else
@@ -383,6 +420,9 @@ main(int argc, char **argv)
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
