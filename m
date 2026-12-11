Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC4A606A33A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FtzI3+WB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eLn7HkK9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bLYkHi6p;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbHYtyQo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vgaPsJ1Q3a7ngE0wB0J06/3U9me2Y7RzGFOYCgMShWw=; b=FtzI3+WBtgXFQy
	UNjvRuGIK9BpXYivPJpgb2a2NeXzJbAO9DbdLubJavUO/hcOiJh5w8tzu46uKD4G/+4rFJP1WhcXp
	oN1889FSjYVOrZDa5YcY6SggpapxcXayM6WWezqhTUQ2PnsdG6cY08bMEasuJNF2JcZcQ4zoxNK4p
	siU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvo-000000008Nw-4AdI;
	Fri, 11 Dec 2026 07:20:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvl-000000008N3-38wD
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Rcaej7+h2tp7L0eWN/xMQvIvT3BSmB9Ms7PxSVO61Wg=; b=eLn7HkK98UcFEybrWzhkJqjETQ
 bJKqJnca9OD/CQi4fJ4Q1MfDj4nS5qFatDtT+ikbTUDRFzw/Yr8xgZvPcIQVx8i0x3XC9SYpJgeP1
 mh7xSXOEANSOMtg9l8J9l9orodUH5xhwDzk3+nm00twL3/gwu4rRb0v/HzlV/bxXsaXU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Rcaej7+h2tp7L0eWN/xMQvIvT3BSmB9Ms7PxSVO61Wg=; b=bLYkHi6pCWv6zRIyoRD3H3v7Sk
 tMKUoqlg7w4Rk1suHXWlBorRWsR2RQxc3lg++PCLo9iarSGDcfSnnkZJ3g1Un/YyTopUP9AKEFTXp
 ax3MECanqarUYhZ6hUT+pVoh7O1e3yBMOCseJJngONo/BuW/3zobIMupSluVblOQxIvI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvj-0000000050v-2Z62
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8278C457D4;
 Fri, 11 Dec 2026 07:20:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637F81F00A1A;
 Fri, 11 Dec 2026 07:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973635;
 bh=Rcaej7+h2tp7L0eWN/xMQvIvT3BSmB9Ms7PxSVO61Wg=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=hbHYtyQoK9/a/PRA1EKQmBhisCgkMCn9icZ4YLc829mnyn11LjY23ZvJiV7WhTPsA
 67SHuHFWtH8IKtvF+fYY6BDIqoVBepPnBMM/0m3NGNiV87AKOR+wpQ3AONmpCwS3O3
 Dv+LT+TzEc7Gs4DupxyB7t7+fqRioNUl1GsRV4E+mrgCZWI0qTaEFc9cb8U/TNgN2B
 +06jS2w7PCXSG8fm44EEYKkP63rjkLlhR7Ivh8h7ZXvWGst83GFS3QT9or9oIvJimX
 3fRvJy7lSswPNAfZh+BrKkJbZsOUu/EK5pKGUMBy46wjRgsROMPwFGsmnTJ8e1NA5i
 acpcpLGJvw9sg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59A57380044D; Fri, 11 Dec 2026 07:20:35 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697363389.4142832.10588814400318825028.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:33 +0000
References: <20261115093413.118399-1-jsjlee1020@gmail.com>
In-Reply-To: <20261115093413.118399-1-jsjlee1020@gmail.com>
To: Seongjae Jeong <jsjlee1020@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvj-0000000050v-2Z62
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to use atomic write for strict
 fsync on the inode update path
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
 stable@kernel.org, linux-kernel@vger.kernel.org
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

On Sun, 15 Nov 2026 09:34:13 +0000 you wrote:
> In strict fsync mode, f2fs_do_sync_file() uses atomic node writes
> for OPU to preserve ordering between data and node writes and
> prevent data corruption after a sudden power loss.
> 
> When an inode update is needed, f2fs_do_sync_file() calls
> f2fs_write_inode() and jumps to go_write, bypassing the check that
> sets atomic. This can lead to non-atomic node writes even after an OPU
> in strict fsync mode.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix to use atomic write for strict fsync on the inode update path
    https://git.kernel.org/jaegeuk/f2fs/c/a9a497935abc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
