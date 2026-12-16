Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89704606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ag8agY2Z;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZWw+OZVR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=A+lAtjgX;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuC3UOVz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hORHSKsAz8IZ7as6FvP07bEGfLcytNbFwukvnDkMj6o=; b=ag8agY2ZiUn/E1Fw2EE/g300G8
	ubEK3tJbn13A/fEA1PaXSsE3K4FCw/Yem6jNlZVMFt95G0ZndfhejAV9DRy2TDzop1vdlvsT88qnM
	TgS7mJQgZ+Jd10GILIeqIr0/d99mp13WvrPSoUYeQKGmxyW0JX6Hb5hLza0rMkN+jDak=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdh7b-0000000068G-2w3p;
	Wed, 16 Dec 2026 05:00:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdh7a-0000000068A-3SrZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:00:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=oioOukgxf6DyAc/7eewKT1t/sfc9qHQwLUtCqfKBVgE=; b=Z
 Ww+OZVRkyjFrk1R+Tjol6rIDVo9AYyekS6c7u/PDLqQTDepGUGwurK3VaYgBy8TpVXoeMTYoO+joQ
 +u/VwX/Z83baMnWTGXUzdytgxTp+qyFpG0aonH5MfqPHISvxzNtp5dS7bHzkMPHBX2SNll0Dpxgzo
 Zu5MTuy/NG6DASu4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oioOukgxf6DyAc/7eewKT1t/sfc9qHQwLUtCqfKBVgE=; b=A+lAtjgXcQfPfxyJiFkWcw1nfq
 NVvnN5feUnNnn+aacw+xNTWNxeOywt7+aVaLtRZu12tUMUi7X26EuKD1PefmIwnH1N7Wjl+oyhFq5
 zPunjyW/HRq2CQ2zG/Fxk7Znhq3n0TcnQsFuvnRSwVFg/Pts+HnGw0MthBK5X86uQgD8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdh7a-00000000104-0Z0Y
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:00:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C921243587
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 05:00:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B036D1F01565
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 05:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797397204;
 bh=oioOukgxf6DyAc/7eewKT1t/sfc9qHQwLUtCqfKBVgE=;
 h=Subject:From:Date:To;
 b=UuC3UOVzMFtHv/V7rfbHbpeXEm3rAU5b0iVJTtA5U4DOPQiAb08ACBpnC7xtce7ai
 pAxEehPWGXD3pu5G2N3ICu8L8gOat6DJnkC0I/6VPnLHvJp6DZ/s1MKk2LpNit8YmW
 PbAFJOKfel6t9mWxvaJmROW10g8xCvNMPEwVeyVmbMPEqCL3sN8yScjCx/y+x8fczO
 MDbbyiPwMgjfzpJUaf99MXCabEuXCX2HI7v76OLXNCxhHnnNZVq6+hKBPiF7lFiz4E
 NzzY8f7NROeShFputXXWaspPidCqOllCtcQuMkRT2kouQDh4Gd02Nbvv9g34JA/TUz
 S0CZAY9I8akxw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 98F30392ED48 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 05:00:04 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179739720339.867303.3379088428206804602.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 05:00:03 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdh7a-00000000104-0Z0Y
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

The following patches were marked "accepted", because they were applied to
jaegeuk/f2fs.git (dev):

Patch: [f2fs-dev] f2fs: detach remaining IPU bio on error in f2fs_inplace_write_data()
  Submitter: Seongjae Jeong <jsjlee1020@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1183743/
  Lore link: https://lore.kernel.org/r/20261012095130.17231-1-jsjlee1020@gmail.com

Patch: [f2fs-dev] f2fs: fix to check curseg w/ sentry_lock in do_garbage_collect()
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1243880/
  Lore link: https://lore.kernel.org/r/20261215074704.252194-1-chao@kernel.org

Patch: [f2fs-dev,v2] f2fs: cache: use refcount_t for f2fs_cached_block.refcount
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1244861/
  Lore link: https://lore.kernel.org/r/20261216025121.2720621-2-chao@kernel.org


Total patches: 3

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
