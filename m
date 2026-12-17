Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DA4606A32E
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SdLBGaL6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e0Of7FJD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iN4dlmCK;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsqmQbk0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n6D9A40WzvjVxL1bv8R5FNtOH32rGHklxZwwyK2wHic=; b=SdLBGaL66EVlfP
	A09uBpUHR7IxvrgG6R/FjC2JqVgFsu7+g6KE22NDwRJEbHZb3LaCteyonpmRUdAu/KQr0qxNu4uU2
	IDjvPcjJhnhl2z4u4iyg5zc9dRevQ8gYC/cZyijdvRis9bbodxuVTfpTAs5Fu/z6GoU3HFsLOpD2r
	OfI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe7su-000000002v8-0ECZ;
	Thu, 17 Dec 2026 09:34:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xe7st-000000002uz-1Kn1
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 09:34:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p6+24PVJefLyvNqg2BNxI43BH72UHzOufQqNu4Wt9FM=; b=e0Of7FJDQdCrm+jU8VodL0ZO3m
 ZZisiwKlm3MrMkCb6p1jKHFhBWef6Bcdwgw3ZUZj1opnwkLibRPw8CJXYvh1PIDNcdCCmEhNQyiaJ
 RYrSfvmQ32bd9busPGTNFxoJNYNHdxQ+r6qUc4F2/cP9qz7LL+6YnN21isVYcXWzRdgY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p6+24PVJefLyvNqg2BNxI43BH72UHzOufQqNu4Wt9FM=; b=iN4dlmCKVYgM+QiSM+9fLhepja
 xRVlB+9LCrr9cEnpaYc9YFQoZNpSZ4mKXmP0hE5XlhCCgpdlkMp55rc8SmzMpLzAE8O8MbwiE8rgy
 xTxHdLwPxPkQu+xS3v0Hmcid9viWrTfNidbqLEjgFZdg4qmxpKZ5Su0XvRJhRfxrjYvs=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe7sl-000000003il-31XH
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 09:34:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E208621B0;
 Thu, 17 Dec 2026 09:34:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602051F01564;
 Thu, 17 Dec 2026 09:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797500073;
 bh=p6+24PVJefLyvNqg2BNxI43BH72UHzOufQqNu4Wt9FM=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=SsqmQbk0IcpynsSq3Aa8NS+3PsT7DC4Bx8DiFhRnMZs63Wg8x/LGglyCQogXOiGdQ
 j4Y2pgOwnIHY2QygbVrmWyVAK8uLrIqvHbiegH9nlsM3caVU+rik3JULIvA+eQ7n2k
 0tqLwgdk1ZZ/N+YbS8D3pa7YzvaabQFIueve7cNtL4OtRh1lx66zud1WHgMeucYNKI
 BZLAWOYnPPNubZq7UWP3QbQFYD3mvAo7dEhLLBAax+GypD82gidI4lXYYZ2/s0mZoJ
 IQs76G1Wn7XtrQOAMBtn1RMbc5jejJhK1zeeVEcToAWtnwpwFHaYfEoc1yAMyLv9EG
 GTmTKPXK2AYIg==
Message-ID: <0e8ab4ec-6472-40e7-92b7-57f9ce25001f@kernel.org>
Date: Thu, 17 Dec 2026 17:34:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zhiguo Niu <zhiguo.niu@unisoc.com>, jaegeuk@kernel.org
References: <20261216054627.153037-1-zhiguo.niu@unisoc.com>
Content-Language: en-US
In-Reply-To: <20261216054627.153037-1-zhiguo.niu@unisoc.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xe7sl-000000003il-31XH
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix LFS remount failure with
 ipu_policy=NOCACHE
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
Cc: ke.wang@unisoc.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 13:46, Zhiguo Niu wrote:
> commit ae87b9c2dc98 ("f2fs: allow F2FS_IPU_NOCACHE for pinned file")
> allowed ipu_policy = BIT(F2FS_IPU_NOCACHE) to be set via sysfs in LFS
> mode, as NOCACHE is only a modifier that disables the IPU bio cache:
> in-place updates of a pinned file are done regardless of ipu_policy,
> and the NOCACHE bit itself triggers no IPU.
> 
> However, the remount check still assumes any non-zero ipu_policy means
> IPU is enabled in LFS mode. As a result, every remount (e.g. ro <-> rw)
> fails with "LFS is not compatible with IPU" after setting the policy:
> 
>   mount -o mode=lfs /dev/sdX /mnt
>   echo 64 > /sys/fs/f2fs/sdX/ipu_policy
>   mount -o remount /mnt
> 
> Check the policy bits that can actually trigger IPU instead, so that
> a policy consisting of only F2FS_IPU_NOCACHE passes remount, matching
> the sysfs rule.
> 
> Fixes: ae87b9c2dc98 ("f2fs: allow F2FS_IPU_NOCACHE for pinned file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
