Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25CD606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PwjyWX2u;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CeyF26hZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AvqiZAj0;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMSO2Jr1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gQ1APxjGyZbuCo/1kTlM5BZkyN//YQ1743evflCqwSU=; b=PwjyWX2u3/CSS4
	wIR6yqG9Li9pm+QikiUCDhzOySI/0cv4OMp8JaMnMI4v1BZuZOZktBBERc05j8hAemH7NZaoynWJw
	U4cpWV4fkKl2GpYHAhksPm2yOH5s+vLLrpd63V4+Y7aJhtz+Aio3tBdwa+8Gh2ERvhbC5F38s4nMI
	w4Y=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xeKvU-000000007P2-2Mu0;
	Thu, 17 Dec 2026 23:30:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xeKvR-000000007Og-3E5U
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 23:30:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1HFvk9n/MxJFb56xujpmTPw1gJClsdL592DhS9zROSw=; b=CeyF26hZPDhCzMQ4jLED2EVxVw
 ye0lx+WrQvYXQTQS4rH6VLFr1IfMlmlBRxzivTb+97U7M3EJmA40dYH3pd6q86Hce9LXa1bsYviPj
 sbeOACC7FvpXmT6giconpULLlXmb504M89lWJwAcCOqjkUdPKj3k5M6G3Eojywp//kfM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1HFvk9n/MxJFb56xujpmTPw1gJClsdL592DhS9zROSw=; b=AvqiZAj0Q9lEKhgfIYCERUdp5+
 uH4+WQzMTi4wWJA5Gj1Ggd4GBhl/KfE6RIBzdd0SkqaCOeO3F9FIeTFWNUtda1CH++rEnLMn/nqVz
 LGVnCDUGzmgzk+QgBe9MaEMcEDQEvE8F+dDwGsoIo5jjWw9Es3smjvIm34ajn0YJ+oTk=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeKvR-000000006nr-0gIv
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 23:30:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D572D45DDC
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 23:30:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C171F000D9;
 Thu, 17 Dec 2026 23:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797550211;
 bh=1HFvk9n/MxJFb56xujpmTPw1gJClsdL592DhS9zROSw=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=BMSO2Jr1pmM8QihHkzL7wdOFhBAECIxrq1wFKwNUnxvUOt5gXpCSZR/ABN5VTpvUE
 nCCZvBlDzIvhVqZE+1q4cAWVcrUhibGTxt3IUnv4liFGNPLp9Vjr0d0qiBApTPExt4
 xBr6pToFSrLpo9aP55W4cM4xle6p+QIxVafgkSOX+UXQelBjEJVbtdfzJO9UuZ/NpE
 says4TQ8l2dEB0SDlvpX22JvjNCmEvo5lzK6hyD6LJYLIlC4GcnSNZPYtYub7wk1UR
 Ox4Hp8W/EkaXhv/omccZ80VzjJSkm0Av0vJVlxE0lYaSctLF8Qs1p6q9k8qVzIBjbx
 HFdcDKCZwLnlw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 ACAC1380823D; Thu, 17 Dec 2026 23:30:11 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179755021023.775786.10702376860377742945.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 23:30:10 +0000
References: <20261217112410.3621073-2-chao@kernel.org>
In-Reply-To: <20261217112410.3621073-2-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xeKvR-000000006nr-0gIv
Subject: Re: [f2fs-dev] [PATCH] f2fs: drop data area in folio.private layout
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 17 Dec 2026 11:24:11 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> After we use metadata cache to cache compressed block data, we
> no long reuse folio.private to store compressed inode number,
> instead we use struct f2fs_cached_block.ino to store it, let's
> drop comments on folio.private layout.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: drop data area in folio.private layout
    https://git.kernel.org/jaegeuk/f2fs/c/7b9e3243d8c3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
