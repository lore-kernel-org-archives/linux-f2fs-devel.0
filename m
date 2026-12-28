Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71341606A6BA
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hedBjNyR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Kfu3l82l;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=frQZJqZp;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcPLVYnc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive
	:List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:References:In-Reply-To:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=CukkJI9WMsoNDuow/Xs/xQVqWvm6knnNRXDRoTYxWNw=; b=hedBjNyRn9yVUAnrTcI2S+NLgv
	NhFC8oyq0UXCkyz1UTcNWeyHvmhFjALikhrCmPV7oaG08o+jjYqsI+N+qsEbMbuCBULznfLbtGjbO
	OLH0pxf6MV0mEwtvgEA0xyF4seIj64tNpb1tm6dJLRrpFATuuTItYPemjTWG77k53J88=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiGSS-00000000683-0s4k;
	Mon, 28 Dec 2026 19:32:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <pr-tracker-bot@kernel.org>)
 id 1xiGSQ-0000000067x-0UNJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 19:32:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:Date:Message-Id:References:In-Reply-To:From:
 Subject:Sender:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KmFHS0h+hTaxvWMWsBQCgfIV9GLu8ywwQaWjTAl4zLg=; b=Kfu3l82lEAVw43q0iu/R3i53vz
 JrURFbsD/M8zzhGbpFOUqNjcMzlhavxhjHq0zVo0M3DJs2fYmbkPKGE9J2S4SjqY6Y5ExZm8z7yai
 9Ease2LJW1+vYYnAVwvp8o5RAkyFvo3iGJ7qxX2+C8Q0X/Ca4pV8ib8c3rhTFBsSdW5g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:Date:Message-Id:References:In-Reply-To:From:Subject:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KmFHS0h+hTaxvWMWsBQCgfIV9GLu8ywwQaWjTAl4zLg=; b=frQZJqZpNC4yia6oQB0pyVIo0H
 6gUSeVp5mcQgMzq6QPBM3cD1qyK6ivG6tA2+d+nMLoXdjSzmvV7k+RrYQwwGufY1HkuqeeMGhg0jo
 c8A49QH7FdUFwMXc4P5U0YyKWpBn7hN3fsPu52px9o2xafbUFmOHnov8I5Tvy851poaU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiGSO-000000002JK-26jn
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 19:32:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 25D6B444FC;
 Mon, 28 Dec 2026 19:32:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C86D1F008B5;
 Mon, 28 Dec 2026 19:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798486347;
 bh=KmFHS0h+hTaxvWMWsBQCgfIV9GLu8ywwQaWjTAl4zLg=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=XcPLVYncwo5kyFgXUPNZcgB6o71vVgDODMdaF7KdNIoJNfhRoFwPGVE4eNOnUsq0c
 489rwI5z2vxB/hXQv7hV4Wv/UkHUinjvUIgmsif/qOyQMX0x2R0eSs7sCrlsHEtFLs
 SpJD4hCvlK7OiAAje7QCMQ6GwQAqUaC3dFsU2t/sn7pmjzFQTDr1m18B/a1hT5kbaY
 5wpZGldFg8bG6zAp7Sp2qeiguRSsoJKRo8bpcvyxUgbIPd46CXp9zjjWIY66dP7bnt
 tQA+0ZgrT50ZNL106SPbM/EtfuqDydO9JbtX6XhcAb7fly4IVFIoBpEPvjnykM/WbW
 /jrPtuwWxE3OA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 F3D943931060; Mon, 28 Dec 2026 19:32:26 +0000 (UTC)
In-Reply-To: <azAbL-7gBnrs0lfp@google.com>
References: <azAbL-7gBnrs0lfp@google.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azAbL-7gBnrs0lfp@google.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs.git
 tags/f2fs-for-7.5-rc1
X-PR-Tracked-Commit-Id: 7b9e3243d8c3b553e14c283d111f274308f8975a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 29cdc8230e135a3389a081d86a1a38c7af37b028
Message-Id: <179848634567.1943044.15647637042083787407.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:25 +0000
To: Jaegeuk Kim <jaegeuk@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiGSO-000000002JK-26jn
Subject: Re: [f2fs-dev] [GIT PULL] f2fs for 7.5-rc1
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: pr-tracker-bot--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: pr-tracker-bot@kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux F2FS Dev Mailing List <linux-f2fs-devel@lists.sourceforge.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pull request you sent on Sat, 26 Dec 2026 19:53:19 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs.git tags/f2fs-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/29cdc8230e135a3389a081d86a1a38c7af37b028

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
