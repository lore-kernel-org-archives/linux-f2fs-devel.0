Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18848606A33B
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=J4koJJvA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O7CkwbJP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GrfFjbht;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Op1EOojW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PI4FCKyYYt5giRYNknMV1z8lRMKwyewmT670ndomfK8=; b=J4koJJvACf5H9c
	eqOet64p5Fc/8NeAeLWlvIuxyj8JPTa1mGOI5UAuarEP0dbD44kSiCNvQ7YUfJLdm+mxz7vQ/WKvb
	yx6v9f4TvftMViiXRUnpG2NXOa0Y/XwUFo+ygWxvL8ZyGwLvf5cPj9py8IgdnEGc+0J/vyv4vIEU1
	32c=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdVt3-000000007RP-3Q65;
	Tue, 15 Dec 2026 17:00:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdVt2-000000007RJ-3NUB
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0ZCKD6RS+G1jCyQOoITOOkNiDwYI2nb2eisfPfDg/AA=; b=O7CkwbJPqrWU3D1PNNhg9tuCsS
 /l8Tj3U91Jg+qdYIX6CM5TM2Qzm+OqD4Tuf+iA1xS6ST4NPbZIczM/S59YotkfR4hrIthGAQFcF22
 95PgF8vOZ/NMqq/FHaJ1oKRpB1YjuFOQBUuKjPN22EZvSuAsEi5/HnAAqVYC6sTApo4I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0ZCKD6RS+G1jCyQOoITOOkNiDwYI2nb2eisfPfDg/AA=; b=GrfFjbhtc+JiG05adhilxe+sdh
 mUFy9ZvK8xhFn0lOcp244u8m74tEpU8x1xsNWxz4Fkv76E25YNnXzvqjiBKhOqhNW+hMIYFOUXHPI
 SOxVVINhNti1pL7KsVNiZ6v8a9WCwT+A1i3wDxzU1xr7nVsshyYNhAFG80MQweQ9u3/o=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdVt2-000000004Pi-1Bwj
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B32D7620E2;
 Tue, 15 Dec 2026 17:00:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66D791F01564;
 Tue, 15 Dec 2026 17:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354018;
 bh=0ZCKD6RS+G1jCyQOoITOOkNiDwYI2nb2eisfPfDg/AA=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Op1EOojWCfyrxxnYv8gGHFAjk+wxvqmubnCFXXVQIPBtmc72jbGzP+gsO10qpY7lC
 BkpcKqQwt0oJs00m8nYZQWlslnr0PWxxtWXPxPcFFXhRu4qFyCkMBhatSXoNvdt98F
 nWRHCD0lgAtsmNB175nSNjzwAp5X4Tsc5HLNAMvZB5bg+ojK1uCBwXdFHQVfloKUBz
 RezIzlOymLQN/z+LjQCD1Xw4wZmffJGSmvGB3pmUa6Je/lKijtHe/RimIqeiJ1DX3j
 ih2awFiH7FA6CJG4YGijEDi+USzSRxke3DBNVRToswrTLpeeJEJ+aEFh9VqDmQ3IbF
 ifQxafyEyt2MA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59AA4392ED01; Tue, 15 Dec 2026 17:00:18 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179735401689.545658.4038763452841600333.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:16 +0000
References: <20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
In-Reply-To: <20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
To: Keoseong Park <keosung.park@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdVt2-000000004Pi-1Bwj
Subject: Re: [f2fs-dev] [PATCH] f2fs: do not discard valid segments with
 discard_unit=section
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon, 12 Oct 2026 16:01:55 +0900 you wrote:
> With discard_unit=section, f2fs_clear_prefree_segments() widens a run
> of prefree segments to section boundaries, but only LFS mode checks the
> sections for valid blocks afterwards. In adaptive mode with large
> sections the widened range is discarded as it is, including segments
> that are still valid, and their data is lost.
> 
> Check each section whenever the range was widened over large sections.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: do not discard valid segments with discard_unit=section
    https://git.kernel.org/jaegeuk/f2fs/c/cba7944c88e2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
