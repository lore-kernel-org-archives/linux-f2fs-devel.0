Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2A7606A330
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YS7H9rFj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mm9K1sqv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c4UOz0Jd;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUnqGeqp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rbQszR7jWToUguw6ja2ZtSYnFOvEANfueXc4hbik7Kk=; b=YS7H9rFj8/BUErXPeQLP0wDmSR
	LbdCS3WMqfQZLFzKeCrkDh2vwyoDVD5aBxfTsZakLmo89R84xW7nvAvxtw+d2/TWHASisV7cW4Gkw
	MApw6sdK5RiYDldrMnqv5+lYCEnViCL/60dlXSuSklBgpaWQUV1+drc34jtEeyL09bQI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcUCT-000000001AG-3FCm;
	Sat, 12 Dec 2026 21:00:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xcUCR-000000001A7-1Uup
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:00:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=g97W0MliJGzmdfjaSKhWoGLFGzOW3B6o6tk/8C82Fxk=; b=m
 m9K1sqvX4ozizd2Ok1oLW3lI016FsjThWiKWjUu0VtMGUWGYuz6EHuc5Mr/0cqCrcZN25NleUDgJQ
 OCNRdxbOUq7ThGICfME6jwF8NnP7m1Wz3LM7O3cu7PwdnzTvetCseocDAVsGLKHbyG6r1OctWwYQT
 FEt0B1jZGHyYbbKE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g97W0MliJGzmdfjaSKhWoGLFGzOW3B6o6tk/8C82Fxk=; b=c4UOz0JdyQkX7bm0GKMTIODUZQ
 8QBcloptV3DsQbYgiyI8jD82VQfc4XiAi/Iml+bpmNchJCKfPsXQHocosSOYGydnN3u3fTmkG4UDT
 4XyaMjoecitRq6LsPJoF4hXmjD1ul/wHhfJnYRmf7Z+rFlFhHexQOaHdbYZmh0C7BBEQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUCQ-000000001DR-2mew
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:00:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 043E060CD6
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:00:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEDFE1F01562
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109204;
 bh=g97W0MliJGzmdfjaSKhWoGLFGzOW3B6o6tk/8C82Fxk=;
 h=Subject:From:Date:To;
 b=fUnqGeqpr2KQZl7X5+Erqq3Zi4fjYtXB7+kvdeF20BQ++4upY9ovKwlFZrbm0EdbL
 oELRWNWgshWu+yg1SL631fxKhr4y+mYvgBEFD/zKuxVwDHu8r9frVwigkq4bYl8SNC
 qIg8JzPUIeiRFKxJ4/Asqp7Ev+n7OPBWtVSNGsLuofbdAXhOu2U8B8RO1WczTveDsu
 dTxawunZjeEpw9flTHVRD8To9Mt/E4TN+xwjEVPJbtiesA5TtmGJOP1KtsSoc9wQGu
 CIXWpzmn6vvoOdl/kx0jtYVVqkoxXHgcSjCSVG5u6uXInIRddHnE5t0a20kXsWvV9W
 XJb9z5uH7Dksg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 96E753808236 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:00:04 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179710920315.1484378.2227007888997430077.git-patchwork-summary@kernel.org>
Date: Sat, 12 Dec 2026 21:00:03 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcUCQ-000000001DR-2mew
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

The following patches were marked "accepted", because they were applied to
jaegeuk/f2fs.git (dev):

Patch: [f2fs-dev] f2fs: fix to add missing trace_f2fs_writepage()
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1241008/
  Lore link: https://lore.kernel.org/r/20261212102255.1236734-1-chao@kernel.org


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
