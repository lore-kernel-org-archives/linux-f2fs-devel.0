Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04112606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LsVhXpCY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OrVFZoOs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MkFhbUvF;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLiyKQ/Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KAP6Erp0EplnCE3kFM7ZXUJ6r7xMMM6WDYv3Lucc1/8=; b=LsVhXpCYq7C0UL
	musbfjwFAytdKujAnvaPVYuNB2iVX58SS4KeOFQDLi0/JIdukBXRwDsenCRPZZdz+6D4dit6u7HQp
	7wQRdjW41DIUpYxHYwQjZz42h0nRMZ5dHdnTkWTHLWQjPqyNib5PrKxSkanECqHqcITG6XZnUcTik
	Ih8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuw2-0000000033O-30z5;
	Fri, 11 Dec 2026 07:20:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvy-0000000032M-3Ijm
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wx6da51bNDvwUQ4xiGzULKixb2T2tbAy62Z9JOB2yU8=; b=OrVFZoOscVv3XJkltpcSXekwgI
 7yEwCswQ3mX9FB52Eb5uIOQBOnwmePkV22R181+mv+dCI4SewC66TzG8ROjIdqgi/jA6DhTEhYp9D
 mwtZwbQIFeQLehvrbGst4lTT/HCdib1jqjRgTb5cvFXNJsJqCRwtXu5rmkVL9uc7/0Jc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wx6da51bNDvwUQ4xiGzULKixb2T2tbAy62Z9JOB2yU8=; b=MkFhbUvF05F57MYiCcsJpoq6Cc
 X2u9RMXLbFX98BkHx2mYxefmOPuFukR9ks6+KYqDcCj3HmlGtzdIiIcFRmTAKLvFzNdZK05dg+/m0
 qX5vVhACbdEWbH1h7fvaJHSHHWN/LzOev8tInLu5fjtoYTpt5bofsqG6zaBLFtI4BkXU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvu-0000000052A-3J4V
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7F87F4485D;
 Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617801F0093B;
 Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973641;
 bh=wx6da51bNDvwUQ4xiGzULKixb2T2tbAy62Z9JOB2yU8=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=SLiyKQ/QYYjU7rXdYSfggZkO/PRJvScwLglEfHnJmSIvdNMLQaTzjIo4fpx9CjC3K
 mki9MVgG2WB7xcy3vPqGx+5uKIsyJiqG7h21NiTn5AtK7ssJMCZIjfUIY/w8hZ15eK
 116h7RCuW11u95xrBSZoPKxmn4gS1JrJaF8bpYRJv/jNwfjCAPKjdPBkQdjWA7sAH3
 sqP9Iq1GQoFCpwhfILHFaTjsJX1BNRuPNF3JpaSWpcqSr7Axsg7Fxp73nXtHMOhAel
 CV7junywhtgffrgKB+CqrJMINaquFZhmYBPEsoNmjHSE7pQ5VEbS+QLBVQh5RLWXFo
 zWPEpUOKDVpBg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 599A7380044D; Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697363989.4142832.15654395250273071586.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:39 +0000
References: <20261207071104.3790955-2-chao@kernel.org>
In-Reply-To: <20261207071104.3790955-2-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvu-0000000052A-3J4V
Subject: Re: [f2fs-dev] [PATCH] f2fs: log the inline-data inode before
 dropping its reference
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
 vulab@iscas.ac.cn, stable@vger.kernel.org, linux-kernel@vger.kernel.org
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

On Mon,  7 Dec 2026 07:11:05 +0000 you wrote:
> From: Wentao Liang <vulab@iscas.ac.cn>
> 
> gc_data_segment() calls iput() and then formats inode->i_ino into the
> error message.  If that was the last reference, the inode has been
> evicted and the inode number is read from freed memory.
> 
> Move the message ahead of iput() so it is emitted while the inode is
> still pinned.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: log the inline-data inode before dropping its reference
    https://git.kernel.org/jaegeuk/f2fs/c/898434385bb2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
