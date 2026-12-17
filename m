Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8904606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PmcbpVEH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NP8/pMPi;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JRXxefBn;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUKvRnda
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JJf48tnHMZQ8wEWFgXcBCtNm6EZmlJLk6pMW4sIDq90=; b=PmcbpVEHzqMFU9R0W8M5TQXey5
	y2nAmb4XA7vffK4XWqH4wk5SkzMFe2dXNUFLYo/w3skamG2A/TJIkEQ8lgfSOEm5umiVwHmAKQtZl
	VQIrzJGiXTAvWtXIJxeL1x+Z1GKGeEH5OwCpfs8C8YzNNWB0exdZwr5rJS9x39SM86Qk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe3lG-000000000EE-3XlO;
	Thu, 17 Dec 2026 05:10:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xe3kq-000000000Dq-1p0y
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 05:10:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=3wxcuj1jSDnXI1lzpdCLreQhfalprbbSE3kFSqEITQ0=; b=N
 P8/pMPi0GlQXdySrsDDXnVL0dTqmkkKUUscyQ73Z3ej0pm2EWl3I2b+dNbMaFp1EL804EUx64ML4O
 MydC2tYdFvBIwtZD6Iqd+Fi7VEL4XdfPdjIoFMCg+w98XsmZCh3IAFsNcMwy/GX2qjNqOcC+4KkXf
 IE1FrGo76j3naiNU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3wxcuj1jSDnXI1lzpdCLreQhfalprbbSE3kFSqEITQ0=; b=JRXxefBn5boGDoHTQySo3dcYmi
 7UJvgpT4AZijzRZeP8/LXl67pl+38ScWTK7Os4LYxe8rYJ9kNfkkk8+RA9zdxzkrQyNwLfvk2N9xm
 JvBGS73b+fMJYsTH2OUU9Ry1MHFV9Yyf4F4NSHHQegc8r0z8Q7SfdkaJs98qGqG86v1s=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe3ko-000000004Ne-3yET
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 05:10:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4C9A761B0E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 05:10:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06B241F00936
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 05:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797484205;
 bh=3wxcuj1jSDnXI1lzpdCLreQhfalprbbSE3kFSqEITQ0=;
 h=Subject:From:Date:To;
 b=NUKvRndas7F8mIHZxuI8ZXjduBdQKjGsaN1xNdWPfsg42GBHgQV1ThZKygqizoCoV
 igh2WpBqwMsiHJMDDiMv1SegLDVGruMN/eTPe6SQHV8laKZSdfY/byz36l+17+vKy0
 gn3e4XHOsmMRhpbRNo4yjOWEjBGKkTpD8XeH21FH0HRgS7PHKsJw0SY9HvYSaqq3Rq
 9CqWrCyefjYlIHON4F4/3kAU0kLCzo/1YFAJXolliVRIL02bIDHDpQJW29ei5nki1e
 T33n/i+3p0Ntniy2rSOnJDJ1lyJB3wEwV/jzYC0oOHyFzT4b2Z7pUduGmCXGgWmB+4
 v24CQdvChHdhg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D63DA3808236 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 05:10:04 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179748420347.2130799.3282583992206480528.git-patchwork-summary@kernel.org>
Date: Thu, 17 Dec 2026 05:10:03 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xe3ko-000000004Ne-3yET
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

Patch: [f2fs-dev] f2fs: do not sleep under segmap_lock in get_new_segment()
  Submitter: Sasha Levin <sashal@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1245672/
  Lore link: https://lore.kernel.org/r/20261216155409.898157-1-sashal@kernel.org


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
