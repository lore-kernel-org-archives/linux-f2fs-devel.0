Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96D6606A336
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IjgMCjZh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=exMAg0Lw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QZu1zSyp;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzN4k5VQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9O/6jmOo8bfPV2GqAaR0HNWHU77k8yF032Uc6wfKmAU=; b=IjgMCjZhUUPZhX
	boJor6YMnNuvWrmxzwH6n9QdapYRZvVjiBFMLh6vJj7IeUMuHCjihZjiqttimteC9Ud2cMOve0laG
	gUATbSH9FdLLxcfWpnimWD1wq7f4mh2RMxnw7X7FNaW3j5w1tNOOqawxqm9HDiBAW8fdCnIR68nll
	qI4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbE27-000000001uk-3aEq;
	Wed, 09 Dec 2026 09:32:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbE23-000000001uS-48AB
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 09:32:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/fHnaxPbe2fd8uoG80YGoeBG2XZTue71r1dQ+X8juZ4=; b=exMAg0LwXHtnHMvzJq/03RRxr8
 h/rJmp5KhQYLYcN6o1T2ta6g8UKeDGpaKfCl3ttoqqZFRKEWzA1p+AJglT+MMgIppQct82oO6qvs0
 ur5s5jyYLpMmpdhdy2UNXQRQRzxJRbfKyUVQTARGbtK0HfsZFz3kA1jOpbKZGWD8Z36w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/fHnaxPbe2fd8uoG80YGoeBG2XZTue71r1dQ+X8juZ4=; b=QZu1zSypp24s3AR+uylRXnNmDn
 tf06Z4efT9l6tODisq9A/PS0ZpYttJtE82bOz4oA2P30dFncWa3if3KbFgkLsKIq2GzS4cDJuTkmC
 g59ON3/aprKLRb4mb1ypJGJ6wqY7oC7YhEF2ZeyCybEjZXF4mIlqIbdjLSF7og4gq1Wk=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbE22-000000005Zw-2HV0
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 09:32:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DC4E360F68;
 Wed,  9 Dec 2026 09:32:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CED61F0092B;
 Wed,  9 Dec 2026 09:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796808728;
 bh=/fHnaxPbe2fd8uoG80YGoeBG2XZTue71r1dQ+X8juZ4=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=IzN4k5VQWWqXetkRqv2y3kWDX5eCrNEl/L82BdwsWNCxDbPePZuSoiYCAsqyCO1CQ
 VQirrn0RucflGn1rRdHrilXEfZ34po8tci4R9+t2biylwNZIuK87gSUHHfq/fSr3rF
 VCyrCJHUEPthUcrLw9qKXXlAiPl9pONzl5Uy3i3kMZyxYuzerTiocBZgxYJf6RoDEz
 dzOSj8KohYmn4hDZeTz+/B6nbbyXaqYI6zvpglQdSSE2XFAknQ2XTQqbU/9NzZguOo
 2DCJPG+ipGoo9blPHc6nZTWYEQacwLScBB9BojNQnUSRFhse3Cb4qRRuas0yE9y1Sk
 YjWyJU0WuWk/g==
Message-ID: <cb2313bd-f09b-473f-a026-884b7696b45d@kernel.org>
Date: Wed, 9 Dec 2026 17:32:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <179621422451.2666571.12437649974941883500@skku.edu>
Content-Language: en-US
In-Reply-To: <179621422451.2666571.12437649974941883500@skku.edu>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbE22-000000005Zw-2HV0
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject a user area smaller than one
 segment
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
Cc: Chao Yu <yuchao0@huawei.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 00:49, Kyuwon Cho wrote:
> Checkpoint validation accepts any nonzero user_block_count. The debugfs
> status code converts this count to whole segments and uses the result as a
> divisor, so a crafted checkpoint with fewer than one segment causes a
> divide by zero.
> 
> Require the user area to contain at least one complete segment before the
> checkpoint is accepted.
> 

Cc: stable@vger.kernel.org

> Fixes: 9dc956b2c852 ("f2fs: fix to do sanity check with user_block_count")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
