Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29548606A33C
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eJG9s0PU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=k9p0J8hO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EjgSMSH3;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHgrC2ZS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XxiHEsx0QrXtXOZYPw9+ErCeGxGdfsAa/cYb4AIIacU=; b=eJG9s0PUfXh/M2
	AUJtZF/B/YmefZGviS5ql9K3KRfXkHNoly9vzUB+1mugQG2C6Oq+IDzFDAf7B1QEN5hAYnK5mlgDw
	t6JbJP7cYvnkTtuMNHABViNkQsCg0jpgB+/5hau7sEqC5uCyjt0nEiHiu5SIjO23gNzjHMYwikzxy
	hCo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZG65-000000002Ow-1ReF;
	Thu, 03 Dec 2026 23:20:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xZG63-000000002On-2xUT
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hqrsk/pOFe3RylwTTiQUMUxPXAm3ftsN7lB99Lv6Ne0=; b=k9p0J8hOQLCruxa6VgzscVfrKM
 rUuIkTHwxgfIErs2mpFT9t8m3l280QCNHBMFeXe/YOdIEKRJjh7T5OchgOxmwuNc/xD8Sv5hKTJJH
 u80WA4rG1R3vD7TqK9KAdZkfvSvz6S8xZL2gwj/1fiBdOFW59Fdmjd4dnR9UNjnwd3FM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hqrsk/pOFe3RylwTTiQUMUxPXAm3ftsN7lB99Lv6Ne0=; b=EjgSMSH3y5FgdJKpyWlBrUNPiV
 sfCfxy4wnPvDbOu/vhvyaTUoXV4nZlZT3UWYfv00iytglB0ktHzX4euJvme1he+1+wUWnupTABekm
 dtT74oLly1ac4K2UHggyKnh+wIInN15mkS4OSN2uoWv0oASpBRIM66syeTpUkFK8FgNE=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZG62-000000005NU-1fj2
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0716B451F3;
 Thu,  3 Dec 2026 23:20:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2E51F000CE;
 Thu,  3 Dec 2026 23:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796340008;
 bh=Hqrsk/pOFe3RylwTTiQUMUxPXAm3ftsN7lB99Lv6Ne0=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=UHgrC2ZSwXBmIj9qs91xA4H9r+Wup+shdHSjR2jz1xV1ZgynOUoNMrB9rPiUlKI0l
 1RXwv8hZ/8Vvo3ZILdkd4tD7l3llYK3U4S+jIo8cd5YanzKdn/wVJj6xgavVO6UF+f
 5YQbHk5RRgmm/4bjk+OP8YzKVzbWI6DbbfdztKQsp4EnVTiX3kGnjFX/1K+cBfnEPv
 0pu59KsPRFJ25/Ygzv68YIpqrAPeEdge5HMQDhObsXdkRCTulaC0QM9DxJ/XErgBOh
 /UyhbLc2/qYr2O+J1hOUKSyUHk2v0PuouASb/GKLDbtevxHoS/R9KrtKz6Uedmn0H6
 EO6QesMswpzqA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3CF3391B141; Thu,  3 Dec 2026 23:20:08 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179634000765.710291.3354531576091728792.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:07 +0000
References: <20261201183649.4162618-1-daeho43@gmail.com>
In-Reply-To: <20261201183649.4162618-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZG62-000000005NU-1fj2
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: don't run out of free sections in
 the dry run of resize_fs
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
Cc: daehojeong@google.com, kernel-team@android.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue,  1 Dec 2026 10:36:49 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_resize_fs() migrates the blocks in the range to be shrunk in a dry
> run before freeze_super(). Checkpoint is blocked there to protect
> MAIN_SECS, so the space freed in the meantime can't be reused, while GC
> and other writers keep using free sections in the remaining area. On a
> busy filesystem, free sections can run out and we hit the below.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: don't run out of free sections in the dry run of resize_fs
    https://git.kernel.org/jaegeuk/f2fs/c/029b14ff22f2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
