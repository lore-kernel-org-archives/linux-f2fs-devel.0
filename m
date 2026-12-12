Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB45606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IylpFXdI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gfWTita/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mrFpla6c;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnSutTnu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zLKu46i59TX0s71fNXnaEeiL1teRSWKPhXVRjW9KwuU=; b=IylpFXdIbWXmnp
	Jc86NFZrDF5aL8VPzKt9yGa+85kJ/W73MUAIyfWy5bbvKsrhOV/XokFjXqTN3ET8Y49nSdxQ1dCy6
	H48Msu6qvfConwy9fndAQzZ4EPWRQTHz2V0NqNvc1qzVgX0C6lxvD4pZmBhxFtwNzh5JEywZMp3BS
	Fgc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcHxN-000000008Jd-29cy;
	Sat, 12 Dec 2026 07:55:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcHx9-000000008JP-403Z
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:55:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VvnY620yY9R8cocyxDELZhAC4uLAmes9eg81qJ0vfNo=; b=gfWTita//gaDHtGxm5rZd+/3d1
 mO6GCaDR1TOSxq71+jLHS1sHLVt51UvOEdE4jzeBg4cQa5mHg+rgaGHMxfKaclwzy3yEFDYIeFFrq
 263r5wL/Au8A3culW6KtBSuksXQ7KPdL0Z/SXHlmngvJAPswMwesMWXOallW9iU+WGHQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VvnY620yY9R8cocyxDELZhAC4uLAmes9eg81qJ0vfNo=; b=mrFpla6c8yZBza6VhF6V833dRU
 C7nIK4rwWlaGwRZzj5eQOyvewVG/XDt0VzZ9+8JrE50K8IBkEzXz52YQc9DFG4iEeYqAWNCKQ3uc2
 XmEYN3RujJpD0IGGIcLIMTMHpTrICtavDYtDUkjOk+0iXQ1yQwy16kUkcfRFEbcmnC6w=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcHx9-000000004C8-1rR4
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:55:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF04560A4E;
 Sat, 12 Dec 2026 07:55:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815D31F00936;
 Sat, 12 Dec 2026 07:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797062129;
 bh=VvnY620yY9R8cocyxDELZhAC4uLAmes9eg81qJ0vfNo=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=QnSutTnugjpfuKV+z/ELL0Z1obtWiHiHNEGkxTYSsHo6qxwU8P0osVyJ8MBFqAgKL
 XdgQRv0RVn2I7ZF8xji+FHWcSFisa1SooVxQUDaP03C4oiFCl2aD1jaAkcn2ZA0hgF
 7eA0vzgk3MPdY61TIjOdrmjpEVANmRRTi8Buejaqan7MjKADA7aq+L0xyma5boby0V
 gnb6l3rWtTrmGDCxB+bSjjlsp+KVz0kltaRZAJ/uSnmkoZJv9i9J3z6nUPBoQQXIFx
 Vq0D0lDVwpUt6f8mZmPwIQQQgLVUV+X0V0pSRGiHMJglOtc+eM5E0gJCQLCJNd3YcJ
 Vv2XfqYv6N4Sg==
Message-ID: <7d7c3d10-b9ae-42c3-bcb5-a6d341f73ed3@kernel.org>
Date: Sat, 12 Dec 2026 15:55:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jiahao Luo <luojiahao.fs@bytedance.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
Content-Language: en-US
In-Reply-To: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcHx9-000000004C8-1rR4
Subject: Re: [f2fs-dev] [PATCH] f2fs: compress: avoid sleeping in atomic
 context in f2fs_decompress_cluster()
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
Cc: stable@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 15:37, Jiahao Luo wrote:
> f2fs_decompress_cluster() can be invoked directly from bio completion
> (softirq/IRQ context) when in_task is false.  If a compressed cluster is
> corrupted and the clen sanity check fails, the error is reported with
> fserror_report_file_metadata(GFP_NOFS), which may sleep and trigger a
> scheduling-while-atomic bug:
> 
>   BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
>   in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/1
>   preempt_count: 101, expected: 0
>   Call Trace:
>    <IRQ>
>    __might_resched
>    mempool_alloc_noprof
>    fserror_report
>    f2fs_decompress_cluster
>    f2fs_handle_step_decompress
>    f2fs_read_end_io
>    ...
>    handle_softirqs
> 
> Use GFP_NOWAIT when !in_task, so that the error report never sleeps in
> atomic context.  In process context, keep GFP_NOFS as before.
> 
> Fixes: ccc6436abb84 ("f2fs: support to report fserror")
> Cc: stable@kernel.org
> Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
