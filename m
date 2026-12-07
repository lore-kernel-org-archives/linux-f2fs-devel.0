Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9004B606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LKTPSmD/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ektmwm1b;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QGjed7Dc;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifDvbbvg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NjTW8A6BDkru0hkD5z8wjbCfIahUhqoEcfZQ1EU78SY=; b=LKTPSmD/TN6R3w
	fEGUR5eM8bPGKgEWTvFgEaW5c3uHbxjEiNR98m9TSOOowiE5I5rK/2qCVug27itylyEoxgC73jNhC
	rznIP18qHKPqI8a/KULvyVtAZZemrw81VGrFGHbtKyiFk4flAUzr2TCDBy3nEWgJuAD/DHBGArHeI
	MSg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaSul-0000000031n-1Fyy;
	Mon, 07 Dec 2026 07:13:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xaSuj-0000000031d-3cdi
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 07:13:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/8Qpn39fCvDoYreSCV5Uq4aGW9WOCNC8Aa6YCuvQQlY=; b=Ektmwm1bbk0PhPPngHkLHV3ta0
 LvaaK2fzWvReq3mz92int73f83Cu/FNOafBvV+Uoyig5seLdUj5piKOOdO2dmVQLj8KQqE/HASjCU
 uF4Lh4qgN9kr0vifSftGp3YqZaX0Tvaq8RMxctMUQiF3uHcw9rWlS0WDwNBvMOI3TCSY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/8Qpn39fCvDoYreSCV5Uq4aGW9WOCNC8Aa6YCuvQQlY=; b=QGjed7Dc20jPOUUvZJVupS/9D1
 uiBDhAWpmyR74DapOW6zcehZsuaCX0qLzAwA9aPG5fgir6y2I1mRLrSWCU9c8t0hgGXiDBhmYpOWg
 yJ9FKhy3nK3miR+OtqRGn5iMZXYXf5wqy3Vaw42F8IrGjFZCg+BXFA4vE/E6Js5W5x7A=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaSuf-000000006He-2S9v
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 07:13:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3ECDF422AB;
 Mon,  7 Dec 2026 07:13:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EFB1F00A07;
 Mon,  7 Dec 2026 07:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796627604;
 bh=/8Qpn39fCvDoYreSCV5Uq4aGW9WOCNC8Aa6YCuvQQlY=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=ifDvbbvgkB+PK5g7fuyiHlYLRjMPXOAqwexEdgEToD1PmNngaH6TVLPGAC8GwiP47
 smemO1oAvDHLaYu+vBcevMYdFzUAv4mYZb/mNtw/Xa2iaQNdYmqHV0lw69sHIHw5tP
 LOCtQ2jWBBP0+HS9usJS5CAB/VWibEJFUj/7OIUEI1OMwLdUJYRz0PFgrRV0Qs1Zb0
 s2xprEWsRrE+8kITrndPNHOqJV1Gm4feC8slEhpDcgfqS550jE71uKAQjq+8pZt1mO
 3Yx2olS1EqpFPfapxEqXNQb1Yw1cxVggGU1gdSdmPyStZg8RUXLbBlb7bwdu9gM27q
 J+tygL5rJBqMA==
Message-ID: <5f70909e-9477-403e-a6a9-49fc05a453bf@kernel.org>
Date: Mon, 7 Dec 2026 15:13:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261104030757.1537720-1-vulab@iscas.ac.cn>
 <233616a7-798e-4229-97e4-0919cc61fc40@kernel.org>
 <3baba04b-5db7-4b97-8284-f6fcef69baa2@kernel.org>
 <axHsyqbpbwesSbCe@google.com>
Content-Language: en-US
In-Reply-To: <axHsyqbpbwesSbCe@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaSuf-000000006He-2S9v
Subject: Re: [f2fs-dev] [PATCH] f2fs: log the inline-data inode before
 dropping its reference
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
Cc: Wentao Liang <vulab@iscas.ac.cn>, "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 06:27, Jaegeuk Kim wrote:
> On 12/01, Chao Yu via Linux-f2fs-devel wrote:
>> Jaegeuk,
>>
>> I think we should merge the patch from Wentao as the first one sent the patch.
> 
> I don't see the original patch. Wentao, can you post the patch to the mailing
> list again?

I helped to resend it:

https://lore.kernel.org/linux-f2fs-devel/20261207071104.3790955-2-chao@kernel.org

Thanks,

> 
>>
>> Rather than below two:
>>
>> https://lore.kernel.org/linux-f2fs-devel/20261118-f2fs-gc-v1-1-297612253f6c@gmail.com
>> https://lore.kernel.org/linux-f2fs-devel/20261125103502.30568-2-fourier.thomas@gmail.com
>>
>> On 11/11/26 16:24, Chao Yu wrote:
>>> +Cc f2fs mailing list
>>>
>>> On 11/4/26 11:07, Wentao Liang wrote:
>>>> gc_data_segment() calls iput() and then formats inode->i_ino into the
>>>> error message.  If that was the last reference, the inode has been
>>>> evicted and the inode number is read from freed memory.
>>>>
>>>> Move the message ahead of iput() so it is emitted while the inode is
>>>> still pinned.
>>>>
>>>> Fixes: fc01008c92f4 ("f2fs: fix to do sanity check on F2FS_INLINE_DATA flag in inode during GC")
>>>> Cc: stable@vger.kernel.org
>>>> Assisted-by: DeepSeek-V4.1-Flash and OpenAI Codex
>>>> Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
>>> Reviewed-by: Chao Yu <chao@kernel.org>
>>>
>>> Thanks,
>>
>>
>>
>> _______________________________________________
>> Linux-f2fs-devel mailing list
>> Linux-f2fs-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
