Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75982606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VBKfTtYn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gSc40x32;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=W4BIxqI/;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYxWAjww
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GSLZdWHM5ORcTnUW65WOpCiYOjhjXkz9YqQj4Exi/o8=; b=VBKfTtYnAHH2GU
	3NF1I/U7L2LZpbJlbo+LP9T5aKGLVxU51rU3rClvcZvA0580Q7nFVoSxNUoRCWy0L34//utzIDtUg
	ORRAoYKEoTIzhAL0GpMU7x7C6owu3jOzTJkjc/KrTh++qeq2gSYijnvSBAMHM44H6uxv9nbXAk7zm
	ruU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdVt8-000000006EV-0g81;
	Tue, 15 Dec 2026 17:00:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdVt6-000000006EC-3q0V
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vo9Cgwut3pxhg4wKTvxiZOB6uNsNjI0iPsuixxSvJHg=; b=gSc40x322cseDBjtcsK/YqalgC
 znXd24gnn1dmtvCVZvWascQoEo1IgIrpL+JRpMjukAtiL1izLgFYLmTGmcg+NceNHrR8XSxvs+vzv
 JPwx2i1C4ZzbeuCcCJFX3LP7OSPYrW533PMywjach1U7yMVc08qMVL1SslzAWb+hhMe8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vo9Cgwut3pxhg4wKTvxiZOB6uNsNjI0iPsuixxSvJHg=; b=W4BIxqI/SUm4CeN6fXzxBSHIak
 8KWbpZC6c3pjaGaRWjIu9eYArQeyZn2uUeC/x53cD42y19cBSP21qj8S+A8x2NJckLEgUeYFk2Yd4
 Bllw04hK5w+iCNM11Yu3Nw7bJuRSVKxcgM9Cv/GglLh+0qy8Qw1Xe3AlvjkHkTiUvQvU=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdVt5-000000002et-1Oa5
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B6F62625B5;
 Tue, 15 Dec 2026 17:00:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639661F01566;
 Tue, 15 Dec 2026 17:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354021;
 bh=Vo9Cgwut3pxhg4wKTvxiZOB6uNsNjI0iPsuixxSvJHg=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=hYxWAjwwmzG/JXYYN35HRgJRD/BfSU7E9zk3pRL4V/0JkjvngzmwETwvWaJ6toeD5
 cUdBwXu1W+3SgyfMybc/C8XnaCNGrK19BEiJ1I/W2sFGMuYEl66Xqf8Ojm7kwFz+LP
 lX6sQa4H/LdPO+kT1kvf950Be/KbXbaiY1qbJbNHJgnRZLnWFA5amo/RoOViD+MXSJ
 9Jhj1iM2c3FY42YvKvqNuysrj9RpTMu6MFe3enIDLx3Xiz1ePR16+q04pn7tOWGtbF
 oDjURweuax9UYMQIMI3jXaNPDCDbbx8Q698jxb/oR4DlWO8Mws4OV+6FDMihJbRKl/
 GAPpniJxPLCNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 599F0392ED01; Tue, 15 Dec 2026 17:00:21 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179735401989.545658.4840771187827965764.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:19 +0000
References: <20261205081011.64244-1-parkhj062@gmail.com>
In-Reply-To: <20261205081011.64244-1-parkhj062@gmail.com>
To: Hojeong Park <parkhj062@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdVt5-000000002et-1Oa5
Subject: Re: [f2fs-dev] [PATCH] f2fs: doc: fix broken Flash Card Survey link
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
Cc: jaegeuk@kernel.org, corbet@lwn.net, linux-doc@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat,  5 Dec 2026 17:10:11 +0900 you wrote:
> The Flash Card Survey link returns HTTP 404. Replace it with an
> Internet Archive snapshot preserving the original survey content.
> 
> Signed-off-by: Hojeong Park <parkhj062@gmail.com>
> ---
>  Documentation/filesystems/f2fs.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Here is the summary with links:
  - [f2fs-dev] f2fs: doc: fix broken Flash Card Survey link
    https://git.kernel.org/jaegeuk/f2fs/c/1d0e52974715

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
