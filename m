Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684DD606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=deovNwyC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KBDzJjd+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eW6XnxN/;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xd2oqJlv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vt1TNUTAYHeBAHtmA8bXLIhG+UFYcvD3dIOyCUj/UqY=; b=deovNwyCnAEl1F
	lKimHPc4gdBhrIioVAZ6hEd0Hkt5ItiX5ah/AEGSHxo9vfqZgf4+2p3qaoAqOJzN4QMuozysjL/6e
	r6at+rhrdmgCdLEq2S9Em7nKyJ/8rePvnHKAV1dDmuwvEfCUub6K58S+2/28QGG4pwqeHaKecU0P5
	GVg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgHb8-0000000061b-1st4;
	Wed, 23 Dec 2026 08:21:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgHb3-0000000061S-1UsF
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 08:21:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/u7zIjcyNn+U+P3C5UOcc2n33P2q9oBz3kTiQngRL0Y=; b=KBDzJjd+RyBd5D2SKFBwBscjav
 /e53Y5RRsTSJ1v0fLVulpfnCW9/sX0hVNWBEPC4Gc2Ydlvy2jmO90bjxPqUicTyC7iqL1Cu1+CtS5
 8H/39h8YOrPqhCH9D86mZ8Y8YferomvY2B4I/Mi/kYhWyLmUX/JTTV2UWyaI1915yHwo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/u7zIjcyNn+U+P3C5UOcc2n33P2q9oBz3kTiQngRL0Y=; b=eW6XnxN/cSKQRtX6MDj2os28iJ
 Uq91A5lb0OPz/7N2ptK6mD/k21pylsYMbgt0K75OyIFbfFVe2TymX7LYmAgj7tCic4ZovSuOTIQ/C
 Y6TJ7ckhiMcUG++caREFSyrLE36OXIDDp8AlSp3edbQ7qkfYO5QRn9IunZIEChu07Pv0=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgHb2-000000002BA-3sGJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 08:21:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 43E06611BB;
 Wed, 23 Dec 2026 08:21:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47101F000D9;
 Wed, 23 Dec 2026 08:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798014071;
 bh=/u7zIjcyNn+U+P3C5UOcc2n33P2q9oBz3kTiQngRL0Y=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=Xd2oqJlvpxte4FscYv0fC8ilhH8Ye8BcqNRDOA1ZWQV5zuaj4N9o7OAApAowDCPfH
 fMQXZEzcC/S2TKeGKcBdIqRPfUUZmWvBlj94BKpfyRakFHr6yOM9tr7SSbMYYCLXy+
 bwRHtIxU3Mgf5aChJ8mxICo2FWudMGc5kIWgRwiNxWlZdnwqQN4J8STr04IOVL6fjt
 ZZx2Yw7WqPq1VGVPoiNp9hnWQS3TO91RGjLIENXR2DwhU7dNAK9auBW5dYAYsS1kXX
 xlWtCV5tb3n6ptnm2cvCNqKrl5R/b2blipBNlVxQVYvUw7diEKMTRO60LM7ss9gFrA
 cnc+ghQOiLW6A==
Message-ID: <112f51a3-7a38-4abd-88b8-6f9311a5de91@kernel.org>
Date: Wed, 23 Dec 2026 16:21:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: daejun7.park@samsung.com, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261223-f2fs-gc-limit-v1-1-1682f4d679ab@samsung.com>
Content-Language: en-US
In-Reply-To: <20261223-f2fs-gc-limit-v1-1-1682f4d679ab@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgHb2-000000002BA-3sGJ
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix overflow in the background GC
 limits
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
Cc: pdaejun@gmail.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 15:06, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> limit_invalid_user_blocks() and limit_free_user_blocks() take 40% of a
> block count. The product is computed in block_t, which is u32, and only
> the result is cast to long. With 4 KiB blocks it wraps above about
> 410 GiB.
> 
> On a 1 TiB volume the first limit drops from 40% to about 8%, and the GC
> thread can wake up too often. When the second limit wraps, the thread
> can sleep too long even though there is a lot to reclaim.
> 
> Do the multiplication in 64 bits.
> 

Cc: stable@vger.kernel.org

> Fixes: a9841c4dbbdd ("f2fs: align data types between on-disk and in-memory block addresses")
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
