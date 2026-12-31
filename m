Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783D3606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 19:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mOIdtLP/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=edRRPiLj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lDv/tyqb;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=is+gEPNP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VlOM5Lesr5TZhLWFdxH8TmHLKYvke30ZqF+9HA8kYME=; b=mOIdtLP/Im77tax2BmpbXZUQc2
	Y/nGc8RqNC8cfyUpjenoXISqm4SuMMgNgKgXivwoFR7b0NAeT7BAk66mSYfs0TmK7IqunAnET0vkm
	fJotE5mXOH40ZI4CMqFL9RQup0HpwrLAmZTo5xogsNy+P+AXEQaLzzLUYbA+8YV2SwNc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjM9r-000000007Qp-02kE;
	Thu, 31 Dec 2026 19:49:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xjM9p-000000007Qi-2t97
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 19:49:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K7mpAoTbB+oYzLCgRfmkhkZQhikNfk3cRqu6k+N15Og=; b=edRRPiLjLOlKP3aeqp4e1RdMMH
 h+gSBUiiJwFT8PWm1T4GncfY1Lu1v8XzEVdBGZjH4bI/DEyyXsV9Az/IpOFB2aMGVn9C2UQNYVR+i
 MDO0oks8u46MizAk53hqgNLs+aY3kjnzrHIsYkVAmXsi4c14AVUYDZB8SUte1YKW5JIw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K7mpAoTbB+oYzLCgRfmkhkZQhikNfk3cRqu6k+N15Og=; b=lDv/tyqbhhVkcn3WF/A3S/3GiX
 onDd3UmsDeOnDchqB2Nqo4e/2KuEWonuZ33EwTKxqdP6lbzHFA3UTXHY+g7SSsXRtBeRBL7VVYzmx
 SrOc+KI44+O5hlMHbepvRB9QS5UuSnqpRtTnIlqqG/SlO5a0nCRXsCKVKv7AGbVKUxGM=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xjM9p-000000003yJ-0Qlf
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 19:49:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 73E1A60242;
 Thu, 31 Dec 2026 19:49:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4311F000C4;
 Thu, 31 Dec 2026 19:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798746587;
 bh=K7mpAoTbB+oYzLCgRfmkhkZQhikNfk3cRqu6k+N15Og=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=is+gEPNPOxyNPB8RnwO8GXKz4KkfqiEuYSyEXk0JU3Lm04m/a0xgWmUs0mWyEUIBB
 bMJThKagW5mtGX0gvZp22k0slivG8MaEprs4JAdQ+vUSrwFs6dYO5l3x5XDiuZV6fm
 Icz2aWfgeDrRM2dGf8LHK1i7OuCPjfIpUXSZSj1HGOIRSVUv7Q6kR5yJ7P9oBl1OiO
 Xq0FJ5pQXLa+S0TvRaYck/iricdyfykO+qgWKfiNXonIsgnn22/VO6QvNIAzCWeQ5K
 Cwt2OdAO04HSsZPp5YBWEQmo5L1jErN6uvKVQPJf3S1eWSm+ctnkQmlLzfZYiNqxYD
 tHqUouis9MhwQ==
Date: Thu, 31 Dec 2026 19:49:46 +0000
To: Forest Huang <foresthhys@163.com>
Message-ID: <20261231194843.6bd9eccce2a0@kernel.org>
References: <20261229085254.3232230-1-foresthhys@163.com>
 <20261229085254.3232230-2-foresthhys@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229085254.3232230-2-foresthhys@163.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjM9p-000000003yJ-0Qlf
Subject: Re: [f2fs-dev] [PATCH 1/2] f2fs: remove file privileges during move
 range
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29, Forest Huang wrote:
> ...
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> ...
>  	if (ret)
>  		goto out_unlock;
> @@ -3355,12 +3365,6 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
>  	if (ret)
>  		goto out_unlock;
>  
> -	inode_set_mtime_to_ts(src, inode_set_ctime_current(src));
> -	f2fs_mark_inode_dirty_sync(src, false);
> -	if (src != dst) {
> -		inode_set_mtime_to_ts(dst, inode_set_ctime_current(dst));
> -		f2fs_mark_inode_dirty_sync(dst, false);
> -	}

It seems it'd be safe to keep this.
https://lore.kernel.org/linux-f2fs-devel/20261225095436.240008-1-vineet789thakran%40gmail.com/


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
