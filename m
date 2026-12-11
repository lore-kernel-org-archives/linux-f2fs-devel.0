Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91889606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m2R+h9x+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=es7riuvN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CqbEfC8R;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoNfX7qX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZWeBRY0B7d48jPTJNaKpw+S/WZx9DLeEy3ejNqnYRAM=; b=m2R+h9x+1+fe1n
	YgHDN6eauT8xQ6Z5vQSGykEjpuEMq01JYHubER2ZQlukUSwKWzPgT6oB6hdIqcVIwWVHEbFXPfVzu
	1Ac5sIxPLvo4Nu8zPPCkcuWPF4xvbhjADqXXZTXOQ0Zr5K2UFDg57hDBg5Aw54TwjY/h6VJ/1wdo2
	1Pg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvl-000000007FQ-1Gj0;
	Fri, 11 Dec 2026 07:20:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvi-000000007ER-3WnC
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rljWOecaAzbbdiO/xr7jdgHdy2aMUi7q4dfZJ9iTsKc=; b=es7riuvNDAqNSEMYfZZ+teYfwV
 mdSP4XZ/1Nem3SoeyKztG49I3BPp9H+FJaq0sKltcRqDd+q3m4OIBqeIWcY2g+cti/8y9vR7OJh9e
 ZowlygV9cl5T+wlCX6rv8ZTTJ2rx+WbB7KAComtjo5n8gZssNHbQ1KcHiJtCDUmhu7Zs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rljWOecaAzbbdiO/xr7jdgHdy2aMUi7q4dfZJ9iTsKc=; b=CqbEfC8R6pkUvOSYpTLrF1GSOW
 fSa0I/7kX1BU/c0Na+zLI5D6v6ypHSdc07DJLhh34aN1WXX9Yvc+t83i8mDEmrPI3Z7ao96YLnooq
 6unghSYo2qq+nsGrXM9LBIGzB75NTqYAsSi/U8JJJMt3DLBr/8+cchtOyO7aBlBoVOWU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvh-0000000050v-1D6a
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 04AF740056;
 Fri, 11 Dec 2026 07:20:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEAFF1F00A07;
 Fri, 11 Dec 2026 07:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973627;
 bh=rljWOecaAzbbdiO/xr7jdgHdy2aMUi7q4dfZJ9iTsKc=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=LoNfX7qXY6XehsQ+4fSO5wx/MoHszf6fRZwuCdvZrKwgGKH2LJ9jK2kn1yWHdgmsS
 eqlbIoMxob1JSgnYfGEzMNLFMngvOwU3Xy6dAHgfrznJnStLrO3hbqm8zQ85WTXHBu
 ULRkS7FMQInOEaJbYzWvQON5CuljcPMtiJdiYBso6LVMY3oJyEOFA7aDWRRIxp2sZ7
 7iik8tWz4bN4+tuF5IAV+Oykeg/roCYGg1UgjSVgD+3QTtPBjYOhQW8tkpPDf8C6aX
 AAvxy/qg2TVEVB0+yqNb+Libknu/2JxlBnV5VSFDokpjoGXFnkVwB3IxBJlti/e0wp
 Rf4mFCx8P3Sxg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3B58380044D; Fri, 11 Dec 2026 07:20:27 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697362639.4142832.6598241674762182272.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:26 +0000
References: <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
In-Reply-To: <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
To: Keoseong Park <keosung.park@samsung.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvh-0000000050v-1D6a
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: fix to keep m_last_pblk across
 direct write mappings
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 10 Dec 2026 19:48:25 +0900 you wrote:
> Since commit f0a7adfedcc8 ("f2fs: don't break allocation when crossing
> contiguous sections"), a direct write in LFS mode that allocates a
> block which is not contiguous with the current mapping ends the mapping
> and remembers the block in m_last_pblk, so that the next mapping starts
> with it instead of allocating again.
> 
> The value is carried over in iomap->private, but iomap clears the iomap
> between two mappings, so the next call never sees it. It allocates a
> second block and the first one is left unwritten in the log.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: fix to keep m_last_pblk across direct write mappings
    https://git.kernel.org/jaegeuk/f2fs/c/93967fb7245c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
