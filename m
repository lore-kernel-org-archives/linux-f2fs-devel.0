Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465CC606A6A1
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QxG+zmxg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fRsvsO8H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SIjHiNuB;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVHYqw1z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=397+kQ6OdQssScPZ4mt8axCZKqOtt8GAdeLU2QqasDQ=; b=QxG+zmxgmp5jOB
	idLKLSbvjclkovTqPhfiJm/dYVbf+yIuZ5Di2b8hBYASYxgQ2uaruoGe1Fm8db7HekooRFfYG6XYc
	EMkKOv2lR2T+HFQBVR88HApZJNAoZwF774rwLaP0fyXlpsGb2tKAhcEu6KyiFRo2llSvjUUkBrxF/
	Gl8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvs-000000007FI-00g1;
	Fri, 11 Dec 2026 07:20:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvk-000000007DF-0qrS
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=64hHWoC9u6eKhHivoup03S08xvOIFcR3doyBVuGH7bk=; b=fRsvsO8HePK4OYhkRa0748x/6q
 h/ZBZwN/l+yz7qj2HO+cpCTWmJwdNNodj8U7zuiCbTsFoma21rESP4tqbal9SpL9UjhNquxJ15PQ5
 5RDC75U7yOz+o/RQrZHV8sm5LEapqK6DDJmhtKP6xKGIkIdA8R4g3u8KErntsWxRXXsg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=64hHWoC9u6eKhHivoup03S08xvOIFcR3doyBVuGH7bk=; b=SIjHiNuBNaPazTN7XuW8YtxCUj
 MBIh2sor7W80MRQCov/H5cPaedB+HYcy7rUYB+g0h60NsElXs6cl84+tPMnIjOD9YtpeG1WeqB2Qx
 KUGLRZAmF2AL5a749DsqS+9mN29gjiiBjx3vQyfFfrpUpj2xMUCkLlGBxSmlPm9CH3B0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvi-000000003Wc-3Tzz
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A03145452;
 Fri, 11 Dec 2026 07:20:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697381F0180A;
 Fri, 11 Dec 2026 07:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973629;
 bh=64hHWoC9u6eKhHivoup03S08xvOIFcR3doyBVuGH7bk=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=eVHYqw1zIS7sRQ8WTV2pRuwAWXQPiehD2wraTx8GISsbRn5tsTcmUgeqLblGDQ0Rj
 dvi2i5NWnbvo7NG1iITw5PJj85kJKUp57794PYPG0bLaDL1+2K5Jy56kmqVV4/DDyS
 OI0DxceZYGP8LpRQGgCGvZBh2/DK9TP7urI+/AJHQ2T8BbZCjZ0i2lyKXDYHoxx9hX
 BdSjEiFszxEss2gKJPopr+1fHlSllw8sCsNqlE+JGUfb30WpLwa1w0QCN9n5wrnyio
 oD+GVV6I7ruaLhXYh6E615mBUG02m/6YNZWmtxo28pI5FUcs4dxeeCyh+gI11ar6sU
 vj31aGxpnvtpg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 598CC380044D; Fri, 11 Dec 2026 07:20:29 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697362789.4142832.11710106408004825766.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:27 +0000
References: <20261210033741.2932904-1-chao@kernel.org>
In-Reply-To: <20261210033741.2932904-1-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvi-000000003Wc-3Tzz
Subject: Re: [f2fs-dev] [PATCH] f2fs: make num_compress_pages independent of
 PAGE_SIZE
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
Cc: jaegeuk@kernel.org, josliu@google.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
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

On Thu, 10 Dec 2026 11:37:41 +0800 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> num_compress_pages counts pages, so the same value preallocates 4x more
> memory on a 16KB page kernel than on a 4KB one. Android devices can
> switch between both kernels at runtime with the same kernel cmdline,
> so the value tuned for 4KB pages wastes memory on 16KB pages.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: make num_compress_pages independent of PAGE_SIZE
    https://git.kernel.org/jaegeuk/f2fs/c/dc5ee876c1c7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
