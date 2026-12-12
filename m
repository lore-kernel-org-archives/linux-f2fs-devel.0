Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C17B606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M1IviHjB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bqvr+Gie;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aDWgdbWw;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkqAJSeE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VsUIZB3akI6gbnxnwWh6Z8OSSSNEBSVWQvzahv0ljfY=; b=M1IviHjBuPU/Rk
	Dpm3Pe/Ztse0RAiaGLOKEHyoRUpcrPR/+KmgeqI+VIz1dDqPmYStavNak2T3CxYKlPkqX1tGR3Lg4
	e+2Spr5XHM1P3hk0v0P3Pfo1Z+863Dd5y+8OOO8l9lXgK+HR/10oMr9++5bXbeux82jP9gWSsbQSB
	P4g=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcHsM-000000003b1-2NIn;
	Sat, 12 Dec 2026 07:50:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcHsJ-000000003at-47Td
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:50:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Zn9dsK2Ry/8p+um//33qKkBSbmF2XIG6edXxX5nH9o0=; b=bqvr+GieUU7C1rV3I7Nwtvi/iE
 bdvK7ekOtuipqsq+f6eVS2TSaRPrhfw7VewFBERo/Mu7VGFXH4xYpRLpSY2tdrFQnxLQuJ2UGo/CR
 O3gekmn6SECo471rqErOpEQO+inOrhz7ewizNnk/mee3Dgor4eVVGIMN1f87+o9s7kTM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Zn9dsK2Ry/8p+um//33qKkBSbmF2XIG6edXxX5nH9o0=; b=aDWgdbWwuRU0hZ9Bqxi+StEz7V
 djaX6i+eYgiLqzcXUp4CHYPJ1QLsT22PmzG1/5PUF+iwIU1vSQiKBq58soIXYZCtk0ViuN/YyJUem
 BBj1womNkSeTSbtRD0pK0LWxk9frAxL0mRwFuxECUc9Lsq3isDqYXQFX4PYY/3e6Lwbg=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcHsJ-000000003t2-1A17
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:50:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9AE5C613AA;
 Sat, 12 Dec 2026 07:50:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1EB1F01562;
 Sat, 12 Dec 2026 07:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797061829;
 bh=Zn9dsK2Ry/8p+um//33qKkBSbmF2XIG6edXxX5nH9o0=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=JkqAJSeECBNCHtzAoZNIpqClLUvvH2yRjw8aL5z+3fVLFeoWcu99n8HC2VwZFelHc
 dxh52hc5i9QBLm9+f2DWJ4PFx0cwLuX1KZ5nrGHZJsmiyOSSgZFs+y16KZNsvjFyj8
 jAkF25kzqGw37Fo/x/PmoTW66SOAoP7CL9k//QOTvqmZQ+QRWfLBHqSUTQ1giziUGy
 gcl7yEIpkH3T4ZC9GOOG89JPWCvqJLghhMcmFbmo8tYBvrrT+JoyM7s0kD4Pl1zWDB
 ZieW9GG1UqBQPqeJTPjqiXQSMxmURFW2AcUugJZnSWTSzzzHkstkrlDLQJZCQwSA4c
 12Y8g8tztxENQ==
Message-ID: <81c7f82d-4398-4550-8e66-1254594a39ae@kernel.org>
Date: Sat, 12 Dec 2026 15:50:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zhiguo Niu <zhiguo.niu@unisoc.com>, jaegeuk@kernel.org
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
Content-Language: en-US
In-Reply-To: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcHsJ-000000003t2-1A17
Subject: Re: [f2fs-dev] [PATCH v2 1/3] f2fs: remove unused codes left by
 cache conversion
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
> The cache conversion left three pieces of unused codes:
> 
> - The extern declaration of f2fs_compress_aops was added for the
>    compress cache, but its only user was removed when the compressed
>    inode switched to the cache implementation. No definition exists
>    in the tree and nothing references the declaration.
> 
> - folio_get_f2fs_data() and folio_set_f2fs_data() are leftovers from
>    the old page-private mechanism and are not referenced anywhere.
> 
> - iostat_set_post_read_ctx() is never called because the post-read
>    context is assigned directly at both call sites.
> 
> Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
