Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6781D606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jMgEMF+s;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=F4fiZWus;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=K8zpSjGu;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyy29MBs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RJ8HLQx/INQAEnPfEEEgb4PEZh1qBs8vto7dowMQ3Uk=; b=jMgEMF+snRRKZQ
	1OaIvfa0of1VWTpHrx6uBEY1SQW1PrHjWZL0sFhUrGXRFVFsKcEBjv1MDxgzl1VqR0ijuHPWpMphv
	Ttn4vJ/UZWGjHKDwjbzpRAiM+fZfuhNFixuA/EU36+iRcV/MxCzKVDB8UuD/SycstlNAoBSLtrJCr
	3/8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcUfc-000000005MX-0aT3;
	Sat, 12 Dec 2026 21:30:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xcUfY-000000005MO-3mcY
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:30:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/74/2FOrWqMn5p5f4ddyYki+FEwLpVbXOd8zypj4ZQA=; b=F4fiZWusDaVZYWRv+EGDKXnT3M
 5jASvzuepXkida0b2ctYIlIVNemyddxfxmYy3TbTwcHxNskFKkTsOwt5Ph8n+HVMkSjk2qWZHlnVQ
 JbbInuSNMxvCxRqA5p8D4bwgwcX3TXkIchDJzBWDFWVFEUfkRcinCCgIEcpSlKImy/Vs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/74/2FOrWqMn5p5f4ddyYki+FEwLpVbXOd8zypj4ZQA=; b=K8zpSjGurlQpXOVHzqFVRpD9Nc
 j6NtowyKacPLcZJrvwvYySWtI4AoMwqBPP9mF7UKR/Za7f0Ezu6u0AgjYn2MIdr7qyityWuttfxqc
 xxsf4OaC7GFTKKvpo+3cGsAlPLplHak6MblHz80RwsShmw+rrpz7HTqpSgqVr46kS288=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUfW-000000007zI-3OdX
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:30:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8105E44208;
 Sat, 12 Dec 2026 21:30:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620F41F01567;
 Sat, 12 Dec 2026 21:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797111009;
 bh=/74/2FOrWqMn5p5f4ddyYki+FEwLpVbXOd8zypj4ZQA=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=iyy29MBsRGH1rhmY2Bh5N7FUUCKSfbxBfAqfdtSvF5zhMPIpJt0Lqu2dmoPr1j3Ps
 ped15mCz332hM9uK9f7hYbX7QXJIJD4VtmPEXkAngrKqvPUDKz+qMQz4ldfeq+vrqm
 gfksHO64csu3JHEOWdMTS2hv0ZG5JEqbhJZ+4macqoNSWSq6psVHoVSbXg2WMjr+ut
 u0ewvllQDumBg1fz7P1zzrwnEfHwi7vq/w3UAJgx/yUL2Umsikg9GEyJWRpmOq4nGr
 ja0rpkinVa4Nb4U63a0AVHY8nNyzvgimoCNNVxmSYhlCidBNkd4eu4xDJSvU7g64F+
 5fMgJHlfF1C+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59A2C3808236; Sat, 12 Dec 2026 21:30:09 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179711100789.1495101.13397886426094121459.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:30:07 +0000
References: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
In-Reply-To: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcUfW-000000007zI-3OdX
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
From: patchwork-bot+f2fs--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: patchwork-bot+f2fs@kernel.org
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 stable@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat, 12 Dec 2026 15:37:01 +0800 you wrote:
> f2fs_decompress_cluster() can be invoked directly from bio completion
> (softirq/IRQ context) when in_task is false.  If a compressed cluster is
> corrupted and the clen sanity check fails, the error is reported with
> fserror_report_file_metadata(GFP_NOFS), which may sleep and trigger a
> scheduling-while-atomic bug:
> 
>  BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
>  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/1
>  preempt_count: 101, expected: 0
>  Call Trace:
>   <IRQ>
>   __might_resched
>   mempool_alloc_noprof
>   fserror_report
>   f2fs_decompress_cluster
>   f2fs_handle_step_decompress
>   f2fs_read_end_io
>   ...
>   handle_softirqs
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
    https://git.kernel.org/jaegeuk/f2fs/c/9b55d6a0e60d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
