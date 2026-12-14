Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3B0606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WiqhBAyw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YZkpP6x/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=b+kVyBeP;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj/7m4jN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j4mT18NedPJrzZnE5ZjyFs1LHQL6HPWoZEJlKEC9Oc8=; b=WiqhBAywWdfB6T
	MDUSXkq/ZOPYmU86l7NoKkCoyg0DTw1mkE1KtWkDv/PQ5iHOTvu7Z8qxFhhIQM3he3ZWxN0uCN8/2
	ixf2mJVMQiI4NRZhBFedQVuKIIt397y4i9gAyVEtp4wFnzQs2iu7CS2DJSZ3nQI7OlFqA0hm24q0W
	Sbs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdB7m-0000000043d-0M9C;
	Mon, 14 Dec 2026 18:50:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdB7l-0000000043W-0dmo
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:50:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Jcx5X2Fe2wiKYiMYLCDkg+Q0raPqO/pFs+Q4foSdc6o=; b=YZkpP6x/bJ2bkHnCVMD7kdWCDQ
 gUUEjMYNM2OeVQi1JpoWFthEMTpgUuisn5iRLrpHrTHIH0fvzBkpJx/MS150jJSqoSxdq8SphLAKx
 1sZ3dsBVr1+VgPhaLUlJPqxsdegLCKBpp6X/2Zj9qQdtxx/URSxSbqNWFLFCNCnYPwa4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Jcx5X2Fe2wiKYiMYLCDkg+Q0raPqO/pFs+Q4foSdc6o=; b=b+kVyBePXyWogmcMJ7BR3zNRmi
 DloOPmcKoHP4O0MXjIo5hldnNzK+zZqImpA2CRP3znPsZ9t5w+fJ1oviZEPjR4tW/AQi/1P+aY9r6
 w3iwD1TUV/O9iXMQ5YuO2Ao9fxOjiERJZEnerMvIHeKMZiQqCGNqN1lCmLFAXLHf5YQg=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdB7j-000000000y2-2GEU
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:50:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F195061370;
 Mon, 14 Dec 2026 18:50:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9981F01564;
 Mon, 14 Dec 2026 18:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797274205;
 bh=Jcx5X2Fe2wiKYiMYLCDkg+Q0raPqO/pFs+Q4foSdc6o=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Qj/7m4jNEGrrIvh74qLWMkifFAa8Z4KtebHa8xTWMofFBTB6cd+lMzT3eAMfXgz57
 xJ1piX59AR36lyh9kQ7U+mPoU3uydhQyn1addvlU7evwDAhNN5DC2+ZvP8F29urhMH
 FdinOJCHKRtOTG2XVUDYSkYutX2oDsekQIxZyOVHpvyUtiFA5BVNMBjoXzYSiiK4aD
 WIXlDJ8Zw1jhlUCblXgJReBVJgYKDiM4VHv+/ZPTt4XFBosLfxxGjCgamWcUDsT4xF
 QRWw9a9UtjcizmWN9w+bIOHTqIzpCSf0ouEABaxmG45wmthv+GS7amB6FrBjZPpOzk
 JhpjHTUQtJjSA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 96BA138068C6; Mon, 14 Dec 2026 18:50:05 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179727420440.3593320.6811293028525953830.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 18:50:04 +0000
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
In-Reply-To: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
To: Zhiguo Niu <zhiguo.niu@unisoc.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdB7j-000000000y2-2GEU
Subject: Re: [f2fs-dev] [PATCH v2 1/3] f2fs: remove unused codes left by
 cache conversion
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
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, ke.wang@unisoc.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Fri, 11 Dec 2026 10:51:55 +0800 you wrote:
> The cache conversion left three pieces of unused codes:
> 
> - The extern declaration of f2fs_compress_aops was added for the
>   compress cache, but its only user was removed when the compressed
>   inode switched to the cache implementation. No definition exists
>   in the tree and nothing references the declaration.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/3] f2fs: remove unused codes left by cache conversion
    (no matching commit)
  - [f2fs-dev,v2,2/3] f2fs: fix atomic block accounting on write retry
    (no matching commit)
  - [f2fs-dev,v2,3/3] f2fs: simplify f2fs_invalidate_folio()
    https://git.kernel.org/jaegeuk/f2fs/c/b344835713af

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
