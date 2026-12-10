Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C3A606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Lmw5B07p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=foALZp7f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RN+d+FgD;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+twOjje
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=moBqZhzlqWMicLhNy4ja5jT4Yvc6AWt4fE3uvAtioJc=; b=Lmw5B07pwR9MPI
	a9vlZgIM6pZ5JEu0bEyaw3GXBxzPq1kJFp78ih2SXacM0cr6YKt1mGf7VH3hdQfIrNfkK2f1hDRB1
	OBDOtqlf8jR7h0Uw+bpO2GVdD9G+hKTIlZyNndE55W9EPUvYQmufSaQGRunfzbHSEs1vLxGzTjc6q
	RuE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbYwd-000000000l8-1o0v;
	Thu, 10 Dec 2026 07:52:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbYwb-000000000ks-29bc
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:52:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gSm6vxH8yqktGnqY891/ZRSgFn+QYkb4yyRVssWbaEg=; b=foALZp7ftcMGTxlp+/CbEyxxbK
 QYund2bE4814RMRPcRK35G0z+TGx31kAjXauV/Rtb1zoL5JXIfHocq5Df4kEi6yPaqILxBijaropY
 tSvQwQB/3LoSk0R8EqCUN3wTLQyjlzRYp/SEYcIgBKba4SeGzDqq+Ggq9+d/kep6KBTU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gSm6vxH8yqktGnqY891/ZRSgFn+QYkb4yyRVssWbaEg=; b=RN+d+FgDFyeIVugH5UdJhC6Ggn
 NnYMMQiyjR+nUbxukPTgoJgaomFbEtUbCcM1dl9tulpP1gWLdfDCeSzwUQfytPZfa7zKZbhFIJQSj
 rh1SW7ChiF7AJNHK0bqj/hAoogHq4JOh75wzwveCibKC7UWMioNog5J2MoH8/o41FTD0=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbYwa-000000003YZ-3eXM
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:52:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3822860176;
 Thu, 10 Dec 2026 07:51:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B137F1F0092B;
 Thu, 10 Dec 2026 07:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796889114;
 bh=gSm6vxH8yqktGnqY891/ZRSgFn+QYkb4yyRVssWbaEg=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=Y+twOjje5N5tZFBdPjugcDXx5noWGhurAj8hC9HmpqAWBXs6RbAXiJK7OIoIKZnDR
 aVU9rkl6JrlI2PL/2OnMyACr0zfVB76XJ9pCSQyFUF3HYmMdXQmfc7l5AWA6bIQveG
 20Y1ik+trtbzfp6AZ5xWHYqaejgfDvlzudPnakxNGOTK7ROcUQniLalsxvEKxzWkqD
 bGShYfS/qDz0tZYFZo+APzNIXgMHuSiwSe9zrnJpf78mRYJpZ7yqh7p3muv7DDBvJ0
 g47uKtxvIQEzLMuwjQ3noeUiv39Rj1Ei5opSJ7M1FlXYZKdC1sYmar74fYtHYgXPKL
 g1FKZHRP9R6PA==
Message-ID: <329fb8ad-27c4-46b8-9f77-f8357bd66e8b@kernel.org>
Date: Thu, 10 Dec 2026 15:51:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <179641229992.1685598.5751326774683414900@skku.edu>
Content-Language: en-US
In-Reply-To: <179641229992.1685598.5751326774683414900@skku.edu>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbYwa-000000003YZ-3eXM
Subject: Re: [f2fs-dev] [PATCH v3] f2fs: migrate all curseg types when
 reserving device alias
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
Cc: linux-kernel@vger.kernel.org, Daeho Jeong <daehojeong@google.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 03:49, Kyuwon Cho wrote:
> F2FS_IOC_RESERVE_DEV_ALIAS moves persistent current segments out of the
> target range before garbage-collecting and reserving it, but leaves the
> ATGC current segment in place.
> 
> f2fs_gc_range() skips a section containing a current segment.  Valid
> blocks in the ATGC current segment can therefore remain in the alias
> range.  f2fs_reserve_device_alias() then adds the whole range to the SIT,
> and update_sit_entry() sees more valid blocks than the segment can hold.
> This triggers f2fs_bug_on() from the reserve ioctl itself.
> 
> Move every current segment type out of the target range so range GC can
> evacuate it before reservation.
> 
> Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device aliasing")
> Cc: stable@vger.kernel.org
> Reviewed-by: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
