Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EB7606A687
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DhlAvxd/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GZ1vf2Gr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TlqzgVY+;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px52FYMH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hYp5bd0OCiPrkhB4FfdSeIk/i/auxP57DAopJlIznEA=; b=DhlAvxd/BqrOe5
	drfpJIOeAV4oxwZRcaBlJsbjrMvh5Ng5R7aVVaDQn6S86b2l+iy+NiuzDQlvHJmfVIq5z3tGTlRet
	AjowcdiPWlE1icucbjKhMZGfAtck6B2bxMiYMBisRO9ieM2EyCG5HLASEKEaycgnGoQVpgL0BTNje
	QgQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvc-000000007Cb-3vs5;
	Fri, 11 Dec 2026 07:20:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvY-000000007CG-0fla
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D0b9Zc+2L/yi8gaK3gbkINjJGsKHBkKvHzFt4KqZ6BQ=; b=GZ1vf2GrO6lj0x95wo67keFl5u
 6LCbZsijtfPIGL3IcHeKwbSSMDjIDyvBkKCuCyJJsnPDpikSG4L3jnVKkhR0bLiQG7Vlf6U0i3YNo
 DvyfMdOm+YUKHouBEx0Y+i6uVg/xkOjWLhh93j0R1MO51tBx6R28do0CdGl/WucQjfHk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D0b9Zc+2L/yi8gaK3gbkINjJGsKHBkKvHzFt4KqZ6BQ=; b=TlqzgVY+5kGrFom2ew85BWGkCt
 mcVxWG0UpACefGCRYdZwzV1FPKXEbKE6C/BdJ5MnbJIxICS482oOCsJ5cxqMzp8iBn/+XimL++7x6
 p3RjCyLGe2v7UIQzh1MyPLwDffOrrc5CH66B/HBUXhWB7RFtHLU8hUq2gr5gPZmJfuyQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvW-000000003Vu-3Mig
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80E0F441EA
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:20:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F491F0093B;
 Fri, 11 Dec 2026 07:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973617;
 bh=D0b9Zc+2L/yi8gaK3gbkINjJGsKHBkKvHzFt4KqZ6BQ=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Px52FYMHV+DUQu8BEuCUDc6c4XnDXL5G/j8nW+4pvcuIAQkJgX1QaYnL0hpBWRcRC
 3zG1GX5+5+Ybu/FNqb/Md89hw/CWJ2cKdbSA4DiP7mR5B2Faux/SXu0p7SCiPoJPF8
 EVsithH5iaA6hS9hm4FUHFFKoPWm+pjBGvk2HiBb1RSrOtQovnr7IntgBJMlm4COzC
 +S4UcFcURXC2QKJdty8ZCI/3dfrAA+UuTUqSFNlb5YSLaxcblr4faPzKE50Y6W881x
 4c13QiJBTZZKmLNN70TM/SUqH5N2DVNUQQoTg/4fweexr45UIzqmbsF2Iga/+wyW4U
 6BmcQAXj6Sv6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 599FB380044D; Fri, 11 Dec 2026 07:20:17 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697361589.4142832.14036904425904301032.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:15 +0000
References: <20261208085814.1779213-7-chao@kernel.org>
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvW-000000003Vu-3Mig
Subject: Re: [f2fs-dev] [PATCH v2 1/6] f2fs: fix to clear SBI_IS_CLOSE in
 __f2fs_remount()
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

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue,  8 Dec 2026 08:58:15 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> If f2fs_sync_fs() failed during remount ro, we need to clear SBI_IS_CLOSE,
> even filesystem has already shut down.
> 
> Cc: stable@vger.kernel.org
> Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/6] f2fs: fix to clear SBI_IS_CLOSE in __f2fs_remount()
    https://git.kernel.org/jaegeuk/f2fs/c/b46518f002a9
  - [f2fs-dev,v2,2/6] f2fs: quota: fix to recheck quota flush after taking node_change in checkpoint
    https://git.kernel.org/jaegeuk/f2fs/c/a7105252d5c9
  - [f2fs-dev,v2,3/6] f2fs: cache: fix to submit cached DATA bio when waiting writeback of meta cache
    https://git.kernel.org/jaegeuk/f2fs/c/413cd6cf0574
  - [f2fs-dev,v2,4/6] f2fs: atomic: fix to avoid preallocating blocks in original inode for atomic file
    https://git.kernel.org/jaegeuk/f2fs/c/5306ed022942
  - [f2fs-dev,v2,5/6] f2fs: atomic: fix to keep committed data of atomic file in f2fs_write_failed()
    https://git.kernel.org/jaegeuk/f2fs/c/6e152a19aae3
  - [f2fs-dev,v2,6/6] f2fs: atomic: fix to disallow shrinking atomic file via truncate
    https://git.kernel.org/jaegeuk/f2fs/c/e3ad390f99b1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
