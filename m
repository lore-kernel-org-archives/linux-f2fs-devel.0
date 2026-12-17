Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC6B606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QqKrEYvq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XcYeaWOh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bTxB9WO0;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXzl/buk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RIZrIQkSILaV7gQkRRDSNR5oUjKMSXG711yOCX3PjP4=; b=QqKrEYvqM74wOoFGEXpdmGPT9a
	JyMqMbVIAznkOeGHqfmoa2adxj80Jg37t7rLIjYkrmZ2HNcYlkdq5WI/qMLUIzTiYa7ZTRcMJFgcH
	j1mmkjGQ0ghHtz/oaPcENl/sbOhYFvpmafO1YuI2wW+jQJ1t/8S5VaxukwoG1510K2pc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xeKvR-000000003aB-31Yn;
	Thu, 17 Dec 2026 23:30:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xeKvQ-000000003a5-23sU
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 23:30:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=9KQxuWjHsATp6gq5USlwj85Pf+o0xJ0m8KWyLNOTqfc=; b=X
 cYeaWOhPP3puL6Ti3dWT1X9gjt0ZopxnsPvaPZqu9j0+qPbMJyTTD48jiUp2JsOUMe3EVQ/m7rYiK
 oAAfxCT0ZRbtvAuKSvsIY5+B1CY93An8MhsooSgWUuIoCMDo2pg/SgET0qvrBcqkLlIfII5LrtYGW
 PbqwYet4Cw1CSc2Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9KQxuWjHsATp6gq5USlwj85Pf+o0xJ0m8KWyLNOTqfc=; b=bTxB9WO0wP4zI+H50aQMwpoKNF
 y9mGu7ZSHme0IsDInGk8FG0legraXDYSIWmUltmjyZ13+m39xEaBqJb32O7fav9CuChXU0LRePWwV
 6rJwOtpG9glig/rMLgKtb3WieHaRHC1wP8OyzR9fDMUC+b8zexepy2z3J93YtvE4Apy0=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeKvO-000000006nm-36MF
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 23:30:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1FBC560E9E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 23:30:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7B51F000D9
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 23:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797550208;
 bh=9KQxuWjHsATp6gq5USlwj85Pf+o0xJ0m8KWyLNOTqfc=;
 h=Subject:From:Date:To;
 b=TXzl/buk9/FbCOH53UGhCuifx6RIJHEV5FbVJWzsxLwE9osM3yuy2PlmPPzHOZ9dW
 cU7++QWp+KMcjwmwd7KaPA/q4k3vJXplJTMvBOL7XR8VwIiFZOn8x+Td6QOHYKAPQk
 UdWMKeYe6Zfih1ssmp+4mnixhwdlTjAAn7NyxdmWswJ5/XL/FM3E/jPwyHixfktt3d
 YFBuFWTIP0fGr+k1KRltJDw9PxMh+SYjB/U3v8gL/xlvboOAa+xiENn9Za65uVrW/4
 D5n/Hzmv1QfsQzIAqEhlna1JLiy3LonYMevITmSFYOG9HEKmyRQCsMnUze33NkuoMp
 SfDHfl01mttRA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 ADABF380823D for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 23:30:08 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179755020731.775786.6634919403568850105.git-patchwork-summary@kernel.org>
Date: Thu, 17 Dec 2026 23:30:07 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeKvO-000000006nm-36MF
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

The following patches were marked "accepted", because they were applied to
jaegeuk/f2fs.git (dev):

Patch: [f2fs-dev] mailmap: update entry for Chao Yu
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1246592/
  Lore link: https://lore.kernel.org/r/20261217112427.3621260-2-chao@kernel.org

Patch: [f2fs-dev] f2fs: drop data area in folio.private layout
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1246591/
  Lore link: https://lore.kernel.org/r/20261217112410.3621073-2-chao@kernel.org


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
