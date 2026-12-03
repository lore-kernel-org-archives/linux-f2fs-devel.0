Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B857606A33D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ljGql2Vh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hjTZCuNk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q9gODWjQ;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chIoUGjN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KX5Td/H6e+IgH2yPJw7EG+Gj+8fUu6IZnJgHNi6ALcM=; b=ljGql2VhyKwkqnlSDvmZNcW1GW
	TnuPDy3EZPyGh+atgZZ1emwCnkgXrVx3ZB9DBdJP8sV2Ha6lfZbftBGMiQLj9PcJGQM2Am6XYT3SQ
	LxkwRyH34+EyrAvLQSmoSSjgjEaJxCOlp2jommTfYeHkTGul7PgaWephMveWlYDOdp5k=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZG64-000000001Gz-3tJV;
	Thu, 03 Dec 2026 23:20:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xZG63-000000001Gi-1Yd3
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=26ccLaOvh0qmRcQ3SdM2hRXV00dF1EkccAdSvYqqeZA=; b=h
 jTZCuNkQ0MPqIR49e/zp2Xv8TVIa0Jg6GyNVGFhoeFz3Flk6nvAuvLBqNd1ovlrEIU7RZFhRyEwcs
 a/0A6kA12zBEVuD0uyqCJqMWT1ie7UArKmiR7Z6noJFGUJjH9By4Euh3BHN2I9eyfTBTlZnPIA0Or
 e64ArSaj+r/bIAt0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=26ccLaOvh0qmRcQ3SdM2hRXV00dF1EkccAdSvYqqeZA=; b=Q9gODWjQleh34/Hy5QTTSgYnWx
 zTjitV7rzbAkODEfP0EihZjZxotxQXQR3ry/Af/mLOIdUMZ0qKo2XG/jSRa3hjdVowDXLqRD6Xmg5
 rW1bA58/wsQdpHletBiUHG/O5Qcs3mtPWTv1k1yOchxQEFZw5QYE5jq7V3jNpNsxspX4=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZG61-000000007fJ-30w8
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:20:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 12C9F60E80
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu,  3 Dec 2026 23:20:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08D61F000CE
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu,  3 Dec 2026 23:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796340007;
 bh=26ccLaOvh0qmRcQ3SdM2hRXV00dF1EkccAdSvYqqeZA=;
 h=Subject:From:Date:To;
 b=chIoUGjNMxI/vXTTpa9n+edjD92Ja0OYOmi2cvz7LS/KHXU1B9jHFXVN/KW6Ff0/P
 xlSklrz0cUBvgaFmJEmAORr0np+yFmOcceV3AcWw6438pvkBVXBQSpCnht0LwW5a5V
 3pqY3T/Q5UFMl0/F2vAmqmR8jafWN3HvP+dfIrRREM9g6fE8MjIdjmvuMcTGS8gonz
 RZYr4Cf3cGeHut7Zsm06cqaeaJXVpStYaP8ohfobBtcWYNPGfkYl9DW820lElFpXnh
 HGpmJP88MdojCvxy3oOSac+8W3dl86cdiNHsIiVpUohp+DZgbltLldB5vARFaGUYKF
 KKQy1nsSwvZTw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 990CA391B141 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu,  3 Dec 2026 23:20:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179634000615.710291.15160966778829207454.git-patchwork-summary@kernel.org>
Date: Thu, 03 Dec 2026 23:20:06 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZG61-000000007fJ-30w8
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

The following patches were marked "accepted", because they were applied to
jaegeuk/f2fs.git (dev):

Patch: [f2fs-dev,v2] f2fs: don't run out of free sections in the dry run of resize_fs
  Submitter: Daeho Jeong <daeho43@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1228503/
  Lore link: https://lore.kernel.org/r/20261201183649.4162618-1-daeho43@gmail.com

Series: [f2fs-dev,v2,1/7] f2fs: fix to persist i_size extended inside last block for fsync
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1224328/
  Lore link: https://lore.kernel.org/r/20261127105608.537148-8-chao@kernel.org
    Patches: [f2fs-dev,v2,1/7] f2fs: fix to persist i_size extended inside last block for fsync
             [f2fs-dev,v2,2/7] f2fs: fix to return -EIO from f2fs_sync_fs() if cp_error is set
             [f2fs-dev,v2,3/7] f2fs: fix to return -EIO from f2fs_write_checkpoint() once cp_error is set
             [f2fs-dev,v2,5/7] f2fs: fix to truncate meta cache entry in F2FS_IOC_SEC_TRIM_FILE
             [f2fs-dev,v2,7/7] f2fs: cache: fix to initialize f2fs_writeback info at mount time

Patch: [f2fs-dev] f2fs: fix to reject inline_data inode which has blocks
  Submitter: Hengyu Liang <hengyul@cs.unc.edu>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1218856/
  Lore link: https://lore.kernel.org/r/20261122153636.2731348-1-hengyul@cs.unc.edu

Patch: [f2fs-dev] f2fs: write a checkpoint in fsync after the warm node log is moved
  Submitter: Daeho Jeong <daeho43@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1212084/
  Lore link: https://lore.kernel.org/r/20261115213540.2100311-1-daeho43@gmail.com

Patch: [f2fs-dev] f2fs: expose subpage_block feature via sysfs
  Submitter: Daeho Jeong <daeho43@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1229959/
  Lore link: https://lore.kernel.org/r/20261202214535.972456-1-daeho43@gmail.com

Patch: [f2fs-dev] f2fs: avoid underflow in get_available_block_count()
  Submitter: Daeho Jeong <daeho43@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1211110/
  Lore link: https://lore.kernel.org/r/20261114011734.3806377-1-daeho43@gmail.com

Series: [f2fs-dev,v2,1/3] f2fs: fix to account entry_cnt for all write bios
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1224329/
  Lore link: https://lore.kernel.org/r/20261127105640.537608-4-chao@kernel.org
    Patches: [f2fs-dev,v2,1/3] f2fs: fix to account entry_cnt for all write bios
             [f2fs-dev,v2,2/3] f2fs: introduce max_write_bio_{folio, entry}_cnt module parameters
             [f2fs-dev,v2,3/3] f2fs: remove max_atc_write_bio_size

Patch: [f2fs-dev] f2fs: don't BUG_ON an inconsistent node ino in roll-forward recovery
  Submitter: Zhan Xusheng <zhanxusheng1024@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1221731/
  Lore link: https://lore.kernel.org/r/20261125073956.2927907-1-zhanxusheng1024@gmail.com

Patch: [f2fs-dev,v2] f2fs: cover the checkpoint of device aliasing ioctls with gc_lock
  Submitter: Daeho Jeong <daeho43@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1228437/
  Lore link: https://lore.kernel.org/r/20261201171944.3919669-1-daeho43@gmail.com

Patch: [f2fs-dev,v2] f2fs: skip further SIT updates for already invalidated blocks
  Submitter: Seongjae Jeong <jsjlee1020@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1204758/
  Lore link: https://lore.kernel.org/r/20261107061830.30764-1-jsjlee1020@gmail.com


Total patches: 16

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
