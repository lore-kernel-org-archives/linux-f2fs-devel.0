Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B158606A320
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U4Li/aKy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cNX95wwT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XawvyBUh;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRbm9Fh8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n3kS91ANFiRfmcLopuNOsNxIOvzNQup7wCSZbNcxu6U=; b=U4Li/aKyMDMhTI
	BYIa82QlJm9MUmYrfOswV0obvHBWnFob29gLZ5CunPnkG0dTkovZfCKc2kvGQMyzHqLrJ98y+L8QF
	zEiComiRp3siDn8AJr2RZTssM3IZEsgPEtOpfdVxfKYET6HGHqH5HifLgAuQExAH672SNPX0kyK0+
	rIE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe2WU-000000003fu-1EiG;
	Thu, 17 Dec 2026 03:51:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xe2WS-000000003fe-1Efa
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 03:51:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=F4zmxZv2KSMnYEsSID/cu8MA5OG33i1mLwLUxFHzLwU=; b=cNX95wwTCFMLvltVdnxaoDg8Vd
 Pskr+KAh8Ith1V6R6PhulX3bxEzDfAKM8ufjSkMgLF6BlW6QuINwjSd9ugH5fWE1zBQOMWb9IGVxq
 frDfVucPGFYHKJFkcsuntZjCr2uUl6BUBWcpidy91jt+xLIEUPPOMRTrZ1OdCxRPJskw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=F4zmxZv2KSMnYEsSID/cu8MA5OG33i1mLwLUxFHzLwU=; b=XawvyBUhZwhj966PAdSDwCHQU6
 u+UxN3aivXIbIMJuk0CwRPNQL64hCIgmg9qemCeeTYhc6CDeVgyHBSzwR8LVdsI2V8KAW8Fu4onF1
 97V4JxaGQMbiQMvR5CeVgOjYSlNnAtSWGo1CklsiliRHEO2/cTN4XDDkZOOU8mUo0nCc=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe2WR-0000000039A-3Ytu
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 03:51:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 828D441FC3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 03:51:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77CB1F01565;
 Thu, 17 Dec 2026 03:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797479470;
 bh=F4zmxZv2KSMnYEsSID/cu8MA5OG33i1mLwLUxFHzLwU=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=fRbm9Fh86BDf1HIBcFBEHfdwb0Vx9XH23qjSDWJtVqpSY4rb4kJJA+R60+nlUzTsh
 K4+VMiCgi5z/iM1l81nEVu3pboUzgfO/9dQZeuv64o6zyuXFcbArYGsSi3zNJ7RNmb
 MXhM5QSSvdkR3c9P+jEdVtKwv7VFXnfFujuxkLImFFFH/0dAP6yu5zvxnYRVrRWvnO
 uzzuU/hPOzZ5l/PnjK5gFZDHpX60wVehnh/WuuDluXhbvcWJ9kult5d7p+Am5SuP85
 q3KLCIHa0T36f8OozKeIydakUgVTs7o1G6pkl949bM1Kd8knCBvsIAiSB6k73Xmdvo
 w7ZXFqOzEk4MQ==
Message-ID: <1b773378-7612-43eb-94af-96831c68ec67@kernel.org>
Date: Thu, 17 Dec 2026 11:51:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Sasha Levin <sashal@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261216155409.898157-1-sashal@kernel.org>
Content-Language: en-US
In-Reply-To: <20261216155409.898157-1-sashal@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xe2WR-0000000039A-3Ytu
Subject: Re: [f2fs-dev] [PATCH] f2fs: do not sleep under segmap_lock in
 get_new_segment()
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
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 23:54, Sasha Levin wrote:
> When get_new_segment() finds that the segment it picked is already set
> in free_segmap, it reports the corruption and stops checkpointing while
> still holding the free_i->segmap_lock spinlock. If free_secmap marks a
> section free while the first segment of that section is already set in
> free_segmap, a normal block allocation, for example node writeback from
> the checkpoint thread, gets there and can sleep in atomic context.
> 
> f2fs_stop_checkpoint() with end_io == false calls
> f2fs_flush_merged_writes(), which takes the write io_rwsem with
> down_write() and submits the pending bios, and fserror_report_metadata()
> allocates its event from a mempool with GFP_NOFS. Both can sleep.
> 
> Report the error and stop checkpointing after dropping segmap_lock, the
> same way the STOP_CP_REASON_NO_SEGMENT case below already does.
> 
> Found with slockdep.
> 

Cc: stable@vger.kernel.org

> Fixes: bb5eb8a5b222 ("f2fs: fix to bail out in get_new_segment()")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
