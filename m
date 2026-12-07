Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D455B606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Hinbt51y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FYZFJ24b;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Vds52iYU;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXBixet9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BbX9hp6AcOUmgydF+Vzq9kCaJG72xaqj1E9IS9R/fUg=; b=Hinbt51y1x6MrEK+S1tP4uq+HW
	p+i8ozEbq3398a1T1Mic6w6KbJFrDDuQ2y1oF9Xpxr+geiT2tII93vz9gNw7LNQ8N2ZcgtVOlSyP8
	HOo8oOk60RH2pIF3c6Puiu/39NVQYGACrpPaB6ouZEtCzYgoq1jJnS1mh0k16dlgMR1w=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xabWt-000000007il-3Gyt;
	Mon, 07 Dec 2026 16:25:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zlang@kernel.org>) id 1xabWs-000000007ia-3r7K
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:25:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A8QBGY9e0WfEnc1d8VDYwYbBoZmwb2UhJe/dvNQqCfU=; b=FYZFJ24bTLlX+vVW6YUAyH1mM2
 3E1hhTPnw1xksNItFmAqKdi/TDWp4mCqxHRZKN971aGB/BCRzkc6ppeOsoCc/H9YvZXwZzgt7o+51
 4tncvUQromk2XQ1ucI4rRa9yUJBVYb4tUzqx2JKRqSnPa/tN94KImf/3P/qo+Bw8Igo8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A8QBGY9e0WfEnc1d8VDYwYbBoZmwb2UhJe/dvNQqCfU=; b=Vds52iYUfFwQOMZrJcW57+1Jt2
 geWrOQpRA0y9QtesMfif3MA5fAXJXT1EX+BF6wjGxjND2bLYu8Ue+iTCSNhAoN8UbWxd+6WU3Dc0W
 YI0H5kru4ocz2XDBTsIytl0e19x+aWZ9EE2q+tRtRKNzmH6iw9bzX53dIdP5qsGhbVZs=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xabWq-000000000gl-0Z6o
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:25:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CADB043BB2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 16:25:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A651F00A12;
 Mon,  7 Dec 2026 16:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796660722;
 bh=A8QBGY9e0WfEnc1d8VDYwYbBoZmwb2UhJe/dvNQqCfU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=kXBixet9ZtO/9gpp8GdNzfUiduFBE+44nYjtBZtYNNim3+7gZyxQgWP7t+4Wq6dsU
 MwtZcJDTP9Hp0U9Y8qcoafTfZDSmeLdQK+9VyJPOk1L9+VwIB6vUywndfs+Nv3G2GI
 phWqiQlIcIru7X+uXDSTHy0YWHhKi9ekZgfK3jGQheY8P2i5OikW8ClglzqlfvNasq
 V3Yb3DA9Uc+/Sd02Oko4Glz8BDc1MTLY6R7mKpOKv4CBWbqEYwJ5orja1vnNyKtCLs
 s8LaAjddj60mL/cmUMy1/u62wb5I3F9aZFIcLtyrP0yJTe9ryfvT66+Sf8V3S7TAnL
 S3g/s3MxYCIGg==
Date: Tue, 8 Dec 2026 00:25:08 +0800
To: Anand Jain <asj@kernel.org>
Message-ID: <axbM16fiAy7QN4Co@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-5-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130-f_fsid-v2-5-c11fd1a5eaeb@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xabWq-000000000gl-0Z6o
Subject: Re: [f2fs-dev] [PATCH v2 05/20] fstests: add _require_fanotify
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Zorro Lang via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Zorro Lang <zlang@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-btrfs@vger.kernel.org, fstests@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:03:07PM +0800, Anand Jain wrote:
> fanotify support may not be compiled into the kernel. Add
> _require_fanotify to skip tests when fanotify is disabled.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---
>  common/rc     | 16 ++++++++++++++++
>  src/Makefile  |  1 +
>  src/feature.c | 42 +++++++++++++++++++++++++++++++++++++++---
>  3 files changed, 56 insertions(+), 3 deletions(-)
> 
> diff --git a/common/rc b/common/rc
> index 83a371fd7f48..47079bc0c60e 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
>  	esac
>  }
>  
> +# this test requires that the kernel supports fanotify
> +_require_fanotify()
> +{
> +	$here/src/feature -F
> +	case $? in
> +	0)
> +		;;
> +	1)
> +		_notrun "kernel does not support fanotify"

When HAVE_FANOTIFY_FID is not defined at build time, feature -F also returns 1,
so "kernel does not support fanotify" is a bit misleading here. Maybe simply
"fanotify not supported" (or "fanotify FID not supported")?

> +		;;
> +	*)
> +		_fail "unexpected error testing for fanotify support"
> +		;;
> +	esac
> +}
> +
>  _require_fanotify_ioerrors()
>  {
>  	local x
> diff --git a/src/Makefile b/src/Makefile
> index a1fc38d88b8a..a6cfafd57878 100644
> --- a/src/Makefile
> +++ b/src/Makefile
> @@ -108,6 +108,7 @@ endif
>  
>  ifeq ($(HAVE_FANOTIFY_FID),yes)
>       LINUX_TARGETS += fs-monitor
> +     LCFLAGS += -DHAVE_FANOTIFY_FID
>  endif
>  
>  ifeq ($(HAVE_LIBBTRFSUTIL), true)
> diff --git a/src/feature.c b/src/feature.c
> index 7df36acf4caf..8f73499bc799 100644
> --- a/src/feature.c
> +++ b/src/feature.c
> @@ -19,6 +19,7 @@
>   *
>   * Test for machine features
>   *   -A  test whether AIO syscalls are available
> + *   -F  test whether fanotify syscalls are available
>   *   -r  test whether mount_setattr syscall is supported
>   *   -R  test whether IO_URING syscalls are available
>   *   -o  report a number of online cpus
> @@ -46,6 +47,10 @@
>  #include <liburing.h>
>  #endif
>  
> +#ifdef HAVE_FANOTIFY_FID
> +#include <sys/fanotify.h>
> +#endif
> +
>  #include "vfs/missing.h"
>  
>  #ifndef USRQUOTA
> @@ -68,7 +73,7 @@ usage(void)
>  	fprintf(stderr, "Usage: feature [-v] -<q|u|g|p|U|G|P> <filesystem>\n");
>  	fprintf(stderr, "       feature [-v] -c <file>\n");
>  	fprintf(stderr, "       feature [-v] -t <file>\n");
> -	fprintf(stderr, "       feature -A | -r | -R | -o | -s | -w\n");
> +	fprintf(stderr, "       feature -A | -F | -r | -R | -o | -s | -w\n");
>  	exit(1);
>  }
>  
> @@ -224,6 +229,30 @@ check_aio_support(void)
>  #endif
>  }
>  
> +static int
> +check_fanotify_support(void)
> +{
> +#ifdef HAVE_FANOTIFY_FID
> +	int fd;
> +
> +	fd = fanotify_init(FAN_CLASS_NOTIF, O_RDONLY);

You're guarding this with HAVE_FANOTIFY_FID, which checks for FAN_REPORT_FID,
yet here you only test FAN_CLASS_NOTIF. Since your later test cases actually
require FAN_REPORT_FID, isn't this a bit inconsistent? Do you need fanotify or
fanotify FID?

> +	if (fd >= 0) {
> +		close(fd);
> +		return 0;
> +	}
> +
> +	if (errno == ENOSYS) /* CONFIG_FANOTIFY=n */
> +		return 1;
> +
> +	fprintf(stderr, "unexpected error from fanotify_init(): %s\n",
> +		strerror(errno));
> +	return 2;
> +#else
> +	/* fanotify support was unavailable at build time */
> +	return 1;
> +#endif
> +}
> +
>  static int
>  check_uring_support(void)
>  {
> @@ -279,6 +308,7 @@ main(int argc, char **argv)
>  {
>  	int	c;
>  	int	Aflag = 0;
> +	int	Fflag = 0;
>  	int	cflag = 0;
>  	int	tflag = 0;
>  	int	gflag = 0;
> @@ -295,11 +325,14 @@ main(int argc, char **argv)
>  	int	oflag = 0;
>  	char	*fs = NULL;
>  
> -	while ((c = getopt(argc, argv, "ActgGopPqrRsuUvw")) != EOF) {
> +	while ((c = getopt(argc, argv, "AFctgGopPqrRsuUvw")) != EOF) {
>  		switch (c) {
>  		case 'A':
>  			Aflag++;
>  			break;
> +		case 'F':
> +			Fflag++;
> +			break;
>  		case 'c':
>  			cflag++;
>  			break;
> @@ -355,7 +388,7 @@ main(int argc, char **argv)
>  		if (optind != argc-1)	/* need a device */
>  			usage();
>  		fs = argv[argc-1];
> -	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
> +	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
>  		if (optind != argc)
>  			usage();
>  	} else
> @@ -383,6 +416,9 @@ main(int argc, char **argv)
>  	if (Aflag)
>  		return(check_aio_support());
>  
> +	if (Fflag)
> +		return(check_fanotify_support());
> +
>  	if (rflag)
>  		return(check_mount_setattr_support());
>  
> 
> -- 
> 2.43.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
