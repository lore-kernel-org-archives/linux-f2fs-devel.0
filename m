Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618C0606A33E
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eXriw0Xw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EscGXaf3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iDG5ZXl/;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPjpVka1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GSzo9pK9sBDL3Jg6pIM0w3OXdfYvbz3wSWaStrhqmdI=; b=eXriw0XwFDk0+j
	Ygoi6FvmsLhEcPDKBvuegMF5BO2e54rp2SphZDfWPZ6GFLqYdn5QitlWDgrw47YiEtvo4p/ValeCO
	F57TNTsWVnsfej5m4GNl1IZgalgVcwMFL5cs8azr27JUjaJ7sCD+WnnUV99YcbVaRh3TYVdgB9bdy
	E4Q=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvh-000000007Do-0Vg0;
	Fri, 11 Dec 2026 07:20:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvf-000000007Dc-3xV0
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=w68SCLsGGATTfW/qxj7eYhtHa88C7+Hf9cqJZiobUes=; b=EscGXaf3jrlGlhDaSvdvTN1QkQ
 IXmPaWhyooTFU+JBAHcD5C4A0FAFxUJ4sPgMeIcLluFEqzw3BvvfDwQ7apJh1XvYVSfx8qgfDyAHB
 07HVhO30g58O7C6X9NXa1OsI6tkwRT+LYDIm5w/nI5LQ99aoOWCc1EVbg7oPfBPznmzg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=w68SCLsGGATTfW/qxj7eYhtHa88C7+Hf9cqJZiobUes=; b=iDG5ZXl/t+Fcstc8z/ITxjgxPf
 UBxWQKAiwKq2/XlepM9eiZrUpIxlxhg4su9kqpf/UqrmeH4Ls7DWKMpQ67aXcCQyiXh4FMI1EeK+8
 6i3HZttFzZ+Uekkjd1E+7hTY0CAOl9M8/LjNX/y0cYN+YU9I5Bxlze0vKkUp4NkY7irs=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvb-000000003WE-3CDa
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3673460E43;
 Fri, 11 Dec 2026 07:20:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4C41F0093B;
 Fri, 11 Dec 2026 07:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973621;
 bh=w68SCLsGGATTfW/qxj7eYhtHa88C7+Hf9cqJZiobUes=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=KPjpVka1AsuB+q0i/wif8FHGzXYXkH1EK8OQL2VBluS1rIvdSZ7gV1erhfiQMTNPA
 aisiuV0gfUQSZYIteeqS5rMMOWHVSf6TGb/J1pcq28Ry4wWA3Fk5vZxxX9iN4IrpZ0
 mJhgxdZ7mu3c0DEhpxw+7UruaQvPXGc/8ee7inhJxXnmLPAZZCJ122IhX+DUWur4cQ
 5a6StQIGMk0AIQBSQ2haIK1gm5PdHXEKCIVgNKDlPPg9Hu4yBOl4TMbkpyaPrGGFsh
 Wl9597ueX08hbtmYjouTb5v83Qmk/Pad08WqeTsWbQg8APdQrzJhxrcioB2j8U4OYs
 OK0JpiXQSoF+A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3BF0380044D; Fri, 11 Dec 2026 07:20:21 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697362039.4142832.1670734099256607503.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:20 +0000
References: <20261117070016.3457670-1-huangzheng9869@gmail.com>
In-Reply-To: <20261117070016.3457670-1-huangzheng9869@gmail.com>
To: huang zheng <huangzheng9869@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuvb-000000003WE-3CDa
Subject: Re: [f2fs-dev] [PATCH v3] f2fs: add checkpoint step timing
 statistics to debugfs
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
Cc: jaegeuk@kernel.org, huangzheng1@xiaomi.com, linux-kernel@vger.kernel.org,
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

On Tue, 17 Nov 2026 15:00:16 +0800 you wrote:
> From: Huang Zheng <huangzheng9869@gmail.com>
> 
> This patch adds detailed timing statistics for each checkpoint step
> to the debugfs stat_show interface. It displays the time taken by
> each phase of the checkpoint process, including:
> 
> - lock acquisition
> - block operations
> - flushing data/node/meta pages
> - flushing NAT/SIT
> - syncing metadata
> - waiting for dirty meta/checkpoint data
> - device flushing
> - waiting for last checkpoint
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v3] f2fs: add checkpoint step timing statistics to debugfs
    https://git.kernel.org/jaegeuk/f2fs/c/b5ad8681f42c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
