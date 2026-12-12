Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED50B606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iKtcCW1r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kJADOm0B;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YDe2O88M;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFcd4/he
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qL9cVXQ1wzcJ1BCYn3sfbJUTxAzRdDzn1EuRYwsQoHI=; b=iKtcCW1rEHs4qy
	OZZ+DolfgaeH8upN6d54BJgrjq07q0dxVU20+o+JEEli0UqRyONFL7uT1Zn7mEnVECNl3ax1MTXEk
	eE7f6rVakgbN4n21sa2+T8kCS6X/1a3ADaw6FzGfx3zK81jQLi71MLjDhfRvyMD/oyBgfdPlMTBn5
	RLo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcUfa-000000003Nc-2teh;
	Sat, 12 Dec 2026 21:30:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xcUfY-000000003NS-3ly7
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:30:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4os/J7hh/NmCEbirKA1Rwjiaj+Iv7zXSPixbbdN5Ibg=; b=kJADOm0BZH2t+YC7g6lmOk0SNc
 cJvF0mfBTISGcJSthYmV5T1GOPcLKtrWYwqdOfZ8OoS99npUdlX6kLSclet9mBF/0TW7H2nL8vnjh
 irD0NCymSb6l05hcUz1y6cqQS/NnrQxGSLwb8Zi7+9Y1ficbMIUF6pGkH6oee1+lcoro=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4os/J7hh/NmCEbirKA1Rwjiaj+Iv7zXSPixbbdN5Ibg=; b=YDe2O88M5M6cMLeYa2Q4tKdNVn
 nzaWfJQtVn4edCN4oibLtPtg0y1FMaiKXTAHroMoIhj1pngmr0vosX96UoI/weMrrLC1PgiVqSxwx
 yE75Gc6dqs0bgkPYebhCqga4c9bOOM7CVecNHTgGRmLm18GMk9CcAc9oiPtC+lU/nbWY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUfT-0000000034Z-3lo9
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:30:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 83D5C40117;
 Sat, 12 Dec 2026 21:30:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65D351F01565;
 Sat, 12 Dec 2026 21:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797111006;
 bh=4os/J7hh/NmCEbirKA1Rwjiaj+Iv7zXSPixbbdN5Ibg=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=kFcd4/he9pBVYKRoIW2xkKUNs2aJvWE81UP+OGvZQbiHUlC9JtZF4WzJPPYOfyEgG
 47JkbUOLfCG/YGVYfFJdrPjsI0b050qBtqM8dGsNerCUS/g3+ZrD/mD7NUpS0zVB7V
 UW3F2ycgt3iBrebzF9VP7w0SDLOry80ntf54mQteyM+vXDS59aPpH0D9Ce6R5iXkq+
 9zqnO/4jGwOQjy/UsoWeGtSh9IlKOLVODHMSk7MTx5ABcU391FLz2sEUowCV9TDxwM
 L0doEej83WGTnmWBUPQOqAde4Vr9iDvZmtmI+Qd3KxdB6FBbcZmG85LcyBFzTbQlEe
 E3CNK79tTv3BQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59B4E3808236; Sat, 12 Dec 2026 21:30:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179711100515.1495101.2907182916693619227.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:30:05 +0000
References: <20261112143355.2923939-1-jprusakowski@google.com>
In-Reply-To: <20261112143355.2923939-1-jprusakowski@google.com>
To: Jan Prusakowski <jprusakowski@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcUfT-0000000034Z-3lo9
Subject: Re: [f2fs-dev] [PATCH RESEND 0/9] f2fs: fix stale data exposure on
 failed O_DIRECT writes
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
 linux-kernel@vger.kernel.org, ebiggers@google.com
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

On Thu, 12 Nov 2026 14:33:46 +0000 you wrote:
> Resending to include Jaegeuk Kim and the mailing lists
> (linux-f2fs-devel and linux-kernel), which were accidentally omitted
> from the initial submission. No changes to the patches.
> 
> When an O_DIRECT write fails with an I/O error, f2fs can leave the file
> pointing to blocks that were never written, so reads return whatever the
> disk contained before, possibly data of a deleted file. xfstests
> generic/250 and generic/252 check this for direct writes to fallocated
> blocks under dm-error, and both fail on f2fs. This series fixes them,
> along with several error handling issues found on the way.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,RESEND,1/9] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
    https://git.kernel.org/jaegeuk/f2fs/c/9b55d6a0e60d
  - [f2fs-dev,RESEND,2/9] f2fs: compress: abort on read error in prepare_compress_overwrite()
    (no matching commit)
  - [f2fs-dev,RESEND,3/9] f2fs: keep old block address when out-of-place write fails to allocate
    (no matching commit)
  - [f2fs-dev,RESEND,4/9] f2fs: propagate errors from buffered fallback of O_DIRECT writes
    (no matching commit)
  - [f2fs-dev,RESEND,5/9] f2fs: truncate blocks allocated past EOF by a failed direct write
    (no matching commit)
  - [f2fs-dev,RESEND,6/9] f2fs: roll back failed block updates of O_DIRECT buffered fallback
    (no matching commit)
  - [f2fs-dev,RESEND,7/9] f2fs: roll back failed block updates of direct writes
    (no matching commit)
  - [f2fs-dev,RESEND,8/9] f2fs: compress: fix cleanup when a cluster write fails to be submitted
    (no matching commit)
  - [f2fs-dev,RESEND,9/9] f2fs: compress: roll back failed cluster writes of O_DIRECT buffered fallback
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
