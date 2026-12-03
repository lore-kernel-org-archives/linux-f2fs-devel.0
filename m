Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F859606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AqSxbTUE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dofHDVda;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nGBX5VsC;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSScnNpn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ROKII/BDO8XJsIFzrqOS4PgX4jS7y5KZCNpgR7kodCI=; b=AqSxbTUEktSZ1J
	GK9EQCVrKxl+SB4czl1V9rUpMb5rGEaYm+1P3IN4zJz0LEfKmmKSJ2oLLTDgDO0iAjBkMAcMQxpDK
	VnFoNF/c7ykXuk+LnFipcRF3kt8fd81STqoRNhr8gnnLDApwAbwEFs+wyUkBQWdcnzJpNPEvOezYt
	zz4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZG6Y-0000000076o-3GMr;
	Thu, 03 Dec 2026 23:20:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xZG6K-0000000074N-39hn
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dxNXvpbzb3cFEKWS1loXpbYSPs2UwO5gnTLcR4WCiGo=; b=dofHDVdaNNjE8a+V2AhyWkoDmu
 4YuaHdwwAxkHTtHQ0HKHKa93evquGuZjS3e6fkIGyc2E2sjyNIQYp+qHMIOXulbuMoRlWqUTAKXpW
 3g9YolhRbc78Bdx9qhlRxdPz32zeWVoJF5wcB0OBGcRPow2+FJnbAg6I1eauX2f69e/0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dxNXvpbzb3cFEKWS1loXpbYSPs2UwO5gnTLcR4WCiGo=; b=nGBX5VsCXYDK4TXkqVlWHdJbrY
 5HIk8cr7O3L2ve+mamgzhwDas2a2ZJZii3KsGFaLyoYrd0tZomXD4UFXfj2Mbw8S0oLCw5QOLP4Gq
 z/8UZORbtshj2wBcnMs3SUVXIrre91iexJSNnvonE2bXsX4RXr4BTHzCV92IwtoOBgEQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZG6E-000000005Nx-0A3t
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B916A439D9;
 Thu,  3 Dec 2026 23:20:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA061F000C2;
 Thu,  3 Dec 2026 23:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796340020;
 bh=dxNXvpbzb3cFEKWS1loXpbYSPs2UwO5gnTLcR4WCiGo=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=KSScnNpnDAwB8wr6R4ocP69hflI40DW6n2/bkFcW6aRKKcgJ2g3a1r4U875vPwvnY
 5Yd0KHGO+ldqB5HT6UY95UJ4ckcSDdzc9CIqsiznrc3APx8Bu+Okwggp6qSuQofqyk
 kpNVg34UklbAMXHJ1jHOxAJheFmIu7kqpOf+XF0crUowfssBoxEsNeAvukRzU2GK2M
 LEfkDl5ucRySFL9Yj7Yut83nztgtRKWGxk6E5SRbk6HCDOKN5EETZ/9huR6fi3PjkP
 YZF7Qq1dtXd7yN2HMfesRP9Zx8ibdcSvl9tUpqlg5x+xq1ROFVjoxE2DS9UMJX7RC1
 G6+IJKl2cl7Bw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 969FC391B141; Thu,  3 Dec 2026 23:20:20 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179634001914.710291.9695853064546050193.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:19 +0000
References: <20261201171944.3919669-1-daeho43@gmail.com>
In-Reply-To: <20261201171944.3919669-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZG6E-000000005Nx-0A3t
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: cover the checkpoint of device
 aliasing ioctls with gc_lock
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
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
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

On Tue,  1 Dec 2026 09:19:44 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_ioc_reserve_dev_alias() and f2fs_ioc_release_dev_alias() write the
> checkpoint at their end after they released gc_lock. All the other
> callers of f2fs_write_checkpoint() on a mounted filesystem hold gc_lock,
> so only these two checkpoints can run while another task holds gc_lock.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: cover the checkpoint of device aliasing ioctls with gc_lock
    https://git.kernel.org/jaegeuk/f2fs/c/cb6e779064a9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
