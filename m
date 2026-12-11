Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCF8606A682
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FP+eC12/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Zhoju5Gb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=btofRrfq;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU+bGtWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O+uI5EBkTyQruw80r6jVnXK8Dh+TEBDwV791K+MYG4g=; b=FP+eC12/WIFYDU
	5BlJmDY7RA6LJIxX0UvNLze4lqYn02ngc6V4EuyZ+3/PnbWBGpTpr9OSVE78nVyMLY/AlSEPywHw4
	Pyjtdd9Sby7gxbBTxShN8g0mNvYE+LLoSOAPWEQ4Jfq/uLWOakJiY+tKg52r2lnUV6lbslicd+dgD
	D9A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvc-000000007CO-3Fpr;
	Fri, 11 Dec 2026 07:20:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvU-000000007C7-3obt
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=21jmt2EGGgrbD96aBC7uzMSMkKsf9zcponXukWuE/lI=; b=Zhoju5GbFCyq1KzIZmrKTVS1sL
 2k+5BOV2nftwyxL5UFC97wpeXl2A1AIakW2v8SFDxfjWwwHL/hcn4K1r99myYRRwQVsfe9UhhYS2Q
 tkCa+r3QYLHoAzO/LPLSh7rL3vjzkWAKNkAAPO2AEyeYoKm1OPwaMBdjv29hlmoLAxAw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=21jmt2EGGgrbD96aBC7uzMSMkKsf9zcponXukWuE/lI=; b=btofRrfqSW5jwKd/oIpCkhGY82
 3kiOJGcjsk1dmIoo6kwAnDtrw5MMg5VoUPUehry24BEQVA3+TlCI8h4y4vO5jQBrGj/n3xWVMIAkt
 iiKZhRsJsrFYn4BTt3vs4RGQG7XOQ3APibatnszYvgIml/1xX7wtGGw2VYOoKZoZAfAk=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvS-000000003Vk-3ABH
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 355886117B;
 Fri, 11 Dec 2026 07:20:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC9E1F0092B;
 Fri, 11 Dec 2026 07:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973612;
 bh=21jmt2EGGgrbD96aBC7uzMSMkKsf9zcponXukWuE/lI=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=VU+bGtWb52cJI+MJLo59XEV6cuZMLP5o5mgAveCRusg+SwTdbPq1+VgeosR7uHZ2s
 HKRp3zUmqQBvZAJDgmqRYHrWRDZ7wSirSZw2H6X4W5BGP0JNMXBvyZBi0N5Wl/J06P
 qPSXsVhVY7SkK6gHKwzl1EixQz0CtCjez9jiM+5iEPR3dPyq5FKJ6jrjcQqhX+ZH4/
 72VNHV59plblrFNToRRN/gQEpwUFckC6u+WqDl6H2rANYVN419L/Cj0mNuy1O44C7f
 UCbkOHT4vOEg0V8DsbGb+hlxmHrXJsJXz5hHbGWQOk4LE3bnoUqZ98fc/ARNfholMh
 +oja1ymqSe1RA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3D1B380044D; Fri, 11 Dec 2026 07:20:12 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697361139.4142832.1683541352478336254.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:11 +0000
References: <20261129014106.57296-1-ndokutovich@gmail.com>
In-Reply-To: <20261129014106.57296-1-ndokutovich@gmail.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuvS-000000003Vk-3ABH
Subject: Re: [f2fs-dev] [PATCH] f2fs: reference F2FS_IOC_SHUTDOWN in the
 going-down flags comment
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sun, 29 Nov 2026 04:41:06 +0300 you wrote:
> The comment above the F2FS_GOING_DOWN_* flags claims they are used by
> FS_IOC_GOINGDOWN.  There is no such ioctl: the flags are consumed by
> F2FS_IOC_SHUTDOWN, which shares the _IOR('X', 125, __u32) encoding with
> the generic FS_IOC_SHUTDOWN, while XFS_IOC_GOINGDOWN is the XFS ioctl
> the line above refers to.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reference F2FS_IOC_SHUTDOWN in the going-down flags comment
    https://git.kernel.org/jaegeuk/f2fs/c/5975ec589dad

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
