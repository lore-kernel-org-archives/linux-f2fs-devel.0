Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F84606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 06:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TLxS9CmN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AkAKIAv7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WRmgsK/c;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJMyV1ma
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1FM4ROl9hg0sB2sD4y8k3pdGxelqVEjpbfxVOxjvc7E=; b=TLxS9CmNsjFJhT
	2fZMO/jHR0xklXypEJxBhYE6kjFgvE/Sb3Kp9b2Qv6TlZ7YuM+Hv6Ao9VlM8hGfd49gyZWpHT8R7V
	+3srCYhPqySMqXa9qg3/R9q8yQx2irBcj/SMvrtp/kqRLjiIRDX6TLB+xbQVCE/MwkqBodv6DQfRm
	LyI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbY2I-000000002ha-27Fb;
	Thu, 10 Dec 2026 06:53:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbY1q-000000002hG-2euW
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 06:53:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=49TUOAyjrd4zqzoYwStcGM2thniF+3o/6tmuiJQmBKM=; b=AkAKIAv7bMQJ2ql6e+bY3mz/T4
 LZYpDe3EyRI+PgHHoH/evy1WVCWvsou/y/tvVoMZgC6jxRHDs3FNUlvZFh8wziN3mt9IoSyw2TO6z
 MAAIdiqnlcU42u+TAFYdqpNFLcGiwj7AQ0Xm/hhYo+3BOCKvIx9YgSEjSs4G3/JzHmoA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=49TUOAyjrd4zqzoYwStcGM2thniF+3o/6tmuiJQmBKM=; b=WRmgsK/ctQ1NzM4g3tjF/m79Ks
 vhfwH8idifHqnMPtHUNpJVX6yrWmm8Cth12QmD+nuZwhqOHsHxiZw7Q6U9WuPSi7/V9XjcBEm4Iwk
 dfRa+Jypp9MYL23OmZFFjGGusZvGOa55CuzzZMvpREjzYFZG6k+yOvXXsAlAoIqamTpQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbY1p-0000000024X-0kHp
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 06:53:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8B97060D54;
 Thu, 10 Dec 2026 06:53:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF941F0092B;
 Thu, 10 Dec 2026 06:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796885595;
 bh=49TUOAyjrd4zqzoYwStcGM2thniF+3o/6tmuiJQmBKM=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=AJMyV1maGpNnlUCH2hMBCBSn2lr4S+tiswJ82+yPxKXaCo+yk0vEvJovb0dJjSqWl
 v3Z72ukaLKfgKEY3hWV0e/GudanYbA74Rx7q7wsGEQQXVgHzfU/18SBFR7V5Fp7juV
 1RmwaPRhEcV16Qpt/sS8z9zoH4f2bKb3zLMgCep1oam+lw1pbgEw8VfwCJ6Rf73fCc
 Ppek7KSyB7I2eIJBGCA7v6lnGO5OHuKrzRR73bprB00mF1KGtt9mdhzN4zWBZgAJ2x
 X9TZg4sevpxo6N7RRQQWhjIlXy1/ai9XPjuObVolE3JWGTl+eQDH2u6zAhBaczzjPr
 ElFniay1mHGUA==
Message-ID: <01ea9da2-a21f-4e84-8fad-13b90b9a3275@kernel.org>
Date: Thu, 10 Dec 2026 14:53:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jiale Yao <yaojiale02@163.com>, Jaegeuk Kim <jaegeuk@kernel.org>,
 Eric Biggers <ebiggers@google.com>, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
References: <20261026013536.385261-1-yaojiale02@163.com>
Content-Language: en-US
In-Reply-To: <20261026013536.385261-1-yaojiale02@163.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbY1p-0000000024X-0kHp
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: drain in-flight DIO before buffered
 fallback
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
Cc: stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/26/26 09:35, Jiale Yao wrote:
> A partial direct write can fall back to buffered I/O for the unwritten
> remainder. Other asynchronous direct writes may still be active after their
> submitters release the inode lock. Their completion can invalidate pages
> dirtied by the fallback before it flushes them, causing page-cache
> invalidation failures and recording an I/O error.
> 
> Wait for all in-flight direct I/O before the fallback dirties page cache.
> This only serializes the internal direct-to-buffered fallback and does not
> change ordinary buffered write handling.

How about adding below interleaved race condition callstack to describe
the issue more clearly?

    Thread A (aio O_DIRECT)           Thread B (O_DIRECT)
    - f2fs_file_write_iter
     : inode_lock
     - f2fs_dio_write_iter
      - __iomap_dio_rw
      : bio submitted, -EIOCBQUEUED
     : inode_unlock, bio in flight
                                      - f2fs_file_write_iter
                                       : inode_lock
                                       - f2fs_dio_write_iter
                                       : -ENOTBLK, fall back
                                        - f2fs_buffered_write_iter
                                        : dirty folio in A's range
    kworker (A's completion)
    - iomap_dio_complete
     - kiocb_invalidate_post_direct_write
      - invalidate_inode_pages2_range
      : folio is dirty, -EBUSY
      - dio_warn_stale_pagecache
      : wb_err = -EIO
                                       : inode_unlock
                                       - f2fs_flush_buffered_write

> 
> Fixes: a1e09b03e6f5 ("f2fs: use iomap for direct I/O")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiale Yao <yaojiale02@163.com>
> ---
>  fs/f2fs/file.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 0c759cc99054..e54456e3a226 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -5596,6 +5596,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  		 * The direct write was partial, so we need to fall back to a
>  		 * buffered write for the remainder.
>  		 */
> +		inode_dio_wait(inode);

What do you think of relocating inode_dio_wait() into f2fs_buffered_write_iter(),
so that we can cover common case rather than just fallback case?

Thanks,

>  
>  		ret2 = f2fs_buffered_write_iter(iocb, from);
>  		if (iov_iter_count(from))



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
