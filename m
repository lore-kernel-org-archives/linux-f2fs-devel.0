Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77151606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mzYRCjFD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ifptz+d0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c1YiKpFh;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9KvQDYH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=blesbeq0S8R2QBzazRbOnn/FxvKwBGoRbGUJngDUdgU=; b=mzYRCjFD6gmd2K
	b1k0tiPmbhPDeH64BI4xznDC5zhrigLRs3cGdCfIhldFu2Y5ZM+MeBIU7ETtFW+rcLKE+LsySlpcD
	VV27lc9e6BaYVK2zef6+CON3aKle5k+0GYSb0x7LlYGaWv+9F1gB11D3HOEE7TCr2oclEBGBPVczy
	73Q=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcHv9-000000008B6-0nx4;
	Sat, 12 Dec 2026 07:53:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcHv3-000000008Ax-0Srq
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:53:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Te07aVz/nNc7AmzJD98b/Pp+wszo2FoFewPTDdFpKiE=; b=ifptz+d0qMHVLFliD5V7fkgEml
 1026tgYiAoKNgasPr5HMcGLAnCfsyzCvz31f03AjhD+EixftRmD8JYWYokT0QmAKki6LP7TOP3jGJ
 2c9wR2eRYuggRZDEA0vlnYzmaYfBfKIZMpPD8Zg0JmOjs3Z2eUEDD7Jgp7VgIY2oPzrw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Te07aVz/nNc7AmzJD98b/Pp+wszo2FoFewPTDdFpKiE=; b=c1YiKpFhXrfAePkcBHVpYhl9b+
 UlPqAx0WbyWUfGOXlEQW2ZxC5nqX6XspLnftXf5PLdRjqPYZtmtF96sjGHxgoaSfJRDD2P2Pe4A3Y
 hxcq3Nskyt0xlWk39lpRTqbUm0s0HRGOFwmk5695duazyhaOdlhGdFWbA1UXlzeSzkkc=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcHv2-0000000044D-2pI4
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:53:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 53B1B450CD;
 Sat, 12 Dec 2026 07:53:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0521F01562;
 Sat, 12 Dec 2026 07:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797061999;
 bh=Te07aVz/nNc7AmzJD98b/Pp+wszo2FoFewPTDdFpKiE=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=e9KvQDYHooRt2prWX47jjcy5xnbD+5xH4XtwtKO+VGbyUGK5JTnKbtkZRYnROf47M
 S2WMfpdxybm/tjgCa2cTgA/HcbziCZW0MXUJtJQHUDGwXmb5iLPLDwEaVU+ax/kSmW
 nbD3pUeQyeUEcL6iySnYxTDMrlrvUP0Iu41VeMPt8zS/cr1Is7IV1KoADms3ULeZNg
 Ke2yMdSQMjZ8sB/YKN71AMuLO9P6U4t/LOvqC7BF3Ucx2lpomWRK2U+674e3DjQSbA
 QLqr+IpeM/4da1Iw3O05uBgqCwexk0Gt4cxIBZWJKmZHWtMcQyQeWdtJ7RziWHGykE
 Ey7BFH0ye+NAQ==
Message-ID: <06b21108-6ece-4573-bb2a-8f1a59b6df86@kernel.org>
Date: Sat, 12 Dec 2026 15:53:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zhiguo Niu <zhiguo.niu@unisoc.com>, jaegeuk@kernel.org
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
 <20261211025157.2630393-3-zhiguo.niu@unisoc.com>
Content-Language: en-US
In-Reply-To: <20261211025157.2630393-3-zhiguo.niu@unisoc.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcHv2-0000000044D-2pI4
Subject: Re: [f2fs-dev] [PATCH v2 3/3] f2fs: simplify f2fs_invalidate_folio()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: ke.wang@unisoc.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 10:51, Zhiguo Niu wrote:
> f2fs_invalidate_folio() used to be shared by the data, meta, node and
> compress-cache address spaces. The inode number check at the entry
> distinguished data inodes from meta/node inodes, and the
> partial-invalidation guard before folio_cancel_dirty()/ffs_detach_free()
> kept those address spaces from dropping their folio state when only
> parts of a folio were invalidated.
> 
> The meta and node page caches have since been replaced by internal
> block caches, and the compress cache stopped using this callback when
> it switched to the cache implementation. f2fs_dblock_aops is now the
> only caller of the callback. Its folios always belong to regular data
> inodes, so the inode number check is always true, and a partial
> invalidation always returns from the subpage-state branch before
> reaching the tail of the function.
> 
> Drop both stale checks. No behavior changes for the current callers.
> 
> Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
