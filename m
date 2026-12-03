Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8D9606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SZWvGo5T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=amNxkdIJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aiOCz/HM;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi2eBuyx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=11owtw6VNVrUe/biA95Jxy82A+ZDMtdw4PsQMFxxNXI=; b=SZWvGo5TgL6ORP
	JUyM62GZJoEKP26Ink3IKBTa5nEAIg1Cn2/CSORcdPzmP5YqHx69W8gG2/l4/RluYECAORWfJiCfk
	79svYz4KOcrZoFN3yCReYnf8m6tXsUWh1i1Gay+zDRZg5ghVQqrax90tcj7ZdxPcV2KvRDf764JCb
	2E8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZG6a-000000001Me-3hLk;
	Thu, 03 Dec 2026 23:20:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xZG6C-000000001Ie-0Nt0
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6mFxFcLS7h1XmlJ/BXZc7Qz3uk1Mm5yLxeik2a66Vbw=; b=amNxkdIJ/OSObn9U/C78k+C7YN
 2DCkbOEUx9jpIogAk2gvcU/s4Sisr/7kE4nb1MRnJ+ePDbSuYsbcn4Mw25JSRwyaZhZqSbFBUBskS
 rHSuLzR3sJsKtpMDTPJtr5FJtXA4GnYDfh43RwqnpA3Co5CHyJxlS+Hn2TQjjw04+RVk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6mFxFcLS7h1XmlJ/BXZc7Qz3uk1Mm5yLxeik2a66Vbw=; b=aiOCz/HMiNTiUzRTquMn4wHcbw
 Z2+NWX/qXMGOBEQq7pAvUtnSqmy4iqM9V9VZoSZ1F2f0PZdxfF/AXZ86jN4OekgOifE7SlY9ka7mt
 M40eWtyRk4NEJuB/NE0TBpC7AiCCbknaTGEvVKz/BQGJ1yVLn6VSiVjcMaFVRbyKdV6w=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZG6B-000000005Nr-24cl
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E79A861E69
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu,  3 Dec 2026 23:20:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F51E1F00934;
 Thu,  3 Dec 2026 23:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796340017;
 bh=6mFxFcLS7h1XmlJ/BXZc7Qz3uk1Mm5yLxeik2a66Vbw=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Qi2eBuyxawQ2QAqQULSGPq+osnWBsgN6zTo9yv522rYOtP9DTySYA6D09Mc+eWk2J
 WPbBNJnL1C+Y+oQVfWGBvoXAxWI7cES1hCyuxSg5/RSw6XLE2q4BUrpCK5DKooFC65
 hMSg2wrGGuR5j10XPty6/YB6nktoO086g5L+zo2B85dwjMSIIbNSBZ8wr8nUuTFm2B
 FqUkWHsMZfpyiFhHJeg57uule2mLGxVWFJsEUOlwPjiu8O5ytiZByp+bpvMmDiQSD6
 OIYzf/RyThAT8kzYUG+jSAx5VkQz9Wn5ylM4Z+U5KIEe3whrFZ8+9hhjUPA+b0HWSg
 B3cU/IJvSiCdQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 969D5391B141; Thu,  3 Dec 2026 23:20:17 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179634001614.710291.2152586153306505582.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:16 +0000
References: <20261127105640.537608-4-chao@kernel.org>
In-Reply-To: <20261127105640.537608-4-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZG6B-000000005Nr-24cl
Subject: Re: [f2fs-dev] [PATCH v2 1/3] f2fs: fix to account entry_cnt for
 all write bios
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
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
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

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Fri, 27 Nov 2026 10:56:41 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Commit f32744a8b83d ("f2fs: introduce max_atc_write_bio_entry_cnt")
> tracks the number of entries queued to a write bio via entry_cnt, so
> that f2fs_write_end_io() can offload the completion of a write bio with
> too many entries to sbi->wq if it is called in atomic context.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/3] f2fs: fix to account entry_cnt for all write bios
    https://git.kernel.org/jaegeuk/f2fs/c/bf4e3b1933a0
  - [f2fs-dev,v2,2/3] f2fs: introduce max_write_bio_{folio, entry}_cnt module parameters
    https://git.kernel.org/jaegeuk/f2fs/c/f34fa193cfa8
  - [f2fs-dev,v2,3/3] f2fs: remove max_atc_write_bio_size
    https://git.kernel.org/jaegeuk/f2fs/c/a15dccf1aeeb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
