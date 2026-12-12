Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B62606A329
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X6J9bB8Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hzIu3qQp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VmG3xi8C;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5KBmkos
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lBxywjhcyDISIHVhP8rjjlNgWdrmqFM47j+2bn/DM3s=; b=X6J9bB8YaQbYr9
	HMh26p7FwU/9cqM11JrdfuWWZd9bk7pzt5pPtUo0wipbr3xPenbQ/px1fCFWw0jqX1LV23G84cnrB
	6CroczCx5k+GfrluXGhZU6vgwlZR40uSOQK42mGeuKEO1P0rza90WmVsYiZEMFU8GISWqLCHudupB
	LaU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcUCW-000000005RS-0TI4;
	Sat, 12 Dec 2026 21:00:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xcUCU-000000005RF-3lSy
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:00:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yMgGY8+kh/3Sya875yC2ZXPeKb0j8Qqpv7BnRrcSyxo=; b=hzIu3qQpju44OA1T+w/OupEycM
 dhc2sVu7vR9kRvJKEdpIqoD6eYWsqUaxN+SGBwfzzPEKsGYdUukruYWx/I3hjcbvrOrz2DE/Tx+yF
 GV8ve+CAZYuDkELlwcizHaaKCPQxVOr0/mfRdGxtgEsgWMoZonIUDxT8bnoNcwisels4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yMgGY8+kh/3Sya875yC2ZXPeKb0j8Qqpv7BnRrcSyxo=; b=VmG3xi8CUhftLomdh+pwzjjI0l
 oDnYYSm7Y2dA018g3tE7nAN2YTU/tdci0dXncHTFXqQZ1Bpdmzsimpw4DPvHNflI8dL4IRuiIFNK8
 u0ryPla4633DmrGzuKO6C6XasrusmGsbJiYRCbRss+VCFVxPmKa253i0xEo9cAND+4xA=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUCS-000000001Db-08HS
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:00:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 75EB761413
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B23D1F01562;
 Sat, 12 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109206;
 bh=yMgGY8+kh/3Sya875yC2ZXPeKb0j8Qqpv7BnRrcSyxo=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=c5KBmkosA8Vh5ZNeR+F7B1w5/xPiN9dO2Mc91dOqveHLS2UzuHEAiDv+sisr28BtZ
 8JByuLCiPL2Msy7aD0WtZMgeAbIDtDZcH59nTpLjNTsa55+8YV1+SZrsGMnu3RcsCA
 CTuN90u48R6qitVrpBdTqUu1IzDK8Xp3hzMcksTT8Yy5CHnx5Ed9dIUoY2+ZhYIgLq
 AnZmoSQGxDjQzxxLVPfR+Y+5bYRx0jRAl/SyvyJyxIwNKuR4EYzKyvPVZv6mOMc+f3
 Pc8XU5d8VNu4rJepnlAY6Z8L5y6WTU8TqqFU9Vnwh+hnzqVdi8vTBVQ1n51kvN5laJ
 AfcauVvBr9EkA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1CB7F3808236; Sat, 12 Dec 2026 21:00:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179710920464.1484378.657240294688999467.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:00:04 +0000
References: <20261212102255.1236734-1-chao@kernel.org>
In-Reply-To: <20261212102255.1236734-1-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcUCS-000000001Db-08HS
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to add missing
 trace_f2fs_writepage()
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
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat, 12 Dec 2026 18:22:55 +0800 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> We missed to add trace_f2fs_writepage() in f2fs_write_cache_folios(), fix
> to add it.
> 
> Cc: stable@vger.kernel.org
> Fixes: ea3356a5f783 ("f2fs: support large folio writeback")
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix to add missing trace_f2fs_writepage()
    https://git.kernel.org/jaegeuk/f2fs/c/5d0de791c313

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
