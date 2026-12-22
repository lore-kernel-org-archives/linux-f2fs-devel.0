Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8759960A2607
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mz2MGquP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KjBtaSMN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aV5Cpeug;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUzukBpQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rVfcijUsUErIrjG7j/nUuQ+OxcSTcd2Y9K/qb1BnMeg=; b=mz2MGquPtHFLV2ULUZKoQ3SnU2
	isiNQaICR7mCNME++yXHX45hqOizRMLpLVr/Ohj7wVDyY77FVQ9YReVF//RHmFB+1kcWSW7k21Gqa
	zQchGsE/Wqm1WLHU/ZHh32eDSbcKMxIKzGTDByOE2JQNfFHBWMPHtqc2LeHhH8iAzSZ0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xg1aM-000000004sJ-2GLx;
	Tue, 22 Dec 2026 15:15:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zlang@kernel.org>) id 1xg1aL-000000004sD-1L7F
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:15:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sb3OrDxwtsm4i4/N0RokPRUvpg/fwTtKO4ILtWJf9gw=; b=KjBtaSMNObNoPeavTvBNUHv6AG
 +smEAM/fEz1Cmb59JumrW/xcwWrbPHCYCArtQFV1ZjGlpzaw8ht8SMPepu+xf2k+pUZW+q/P8sPBf
 eG0FfGeDCYbHWWMi43YXDEoMuGbPRp1uta/2LlvMa0NTbKtwtj1DjRx3DS5RKv9MHizU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sb3OrDxwtsm4i4/N0RokPRUvpg/fwTtKO4ILtWJf9gw=; b=aV5CpeugTDKoP2/bzZKwaUDNGB
 mc6RlHc0CCi/QHX1ggQ/mexLSAMYLnii6Lzi3Y+E92Ifc3DCQh+j2e+VKA7C5am/NA6odZtatpDzG
 Ez87yoEab99do2+dxI8xpLsQL495CM98vhMhB5KFAv0O36cH/z6lCmRTXbFRuw80T2Qw=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xg1aI-000000004QC-2AHv
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:15:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 39281419D4
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 15:15:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAE511F000D9;
 Tue, 22 Dec 2026 15:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797952521;
 bh=sb3OrDxwtsm4i4/N0RokPRUvpg/fwTtKO4ILtWJf9gw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=CUzukBpQcMvH7NoeSriIZIwEXtgxOPofmy8B4UySpo5PbIjSCBnkNj06iVuPGluEA
 c8w1Kp0nOOb94JKVoJ0n7OdVIH4V4TF2srYuIUL3ehv9fli67Fm/1FpgobZR4+FgHQ
 rMCEq5pizSN8kou2z4BK9VwCACsbmvvLJ9uPCyc0cj6fSpsSlAYcy/LzXUSh8Ecnax
 lm2Br8gD2g98l3ig1eKI3gzzO3b7l0vs4w44xMEXVE77PqvskalPZmb6v7IBJOIaOG
 xyrxDHAj1lLrnASmGzlwFfDwbDBpGrmTkWg35TsaazA+q6bxYt4jA0F8VX9nT1ANrr
 0PobxjCx+NRNA==
Date: Tue, 22 Dec 2026 23:15:15 +0800
To: Anand Jain <asj@kernel.org>
Message-ID: <ayqPSjDrKj8nIzvB@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
 <20261213-f_fsid-v3-5-528f214bf54b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261213-f_fsid-v3-5-528f214bf54b@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xg1aI-000000004QC-2AHv
Subject: Re: [f2fs-dev] [PATCH v3 05/20] fstests: add _require_fanotify_fid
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:20:08PM +0530, Anand Jain wrote:
> fanotify fid support may not be compiled into the kernel or older
> kernel (<5.1). Add _require_fanotify_fid to skip tests when fanotify
> fid is disabled / unsupported.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

I think this patch should unify its semantics, is the series ultimately
aiming to require "fanotify" or "fanotify fid" ? For example ...

>  common/rc     | 16 ++++++++++++++++
>  src/Makefile  |  1 +
>  src/feature.c | 46 +++++++++++++++++++++++++++++++++++++++++++---
>  3 files changed, 60 insertions(+), 3 deletions(-)
> 
> diff --git a/common/rc b/common/rc
> index 83a371fd7f48..7380572f4d54 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
>  	esac
>  }
>  
> +# this test requires that the kernel supports fanotify

This comment ^^ require fanotify


> +_require_fanotify_fid()

then this function name require fanotify fid

> +{
> +	$here/src/feature -F
> +	case $? in
> +	0)
> +		;;
> +	1)
> +		_notrun "fanotify FID not supported"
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

This definition is "fanotify fid" related

>  endif
>  
>  ifeq ($(HAVE_LIBBTRFSUTIL), true)
> diff --git a/src/feature.c b/src/feature.c
> index 7df36acf4caf..ac546d408cb0 100644
> --- a/src/feature.c
> +++ b/src/feature.c
> @@ -19,6 +19,7 @@
>   *
>   * Test for machine features
>   *   -A  test whether AIO syscalls are available
> + *   -F  test whether fanotify FID syscalls are available

this option is "fanotify fid" related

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
> +check_fanotify_support(void)

this function calls "fanotify" support

> +{
> +#ifdef HAVE_FANOTIFY_FID
> +	int fd;
> +
> +	fd = fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY);

but it checks "FAN_REPORT_FID".

So overall, this patch mixes fanotify with the narrower fanotify_fid
concept, I think it should be unified in one direction.

Thanks,
Zorro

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
> +	/* fanotify support was unavailable at build time */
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
> +		return(check_fanotify_support());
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
