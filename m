Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C10B606A336
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TU1qUDMQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cmnAGTML;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RbxliTlR;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATOWlga5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n8SiwtfQTs0i0CcYbCQPz7/Fkcg0yumkGfeo7VypOAc=; b=TU1qUDMQSigy1y
	JOIP4us7BOT1UxyHnYUfoDkdCIez8TtVhnZ6OAah9kNHCVzXm9Y4xvXTHyDPFJBdrN0m87RQ8/IG3
	PpM3yBjetoN4OWCNeLqoEFsGm3f1SMnLHjBDkblS05l94T5YeTCtrbGpEa1WDpXSsJGWTIGldxDoP
	uLY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGVJ-00000000384-1OMV;
	Wed, 09 Dec 2026 12:10:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGVH-0000000037r-288J
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:10:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=946LqVPs/xf+VzOg3gXhkSUh+XzEzaxKhMgOYaRWHyE=; b=cmnAGTMLzMmpkpSsc9fvZSHd1u
 pIRxnttILb7eNFAEI4h5TslN89IDCFQELKmr9VwkJJtUMBKSANxHv8nHitJII6nA72tsApS+pjFmG
 ohTU8YH07AFWsq8K4eMgi/NFQoFxIWsTjzbhVV1/uvmaRowR6HZ9n22F6+FcRQiyFmUw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=946LqVPs/xf+VzOg3gXhkSUh+XzEzaxKhMgOYaRWHyE=; b=RbxliTlRixbbrLrjlYAX4Me4sR
 iKqBeboV6+5Ay1jarTZYp1fHbVW87qeCI5HnC2D+VP+niqVm96XLdUKmWDSJh3Neon96d7xHrrPA7
 epr/yRfMZhXsVoNN4b+NNpRTojHWrJRqKklQJbH9+56pySbvuN9m2Drg/+qLJZPI9NaU=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGVE-000000002Kx-3mIj
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:10:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 86854403F1;
 Wed,  9 Dec 2026 12:10:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83CF31F0092B;
 Wed,  9 Dec 2026 12:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818227;
 bh=946LqVPs/xf+VzOg3gXhkSUh+XzEzaxKhMgOYaRWHyE=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=ATOWlga55mq0GYtWGo8Rrq2+nXJe6qDaKZERPY5ctDeV3lUbIfziTIrDwnYit1GHY
 ffzYd/Czp1OwBRtYMafVuzwBJaIbC81taA+6jjJhf98GrED+lRlk9MIOjXs2x0C3fc
 zHdUW5UKLDBMI5dt+4CTFVBJEQ5VqP5eaOfihEdmQLyHLjXQ0bwTiADB6UJxJ+ehxE
 whsNmZk6jv0T79C6PAv93/qxdmVs4ZYXT/UzmDkoZXnY1AWt7Q5bkPNSompE89/mXg
 9iT7Ft3elG42ASLiZlgx70PQdcgZ/KTv7HrXm67s/PJG+CC7tqg6CFX1W9opRb4FZl
 UiYN+6Xn+TFWw==
Message-ID: <6a46fdfd-fa46-4cbd-9376-3e3fe9f54dbd@kernel.org>
Date: Wed, 9 Dec 2026 20:10:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: huang zheng <huangzheng9869@gmail.com>, jaegeuk@kernel.org
References: <20261117070016.3457670-1-huangzheng9869@gmail.com>
Content-Language: en-US
In-Reply-To: <20261117070016.3457670-1-huangzheng9869@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbGVE-000000002Kx-3mIj
Subject: Re: [f2fs-dev] [PATCH v3] f2fs: add checkpoint step timing
 statistics to debugfs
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
Cc: huangzheng1@xiaomi.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/17/26 15:00, huang zheng wrote:
> From: Huang Zheng <huangzheng9869@gmail.com>
> 
> This patch adds detailed timing statistics for each checkpoint step
> to the debugfs stat_show interface. It displays the time taken by
> each phase of the checkpoint process, including:
> 
> - lock acquisition
> - block operations
> - flushing data/node/meta pages
> - flushing NAT/SIT
> - syncing metadata
> - waiting for dirty meta/checkpoint data
> - device flushing
> - waiting for last checkpoint
> 
> This information is valuable for debugging checkpoint performance
> issues and identifying which steps are taking the most time during
> the checkpoint process.
> 
> The statistics show the longest recorded time for each step, helping
> developers and users understand where checkpoint bottlenecks occur.
> 
> Signed-off-by: Huang Zheng <huangzheng1@xiaomi.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
