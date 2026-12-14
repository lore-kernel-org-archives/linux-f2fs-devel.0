Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DBF606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OuYI8HBS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jwWXaits;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bWACHrG9;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXXZNnF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=881ajYbbBsmxTj2X2Me7EjIbLgXYjSu4L9+Cx1IeJWc=; b=OuYI8HBSG9Uvb5m+B3P7FiVJT1
	RvXzjCOFgCMFqpSp143k/FNt+1A7ZxfUAcFx8cbqf2cl/wBognIvnzfrrCM8Ddb/zOzYvzghTeJmk
	mi9+QKm/piWO3N5DuQ2EArPxZl9lyRr7GVMjJg5efD2yPDLq8+eehweG1E2eHS5XDRj0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdB7o-000000007Ig-10Qm;
	Mon, 14 Dec 2026 18:50:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdB7l-000000007IX-1lvO
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:50:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=H2sPud4fBQ6EuWQz4TryplwZ793dLiTrU6EGnJ6qgf4=; b=j
 wWXaitsyhA/W0ZSUx9BdPNC24ArSP+z2mCtQc8k/7xTRXLNOnT8baF1ghSGAVAxNtqkZ/2xADTS9Y
 l7OPp+QV1MJzTynup6bTmXSIoRYphcLt6J5id9WI37xKkjhfM2rjmHErHX6KiuDLPj5gvsEX/D+Hh
 UPB/3Xt53gR5dWRo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=H2sPud4fBQ6EuWQz4TryplwZ793dLiTrU6EGnJ6qgf4=; b=bWACHrG9cgnMSeEZKG4ZdHmSLv
 FG8sSVvKbLGKYyPYKrrC7g8+qKFJV0FuvMnbvJVD1wkR/D3m3rqAvS7suufr+LboPjNge3NSRx8QL
 fnxn9HC7W7fHl0pPYJJN/hqo0l2dYi/7bTymylmJlQLscXQZp+0+6cC792BhQIEp9Afc=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdB7i-000000000xz-26if
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:50:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF3CA60E5E
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 18:50:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8428D1F00936
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 18:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797274204;
 bh=H2sPud4fBQ6EuWQz4TryplwZ793dLiTrU6EGnJ6qgf4=;
 h=Subject:From:Date:To;
 b=mXXZNnF28B1yMtFnC6t9BmZqvWPAZ8GA3Tqnb0PJsLzFTlb6cKJF2AqV5jPGzbWVx
 P8W37CyVIIrWePpr63zrNkzyflmzN5xZiimQMU6Y/K8sVbL6jZzvFD5wnpxwxrw35J
 xnFjaPZUKpM+dt7DHKM+03eqURVKTNUTVNnzsJW7ZEkomAB0OciIGHWfwXS9qLJpO/
 UxSkfnFw9ud55Aj/yUE6LuBN59nUXIrh8x9alLCtj5OhbiGz6wUK1uIItiHvCF5PT2
 DjCfvzxPUmlXyrO8KzBFDZ5j8J1iFlhWJ/PHKbxO0/+Ly657b0mS9JJYQzIu9PMmN6
 ITGeD3t6tYq5w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 5C37A38068C6 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 18:50:04 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179727420308.3593320.13043468779989303044.git-patchwork-summary@kernel.org>
Date: Mon, 14 Dec 2026 18:50:03 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdB7i-000000000xz-26if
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

Series: [f2fs-dev,v2,1/3] f2fs: remove unused codes left by cache conversion
  Submitter: Zhiguo Niu <zhiguo.niu@unisoc.com>
  Patchwork: https://patchwork.kernel.org/series/1239283/
  Lore link: https://lore.kernel.org/r/20261211025157.2630393-1-zhiguo.niu@unisoc.com
    Patches: [f2fs-dev,v2,1/3] f2fs: remove unused codes left by cache conversion
             [f2fs-dev,v2,3/3] f2fs: simplify f2fs_invalidate_folio()


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
