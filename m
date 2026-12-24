Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D0C606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BJB6S2i4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FRXpUwt7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=g5qB4Jas;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqabxVG4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JuDHwtGxrxSg5uVOGQqwimKzlQLJT0X44EaQESoVFo4=; b=BJB6S2i4PzPoE9
	P+Kn8NsuasoA2o6kO1ZxxK4WmYLofSPoj/ewKAtv+gWb4VXyofNxsWa9VxueY2uqSTqK3a3eLV1g6
	AomaSc2OkXN8m7D80QZ1Bdemjdyykgjiz0YPX9VAO/PymhHaKkrMHdcfGWWvZF18eiTCGvgvMNtO+
	7+0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgeXr-000000006AH-0gBZ;
	Thu, 24 Dec 2026 08:51:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgeXp-000000006AA-3eza
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 08:51:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8DV6hI13dBSG0NrzKs/luKEk2QprRV93BWX8a1CnA6c=; b=FRXpUwt7O8oAzft1jl7NfFG/Yp
 hghcwbsC3mQ1mC/NJ7+1ub+PgNm8e5yOV2s9pscgtSl6qzftK92/tUepnuJy2AA1NipIxdeMB0wNW
 kxS+6PvE+Z09O923WEKDJHP/CVdR2Av7tUHjlr3eRaOJoot55M1jKvyO40QHybL4oUo0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8DV6hI13dBSG0NrzKs/luKEk2QprRV93BWX8a1CnA6c=; b=g5qB4JaskjTGQaR5ClL+WEWo3F
 aYUtQ3UEjDFbLEZTzmPkWde6mvy0or6C0DjX0gpjGYedF3/p0xn4IiCTMVT4/CXP7M/XdLIb70CbK
 XpKuS/9CGd0wez30a2yBngiJjmFVK0keAcWEHIxqYxVS2ASdX6zKci001r7707TVFA4U=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgeXp-000000002Iq-1nJR
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 08:51:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C557460F60;
 Thu, 24 Dec 2026 08:51:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C557B1F000D9;
 Thu, 24 Dec 2026 08:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102283;
 bh=8DV6hI13dBSG0NrzKs/luKEk2QprRV93BWX8a1CnA6c=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=KqabxVG4Rlw55H1sUvaket92iPSclzpLY5EHCf78c7GG8tWDLYf0lzbrWxwI2Wn4p
 l1eUZvKDVIQqOIb2Hdm+UsfYvke0M6A6rXeqonNwPcXAtksjO9YbHqI+HWVw7dxHi0
 SH5PPwybQUAiDCUdwOsIA9tqKomoSGKtDIbNxjO5dDxMf951PSqPp+i3pJPECF6VVm
 m+t9GK6mDee3Q6lOOOeoBDN8B1QdHkCIsdZrlKlGIVS1dICrCxLeIAkLkQEorveTN1
 2I2o2cqDfixUwUppWy4RYK0azWxNyocRLjsfNBueQ3Z0fVvCwGRUuqtSxbw3odky+o
 Qlk/0TKNI3Qkw==
Message-ID: <3bedeec2-b102-4bfd-8fd9-ec4bc8a54cb9@kernel.org>
Date: Thu, 24 Dec 2026 16:51:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: daejun7.park@samsung.com, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261223-f2fs-shrink-rotate-v1-1-10d349fe96d3@samsung.com>
Content-Language: en-US
In-Reply-To: <20261223-f2fs-shrink-rotate-v1-1-10d349fe96d3@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgeXp-000000002Iq-1nJR
Subject: Re: [f2fs-dev] [PATCH] f2fs: cache: rotate busy entries in the
 shrinker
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
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, Wenjie Qi <qiwenjie@xiaomi.com>,
 pdaejun@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 19:31, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> f2fs_do_shrink_cache() leaves dirty, writeback, locked and in-use entries
> at the head of the LRU list, but counts them as scanned. A call usually
> scans 128 entries. Once 128 busy entries are at the head, every call
> looks at the same ones and frees nothing.
> 
> Inode blocks of regular files are normally written only by fsync or a
> checkpoint. In a guest with 1.5 GiB of memory and no swap, 1000 new files
> were enough. Repeated reads of a file with 280,000 direct node blocks
> then grew the node cache to 1.1 GiB. A program that needed 700 MiB was
> OOM-killed.
> 
> Move busy entries to the tail, as is already done for referenced entries.
> The same program then completes.
> 
> Fixes: fe1c66b4a6e1 ("f2fs: cache: introduce shrinker")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
