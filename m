Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3505C606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eMIZTGBS;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AioA6n0d;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VjMnLTe6;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+R4AdnN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E12fy94JB1sDpB+8ADcHEb5R9dD+CzIOLyTNTd62UVA=; b=eMIZTGBScWhrUI
	kt8ZpHiTXOs010e/J6glrgAu1k1wnIcclQ6Ac8JCSdjCoQrepuyUjh0X7QftSLt3a6qaB1GtqE7RZ
	2nXEOa5MQ+wZCBHng7gUYWpzFA+MtpZ16/T03Qr1soCfdWlGkm4RqoR+dl6DqZ6tmM5bYR06b6y54
	9R8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcmSH-0000000009l-3HSl;
	Sun, 13 Dec 2026 16:29:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xcmRo-00000000096-1Lm9
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:29:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 Cc:From:References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g0w4Oitbe8CF3vn29AAib/8JbVYbul2vqoIwQRuY+j8=; b=AioA6n0dQ15+aIbZ9KA6ML3SnJ
 aaARqVgvsehiHYSsBwkNXS/BjrKS/RqPw9ms+Ubkl40lTpyEPHurjmoCSPs/98oMzXSSP/9h/HWwl
 Rf7TWmaoUoit+Wc4TnnhdZMAj5HbH1fipCPoOYid5jYVuR6Hvgxdd07gSqSDeITueM+Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:Cc:From:References:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g0w4Oitbe8CF3vn29AAib/8JbVYbul2vqoIwQRuY+j8=; b=VjMnLTe61yTwsk1zjikEf8ehhm
 SFK5nb9yT7EEjwa+1CWM36ptTCRqjySYksUssVGCJXRFYj4yo6LUPFnV9+GQGE5dUltti5ckvIlWo
 McspXDXbs7e2eyD0fTr0vnAiBTUx+j8/DugBGZvuf81JTMuoZomncsFsa/02suqH6h3I=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcmRm-000000007IX-3j9S
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:29:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7DD6544094
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 16:29:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE43A1F00936;
 Sun, 13 Dec 2026 16:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797179349;
 bh=g0w4Oitbe8CF3vn29AAib/8JbVYbul2vqoIwQRuY+j8=;
 h=Date:Subject:To:References:From:Cc:In-Reply-To;
 b=R+R4AdnNLEjGB3tpzlPb3ZOYLoO6c6LIilubpxahqIS1UDYyxo2NyCX6x5agq+gkp
 NVnsgZtCaKkian+1syF5z1InIkpAN1hEfsbFYvRx+tPhhc7E21PqEh+BHvx9VtD2Sc
 MajRZu/pMWM2T6/eYyJPPMm757f1ntyECtuVhVgDIjGV2Le1mBmkWSAHOpicvjwBB2
 QtUeVo0AVECYpYkzTMtPPnIwKzNgHM0xNU5k+LFoYg4tA3Ckpz/OhLC/str2bToUM1
 SNMJP+jh6odPmJKHnw7LWN4lHq73Pwu7Tc/LKHLLThyIx1WFSXaX/7YKcUbzk2+pZy
 slpOW/u2T3AnA==
Message-ID: <409d1248-0f65-4855-8f78-abe5842013d4@kernel.org>
Date: Sun, 13 Dec 2026 21:59:01 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zorro Lang <zlang@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-5-c11fd1a5eaeb@kernel.org>
 <axbM16fiAy7QN4Co@zlang-mailbox>
Content-Language: en-US
In-Reply-To: <axbM16fiAy7QN4Co@zlang-mailbox>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcmRm-000000007IX-3j9S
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
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-btrfs@vger.kernel.org, fstests@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/12/26 21:55, Zorro Lang wrote:
> On Mon, Nov 30, 2026 at 07:03:07PM +0800, Anand Jain wrote:
>> fanotify support may not be compiled into the kernel. Add
>> _require_fanotify to skip tests when fanotify is disabled.
>>
>> Signed-off-by: Anand Jain <asj@kernel.org>
>> ---
>>  common/rc     | 16 ++++++++++++++++
>>  src/Makefile  |  1 +
>>  src/feature.c | 42 +++++++++++++++++++++++++++++++++++++++---
>>  3 files changed, 56 insertions(+), 3 deletions(-)
>>
>> diff --git a/common/rc b/common/rc
>> index 83a371fd7f48..47079bc0c60e 100644
>> --- a/common/rc
>> +++ b/common/rc
>> @@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
>>  	esac
>>  }
>>  
>> +# this test requires that the kernel supports fanotify
>> +_require_fanotify()
>> +{
>> +	$here/src/feature -F
>> +	case $? in
>> +	0)
>> +		;;
>> +	1)
>> +		_notrun "kernel does not support fanotify"
> 
> When HAVE_FANOTIFY_FID is not defined at build time, feature -F also returns 1,
> so "kernel does not support fanotify" is a bit misleading here. Maybe simply
> "fanotify not supported" (or "fanotify FID not supported")?
> 

Good catch. When HAVE_FANOTIFY_FID is missing at build time,
feature -F also returns 1, so blaming the kernel is misleading.
I'll change it to "fanotify FID not supported".


>> +		;;
>> +	*)
>> +		_fail "unexpected error testing for fanotify support"
>> +		;;
>> +	esac
>> +}
>> +
>>  _require_fanotify_ioerrors()
>>  {
>>  	local x
>> diff --git a/src/Makefile b/src/Makefile
>> index a1fc38d88b8a..a6cfafd57878 100644
>> --- a/src/Makefile
>> +++ b/src/Makefile
>> @@ -108,6 +108,7 @@ endif
>>  
>>  ifeq ($(HAVE_FANOTIFY_FID),yes)
>>       LINUX_TARGETS += fs-monitor
>> +     LCFLAGS += -DHAVE_FANOTIFY_FID
>>  endif
>>  
>>  ifeq ($(HAVE_LIBBTRFSUTIL), true)
>> diff --git a/src/feature.c b/src/feature.c
>> index 7df36acf4caf..8f73499bc799 100644
>> --- a/src/feature.c
>> +++ b/src/feature.c
>> @@ -19,6 +19,7 @@
>>   *
>>   * Test for machine features
>>   *   -A  test whether AIO syscalls are available
>> + *   -F  test whether fanotify syscalls are available
>>   *   -r  test whether mount_setattr syscall is supported
>>   *   -R  test whether IO_URING syscalls are available
>>   *   -o  report a number of online cpus
>> @@ -46,6 +47,10 @@
>>  #include <liburing.h>
>>  #endif
>>  
>> +#ifdef HAVE_FANOTIFY_FID
>> +#include <sys/fanotify.h>
>> +#endif
>> +
>>  #include "vfs/missing.h"
>>  
>>  #ifndef USRQUOTA
>> @@ -68,7 +73,7 @@ usage(void)
>>  	fprintf(stderr, "Usage: feature [-v] -<q|u|g|p|U|G|P> <filesystem>\n");
>>  	fprintf(stderr, "       feature [-v] -c <file>\n");
>>  	fprintf(stderr, "       feature [-v] -t <file>\n");
>> -	fprintf(stderr, "       feature -A | -r | -R | -o | -s | -w\n");
>> +	fprintf(stderr, "       feature -A | -F | -r | -R | -o | -s | -w\n");
>>  	exit(1);
>>  }
>>  
>> @@ -224,6 +229,30 @@ check_aio_support(void)
>>  #endif
>>  }
>>  
>> +static int
>> +check_fanotify_support(void)
>> +{
>> +#ifdef HAVE_FANOTIFY_FID
>> +	int fd;
>> +
>> +	fd = fanotify_init(FAN_CLASS_NOTIF, O_RDONLY);
> 
> You're guarding this with HAVE_FANOTIFY_FID, which checks for FAN_REPORT_FID,
> yet here you only test FAN_CLASS_NOTIF. Since your later test cases actually
> require FAN_REPORT_FID, isn't this a bit inconsistent? Do you need fanotify or
> fanotify FID?
> 

We need fanotify FID, generic/901 uses
 fsnotifywait -F -S -e create and
checks fsid from the FID record, which requires FAN_REPORT_FID.

I'll update check_fanotify_support() to test
fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY)
and treat both ENOSYS and EINVAL (pre-5.1 kernels without
FAN_REPORT_FID) as unsupported (return 1), and rename
_require_fanotify() to _require_fanotify_fid()
in the next version.

Thanks, Anand


>> +	if (fd >= 0) {
>> +		close(fd);
>> +		return 0;
>> +	}
>> +
>> +	if (errno == ENOSYS) /* CONFIG_FANOTIFY=n */
>> +		return 1;
>> +
>> +	fprintf(stderr, "unexpected error from fanotify_init(): %s\n",
>> +		strerror(errno));
>> +	return 2;
>> +#else
>> +	/* fanotify support was unavailable at build time */
>> +	return 1;
>> +#endif
>> +}
>> +
>>  static int
>>  check_uring_support(void)
>>  {
>> @@ -279,6 +308,7 @@ main(int argc, char **argv)
>>  {
>>  	int	c;
>>  	int	Aflag = 0;
>> +	int	Fflag = 0;
>>  	int	cflag = 0;
>>  	int	tflag = 0;
>>  	int	gflag = 0;
>> @@ -295,11 +325,14 @@ main(int argc, char **argv)
>>  	int	oflag = 0;
>>  	char	*fs = NULL;
>>  
>> -	while ((c = getopt(argc, argv, "ActgGopPqrRsuUvw")) != EOF) {
>> +	while ((c = getopt(argc, argv, "AFctgGopPqrRsuUvw")) != EOF) {
>>  		switch (c) {
>>  		case 'A':
>>  			Aflag++;
>>  			break;
>> +		case 'F':
>> +			Fflag++;
>> +			break;
>>  		case 'c':
>>  			cflag++;
>>  			break;
>> @@ -355,7 +388,7 @@ main(int argc, char **argv)
>>  		if (optind != argc-1)	/* need a device */
>>  			usage();
>>  		fs = argv[argc-1];
>> -	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
>> +	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
>>  		if (optind != argc)
>>  			usage();
>>  	} else
>> @@ -383,6 +416,9 @@ main(int argc, char **argv)
>>  	if (Aflag)
>>  		return(check_aio_support());
>>  
>> +	if (Fflag)
>> +		return(check_fanotify_support());
>> +
>>  	if (rflag)
>>  		return(check_mount_setattr_support());
>>  
>>
>> -- 
>> 2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
