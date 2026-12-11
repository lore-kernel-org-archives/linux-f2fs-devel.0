Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF6C606A682
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OnbFZwwO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lWX0Rv82;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Na1QV8Ez;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ3vooyk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OL9d62Yp9Wp/4EJrNyy1YSzcKdQp4YceBNLtEU5QYb8=; b=OnbFZwwOEc8v+e
	K2+f1uPq3NS1ENEMpde3KjtboXBbzwSnkkvSKn6rcbACK+q4t3NTC5Xs4kTuvm7cv1zmVHVB6FX4d
	sBSpAd7J+UWbHEYw/0AqUxa+tU+JmEdQN7EV3rU3dLxbTMYyc6kdCVe4gduRf69NZm27159zGr4gZ
	txU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvf-000000002uc-41q3;
	Fri, 11 Dec 2026 07:20:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuva-000000002tK-0g9J
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7tDELBrESoIxKxRYs+Up7wPhJczw/OrXgtHYYS3CU7U=; b=lWX0Rv82zk9E6NHhZnWVHfqTgf
 TsUmQB9Jv1S1g1sK4eERoanGQAMoSPosk/gTh4epBRgbr7Xyml0J3VTHoqY2x6eOnORaDL7q0HCb4
 3hKarVJKXNpPoDzBgHL01EhSvy9oWz5nI17kQ9KxdMsen/nbvP3UR2aF+jxzWxQLW+P8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7tDELBrESoIxKxRYs+Up7wPhJczw/OrXgtHYYS3CU7U=; b=Na1QV8Ezoy9gQR4nYPM/nU0VKB
 CL40N0jIQVn9g6iHZftAhnpbx7IYfatAH/a7JhGj8rBENn3RoOLK2VV9M/TCtro6YyjhGVvTEbSCA
 oOKGGmZz1o8e/4sx9KI8ehja2P/Mm80UcyjqOLKmwG/yZKafzPV5znycie6zJN4P4iMg=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvY-0000000050Z-3C9F
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 33EB96122C;
 Fri, 11 Dec 2026 07:20:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5DD1F0093B;
 Fri, 11 Dec 2026 07:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973618;
 bh=7tDELBrESoIxKxRYs+Up7wPhJczw/OrXgtHYYS3CU7U=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=SZ3vooykc+ImAzMmxnEAWlt5FQeR7Jd8H9KvOIOw80jwpMdIlzaehNH3jZ3EF5iTc
 7wlhe3Rb/rktKtF1tilSp4CtLclyghp8Lgnm4FdPhtG0J1kKCrtT8lur1pPBjSn+Oa
 WfdkIEnJ+jgE7sRrYKcSCzEmxazpTM1atE2lFRHL4CBVCKxuwEDiFz+wiKsyQSxnoc
 SqiOBCEN5cgQo+xqgL2YV3qyTaGzI1quFHXr7E6hy2eSUHCTEAR7i8KMp0fNAsFBxf
 zU0GoxvlpnpCNa5q74PV5Xpzkp9andNsM++VgbYpA7lG3Cq1KiIFhLItSW+1s5HXg4
 PxjFE2qvbB1MA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3B8E380044D; Fri, 11 Dec 2026 07:20:18 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697361739.4142832.11282927282963617259.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:17 +0000
References: <179621422451.2666571.12437649974941883500@skku.edu>
In-Reply-To: <179621422451.2666571.12437649974941883500@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuvY-0000000050Z-3C9F
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject a user area smaller than one
 segment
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
Cc: jaegeuk@kernel.org, yuchao0@huawei.com, linux-kernel@vger.kernel.org,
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

On Fri,  4 Dec 2026 01:49:38 +0900 you wrote:
> Checkpoint validation accepts any nonzero user_block_count. The debugfs
> status code converts this count to whole segments and uses the result as a
> divisor, so a crafted checkpoint with fewer than one segment causes a
> divide by zero.
> 
> Require the user area to contain at least one complete segment before the
> checkpoint is accepted.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reject a user area smaller than one segment
    https://git.kernel.org/jaegeuk/f2fs/c/da0ebebe2b70

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
