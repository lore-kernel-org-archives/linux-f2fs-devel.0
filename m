Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38091606A325
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mGfSuyqU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kOfFgr8f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WVOYtFle;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4plSObQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G4gEbUWPS8e8Doz0+BAFPasLZF13kDSm+LITHNp754o=; b=mGfSuyqULipf0y
	J74l39tIgEoFWl+F4sGCULj1s+1fKnLXxSDoHqCmpUSSZcJG4RKKYO+PmQUCqVlmzzn5xZ5uXs01/
	H59Ee+t4jUXwSkC1U45rwk2RE1Vas0F8xQLXYZkzg1Vry5gVS1zC1POJBXtAu1ng3tnEr/JP7bWKs
	bGc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuva-000000002tF-0JLV;
	Fri, 11 Dec 2026 07:20:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvT-000000002t0-2iVZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EfMSrjWxlxSg0yTLFJsY88t5DV7Dv2UX0Tjdl/KIaPI=; b=kOfFgr8fcTXhZY8/CCdaLbLFuQ
 6LsXWO4x9lKVPF0hhgUp9+2emfpBe+JEHTSj//a/VGzvx+Qc61ThvL13a1x9QSve/qHMyKFzCKBwz
 5tZ7m88CP5YZVhR7BQEOX13hKpOgSTmH3Qxm3nPdKupnfo4kJJZ6/SwhVWnn6l3bV8uo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EfMSrjWxlxSg0yTLFJsY88t5DV7Dv2UX0Tjdl/KIaPI=; b=WVOYtFleIYViDaMw4TX7CFhSuB
 ehNaGR1L7HeeM5z7SgL4Y/au/RoAwVyJoFXHzGfZGbWcenuri48gRu4vIFNTrVwZY0F6A4X3/yZey
 6ZZs28Hfv41fHFQ0KndKHKhQ+f07OTCpjw4LFIwIJ1FHafq5EjFHiDRrC7bIzbNfm7S8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvR-000000003Vi-12bE
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ACFFB60E43
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624621F0092B;
 Fri, 11 Dec 2026 07:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973611;
 bh=EfMSrjWxlxSg0yTLFJsY88t5DV7Dv2UX0Tjdl/KIaPI=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Z4plSObQlIJVsR+6j7Xc0uE1iyZSeaXa8NAScatgTtargMrqSsfCAhyp3PXBz0zPQ
 hFlslQIfgrWTmE4d+wx7pPqtd5HgGZ5+0duLwja2XpvI/V6wOgFYVVP2vPQEuB8qrh
 ujRXzuVy4+MRgQEex34uoNQugfyWehFak6G12rY47c+/GuJmAZBr9aEgpjcX14U3Fb
 zZzdEpQ/nqDNKToDzZxHMonSE+I/ZgtqtnN3OjAYugprGdfjQNaPBU5aY5fAi/QPZ9
 fXeBdhcuruXZ4yzby+T2oMV/b6jk+IgsSCE6Y4QDD2A4B0xBtN/8s95v+vdCwuM7PG
 bb+Xc+pxELUrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59A8F380044D; Fri, 11 Dec 2026 07:20:11 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697361015.4142832.16250783308216044383.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:10 +0000
References: <20261210083130.3147508-1-chao@kernel.org>
In-Reply-To: <20261210083130.3147508-1-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuvR-000000003Vi-12bE
Subject: Re: [f2fs-dev] [PATCH v2 1/2] f2fs: doc: add document for
 num_compress_pages module parameter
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 10 Dec 2026 16:31:29 +0800 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> num_compress_pages was introduced by commit 5e6bbde95982 ("f2fs: introduce
> mempool for {,de}compress intermediate page allocation") w/o any
> documentation, let's add it to the "Module Parameters" section of f2fs.rst.
> 
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/2] f2fs: doc: add document for num_compress_pages module parameter
    https://git.kernel.org/jaegeuk/f2fs/c/0016e20ecbc1
  - [f2fs-dev,v2,2/2] f2fs: make num_compress_pages independent of PAGE_SIZE
    https://git.kernel.org/jaegeuk/f2fs/c/dc5ee876c1c7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
