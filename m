Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69A4606A687
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G91j4C2h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jtXh5nYj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H1FgVKJq;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooCFUpQR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2Swk524ONOLdi6KiHzAHCTbBzH9e7icEFsx/gwv2fuo=; b=G91j4C2hOl7N0x
	zAZ+B6/5uKf7WKZ/x6wHEXrv5lVU4r7cNtsInVQ9yIQqPJQ0EEhMiRt2q5kdymhqAQP1o6T1T+TzZ
	Ycp67HAFM/zd5/yVbfExIMlgalgstTFyyIN5++j1NsENhH7Fi2X54GEFqLXy5rW2rH4wnGu0agLVK
	FiI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZG6A-000000002Pi-2F5r;
	Thu, 03 Dec 2026 23:20:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xZG69-000000002PZ-0VMA
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SWZdKEzZZXYhMbR/yKsU4wotHtOYNTZL0H16FCbxL4k=; b=jtXh5nYjThYk/XJ1eSprsKTKMn
 Q5jiI85xsCX3MmoCVLiHV0+ZPmipwyRTcorPv6+SH0drxob+Y3qIy8/cqQ3dsSHaMKID5MqmVtSMT
 J4SFYJpY6prZNpQoetn+XikvCmmpRM4uX2nKPG209U3QxyC5BICd2tAtRgHjKr1Scny8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SWZdKEzZZXYhMbR/yKsU4wotHtOYNTZL0H16FCbxL4k=; b=H1FgVKJqRrOJkZuVP/mScqy2P2
 ekMa5nLvLArClcr8on8mO817LC3V68D88sKUHnShlgXfdGXG4lR4Uly6agEqQQdkcSfGOcy6A1jTQ
 mvkT4Nirwn1plleRJc01860QFcFOZWf1bg3qETSwmuibAowIrDFVmfB9k+1PHZmuzblg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZG68-000000007fN-07Hh
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B8855429FA;
 Thu,  3 Dec 2026 23:20:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1CF1F000C2;
 Thu,  3 Dec 2026 23:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796340014;
 bh=SWZdKEzZZXYhMbR/yKsU4wotHtOYNTZL0H16FCbxL4k=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=ooCFUpQRzcPRtf9EYJBUM8gWv1ijaeCuk/x2zVtkBL9dyz7RzRjSWkkQQvxiOWa74
 /sfn3Tw2C0MhRnxjqeVtAoaCYIpUcaT9KCeS6hmAtfbprsbosh1ndAtmbTywYVi0Tn
 7nP/278D+QHe1kW7XsEhhqOTLqkSaDjwE1z6aOy0JWpA1OOP+6JlnF+pZu0LEPpguL
 7XXFZWGf5NCrTDX1d6gAmsPb5y7N3p1BNKxzi14hwSyC1xKvDX3MPQH1VmE6gWF+Q3
 LI0lH0c50589XW5N5MUkbQb9nhBO6gAuKD5U0M6wRJbC5w/s8gNVxOqIbzv9WCVzw/
 Y0WIfuW0VtpSQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 96A05391B141; Thu,  3 Dec 2026 23:20:14 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179634001314.710291.2529725512823788076.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:13 +0000
References: <20261202214535.972456-1-daeho43@gmail.com>
In-Reply-To: <20261202214535.972456-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZG68-000000007fN-07Hh
Subject: Re: [f2fs-dev] [PATCH] f2fs: expose subpage_block feature via sysfs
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed,  2 Dec 2026 13:45:35 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs can mount a filesystem whose block size is smaller than the page
> size, down to 4KB. A kernel without this support rejects such a
> filesystem at mount time, and userspace has no way to tell the two
> apart. A tool that formats a device needs to know it before picking the
> block size, e.g. to choose between 4KB and 16KB blocks on a 16KB page
> kernel.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: expose subpage_block feature via sysfs
    https://git.kernel.org/jaegeuk/f2fs/c/da17865fca96

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
