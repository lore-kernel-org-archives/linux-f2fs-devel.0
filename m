Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086B1606A32E
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hIdrTqlQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LPhNc7VC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ACCEC5+/;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lI+emL2q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rK8qj+x1wD+a9MJ0rOe/omXtPKuqwst0a1axePwOxP8=; b=hIdrTqlQ8hJc6J
	roQEoV818YBKQSTDwg/zxKrM7nOpYGmbnv2oQpWJwtaIXJ3tGvQ6u5TUZyESnukm7leWZx40pAG8Z
	sXksGHWYLZWTH23Re+TeWAECu5dqbNAVCSjMCZsE7GikgOfUd2QGRnfFvpBsaB9syk3KUI2Bwc1ft
	1mA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdKRX-000000001lC-0ggz;
	Tue, 15 Dec 2026 04:47:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdKRV-000000001l5-3aIh
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:47:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+mFAfAjhSgX53bzquY3ALosHYFR5aXqjYasICYCdvXE=; b=LPhNc7VCuQVCDDuJhhahIWmcEP
 TRQXDFj9hxCWNk5SQiWwXTd8viHV4Y6rSQ6jk0WfzRrML95IHDzKQN74QNTIvyNo8C8zRke1Djmms
 Dz1P3gdCFxK+mI3ydvs8P2whf2dG4NzAQKZh8SFXLhiUOOKFerlH+XNf9CsAnXWi15aA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+mFAfAjhSgX53bzquY3ALosHYFR5aXqjYasICYCdvXE=; b=ACCEC5+/5vkGbhqDF9FlFqAr5e
 VrvsbkkYf3BjC0iLcuY3h0E/04ZGmLpQbz0zhNjF8kSnBYnhw37Q7ET0uhipcOOsnLOHOxOC5GwUt
 hD1fsrXwMPB9eJOBYOLIPmSLFJYUgtvC7uFaia21v2V8E5JWDfZSPGf92viZXvPdz7zc=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdKRV-000000005rw-1yTY
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:47:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 237524400A;
 Tue, 15 Dec 2026 04:47:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9FC21F01566;
 Tue, 15 Dec 2026 04:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310028;
 bh=+mFAfAjhSgX53bzquY3ALosHYFR5aXqjYasICYCdvXE=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=lI+emL2q6mMb73sRAolVBlFEuy/gG6Sca1QwfAlt9lOJHVeWcuTdqJlI0m2MLPNMk
 ByOx9JIR4qfgeClN+TCLjQQyn7GY+f84jKM8iqAH66uPnjjxH0HNGPK3KeYMtSrXBN
 DQHhlxxyELlhmRH2pyur6Z+iBIg+R19TGrWZH6pduc+wRrSbBHSgPdGwmyU1nfFYmh
 LzW6M5p625/k+3EtyLNTeCGDWDuzcz92Uk0gq/TfS9VmPLCUFGEL61WNPQ3RvkNb8y
 aTM2duzc6Ky1iiEXE9GQ52QWv1jW9rzWWSyBOwmZqBscnrk3RrnFIqLJEJsKs9qem9
 0zJztHpgoWzfw==
Message-ID: <75d7ccfa-a07e-4f79-a04e-6ad83c8b4b7f@kernel.org>
Date: Tue, 15 Dec 2026 12:47:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Hojeong Park <parkhj062@gmail.com>, jaegeuk@kernel.org
References: <20261205081011.64244-1-parkhj062@gmail.com>
Content-Language: en-US
In-Reply-To: <20261205081011.64244-1-parkhj062@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdKRV-000000005rw-1yTY
Subject: Re: [f2fs-dev] [PATCH] f2fs: doc: fix broken Flash Card Survey link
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
Cc: linux-doc@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 corbet@lwn.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 16:10, Hojeong Park wrote:
> The Flash Card Survey link returns HTTP 404. Replace it with an
> Internet Archive snapshot preserving the original survey content.
> 
> Signed-off-by: Hojeong Park <parkhj062@gmail.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
