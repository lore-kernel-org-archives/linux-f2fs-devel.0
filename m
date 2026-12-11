Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3A2606A331
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mKs4x7S8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VPSjXlhm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HFtk916n;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsWm7gM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j/6l3LeCjzhLAZsThbwUisNtcHhNwIpNQXEFbOB1Qb8=; b=mKs4x7S8VReXrF
	lLCN9ykl0uYtD15MIft2rN56LO7iGLnTNXWuiPqqXDWL9bGIxvry5s0fRzQ9SJXmmMh6qxn2XIJJ1
	Soxugn1XMdZZDFHzIOmzU8Hq7qasJq8pck8nTkEp+AZSWSJiYU5F3cPSL6MMyiUwSfBOAF0cQbXuZ
	/FA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuve-000000008LS-08TB;
	Fri, 11 Dec 2026 07:20:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvb-000000008L4-1NvQ
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A1+OPX7S636mEAK8KE9BF1Dx/mEEgp61g7fjovlDMKM=; b=VPSjXlhmvd1kAB2yrX5N3vGPRT
 DGRnQT9WRKKJuZp3zNnM+u4JlTUiwctmHXGiyG+GTi2sWz2Oqq0ZrsXSdTwru4B1eWy9R51UbrL5V
 aDUkt93S+7O+fRUsDjsWa2oNH/7ngL+242ILpKOVEPAU3W/yyLIXxUbNgwaz9dKwb13U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A1+OPX7S636mEAK8KE9BF1Dx/mEEgp61g7fjovlDMKM=; b=HFtk916ndUU9v8Jdh5DwNIVc4r
 YI6axsozo2FVpxP/3qXFV1Xt4sBCH0kCmT6NqpeHw96stozWqZ/pczuiMg0mHV/iGrPgiTw8I6Muy
 yrSjqwpHgmJNjOJqTv65HLwW2WxkzyDcKMzmz6Y7gFjhP5R4a7YDRR/wCFT6mhb9MH4k=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvZ-000000003W7-3MQI
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 82F33408A2;
 Fri, 11 Dec 2026 07:20:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A641F00A13;
 Fri, 11 Dec 2026 07:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973620;
 bh=A1+OPX7S636mEAK8KE9BF1Dx/mEEgp61g7fjovlDMKM=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=OsWm7gM5+rm5TQgJD26TJevlo0AVVPJBcFPEv+fdNXhFyk3IGpMh01NnSSwl5Zucq
 LMGM7zAPqCmQmOTypMP6y8fO7BjBhH6rCculyGl0tLsQr8iERREQ0SfeFwUDlq5fYs
 iij02rPucQnrHplQKt0k+Kl4iYOGab/LkilIMwTO2elXqvZyvOMyIwKhaiaMBZRvJW
 ZANjV/2ODsNs8DHgZVt1hriB5DXrJsTXwHaKo1Ld4kK4JMiUq6/W2gZ1jejcFJuazc
 QGxTcDq8jzeG/HhADka3l1keMNbOKVr9AgTJgwoIH4eyHTtlA3jw6JtXZZjaIAE4bX
 UJAivT5uXwqbA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59961380044D; Fri, 11 Dec 2026 07:20:20 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697361889.4142832.5085740737456755331.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:18 +0000
References: <20261120083857.40170-1-dennylin0707@gmail.com>
In-Reply-To: <20261120083857.40170-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvZ-000000003W7-3MQI
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in atomic replace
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
 linux-kernel@vger.kernel.org, daehojeong@google.com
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

On Fri, 20 Nov 2026 08:38:57 +0000 you wrote:
> F2FS_IOC_START_ATOMIC_REPLACE truncates the file when the atomic write
> starts, and the commit drops the old blocks. It only checks that the
> file is open for writing and that the caller owns it. It does not look
> at the inode flags.
> 
> An append-only file can be opened for writing with O_APPEND, so the
> owner of such a file can remove the data that is already there, which
> ftruncate() and open() with O_TRUNC do not allow. For an immutable file
> the same works through a file descriptor that was opened for writing
> before the flag was set, although f2fs_write_checks() refuses writes
> through it.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reject immutable and append-only files in atomic replace
    https://git.kernel.org/jaegeuk/f2fs/c/e39691585001

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
