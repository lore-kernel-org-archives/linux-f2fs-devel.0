Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F7C606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dZARsKEz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cXj2in6i;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fYV/zqyb;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cL4Jkiel
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5RsAcAJpDZWfsgIPKD3qUHgA1No2auIpT65MsgPZymU=; b=dZARsKEz59iZKA
	R9oXybpdwc47pv23f3uimgBS3ZSAi1WOemJfMVSzbw2IQGVFgCY/zPsP2BgIcZC6FdHQcgSVqDprj
	W4DIP5C8FzrbheuKiPUSuSfrY4zKKRRljwIzUN78pM/AVBwO2tMAS6YU5TfomKfnuhB3ACmSwnNB3
	HBM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvk-000000002vv-0Y7A;
	Fri, 11 Dec 2026 07:20:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvi-000000002vJ-1MYe
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5XkfoKeofHUEnPV2/bWxXlbBsio1kcSp6qb2NOWmXSg=; b=cXj2in6iWDWdYV6ZWPgMXr3IoM
 Usead9dslZTG+AU1ql70tvQgl8/MNuvy7uLvCuLiHKuCWWg0DpIrbYQmTWTajF343Alqqhxo7VEUn
 pl0qu3ajFit637nJJBBRmj0KogKOsf+VhGLxQHPzIv1N9d6W2K8s6VUh5e9rzd83Jx/Q=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5XkfoKeofHUEnPV2/bWxXlbBsio1kcSp6qb2NOWmXSg=; b=fYV/zqybb8M6aYgYb7EKDN7bgv
 T+JyAW2UJm/tTtwkK6WrDthVJ2/6EX0JvZf2LVU05Fif1sUjmk8IHftgC17spfInH6iFDCUZTVTjj
 2P2BScbuY4Mc+1U9rqnWTkUAqliVlsETQIHNSKy0TqsOmvfscOnGFMtBmabp9B2Qv7cQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuve-0000000050o-3LS7
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3DC9261866;
 Fri, 11 Dec 2026 07:20:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2B341F00A1A;
 Fri, 11 Dec 2026 07:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973624;
 bh=5XkfoKeofHUEnPV2/bWxXlbBsio1kcSp6qb2NOWmXSg=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=cL4JkielGZVHM9/OPUr5InNfdCppqcorhYwQFJ9vcBIDic6O3Smd92UPPfKrlUyRu
 dp+3h/s1rjM75irDy0h9ozIaMvBRAE+d+eemxilX9egvF+r2fgMZ8gCElK3wF5nJAJ
 uoBON38WxKAb5/oo7qID5CYmVNjTy0PHBXLLNVt4UJHk0SpBW4Emffi0ykriI424Au
 4pWXDSUOBof+0r/EjpAuCY330hykO3xqahRhWxj6Wcy+jgoVDsRGr8OTd+MbcHwIil
 OcvB1o5DiOO4trQT67hgeqhQ5JUV782UlfZ/ytqvi+QzDjuJbkN/fRI9X8PnjnwAiF
 ybge2A2s93mSg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3B6B380044D; Fri, 11 Dec 2026 07:20:24 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697362339.4142832.7274888610904328550.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:23 +0000
References: <179635048007.74470.5060779512776858670@163.com>
In-Reply-To: <179635048007.74470.5060779512776858670@163.com>
To: Pengpeng Hou <hppiscas@163.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuve-0000000050o-3LS7
Subject: Re: [f2fs-dev] [PATCH] f2fs: sysfs: use IS_ENABLED(CONFIG_UNICODE)
 for linear_lookup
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
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net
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

On Fri,  4 Dec 2026 10:14:40 +0800 you wrote:
> F2FS provides the casefold linear lookup feature with modular Unicode
> support, but the corresponding sysfs attribute and its table entry are
> guarded by the built-in spelling of CONFIG_UNICODE.
> 
> Use IS_ENABLED at both sites so the advertised feature matches the
> lookup capability.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: sysfs: use IS_ENABLED(CONFIG_UNICODE) for linear_lookup
    https://git.kernel.org/jaegeuk/f2fs/c/3ee9df6f6862

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
