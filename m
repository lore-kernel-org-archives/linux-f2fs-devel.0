Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DD2606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Jb6miuKD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lO3qS5T8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=faLRj3Or;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRQVIPSv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=weKHUZ1LScxF6Bc8U/xIeo2pBSTJx+cLBg2miOVp1Uw=; b=Jb6miuKDU4+pk2DsSN47Iiw9U0
	i0fKVRLTlO8wq0q7y80QJvZ0QT1enZJ94dZQaDvZ4eVaZfW0jjwoWKvS19EGT1qrSiT5qi0jfMytu
	pkmlKBMQJiuaGYjLpaIkLYvd4yjyDr+PApRa/6Mq68COpWo9D5nW3vNunBvcnW1RmGn4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiTUh-0000000034t-37Q5;
	Tue, 29 Dec 2026 09:27:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zlang@kernel.org>) id 1xiTUc-0000000034k-2UIX
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 09:27:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v28WsYkesqA03Qb6U1r96Ihkyb9TgOpVHe+MN2/Vc7c=; b=lO3qS5T8GndTACF3+96KpiMroK
 9w84c9h3obiL7ryz1ccottrQTahaZ+u4Mq4zpFKPNfLKks0b74DGNaXCHBW9fYK01HPbx8o1DTos2
 QeUpeYXS8/GV7wc9L382/CPVuZYYk9BhtNZevDXCrM/Qh9/a3EZ5f0Fz2A2QVBd1P9Fk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v28WsYkesqA03Qb6U1r96Ihkyb9TgOpVHe+MN2/Vc7c=; b=faLRj3OrVFQOQr1wqQYkhF/kq+
 8ayR5lg635QKnfHIlc7Gma0QCTOb5n/HcYKXZcDhX0iqTfZsYe+m4Pu76SrRMBR8f1CgmEKAkUho8
 4dM+Y9pD1MyaUPSnt6ffux3Ep/7ypJOFDvipClKm9gD35fI2AU0gv959jM5BZiNNwjks=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiTUa-000000004hE-3qGn
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 09:27:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 440E26023E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 09:27:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FCBF1F000D9;
 Tue, 29 Dec 2026 09:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798536455;
 bh=v28WsYkesqA03Qb6U1r96Ihkyb9TgOpVHe+MN2/Vc7c=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=WRQVIPSv7zVam06HEnSlS9CznqLH9obz56bZyBnzB+jgUPP0DnKqVDiJFRNSBkLNk
 ulGXEhQeVCh0J1pTrywXLdPpnB74YLD3AOc1DNZDbjN1DaMvm/qGKvQj1Q65wY/YXu
 NCypFbtHbez3vsJxbbb47W5xRUqAeYG1GUCQz3PXvBvMdeX5W9kVJJlgcKnh9xA1aZ
 aRu3RrYjFxZVeCMQEaKq/w3urQ5+PqdAeKmeC4MwsMdCzpNPNPUbzIrz9hCnCpax1M
 Gb2DOF7E98GgoFwuz/W6q9zXpHHia3DhDBnCaYOvJBsXKBrHkIqt0wh1tMx8Nj/B9R
 ZZX4HI4eJjxBQ==
Date: Tue, 29 Dec 2026 17:27:29 +0800
To: Anand Jain <asj@kernel.org>
Message-ID: <azN84llDlPwapbhz@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net, linux-xfs@vger.kernel.org
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
 <20261228-f_fsid-v4-5-91121a707594@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-f_fsid-v4-5-91121a707594@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiTUa-000000004hE-3qGn
Subject: Re: [f2fs-dev] [PATCH v4 05/19] fstests: add _require_fanotify_fid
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 10:54:41PM +0800, Anand Jain wrote:
> fanotify fid support may not be compiled into the kernel or older
> kernel (<5.1). Add _require_fanotify_fid to skip tests when fanotify
> fid is disabled / unsupported.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

This version is good to me,
Reviewed-by: Zorro Lang <zlang@kernel.org>

>  common/rc     | 16 ++++++++++++++++
>  src/Makefile  |  1 +
>  src/feature.c | 46 +++++++++++++++++++++++++++++++++++++++++++---
>  3 files changed, 60 insertions(+), 3 deletions(-)
> 
> diff --git a/common/rc b/common/rc
> index 83a371fd7f48..31c4877fc141 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
>  	esac
>  }
>  
> +# this test requires that the kernel supports fanotify FID
> +_require_fanotify_fid()
> +{
> +	$here/src/feature -F
> +	case $? in
> +	0)
> +		;;
> +	1)
> +		_notrun "fanotify FID not supported"
> +		;;
> +	*)
> +		_fail "unexpected error testing for fanotify FID support"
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
> index 7df36acf4caf..c3864ea4fbf3 100644
> --- a/src/feature.c
> +++ b/src/feature.c
> @@ -19,6 +19,7 @@
>   *
>   * Test for machine features
>   *   -A  test whether AIO syscalls are available
> + *   -F  test whether fanotify FID syscalls are available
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
> @@ -224,6 +229,34 @@ check_aio_support(void)
>  #endif
>  }
>  
> +static int
> +check_fanotify_fid_support(void)
> +{
> +#ifdef HAVE_FANOTIFY_FID
> +	int fd;
> +
> +	fd = fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY);
> +	if (fd >= 0) {
> +		close(fd);
> +		return 0;
> +	}
> +
> +	/*
> +	 * Catch CONFIG_FANOTIFY=n and older kernel < 5.1 where FAN_REPORT_FID
> +	 * is not supported.
> +	 */
> +	if (errno == ENOSYS || errno == EINVAL)
> +		return 1;
> +
> +	fprintf(stderr, "unexpected error from fanotify_init(): %s\n",
> +		strerror(errno));
> +	return 2;
> +#else
> +	/* fanotify FID support was unavailable at build time */
> +	return 1;
> +#endif
> +}
> +
>  static int
>  check_uring_support(void)
>  {
> @@ -279,6 +312,7 @@ main(int argc, char **argv)
>  {
>  	int	c;
>  	int	Aflag = 0;
> +	int	Fflag = 0;
>  	int	cflag = 0;
>  	int	tflag = 0;
>  	int	gflag = 0;
> @@ -295,11 +329,14 @@ main(int argc, char **argv)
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
> @@ -355,7 +392,7 @@ main(int argc, char **argv)
>  		if (optind != argc-1)	/* need a device */
>  			usage();
>  		fs = argv[argc-1];
> -	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
> +	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
>  		if (optind != argc)
>  			usage();
>  	} else
> @@ -383,6 +420,9 @@ main(int argc, char **argv)
>  	if (Aflag)
>  		return(check_aio_support());
>  
> +	if (Fflag)
> +		return(check_fanotify_fid_support());
> +
>  	if (rflag)
>  		return(check_mount_setattr_support());
>  
> 
> -- 
> 2.43.0
> 


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
