Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388B5606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UawSxqBc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GLnTPFZn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RsdeQhij;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOPCccUs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Flra4VWTRSZh9kVQWx7cNckVslJOSpecC09oCMvGPNk=; b=UawSxqBcY7p+XP
	W7oNBHDyfyf76MnWPjWRkaWbq77WDWmpUHzcKlzcWCZqOTSeYHfhT8NmY9Z9wqzhWT2+M/DoP8art
	B+YilA+x17nxh7hMAOiblsqGEzxEyPt52brqQOyxel8HXUQWWApYKWqQjaxEaVz1q80kPMvApw2L1
	9JI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuva-000000002tR-1Hr3;
	Fri, 11 Dec 2026 07:20:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvW-000000002t9-3zNn
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=luPSkKA7cRE+XlJuVrYxvqp42VHAQdTFgaajkpVYJq0=; b=GLnTPFZn1w07r0WJ5oUO+vRRS9
 XGxg4v+WIdcnhx9dWI6wvuuqvN2a7WlcK0Ond3N3OMpUpsVjutB7FYroOdpmEFtTi3rggbhBgOkJH
 tqmOn1ZfYRfTECJI+AI3IUAjTaZ998nVFlZ8h7Yeta6PVRrDCR2r6QNErcFIXIM8cwzs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=luPSkKA7cRE+XlJuVrYxvqp42VHAQdTFgaajkpVYJq0=; b=RsdeQhijvDf/SMInzyaKXctWnH
 VZ+RKnAtOIuS8bP7WvvRG3GXBxVawaRcfjay6m557nJ7iU85XGNV1OgXVFGd2eUDnCrTn1jxgH1Bg
 BDUBLXz+xVOddiz7ROUnJFeyQtFK32cfY/Rq2udYKUwExddW4aU93GSnmPjXPOnKyVMg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvV-0000000050R-1aaw
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0A6F943A82;
 Fri, 11 Dec 2026 07:20:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC281F0093B;
 Fri, 11 Dec 2026 07:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973615;
 bh=luPSkKA7cRE+XlJuVrYxvqp42VHAQdTFgaajkpVYJq0=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=SOPCccUskovomNfNmSVmc5VlgNecRk06g9qL4hmNiX3lqMet6jxgltDdZKrQP1jTt
 I+6xfZ1I0w95jJ1CMrwqQqDBKfD0VOTHTzhKWAte0RUpSx4+Mvlj31g8L5BfUh+2xn
 b5qVrtPqruqDlRQFPJcPy5z0AXzbG0lDZhPUcuQjBh6uRiulPUT7PTCts4gVn7cq/T
 xaMfKoZbbPL0Nk0OLxqrCDGBmaMdokdFcfx9VTsZLpqekSGWE783Puo0IpL7Q9zS/t
 Kq2u2AmSkNYvjw+m3vQjX5KqkjUrZcFBP/LXWT8YhXkKNYAcsPBDJ+EF9BDtxXHUk4
 6olq+mQQi6PXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3BAD380044D; Fri, 11 Dec 2026 07:20:15 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697361439.4142832.11992676393947102187.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:14 +0000
References: <20261207235233.26615-1-dennylin0707@gmail.com>
In-Reply-To: <20261207235233.26615-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvV-0000000050R-1aaw
Subject: Re: [f2fs-dev] [PATCH v3 0/3] f2fs: require write permission for
 ioctls that change per-file state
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

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon,  7 Dec 2026 23:52:30 +0000 you wrote:
> F2FS_IOC_SET_PIN_FILE, F2FS_IOC_RELEASE_COMPRESS_BLOCKS and
> F2FS_IOC_RESERVE_COMPRESS_BLOCKS change the state of the inode behind
> the file descriptor without checking who the caller is, so any user who
> can open a file read-only can change that state. Each patch requires
> write permission on the inode in one of these ioctls.
> 
> inode_permission() does not depend on how the file was opened, so
> f2fs_io can keep using read-only file descriptors and does not need to
> change. It does refuse write access to immutable files, so these ioctls
> now fail on immutable files as well.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v3,1/3] f2fs: require write permission for F2FS_IOC_SET_PIN_FILE
    https://git.kernel.org/jaegeuk/f2fs/c/8a89cf1fe259
  - [f2fs-dev,v3,2/3] f2fs: require write permission for F2FS_IOC_RELEASE_COMPRESS_BLOCKS
    https://git.kernel.org/jaegeuk/f2fs/c/8e5d8df5c6bc
  - [f2fs-dev,v3,3/3] f2fs: require write permission for F2FS_IOC_RESERVE_COMPRESS_BLOCKS
    https://git.kernel.org/jaegeuk/f2fs/c/8e5d8df5c6bc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
