Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF89606A33E
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DSOh1mgV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dXbHGlaC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dl1xgMcb;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcuLZU7y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cfU2j51c+GDftQsWt1HgqCKFAXdrUYIh0vpjCI2aEVw=; b=DSOh1mgVo6H/eBZw+NBQE1ynJk
	BOmlVQBBbEJmoSFRROdKP1w0iNMxj3DPliWiH5RsQJvQ/18KBP4XyZKjuV/yDIedXCSWA7gDNzKO/
	+LeHxhoHs9x72Ew+dkDahFNEcvoB3RgTQaQH+uJuPFv0p2N4tnw/dYVUx/OkJWTV4meQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdVt0-000000006DD-4BBq;
	Tue, 15 Dec 2026 17:00:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdVsz-000000006D2-3Dzb
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=VDl8d+l232uHtzMAPJD/FKYjgDsqgExYz+mwyt4pbFY=; b=d
 XbHGlaCfTakTSBm7xCcCm8FN3UJ30Zg4+V9eFER1d4WX6FDk4T1J6cgKDhO1RZSOsFoY2Xnv0JhlW
 32teLbffbBbwfie048XLh7joLPM3krWT1xmoP+BTIkyeIsQjCwQSbjbFZ6KbNQeJdP+Wd4OwEVnzt
 DDC6MWuCE8uHx3I4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VDl8d+l232uHtzMAPJD/FKYjgDsqgExYz+mwyt4pbFY=; b=dl1xgMcb+aOpo2Z0ByDfr6hvPl
 93RJq/7n9AR+kXVZuqmzn+IxJM9oqeZHapmYIBc5E1Qnp0to9pY7qgCnI7k6RhiV0NtAQ+RE/bfv3
 3DFtt8w5XVGVx+kuUrdSpxqd6Z1KC7FOpvAEhvoPUOlWhXUPwrBI4NjSsUdDYZOIoEbk=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdVsy-000000002eB-3gjo
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 814434131F
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 17:00:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FA51F00936
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 17:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354015;
 bh=VDl8d+l232uHtzMAPJD/FKYjgDsqgExYz+mwyt4pbFY=;
 h=Subject:From:Date:To;
 b=ZcuLZU7yQystUD1dZ9vK8RIc9xmBWoZvKeeGSLinHhxZOoP+RRI8hYul6y3EhhZ7+
 0AhMC7BU1waYzMyFUZSO49f6rkvkxiz3nNLXnMh6FDYts+QhmM++sQttyeWhsyIO6s
 1gQGIGWNYX441R9hjA4SFFVN/qkHx7lCGfvNt5DH1Ydf8zTEkHw3Q2RIw6wOInN8ht
 h6gX/5uxxo1/OBv6rOw/PRgkOGKAZRjnp4Ft4PQa000bYJP8x9GKfI8UYl5B8p8k0N
 Xdj5dvNXYdKGjBcZbEKBa1sU7HjQDO0CQa5keJhBhOWAjOINJ+zdcQfnmh5S6bReXZ
 7kaIbhuhiyM1A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59B4D392ED01 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 17:00:15 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179735401391.545658.8642403595101750290.git-patchwork-summary@kernel.org>
Date: Tue, 15 Dec 2026 17:00:13 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdVsy-000000002eB-3gjo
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

The following patches were marked "accepted", because they were applied to
jaegeuk/f2fs.git (dev):

Patch: [f2fs-dev] f2fs: fix multi-device resize div-by-zero
  Submitter: Daniel Zheng <zhengdaniel@google.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1243565/
  Lore link: https://lore.kernel.org/r/20261214230238.4139665-1-zhengdaniel@google.com

Patch: [f2fs-dev] f2fs: do not discard valid segments with discard_unit=section
  Submitter: Keoseong Park <keosung.park@samsung.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1183648/
  Lore link: https://lore.kernel.org/r/20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1

Series: [f2fs-dev,1/2] f2fs: fix swapped arguments in __get_secs_required()
  Submitter: Jaegeuk Kim <jaegeuk@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1243752/
  Lore link: https://lore.kernel.org/r/20261215041936.1504826-1-jaegeuk@kernel.org
    Patches: [f2fs-dev,1/2] f2fs: fix swapped arguments in __get_secs_required()

Patch: [f2fs-dev] f2fs: doc: fix broken Flash Card Survey link
  Submitter: Hojeong Park <parkhj062@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1232746/
  Lore link: https://lore.kernel.org/r/20261205081011.64244-1-parkhj062@gmail.com

Patch: [f2fs-dev,v2] f2fs: fold casefolded names of F2FS_NAME_LEN bytes or more
  Submitter: Zhan Xusheng <zhanxusheng1024@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1213485/
  Lore link: https://lore.kernel.org/r/20261117063959.2925223-1-zhanxusheng1024@gmail.com

Patch: [f2fs-dev] f2fs: don't WARN on a dentry of a missing inode in roll-forward recovery
  Submitter: Zhan Xusheng <zhanxusheng1024@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1236438/
  Lore link: https://lore.kernel.org/r/20261209020959.752505-1-zhanxusheng1024@gmail.com


Total patches: 6

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
