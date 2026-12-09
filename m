Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16930606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G954jsiH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kf2dz8t6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cZgcqTnA;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/FxG72v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+DSOJ7yTXbw1SQ7+Oyf6pjpbFSOZJRaTJslSrNA4Kww=; b=G954jsiHlBsAHU
	VHn8HvbFAYExeXUsmPw1YYROZ+vpcogkNAjPkTgIOx+fsaQMyB1xoBWQ8OKDrB9zPo532iQWaZzKE
	IEFbKdao/1wN+I6Ul0xN7BQB+AaDV/UhOMoidAPmAbgUkxik5IYE08Zuj8OCrzNkA5wnXGm6JNLFo
	Js0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGjW-00000000282-3EzW;
	Wed, 09 Dec 2026 12:25:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGjV-0000000027s-0GwM
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:25:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uEZuhG0t80bm/yPSyqjPe4ujUEShHnC4lF2Io7AJs0Q=; b=kf2dz8t6+PYD5ipBeG2FU1uOho
 bw4UlXW8CDlOdy7wlw1T7sx1dErN0Nf7FOdj36pWkjavE8nmfycDxhmwnNkQTng/lCJSsHxeIfglD
 J9ebxrE6pwYo8PHVXmp3bqE3xEu9EB4OyfHRWXNSSnmzeKoKDFIJA7b/Zs652xhLeW1I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uEZuhG0t80bm/yPSyqjPe4ujUEShHnC4lF2Io7AJs0Q=; b=cZgcqTnAIl0i03J4lEnrpTgw7U
 xE0mupNyMniLwQbB0prPxq9FhQBk8Fpp6U8Lrm03+Fmnc1MbMFjFHd0JNPRgjkis28NaWFMR/1HnK
 5zBDBWv6Rse7uGEFMquRqhpjHmFhRWe9G1SZ4F7SNpKENXY4XC8M8nr77xo1nF3Ec3cA=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGjS-000000002dy-1wAp
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:25:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E0B2C622E4;
 Wed,  9 Dec 2026 12:25:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF511F0092B;
 Wed,  9 Dec 2026 12:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796819108;
 bh=uEZuhG0t80bm/yPSyqjPe4ujUEShHnC4lF2Io7AJs0Q=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=N/FxG72vfbYeeNBBRt5bViRUSM1CP1wKa0Wh3Oh/iaCbr+TKiKbUzwtBVYUDoMc5+
 J+CtLzlX7EJFLjkJWMTpwu9xsKjHlPaVnLeHA8fFStQ0aVWC1gADJ1S14zogtYoXnQ
 W6FlJIwgtghZuoc3ilhWM9f5EPyKOxrXnRdmRApPQbk9YW7BTDRSiNvIMAP+bkX77q
 /K2sk0BaJiVgfVZ8TSdsQB8/LlKUBaKQ/EvRIpTUbD4XOnIAxeV5fo4Asn9BNXSGe6
 Q5EAXZHEuyCU21+bGaAGHyM/JVopfwTVBXE5/xWzBEPZZvBFbjwzsZ8Tb4XO42Jcwg
 7/XA41AA/nLTQ==
Message-ID: <37eadc85-badf-463b-853a-4dd18ddf89a6@kernel.org>
Date: Wed, 9 Dec 2026 20:25:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261207235233.26615-1-dennylin0707@gmail.com>
 <20261207235233.26615-3-dennylin0707@gmail.com>
Content-Language: en-US
In-Reply-To: <20261207235233.26615-3-dennylin0707@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbGjS-000000002dy-1wAp
Subject: Re: [f2fs-dev] [PATCH v3 2/3] f2fs: require write permission for
 F2FS_IOC_RELEASE_COMPRESS_BLOCKS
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

On 12/8/26 07:52, Hungyu Lin wrote:
> F2FS_IOC_RELEASE_COMPRESS_BLOCKS does not check who the caller is, so
> any user who can open a compressed file, even read-only, can release
> its compressed blocks. After that, writes to the file fail with -EPERM
> until the blocks are reserved again or the file is truncated to zero.
> 
> Require write permission on the inode. inode_permission() does not
> depend on how the file was opened, so a caller with write permission
> can still release the blocks through a read-only file descriptor, as
> f2fs_io and Android do.
> 
> Fixes: ef8d563f184e ("f2fs: introduce F2FS_IOC_RELEASE_COMPRESS_BLOCKS")
> Suggested-by: Chao Yu <chao@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
