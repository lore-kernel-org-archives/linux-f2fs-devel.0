Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4950606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=f56gdc7X;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EmcfOFKK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YLGTo9RF;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNsgwMm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J4z+FdQIuBj8GfqAi7NyAHpeCyF685kd6JZG1rsTAeI=; b=f56gdc7Xnx4Coh
	FzM0lFdVrKbaiLXbl1Jl3bXi3kDIenuFBnQxFoA5R28BQCGnAw6thNjzbxcH5vqECkmuvOmLz1qR0
	rCah0n/+4ZKVhIz+rof8yuEuMR0B+rprtX5gte0Ezc1Qzma15OezZMTSmRvhDng5KySepnuyXh9VL
	PBo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvq-000000002zI-2XLK;
	Fri, 11 Dec 2026 07:20:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvp-000000002yV-10Qh
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5xDtrY/85UWBgSjRpO2jOTnoZ0vM58AkMf3xl2E6LUA=; b=EmcfOFKKFHjlp7ZwEnMmiWG8u6
 jf8LvpBy0DezeyswW/09q1cmneqhYeJy/lKExRlbJyz/v2hEy8w3L69bA0WasOp+uWlCUni0uFgo1
 VmB++U28BTNb35h0hhp/hMX/vq4G4QMkZb+/AtR0pXT4nByq/9V78xtaSjTWTU3uBqZY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5xDtrY/85UWBgSjRpO2jOTnoZ0vM58AkMf3xl2E6LUA=; b=YLGTo9RFG+dIPe11MWXtQGntxd
 75kBA3am9RALbvqZSphSVqAVHxwlKvUOgi01pqEzAHu4TMiDgfRRBiLLUzB0l63GvhTMkDnlEs8NV
 1Jd5vDG3rRlwjTo66McK7XRwH7HLp+NCkv2zfg3A7x87auB6TVlBW4ALKb1G0zNEOkRE=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvn-000000003X1-39O6
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 359C461E5D;
 Fri, 11 Dec 2026 07:20:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9B21F00A18;
 Fri, 11 Dec 2026 07:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973633;
 bh=5xDtrY/85UWBgSjRpO2jOTnoZ0vM58AkMf3xl2E6LUA=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=GNsgwMm5pzXDxGN7uCFnYUVjKlBZMw0aUJ9uXczzFWOVbULoO6YKzf9dfavjC126f
 jKM7P0aS9VPED5q/gD1tQXTIIDSbrmWD865hIBMv37EpQZtXACbKLXHelLyY3RHIWx
 yub856xRsgpqGI0lr40gEfuZj95ErxyUfV/YBqa1YttJWF3UafFkF2MIu1C2sES+pm
 bUNIjoKQdkn7ZgQ9uTicepKBJcQBgPnz6/xwV6y+o5aDw6ze6MottMLD+KQF47Q5Cz
 4n2NfUYast/oPsouK20NzIs0k8xAyE74AOX5UNIZ3acSAaEmGBbufP0RoXs5/jxfYD
 NcmSFfC4+HJCg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3AE1380044D; Fri, 11 Dec 2026 07:20:33 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697363239.4142832.10175766570689013115.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:32 +0000
References: <20261117173757.15066-1-dennylin0707@gmail.com>
In-Reply-To: <20261117173757.15066-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuvn-000000003X1-39O6
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in move range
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
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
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

On Tue, 17 Nov 2026 17:37:57 +0000 you wrote:
> F2FS_IOC_MOVE_RANGE only checks that both files are open for writing. It
> does not look at the inode flags, so it replaces blocks of the
> destination file and punches blocks out of the source file even if the
> file is append-only or immutable.
> 
> An append-only file can be opened for writing with O_APPEND, so a user
> with write permission on such a file can overwrite or remove the data
> that is already there, which ftruncate() and fallocate() do not allow.
> For an immutable file the same works through a file descriptor that was
> opened for writing before the flag was set, although f2fs_write_checks()
> refuses writes through it.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reject immutable and append-only files in move range
    https://git.kernel.org/jaegeuk/f2fs/c/4f470b0d686b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
