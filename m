Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39F0606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IB17Wgsn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LLZRrPne;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WAJVmgmg;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mbu+kuQx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RTlqpRdyhq0UKaXBSgZvsrokaz7Xtg/P3yC3Q/DCcEM=; b=IB17WgsnkSekVY
	qtBwoP7/VaCEeyhAr8kQdfsv1r+0WaohHAbzl+6vYzwpGgLrMQVSkuf7B+VIHb0/KqZ7EhmW5NKhw
	MrFIn/VJJr6UV8G0hJNP6cAhC/HRM8ygJRn6UeKon01KF8oyLfGaU6+7qQrWwyrgTshH04hRD66eZ
	OXs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcUfa-000000007zs-2yl6;
	Sat, 12 Dec 2026 21:30:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xcUfY-000000007zO-3m8Y
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:30:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U5Z+N1jJKe3sldAEQ6ISrrRK4Lt/COeeongMPjzxQZ4=; b=LLZRrPneopUx87v0YyMN1TWLA2
 kFEc22La+AbLB3q1rHK04+VFiadc+CZSz6vvSbpvjt6glzK2cjHxV6vlYoUke34UWkhPCuYfUJawa
 nTmkAqH1v8cgve4MThluKaarLoR7bhV9K97y4mpYrd4AuI+StDMT19sKaKtJgCcq1G1M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U5Z+N1jJKe3sldAEQ6ISrrRK4Lt/COeeongMPjzxQZ4=; b=WAJVmgmgtNZ7C1c5Y+6JhndyGN
 1i8FfOLKZR7mDfDLhfe47av8Y9E/UwUhdItSOIYHEroIemF9Z0ZZiX6zHhP5WxjcNRyBKjFd4wGn9
 mcKbGnmilrmP1WFuUoW/9bTJ19EKipMkJhnPdDGrGKfeaiQLZbHFKEeS6aQ31gY/U9LI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUfV-0000000034a-1O4y
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:30:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0C93643CEB;
 Sat, 12 Dec 2026 21:30:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08561F01565;
 Sat, 12 Dec 2026 21:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797111007;
 bh=U5Z+N1jJKe3sldAEQ6ISrrRK4Lt/COeeongMPjzxQZ4=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Mbu+kuQxq1p7bB9Bi8dWVWcd0OKARMj6lJ7yXRw6XiBIcUED3ViSUzI4253ZboqFG
 jyiC77btLXyTcNvxCY0Fkw9vhZpJ4Z+koXg4dPUIg8jTzcVJsg/hcOx8Veg6N39T9h
 lfhMuuBpRFuy47H+STwHf4NP2RIm3z+ov97rWz8Dg6SjBakJ1iml89NTNvQ4/eZcKS
 4cJNyJwFIokYSyxSmyPb5fQIdGHYIjjec8IP/iomdC+AdiSR2fFUdFh6qiLWCWsZrq
 juYduwaMe6FIdWelKxw3hS/+2D3Rhq81xx7u1QgH9DjJMEGI0UxfxpDEuDu33QsrdG
 Py4KhflcYb1mQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3ADF3808236; Sat, 12 Dec 2026 21:30:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179711100639.1495101.1472696312626569292.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:30:06 +0000
References: <20261207141258.4085122-1-jprusakowski@google.com>
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
To: Jan Prusakowski <jprusakowski@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcUfV-0000000034a-1O4y
Subject: Re: [f2fs-dev] [PATCH 0/5] f2fs: fix error handling in direct-write
 fallback and compression paths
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
Cc: daehojeong@google.com, ebiggers@google.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, jaegeuk@kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon,  7 Dec 2026 14:12:53 +0000 you wrote:
> This series collects five standalone bug fixes found while working on
> xfstests generic/250 and generic/252 (stale data exposure on failed
> writes under dm-error). They are split out from the v1 submission [1]
> so they can be reviewed and merged independently of the deferred
> block-address update work.
> 
> [1] https://lore.kernel.org/lkml/20261112143355.2923939-1-jprusakowski@google.com/
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,1/5] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
    https://git.kernel.org/jaegeuk/f2fs/c/9b55d6a0e60d
  - [f2fs-dev,2/5] f2fs: compress: abort on read error in prepare_compress_overwrite()
    (no matching commit)
  - [f2fs-dev,3/5] f2fs: keep old block address when out-of-place write fails to allocate
    (no matching commit)
  - [f2fs-dev,4/5] f2fs: propagate errors from buffered fallback of O_DIRECT writes
    (no matching commit)
  - [f2fs-dev,5/5] f2fs: compress: don't update i_compr_blocks if the write wasn't submitted
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
