Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9FA606A681
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JcNqnO/0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Hh+cXvSl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Z9ycy6Ru;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTmzIC4L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HXwrXoa4yXUpw1URRs9z78vFHnkoO9KSLP7pJgUvTKM=; b=JcNqnO/079KIIi
	kV/XerStbXqyshL6x7WyUiPmA77hAdmY6yb71Oqh48NOJokRX6LcNesGR/ZDJYl2k90OzSniNZgL0
	1xBAFbAYpSzFnlYhn63G516oH8o6iQbgHszFhmii2DCuRf0U3/SeWFTYy1o5utXZStgFA3Elgj4mg
	lGY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdVt4-000000001F6-1o3t;
	Tue, 15 Dec 2026 17:00:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdVt2-000000001Ex-2lg2
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OimFwwE2LGar0rwySkAlcvm8wDixoz3VUcsK7Rv+H0U=; b=Hh+cXvSlbujwMrdUbB7L0/YeEp
 v3El5SGxQIhmSs+8x6/yJZUjBg+dgGcCVn6qgzui0gBMkrFZTaPWMCbcUkl8Zqm80Y1cNey5LG2oT
 dV+Ai8vxeTh6vqFbjzhHRSVtusu/GpHAmTNWew0o5kuKOe9gKtd4dGwyaXAPkNMR7fJw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OimFwwE2LGar0rwySkAlcvm8wDixoz3VUcsK7Rv+H0U=; b=Z9ycy6RufjGAKL+jvbf4TnCa7I
 wiGl8eWiwdqB0iFd70pASP2SYBVgIEq4CMUmStVp+iCyAoQM8m1L/OW3N7SIr5iiRJjR7VhbrtkqF
 gW8Ov/k9dwZWvRCE1B3zTWFKs+JU/vYhaDcVtTOohXAGfdiE2rqlnAENlr6pdqSA/f88=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdVt1-000000004Pg-10f7
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3E272611E7;
 Tue, 15 Dec 2026 17:00:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E105B1F00936;
 Tue, 15 Dec 2026 17:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354016;
 bh=OimFwwE2LGar0rwySkAlcvm8wDixoz3VUcsK7Rv+H0U=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=RTmzIC4LCEqDcFZRoEe/UxHltkrac32o/RRQhD+kIpdRX4kPg5H8+K5JDJrNEXo55
 SyhuGFUkNK+YH2oK8G4cMCIjuAupmwNWUJUy9LLxMsgPndcbde82nMIK6pdpJBM48o
 PwbHlr87z0ai5XOsFWkn4nBjvBfX+h6I+d0K6KmHB6FPI76MkqZFcEaI4OJisxudXt
 FmwZdDY+FjMfwGp1kwkt/7qJ/p8hIie5sv6Y9l2O7maVt9B/6WbVkMOh5Jclasr5vj
 H9vkhDBbL7e9I+d6/wkZpxggIKClc2IgTrtaWnDkdrk5dh29OwJvNrWnpY3kzRUaI/
 F0z5Hhfj4QYWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3B46392ED01; Tue, 15 Dec 2026 17:00:16 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179735401539.545658.4182407241417440539.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:15 +0000
References: <20261214230238.4139665-1-zhengdaniel@google.com>
In-Reply-To: <20261214230238.4139665-1-zhengdaniel@google.com>
To: Daniel Zheng <zhengdaniel@google.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdVt1-000000004Pg-10f7
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix multi-device resize div-by-zero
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
Cc: daehojeong@google.com, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, jaegeuk@kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon, 14 Dec 2026 23:02:38 +0000 you wrote:
> update_fs_metadata() updates nr_blkz of the last device with
> div_u64(blks, sbi->blocks_per_blkz) whenever CONFIG_BLK_DEV_ZONED is
> enabled. blocks_per_blkz is only set when a zoned device is present, so
> F2FS_IOC_RESIZE_FS on a multi-device filesystem of regular block devices
> divides by zero. On x86 this oopses after the shrunk superblock has
> been committed:
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix multi-device resize div-by-zero
    https://git.kernel.org/jaegeuk/f2fs/c/10ab31da4dea

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
