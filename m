Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5728B606A326
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EeJpHoaj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NI4vwx1r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Vbm34aeJ;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asIZWUef
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zQMVRmce1UlInzgxzMWBGiN3JAB40CfgSEqBSadG8c8=; b=EeJpHoajKgF0gH
	P89OcLzm47KLJErUzG7jeYUSvX3Q1jy+3AsG9KwWp16wDXlBxNCwOwA3PkldcS0aMGZKdH9CD3qTG
	/DHRStsAVUUooptTlz9fxCXrapA3zwlMsULpZVgIDM0HI0jw3CETiZBRUjJn+Xm5Ercu2Ro/Antf3
	Xmw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdVtB-000000007S6-0I0Z;
	Tue, 15 Dec 2026 17:00:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdVt9-000000007Rz-1gIP
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=77pXGtvDnR7kskmSlwpSWy4OrTTcGo/fSfDKIXZ1b94=; b=NI4vwx1r99pNxp33u+KXAPXGRx
 JF6becbK8S1JVC/+va2I6mNV6lfVDiTK/iZxRJCXoTJmt794oOgz7TMPEFnpkgZ/Yd9MIvmI10NCb
 YWiVLF0rN2YlbLs78Mc/Mq9xPfqEEv1FGfKtUPHCESP7PxATJcGQ+Es5begPfXdIs4OA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=77pXGtvDnR7kskmSlwpSWy4OrTTcGo/fSfDKIXZ1b94=; b=Vbm34aeJt/xOBidoRwOjR9n/VN
 YumPxgGH6wLZuwZqdl8xPj9SAMXHol6PVcGHoVVkmmkKkN4xneOZQgS1RDnOBV+pwcBthSaVaBrnk
 FnEbfL4SCFqqtnxrHZmrJfMT4dgvxkKHLILSJE5JaIG5z5zwurvf/gEOmyLSVl59ulvU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdVt7-000000004QJ-3QRt
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80C1945853;
 Tue, 15 Dec 2026 17:00:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BFC1F00936;
 Tue, 15 Dec 2026 17:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354024;
 bh=77pXGtvDnR7kskmSlwpSWy4OrTTcGo/fSfDKIXZ1b94=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=asIZWUefUEtMgrbm3nsBHFVy0Wp5B0QKQdEF1L4vahqXH9G2I7tqru9rCYCSoQ31L
 NMHMHrvd1Fa1oZmSk/yNfIORBpgG4OffULGqxVptld/NMJ7KgJUyEO9TK/z+0pbf+w
 2/7zzpDW8qyD1X6H0xZxY0CBFUya3DenPmqUnKZM/f8wvV900YS7unjWXUYYZBdvRD
 PVscUvsDZ5eY2uMO1TitXNVCY7EmlaTEBdtd/bHKhkPz+xttE8H8LXqMtEwRbhv+sF
 iHspQ33H7bWyFUzHrz3OHFm3SiB7yC66BeOcHa4I5iMML/u/OxKZtnSZ7quVft7qxC
 zhkTxIfhEyxGA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59941392ED01; Tue, 15 Dec 2026 17:00:24 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179735402289.545658.14867261174953292609.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:22 +0000
References: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
In-Reply-To: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdVt7-000000004QJ-3QRt
Subject: Re: [f2fs-dev] [PATCH] f2fs: don't WARN on a dentry of a missing
 inode in roll-forward recovery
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
Cc: zhanxusheng@xiaomi.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 yangguikun19@qq.com, jaegeuk@kernel.org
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

On Wed,  9 Dec 2026 10:09:59 +0800 you wrote:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> When roll-forward recovery puts back the name of an fsynced inode,
> recover_dentry() looks the name up in the parent directory and, if
> another inode has it, loads that inode to unlink it.  If that inode
> fails to load, for example because its NAT entry is missing on a
> corrupted image, the WARN_ON(1) fires at mount, which panics a machine
> booted with panic_on_warn.  The error is already returned and recovery
> fails.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: don't WARN on a dentry of a missing inode in roll-forward recovery
    https://git.kernel.org/jaegeuk/f2fs/c/c2bc7b4f8183

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
