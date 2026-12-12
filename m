Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB15606A329
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kM6ZeLiR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EKA6GIBQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PcVG7WjD;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIUETFxR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EdwombuZtOw5IJW2A9PmQT4ebkmFLH6cJFBIE25UwpU=; b=kM6ZeLiRUYzMPnYoGOaAF8yyP0
	T/n+nm2CR6j77vSXp3nKtKq2+w1ZU9iEAWM5/xic6kQL0JwCGhckDRUV29r9/scqW6LKzPW9HkPTY
	9oY9+Hluwb3XPnOwYpOERf6K8lHXYxRdX4QcqSx/Xa2JRCIUiY/NdtkUZp9dMfJUks9o=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcUfY-000000002Hv-38Di;
	Sat, 12 Dec 2026 21:30:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xcUfT-000000002Hm-4C5l
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:30:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=wL1K2nUeG1pnX0tamNf0XtAh5gl3XjDslQ335Zo/ZO8=; b=E
 KA6GIBQfYb2Y+QgbOfPkz+L1EGZd1QtNpIaKeCX9K2QYi/2B0QyZkCcfDOjdWw1edu/z/eYjfPjJu
 /+3lGXHHcdUn5y9ekrsKxRyh3y9GzZ/a5XfnhuuVLD+kWKAU/1wn9z0O/76nU43yH1Q63M9gT9jE6
 MCCWlJki/mimmdBs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wL1K2nUeG1pnX0tamNf0XtAh5gl3XjDslQ335Zo/ZO8=; b=PcVG7WjDgaBioLmkdMYm/VQLP1
 8Pqw7r5aJVcSWMy0LI3vOcC0Dpom7w0UMzdJnNN18z0LHmS/0xWZIDaXMElxCutPejt+zvg79XTzd
 +K04m1CnEAn1dS975I5BcfuOiZdIZg14jXT3ItWrN06CPizvFf/79Geef1QJXS/B1vPQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUfT-000000007z3-141y
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:30:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8F57F605C4
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:30:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4696F1F00936
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797111005;
 bh=wL1K2nUeG1pnX0tamNf0XtAh5gl3XjDslQ335Zo/ZO8=;
 h=Subject:From:Date:To;
 b=PIUETFxRtSy6Rit5hFQZLG+8ijZYKixIyZF4WVgEAZqLJwipPULvLUBC6+h2/NE3L
 xdhUfpt/4nG70xJwcMAgQ/OaybJwxReSsydhW3/R7zP+C9i1bg6sPZhIL3AD0JFUGC
 UjqchhhIWpsBaZ7SUzZ6TN5WKt+TZImbWZBDMfqGf+eEU4oDSNln3HeBIZ2/Fy9ZLe
 t/dgG6QtzpAWOt74vY/3qJN0oH/cU/EUHEYHcnMXXL5oj+9mqk3Uf2xUM0ADVCgL5c
 yfvVqfkE5xUIReMJ4Vjy4RWr8z1wZYbduMK83kayA7hufuW1t34Ilf7uLXo1V4wOJ4
 F5C7UOGLb+7ew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1F07D3808236 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:30:05 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179711100359.1495101.10421132731998859442.git-patchwork-summary@kernel.org>
Date: Sat, 12 Dec 2026 21:30:03 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcUfT-000000007z3-141y
Subject: [f2fs-dev] Patchwork summary for: f2fs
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

The following patches were marked "accepted", because they were applied to
jaegeuk/f2fs.git (dev):

Series: f2fs: fix stale data exposure on failed O_DIRECT writes
  Submitter: Jan Prusakowski <jprusakowski@google.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1209674/
  Lore link: https://lore.kernel.org/r/20261112143355.2923939-1-jprusakowski@google.com
    Patches: [f2fs-dev,RESEND,1/9] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()

Series: f2fs: fix error handling in direct-write fallback and compression paths
  Submitter: Jan Prusakowski <jprusakowski@google.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1234452/
  Lore link: https://lore.kernel.org/r/20261207141258.4085122-1-jprusakowski@google.com
    Patches: [f2fs-dev,1/5] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()

Patch: [f2fs-dev] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
  Submitter: Jiahao Luo <luojiahao.fs@bytedance.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1240823/
  Lore link: https://lore.kernel.org/r/20261212073701.1953219-1-luojiahao.fs@bytedance.com


Total patches: 3

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
