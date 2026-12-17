Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CC0606A33B
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ILzHkP5+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OMRiOw7g;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Px8UTjv7;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5CfYoQW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JUm4KGKsxUW0WH390pu5POQiUGCHuS8xD52g1ZdvVLw=; b=ILzHkP5+1lNOkizz8dmqWyglUN
	M28kfHigXH+BHODUoS4HkkWpLYyysFE4r/AoKvGnzDn6WSHZWs+1Mf13PHJ6zna15zhMC9lzUaD2Z
	7cduNRXy02yqbTVmcqA9xHeixhJ3K9IBc4hWSdJA7qiNjOiZOJbOr/yBVYfAaDvcpPqQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xeF9M-0000000054p-2IBW;
	Thu, 17 Dec 2026 17:20:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xeF9L-0000000054j-0Ybc
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 17:20:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=X0pCnBVgz3X8L5fXS1K9rzx9RoIx0GS5Miq9AEYSL0k=; b=O
 MRiOw7gnG4sbrlezDd8cAg2SNbcRpGLX82/G5EoIKSTzpy2wtR4z7/LeTti8iSVflGwXiCXzhdnlF
 yWGKiRsea2dyzIF/mXQoSo+W8huGP6eRSwLWmryhE2D6APCsBBXr8zz2Bd4jZHPs9ujpkaFXJv/ZW
 46X++gHZOtzQhTAI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=X0pCnBVgz3X8L5fXS1K9rzx9RoIx0GS5Miq9AEYSL0k=; b=Px8UTjv7c29kyn6lmOHkFsKIJg
 wMq+700cTgi5sGha9hDVVBxunAn7QUpw0l6+rS2HQ0p1JFzpGXAyQ3JzRZCNi4n8fSAuIVA0IXVgt
 CiLTq4jD+j5ZOs1kaGIUTLpUURo+BbG9nZl9x1aHuA9/xYvDsokBrivvvlsk25EwKPHc=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeF9I-000000006Pw-14Ji
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 17:20:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E15C6445F2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 17:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C62CC1F000D9
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 17:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797528006;
 bh=X0pCnBVgz3X8L5fXS1K9rzx9RoIx0GS5Miq9AEYSL0k=;
 h=Subject:From:Date:To;
 b=H5CfYoQWVLtWWPW+vvYBKTHWLk0Zj9I0pmdUfgzMF8sk0XJpfrJmOpM6/5jUp08/e
 9Y1hURBGnsbKhJ5r8M8nqLTZLiJHtmnor0/lps3knZASoSLYy01tnAaRTQO06ss3tM
 fvS3+N2EOB+Fa7+Dv7vSjXKY4B8Z0QPnPfx8fLywnforopYXpyDX+I4wprIt4TXqa2
 uN9Z2/7hjhtlo0/k/FQmWbGQk7wx+dYWE8ywOQlHGPq9YgJoW+H5pZ/SwJJkahe/hI
 IMHl2EY3y2eIiCrfdEwoLg9ROc7plvJPpD7nFbT7OoIm1bzg+RB7UPOJTsBW+tI5f0
 S7bTdkOejLsxQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 AF094380823D for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 17:20:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179752800516.574744.8218577494018603952.git-patchwork-summary@kernel.org>
Date: Thu, 17 Dec 2026 17:20:05 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xeF9I-000000006Pw-14Ji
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

Patch: [f2fs-dev] f2fs: fix LFS remount failure with ipu_policy=NOCACHE
  Submitter: Zhiguo Niu <zhiguo.niu@unisoc.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1244978/
  Lore link: https://lore.kernel.org/r/20261216054627.153037-1-zhiguo.niu@unisoc.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
