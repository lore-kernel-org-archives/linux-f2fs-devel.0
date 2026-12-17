Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB34606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Os5GDmWK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dRP3Qiy9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YEG2iD0b;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nc2zC3k4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UeGkz07CpQQFB3fbdlGe6isv3LnzVgOpZGSlNFe9cXU=; b=Os5GDmWKA/2FEi
	V7GScG7UHoZaiMatt5/KZaqLfBA3GOq63y7Rlv+80Fq8m+ZjHbwZf0RTfp7o1Y+zLO7JWK1jzjLok
	lMEMAn5b+/XXEQJ34GL+TW0hXf/zdMCYm5IUMsNQ2vDK/D0Gmh77FofMkkcDbykGYAHa5JiXyIUdD
	DXU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xeKvT-000000002vJ-1Oak;
	Thu, 17 Dec 2026 23:30:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xeKvR-000000002vB-0f9K
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 23:30:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=79uF+N88jvJjka6a5F1RhTw7s38t5P8S45wIr+ZHepQ=; b=dRP3Qiy90k1R+CVcsBu0abXklu
 NqyB4ZlZ5FspnrmXqyO8By85CQ1bpQkS86Zy8wQA7E2R/NiZ9ea+gdqgG+z4MEppyMGttor9HDFET
 DPFOSy4tjXTyeYxAtvGsaaFaxcutBJQkzV4t4aW8cNUDW82O2JEVaq3LBH6q08ho3R0o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=79uF+N88jvJjka6a5F1RhTw7s38t5P8S45wIr+ZHepQ=; b=YEG2iD0bdQ6BAgzdkdQSXY5JJw
 zbf4eyK/NoX9PpysYHUMUkjymflKvzc/v1qlg1fewvKA4kwrEqUe/asNJi8LMAWQnwmZ7bixn6mqN
 jWpIzTs7TvHhJSr9SV1rInulfQGPzLiqeARYz41dwgJm5cX8st4yCth02/ixZmuvya/A=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeKvP-000000006no-2zyq
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 23:30:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 59934409F7
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 23:30:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE711F000D9;
 Thu, 17 Dec 2026 23:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797550210;
 bh=79uF+N88jvJjka6a5F1RhTw7s38t5P8S45wIr+ZHepQ=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Nc2zC3k4YPGcaFqOaB5Y2Va6JllsmFks7b1ybL0S8cTcYHllcQ32FmweaiNVotvT2
 geo/IavxLVP8t7EsvMPC22c6iHe3pTuLY+AY7eICOgZXw9lRb662SxWVMIAoUA6WFQ
 5hfcZsOlH7Bc8HB9WUXxBzQw4uvL15D0e44Ee7ctS+fi7cuFzRaRX2+QmRAbCVIGTf
 s/y6bqIsI7hujbbWpMzUJNFUN0Zex8cNnP5epz2GDOgM+MmZFsB9A47FfGQMqJiRLA
 IBgP5Q6lntsGLqDJtKwd/3FeLcHgHpsqFKE5c3mEO9l3G0enPe2Cxr2iRwzsnN5Oiz
 bmWyTsP/++oBw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 32B3F380823D; Thu, 17 Dec 2026 23:30:10 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179755020874.775786.8428994958141932921.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 23:30:08 +0000
References: <20261217112427.3621260-2-chao@kernel.org>
In-Reply-To: <20261217112427.3621260-2-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xeKvP-000000006no-2zyq
Subject: Re: [f2fs-dev] [PATCH] mailmap: update entry for Chao Yu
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 17 Dec 2026 11:24:28 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Update my last two email addresses in mailmap, it helps to let people
> find me w/ different email addresses signed-off in commits.
> 
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] mailmap: update entry for Chao Yu
    https://git.kernel.org/jaegeuk/f2fs/c/0c901720d28d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
