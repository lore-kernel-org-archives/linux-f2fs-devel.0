Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09D9606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VQgTunFI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bE/ormlT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=joqzCism;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq8TiX1U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FGwBeWO+5hWF9es8J6u568hvJucCnvQldhjEc4kZcAs=; b=VQgTunFIQAiVeB
	k2uJ4cuQuphvfI5OUqUrcwicdE22V7Bj90KzaQUzykW1w/5QpbcGMy8yvnq+5dL/4fo0nq9F3+fNO
	XZpQxgtiKneRoS9cyYUlFpDImLVoAoEgys+7V1rkGhgTUyB0DkEAn+VDcBCkOv0LHZWJEUHJKcVEw
	mMk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcUM9-000000001lf-45fK;
	Sat, 12 Dec 2026 21:10:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xcUM8-000000001lW-09JI
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:10:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Emj4MIMxURqTRABFZhMScjsFu1gNDyOYClhMCV/YPQo=; b=bE/ormlTkpyj3Pn4TSaZORhO87
 Wq930nDaOUI9lxGdwGF3TaoCLogX2x9FXr4n/wf6pgnJxufKzYUvsupbuxk8KM5K9yaiETCFsYhoe
 X065EB1mGhJTVjXr827PrvhEfsEGzsishzFwTHTyddKKPolpcVwIy7Z7vBz9uNh2c9E8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Emj4MIMxURqTRABFZhMScjsFu1gNDyOYClhMCV/YPQo=; b=joqzCismlxLRdX5zhG0ZnO97pX
 c+ghGGMXMEXJ2Fji1epwOmNMzU6b9vXO/zXCGUJ3e0JRsDvy9S2zHqgwklDjwyi0yjvKYYR3EMCOh
 Be5XCotuoxYFDrm/ICV90zFkaN1KitQxgOI+BLTw8tv0lwbm7lK2uW7rRtPTIokLvHs4=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUM7-000000001ri-1dTM
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:10:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 095AA415F2;
 Sat, 12 Dec 2026 21:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6871F01562;
 Sat, 12 Dec 2026 21:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109805;
 bh=Emj4MIMxURqTRABFZhMScjsFu1gNDyOYClhMCV/YPQo=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Sq8TiX1USBFXcwe24jumYw76av2KGXg9kNPMRfvt3Fm3y557t7UT+TkC50stEpzai
 InBIvJ5xVfxZk2hdvVSQSSgf1ZT64bTRkwpqZq5Vqamm7B6AGA6xqnA1fyGtTAqGgW
 46joGOGkZ8fchdK+JVNusF2yjy7+PqI4STe50n7XGDSJz2SyQLEVO3s4uK54bSTkJ6
 4/p8eiM6mwi0Kc1OJZ20WGIbWw9SGR0RxhuinmP81M59TJ7wTE+0NCqAO6Mo39gCkd
 fyLaeGRViTtqW38MWdd6JlzXZrq2Nme6xIKapM2x1kl378IKQxQf8B0IW+i+GaYXUx
 yXclpYfGdaEyg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3B953808236; Sat, 12 Dec 2026 21:10:05 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179710980466.1488745.1211535043502946803.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:10:04 +0000
References: <20261210213219.489972-1-zhangkelvin@google.com>
In-Reply-To: <20261210213219.489972-1-zhangkelvin@google.com>
To: Kelvin Zhang <zhangkelvin@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcUM7-000000001ri-1dTM
Subject: Re: [f2fs-dev] [PATCH] f2fs: cache: mark cached block allocations
 as __GFP_RECLAIMABLE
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
Cc: jaegeuk@kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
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

On Thu, 10 Dec 2026 13:32:19 -0800 you wrote:
> f2fs_create_cache() allocates struct f2fs_cached_block and its block
> data buffer with GFP_NOFS, placing them in unreclaimable kmalloc slabs
> (such as kmalloc-16k on 16KB-block filesystems). Because cached blocks
> are already reclaimed on demand by f2fs_shrink_cache() via
> f2fs_shrink_scan(), omitting __GFP_RECLAIMABLE mixes reclaimable cache
> objects into unmovable slabs and pageblocks, inflates SUnreclaim, and
> undercounts MemAvailable.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: cache: mark cached block allocations as __GFP_RECLAIMABLE
    https://git.kernel.org/jaegeuk/f2fs/c/306a4363f593

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
