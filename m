Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E803606A33B
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nJPG9OWS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ulg48dew;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LoB1PvlK;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTpStAEP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HzpegCdH7Z/TpO3xEoao6bUBOqAAhMUlktRJpHn2iiY=; b=nJPG9OWSs7/1/6
	WUsTxFSilCXy+8BNVSwckZ9pnvszuNE9DlB4J0HTESd46yRMn9V1ERUQJ+g9Gncxis89MC5XFEdCb
	DiHpK/Hq3Vf5AN4mnwIL6zrVnP8MA5WSnExO+a7OqEAsN+zH05nz/jTs++2DmtPriGGgIAdj1naB2
	02Q=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvi-000000007CO-3GEa;
	Fri, 11 Dec 2026 07:20:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvh-000000007C7-0iB0
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eYdqzu+CXnxS71zpLpkWIUPz9WJAQUlTVtGh2Ub6zgk=; b=Ulg48dewx/nF3I042Cp7DT18AR
 CosGlD40OItLN3wINsCMXNG9RvKqk6Pv79J2pYRXT39WxKNVYtvRhbm7Mfu24w7Jr87+qMDHYBvK/
 3DbbUzTojShw64AE52bE7AWRmtsZU+dHMIdt2+NBX9Ol+7IqwUCAuprio1qGEjHAdzVY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eYdqzu+CXnxS71zpLpkWIUPz9WJAQUlTVtGh2Ub6zgk=; b=LoB1PvlKJllzfWEruDFEv7WhN8
 ULilgJYUgUNy5FD9gloWwQRs9EyO6f1Utct1+xXkOs/yvnfGyWCEwE/Sq1vySAKiN6+k1g/9yJxlB
 5A2q14Pm2Fxm5uD4vu4WjVctxI4TcOiupItGhiwcOA9WllP6HHVpa2aPZ9jzknIyuW4k=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvf-0000000050u-3PZU
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81F69446B7;
 Fri, 11 Dec 2026 07:20:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665581F00AD8;
 Fri, 11 Dec 2026 07:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973626;
 bh=eYdqzu+CXnxS71zpLpkWIUPz9WJAQUlTVtGh2Ub6zgk=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=eTpStAEPmvcgQEOTSevRZdv+geZHIiG1OPDCpd1k2RRzAnzml9zMenXmWsL+JA2g1
 K/l7c4/XNTahdw18ndoPY/6hYyqV7WHw6UOdsDQ0nZ1h9w8pUHLjuODshlqK04kT9Y
 MyZp7ao4gj6jOPBRkofqzLUpa5vh7yR7iHLlLsJpT89LkHPtSUl7v/KwhQSaZOiFm+
 dby5CNziDl25vzyae7NdV6/e2yQrGGn0ZRlBX+3TWl/ygTesT/UDL74Jg4nxMTA5Zc
 07fZEXoyKxPrOE3++6mNU/eTo0BjlXQGYOn1yrmGe4weQ8A3OpSdu3y/e3M6q25fNR
 RIk1Y3qgsFkCw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 5998E380044D; Fri, 11 Dec 2026 07:20:26 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697362489.4142832.17564059487771610465.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:24 +0000
References: <20261119130814.79404-1-dennylin0707@gmail.com>
In-Reply-To: <20261119130814.79404-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbuvf-0000000050u-3PZU
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in secure trim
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
 linux-kernel@vger.kernel.org, daehojeong@google.com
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

On Thu, 19 Nov 2026 13:08:14 +0000 you wrote:
> F2FS_IOC_SEC_TRIM_FILE only checks that the file is open for writing. It
> does not look at the inode flags, so it discards or zeroes the blocks of
> the file even if the file is append-only or immutable.
> 
> An append-only file can be opened for writing with O_APPEND, so a user
> with write permission on such a file can erase the data that is already
> there, which ftruncate() and fallocate() do not allow. For an immutable
> file the same works through a file descriptor that was opened for
> writing before the flag was set, although f2fs_write_checks() refuses
> writes through it.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reject immutable and append-only files in secure trim
    https://git.kernel.org/jaegeuk/f2fs/c/10cc3bfcbdc7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
