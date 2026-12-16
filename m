Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC33606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VRtmPij5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dW9Rwgue;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lQlI4lkW;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afa346j6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1ku0BzTiIts6FF5q0Y/2Vg057mTMmQ6PzZ+W3C48JnI=; b=VRtmPij5NVSro2
	2NYWYQPpnas1RTBlllDw1eNK+KfB8blLn7E7ID0m3ztE9JBsW1DbJu9HC2Krxzp5cbPpySkescjwR
	zzw0rJ6h7IhDJKa9sS7dQvZ/e/wmyVAir9MtF6e/nx8Uf+unbjgv38vAmECHXLa5xpFtT69wOUbNa
	Mjc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdh7i-000000006D9-1Vac;
	Wed, 16 Dec 2026 05:00:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdh7g-000000006Cp-13Lv
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:00:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L9PsfhfUwT9H9nrGestmbE2e1dNgjsb/e2tNfWV94Q4=; b=dW9Rwgue5BvPTG2RVO5CJNPa5g
 SMzyt+47Gk9YGRZC93qFvYpL4RVgunow4nXvBAR7UawTYYXqU0P5zDjjWirdC9iWTNMeZAIdvcWjP
 iancsRrSW1/FWJ73WOhGrG9CHiA61v3bG0jiqnIMFtfmi1kL3YqtAmsheNgvc01v4p3k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L9PsfhfUwT9H9nrGestmbE2e1dNgjsb/e2tNfWV94Q4=; b=lQlI4lkW/8RzVCIkrMvuLjXvTp
 hw+8FaXDiLXguvvB665/2Q9gGDgtHHCXr7sUI9QYdK43p9+69QPMpeEcR42DRqlSRhVHYyLfrmk1i
 201xoGaAQg2PiKB/js5dDW/FkuUfZ762unqDKNkaIGtsrIyERvJLYDn8LjqXo/H0QSc8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdh7d-000000000Aj-0KPp
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 05:00:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BD7C2412F1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 05:00:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C291F00936;
 Wed, 16 Dec 2026 05:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797397207;
 bh=L9PsfhfUwT9H9nrGestmbE2e1dNgjsb/e2tNfWV94Q4=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=afa346j6sZ2V44Q8NljGphug5gee5b13P4WkqXOUorCZ9ssyCf6CKF1FjJqUfarCP
 RY2Q4+aJweCviFbjzzlP2t063JYtKFAZJpoXgGhKTlD7aWYrt7LSDNMNGj/iLxIes/
 Pd17VZAbk4VwIh1pzBu2D8zhXeygCL8n2hIRGEm6TPTw7FIh4kqqyArJKPWFaH68VT
 6EoS6PlYf0fcxnabA4ENtLzpxo29A5ySphBVJ3Aqaj+kFJw4TnITCJ8hDlZOijcly8
 2BSO8dKQmp1G2Z+jUPJcch15wAUB8g4JZmkFndZvkoM34mug2DKFX6URaVMeQK+RDI
 n/tedEeJmJ56g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 96957392ED48; Wed, 16 Dec 2026 05:00:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179739720614.867303.8959920076834945237.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 05:00:06 +0000
References: <20261215074704.252194-1-chao@kernel.org>
In-Reply-To: <20261215074704.252194-1-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdh7d-000000000Aj-0KPp
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to check curseg w/ sentry_lock in
 do_garbage_collect()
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
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue, 15 Dec 2026 15:47:04 +0800 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> BG GC hit the f2fs_bug_on() in do_garbage_collect() during a
> consistency test w/ atomic write workload and fault injection:
> 
>  F2FS-fs (vdd): do_garbage_collect: segment 236 is used by log
>  kernel BUG at fs/f2fs/gc.c:1974!
>  RIP: 0010:do_garbage_collect+0x431e/0x4bc0
>  Call Trace:
>   f2fs_gc+0xa00/0x28f0
>   gc_thread_func+0x199e/0x2a50
>   kthread+0x363/0x460
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix to check curseg w/ sentry_lock in do_garbage_collect()
    https://git.kernel.org/jaegeuk/f2fs/c/a03f911ca93d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
