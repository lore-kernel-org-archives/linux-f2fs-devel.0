Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E017C606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mxXiQhP3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mFyGG7RJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lxgeQPxt;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyEnK5+o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6q/zibzKg49Skuw18p3yG1pW60b+lV5Bg6iW+xt10A4=; b=mxXiQhP3n8Z17Z
	RU3EXHDRFcLeKk6mLNqgUB73Bzl5ffhMPbbIKumP63GDRjmrWDjeYHkw/qGPOdFRkmX4RJ2ucfjRW
	ussAHDKT+uc0MmDNBE8EJDHtMlUqQMcXuM2kVCQsYEhSiGA6LY9d7FIPhTwy57649cyTDnrC4148W
	lig=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdKVj-000000001sO-2hdW;
	Tue, 15 Dec 2026 04:51:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdKVi-000000001sH-3YKk
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:51:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M4zulDEzh8dltgDkQrwDyGvx1ytpPAE29JVgaWuWmnA=; b=mFyGG7RJwYFdg5bkjwQzJaxS9b
 JN4apfhprfIveOlZ1obXeEd7Ec3rYXVlWa+TgwKoaPrWDZYaEzUaNxWL2hSo4n3mx+MTZ1K2bFoXd
 zA/+6ltVlSuNnj8Ku31/8oqRulfxnChv9s4KSD6V41iDJKNgK+lIYeQM2MceXJsjdsz0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M4zulDEzh8dltgDkQrwDyGvx1ytpPAE29JVgaWuWmnA=; b=lxgeQPxtmrrTIpqSOFsWfSX866
 Mc1Y+QmEnD9f8S/PyUz9GOheKpLIr/q5luLpCHqxIhg+sybGGOdWh99+w50y0FDrtFh+Z1k5cLpTJ
 K+lQRmzAjItTleyDqHKcCvhkGjYklbURyxf6J3xE7v7vdl64GlDwfRQVYh32C4LZjqHg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdKVi-000000006ML-1uTN
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:51:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1CDAB40361;
 Tue, 15 Dec 2026 04:51:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04B11F01564;
 Tue, 15 Dec 2026 04:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310289;
 bh=M4zulDEzh8dltgDkQrwDyGvx1ytpPAE29JVgaWuWmnA=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=PyEnK5+o42KZU7xaRSxGBx/4ph51yYfMaSSVMVIAsFchP9Ybo5rybESWUeMSC6m1n
 8hug3zz7o66NubyxhzIY2TRwtJmQ4iH+DcGLg0Hvg9mMqs2cmqjNBL8lf2mWB677o2
 M/UBkjyufRhGCVgXjcd4RNp9Pgbq05fa+EJ7eHgcIzm1BzSG7ADccl7bd05D7Vu9Eg
 gqsVuzT0+EEcOfb/avZkq3XGtovx6XtlIUjJrDiMyZm1Msxw/PDH9nAD1kS2f755Ub
 JcnENC6Hq2fRIBBAYYCO4F1TZ9QRVAQ+UrYuekgmsBEd4ELJb3OFxlZ/TQoWz888uJ
 Tp1vVxGctbMmg==
Message-ID: <5e6b540e-b2ef-466f-9408-ba09f75f1b5c@kernel.org>
Date: Tue, 15 Dec 2026 12:51:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daniel Zheng <zhengdaniel@google.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261214230238.4139665-1-zhengdaniel@google.com>
Content-Language: en-US
In-Reply-To: <20261214230238.4139665-1-zhengdaniel@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdKVi-000000006ML-1uTN
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix multi-device resize div-by-zero
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 07:02, Daniel Zheng wrote:
> update_fs_metadata() updates nr_blkz of the last device with
> div_u64(blks, sbi->blocks_per_blkz) whenever CONFIG_BLK_DEV_ZONED is
> enabled. blocks_per_blkz is only set when a zoned device is present, so
> F2FS_IOC_RESIZE_FS on a multi-device filesystem of regular block devices
> divides by zero. On x86 this oopses after the shrunk superblock has
> been committed:
> 
>   Oops: divide error: 0000 [#1] PREEMPT SMP NOPTI
>   RIP: 0010:update_fs_metadata+0x110/0x130
>   Call Trace:
>    f2fs_resize_fs+0x45f/0x5b0
>    f2fs_ioc_resize_fs+0x84/0xb0
>    __f2fs_ioctl+0x74d/0x840
> 
> blks is also negative when shrinking, which div_u64() does not handle.
> 
> Only update nr_blkz when the last device is zoned, and divide signed.
> 
> Tested by shrinking the last (non-zoned) device of a multi-device f2fs
> on an x86_64 6.12-based kernel with CONFIG_BLK_DEV_ZONED=y, which oopsed
> without this fix. Build-tested on this tree for arm64 with W=1.
> 
> The fix and changelog were drafted with an AI coding assistant (Gemini)
> and reviewed and tested by the submitter.
> 
> Fixes: 2e2c6e9b72ce ("f2fs: remove power-of-two limitation of zoned device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daniel Zheng <zhengdaniel@google.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
