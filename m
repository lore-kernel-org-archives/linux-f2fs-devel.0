Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74710606A696
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UBeBbyr9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GrZcXN7h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Oy26WB2o;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QblOmDcO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2tpDTgs/Ts8OZHR48D4CiWlw/gBh/Jcxhp3K+BioRU4=; b=UBeBbyr99xT0Pc
	Kl3Ul6ocg2JYOZ2oKWDuG5W0eAGSICYGv5AD9D4a6SuVglDuRUr146bk/5mSdhAKmGxETuSWuhc7v
	a1mvQsQAa0PCcZip+S+LeWyt5pBY3TtiNnMmtpja+uWe6MFWmNbsXQ2JC/3tmF56prSTn9kjauTD0
	65k=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvs-000000007Fk-0pVW;
	Fri, 11 Dec 2026 07:20:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvp-000000007Ec-0nK8
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+lbGVkaZ9iKjYACXbxSchLllQgd+LjAiQF8ymZaGtGg=; b=GrZcXN7hMvGpOlOM+NOAa16LlX
 vaoKFnitPqcUryrwnTM0PV/vy6IykMGZZMchsKI9/ftfbp3Edr8yu4TtoaPNl62N7rAX9DcLWYVBR
 3LiM7IVhMC8ZxeW1Q/F/RbUQet1SGpE2dYAkSWAgyplveBRgmzuXLsMNmnNXiO5sXuwU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+lbGVkaZ9iKjYACXbxSchLllQgd+LjAiQF8ymZaGtGg=; b=Oy26WB2oXz/rEsNvQe0wgYXcE4
 sqBzbDMCAiXbZdYdjc39UXLDPWQKzaiUOvhuo5FNTQvqYip8UZwPdClIegxFYzwM8/XKF/ashABmr
 +ywKdFLT5TYs79DQU3eIYbsYHAUZM8CPIH1r0dKAW0Cjj3LeAxMNAn+6fGNV3iWz7i0A=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvl-0000000051D-3M29
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7F852454EC;
 Fri, 11 Dec 2026 07:20:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BA11F00A14;
 Fri, 11 Dec 2026 07:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973632;
 bh=+lbGVkaZ9iKjYACXbxSchLllQgd+LjAiQF8ymZaGtGg=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=QblOmDcO1ky0pP5kcFMQpsYkO+F7t6mfMm6cOU/Ioz5iRLdrMJ3VQ1HxnhWe3BM+N
 4oJKEw2z9GY45hl5YG29RhinDKKlyH26g0aOv7uPNKsXpPHlaPFIZXV2MvOY3L4zBz
 TJmO++rWpGlT9RhJGd6nU8lIjV9JZBQiteFqOVxiYGsEZ5EEkltmCJx8Ofao9HawTq
 6irfQcMi5luHhG0QeqmOgHtenvQCmGQFh/U5xPgLpm4VwO9oOQSpBe4d9Jf7x3nxq7
 RpIfuXoW1iyADPY1r6fpiN06NdYvPFd3gGSUMS18KcsEo5AnVUncLy3Y/6/q/n2sx9
 qN8yZgCrYt6aw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59A14380044D; Fri, 11 Dec 2026 07:20:32 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697363089.4142832.1101299935419855619.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:30 +0000
References: <20261119204229.3895622-1-daeho43@gmail.com>
In-Reply-To: <20261119204229.3895622-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvl-0000000051D-3M29
Subject: Re: [f2fs-dev] [PATCH] f2fs: let f2fs_write_cache_pages() flush a
 partially written folio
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
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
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

On Thu, 19 Nov 2026 12:42:29 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_write_single_data_page() writes a multi-block folio block by block,
> so it can fail after it put some of the blocks into the merged bio. It
> does not report them on an error, and f2fs_write_raw_pages() does not
> count a folio that failed, so f2fs_write_cache_pages() may not flush the
> bio at the end and the folio stays under writeback. For that reason
> f2fs_write_single_data_page() flushes the bio by itself on an error.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: let f2fs_write_cache_pages() flush a partially written folio
    https://git.kernel.org/jaegeuk/f2fs/c/32e1f6bfb518

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
