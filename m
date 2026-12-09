Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEDB606A68D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KkEpyTjJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RsANUN2i;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NP7Fllkr;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI8I4dwh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AMSJQa65ov/lcMTOsAxusvnQiIlroRKaDzj4bdAquM8=; b=KkEpyTjJiKTEJU
	e77EDmge2IPIhiu8oL44lHcVxgx0HqzHMELhHSgXmG86W9Ay8B1JgUEqQgNfx2DsNBeiHAxh1+ceR
	7GXPpCSkmHaFY0qVDawuSl6mS33s3Isa5PPg9tkBwvLjE0zh0OQ/5JD1c2dKgAJflCtMJeRCM4Mkt
	AJk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGhv-0000000046e-2D0x;
	Wed, 09 Dec 2026 12:23:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGhr-00000000464-0myg
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:23:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZqIugym8inT+ySelZ/tfktg5rbn7YkeLcApb4FRthcs=; b=RsANUN2iYog+t6jioE9jbdsG/S
 C0cSmKjWJPIuEeLHOwJus66XU2zDOMYxi0GkZFuIO6E9ElhKpwBedNFjswF0NwY7YeYoLFkOCCTWT
 jNurz8uWwhjrzM8gzwChi7HK7P4wLtH09Ed+FN9jKRMtohP9Jnp1l5BL/jqP1Di4im5w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZqIugym8inT+ySelZ/tfktg5rbn7YkeLcApb4FRthcs=; b=NP7FllkrXTqW3x7nqI30NYRluO
 Yym6RMt3bPo4dOZ9796rXj9mhBBRIrXpCe0kbVpmGYX/Oj2esmJq/4JggZjxw3dWvV+FZ92h4hQBn
 2P2h7SLolDFhdk77oLzC2YNfS+YlWwz0Cpaw2sLRFU2GvJCrQlO1/QXDKAjV9ur5+vR8=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGhq-000000000lk-2UEu
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:23:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4E699419EA;
 Wed,  9 Dec 2026 12:23:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23ACC1F0092B;
 Wed,  9 Dec 2026 12:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796819009;
 bh=ZqIugym8inT+ySelZ/tfktg5rbn7YkeLcApb4FRthcs=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=aI8I4dwhU6OO+6DqKPoUxrfsaKeiepmwd0K//lym0I2SXbyw4s/iPzkgR6yOqqcCk
 m+x+jKr15H0vbFT2AN1tccxBFhevKGP7RpLb8hWbTqyAUreaQk2C2es1EWrAD0+RXZ
 vyDuF1uTzZy48WkBzD1UEN+9zX/NuX4EMr1oObOOYgnmBhqjKy0GBWWqjG7tv8evrK
 ymgR5Dd0RrQ5jQKH4VpKidH8dlon67HBPtak2KA7bj8+Xlz54k9pv88qUjKPNXCpC8
 9kGHVBGu6jZZecVTjX0VS935+YV2sfaxTT1qg6mRCefjt/X5Mz1spismrrxqjS7k1s
 ss8E7fZQJ4gCQ==
Message-ID: <d994b361-d7f1-4d3b-ad75-eb9754acd5ec@kernel.org>
Date: Wed, 9 Dec 2026 20:23:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261120083857.40170-1-dennylin0707@gmail.com>
Content-Language: en-US
In-Reply-To: <20261120083857.40170-1-dennylin0707@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbGhq-000000000lk-2UEu
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in atomic replace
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
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 16:38, Hungyu Lin wrote:
> F2FS_IOC_START_ATOMIC_REPLACE truncates the file when the atomic write
> starts, and the commit drops the old blocks. It only checks that the
> file is open for writing and that the caller owns it. It does not look
> at the inode flags.
> 
> An append-only file can be opened for writing with O_APPEND, so the
> owner of such a file can remove the data that is already there, which
> ftruncate() and open() with O_TRUNC do not allow. For an immutable file
> the same works through a file descriptor that was opened for writing
> before the flag was set, although f2fs_write_checks() refuses writes
> through it.
> 
> Return -EPERM if the file is immutable or append-only.
> F2FS_IOC_START_ATOMIC_WRITE does not truncate the file and is not
> changed.
> 
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
