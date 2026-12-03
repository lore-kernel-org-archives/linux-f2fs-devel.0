Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E274C606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YETXkTFo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VcXkCT/K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DgpHf+2x;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHAap0Lp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SABVMpKWVWQaouH2SqX5of2D0geQifxUY2PWO+Eod5Q=; b=YETXkTFogCkysd
	JgTm4B6IbiNFeNzyEy+7pgi6BYpcclQG3itC32FyxD7+rl0k5hhblXFQ1BqSqX9JdARROuCwaTI2V
	vI0Ff7yv5p70f/AhM1qUd3wlfvJeFViMrCFWQe4jCfmD60S/hnD8rISdP/RgdZ0pGw9KIara4oN+4
	Shg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZG6X-000000000NK-2eZT;
	Thu, 03 Dec 2026 23:20:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xZG6B-000000000Lm-3G6m
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hm6wZQzmtOWZUegh0OazsNgMYX0GVCzreXrTaWAtU+M=; b=VcXkCT/KuQnACerefH8bl0hIMG
 79cHaryjLhbDK6Ch8QTFg2E7boGVrWtfZE8iZBkuRM4hpHvO2Yyk8U+qsB3oF9vAPnOBWBSqZeIOQ
 M9d6hb0SKn+XSOvK0vy3Exwnk500e4M5D1pWOE78LKShjIF1sjSuo3zWIFAZP5hOzLMQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hm6wZQzmtOWZUegh0OazsNgMYX0GVCzreXrTaWAtU+M=; b=DgpHf+2xMR6TeNW1PB6Z63ZfAO
 KAOA0oGFEC4yC9ugP7GZi+53HRxQuqLpozQLNE8SyxjDvh9B8Ek1Dnc4ZlPXoVchrEoWp4GaMdlvw
 F8Qmwxg2pw99QE7hmt7aXxnmaAuafLkuMgueIIZW6vi+8bMhTcbMsHS2T3euA60bChZI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZG6A-000000007fS-1T7S
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4353E415B5;
 Thu,  3 Dec 2026 23:20:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252091F000CE;
 Thu,  3 Dec 2026 23:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796340022;
 bh=Hm6wZQzmtOWZUegh0OazsNgMYX0GVCzreXrTaWAtU+M=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=QHAap0LpbOvTqEuyKuXBhiGHbeWWA51Dda4N4IIG1DtvU6bS3PacZgAoJpqda1Irx
 bkOHl+qmKv7V9HdZjGwE7HBu8thu6CyjvNEFhQe2Gfo6esI0oApHpbs1XialyqOBEK
 OtlnnVFU12x6ncFUGH6tl4DhGyA+raDzPnkR3IFCjaZLZpbGMve53lyO6ZvgTBmONA
 eIFRwqVZT+k/UP2kCstHjfJNOFsIRzJbrrmMNODErxrBWKiNktwKf0swcIywghEA4E
 wLK084+CfgFJ5v1RtWuvsC7YuA+xhZLRVZAnWAyoHnZ4N3mWlamDGxToU8DgXOlFWe
 w2XkW0wzYBm8Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1C96A391B141; Thu,  3 Dec 2026 23:20:22 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179634002064.710291.8743920298665684598.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:20 +0000
References: <20261107061830.30764-1-jsjlee1020@gmail.com>
In-Reply-To: <20261107061830.30764-1-jsjlee1020@gmail.com>
To: Seongjae Jeong <jsjlee1020@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZG6A-000000007fS-1T7S
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: skip further SIT updates for
 already invalidated blocks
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
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, yi.sun@unisoc.com, jaegeuk@kernel.org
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

On Sat,  7 Nov 2026 06:18:30 +0000 you wrote:
> When update_sit_entry_for_release() encounters a block whose bit is
> already cleared in cur_valid_map, it reports the inconsistency and
> corrects se->valid_blocks and del. However, it still proceeds with
> the discard bitmap and checkpoint accounting updates.
> 
> This can clear the discard bit unnecessarily and incorrectly decrement
> the segment and section ckpt_valid_blocks counters when the block is
> not marked in ckpt_valid_map.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: skip further SIT updates for already invalidated blocks
    https://git.kernel.org/jaegeuk/f2fs/c/ed3a071f78e4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
