Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB481606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M0dVfiHh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=T4qhl/3H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QbrnAsNh;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7hRsniz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FlQ0Z4ogkA2s2CJWfvJMUcDs/KX83IU5diaBvLVergI=; b=M0dVfiHhmH7P+s
	OcdU52ZbOC8OHFk3gAogp4JzSvzyD5c5+xNkVIsC8CG7MBxfmGwevqB8efxCfpBuYHG62kXXqQNfR
	YEo5LQeOmw5TBj8wrhIgdo1Vi0BC42Y9rTFdC4k+tTM3UMuxoJjHbl1QXbRSODPNMXe/cjUkf4wVJ
	ZiQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYxDV-000000006Y1-0zDh;
	Thu, 03 Dec 2026 03:10:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xYxDU-000000006Xv-0Hoe
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 03:10:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fI/F/4JiKyEZLpGZgpwSdkvcXE9EESBbH4ftYdrfZXo=; b=T4qhl/3HFDTFO5ZxzmLRtx+PBd
 jTJunCp8dDQ5/1ENoM2L3L229m6nsyAVQx9oAgrLhBLoSNXrcohEPO5aQ7eVFUbR1njiM2pUKSg8R
 vdMr4tYrYrbiTLLNfi8EnpSclTKVipruFeFJJPfCA+nWgXIy8HwjqTa23lt6moWKKdCM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fI/F/4JiKyEZLpGZgpwSdkvcXE9EESBbH4ftYdrfZXo=; b=QbrnAsNhIaxT4tNeGYlJfKvSch
 3gHsTL7eTa0r/UtzCzB1PLhFzCXQiSTzluONFSBuooXBEO5GAE4FDZ3wKrQN07NgtpUabyHB578QI
 SEOKFMYI/gaSyBiXDqo6HUcqBRnp+9HfNFISYyH2AL/bmiHUluUg/Pn/nM4VicehQUlg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYxDS-000000002xE-1xC2
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 03:10:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 211A2412DB;
 Thu,  3 Dec 2026 03:10:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172181F00893;
 Thu,  3 Dec 2026 03:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796267433;
 bh=fI/F/4JiKyEZLpGZgpwSdkvcXE9EESBbH4ftYdrfZXo=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=d7hRsnizL7ixOei9kuCEQ67WXGoqcP6NJxEQNPOHjTZdqajlvuclazaUuG5kZIWln
 smXuSGT7MIRA1P3dyxtc16NNQk5IsLdQJ8w/zPJBsVju6CcUTlY4U8es+mMgrlj7sI
 llEAKAl+gFCwqbRAmAYK7hU1ZugzSnYShDDWEJDpGovEF3RaA/3gMKvGv4FNDMfJRJ
 SteRKF8SVQnA/DT924WXC8mFWE4dxuWeNd0+uiEqJXHQdg1tT1YtDJPkL0ESfhzVJr
 YPEG5RfYh5/HKkMcxUM7+eNqhikiusJZL5dr+4jTsWs805d8a9EXsgcv/8yE8+gysy
 tO31bkGw8mGxA==
Message-ID: <773d90ff-7097-4c3d-91e3-221bcb428b40@kernel.org>
Date: Thu, 3 Dec 2026 11:10:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daeho43@gmail.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, kernel-team@android.com
References: <20261202214535.972456-1-daeho43@gmail.com>
Content-Language: en-US
In-Reply-To: <20261202214535.972456-1-daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYxDS-000000002xE-1xC2
Subject: Re: [f2fs-dev] [PATCH] f2fs: expose subpage_block feature via sysfs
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
Cc: Daeho Jeong <daehojeong@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 05:45, Daeho Jeong wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs can mount a filesystem whose block size is smaller than the page
> size, down to 4KB. A kernel without this support rejects such a
> filesystem at mount time, and userspace has no way to tell the two
> apart. A tool that formats a device needs to know it before picking the
> block size, e.g. to choose between 4KB and 16KB blocks on a 16KB page
> kernel.
> 
> Add /sys/fs/f2fs/features/subpage_block, so that userspace can check
> whether the running kernel supports a block size smaller than the page
> size.
> 
> Signed-off-by: Daeho Jeong <daehojeong@google.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
