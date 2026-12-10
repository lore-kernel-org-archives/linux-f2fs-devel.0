Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA17606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=E60MGtNo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Sf3+bUNN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dgRkN2mB;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrl4EyLA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xWesuudzj+3MPz++IXjp4IM9IeEu1wI1CMyThTNbSA8=; b=E60MGtNoObkgRZ
	yYFGNYXzQdpNHvPcx/9wSyzn4PhJg15ix4cOdYHtQ+MO6DsvJvyW3Y7eSO1MKGgB6kShkcqPG6bss
	RftwDB7sRPHidHcSYmEOd0KXkKKV8IDyNQ9B7yAV2XnovmSNeNvgWacHIpoaxMGdfu6UpYeXDantM
	KaA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbcXZ-000000002g1-2ZyI;
	Thu, 10 Dec 2026 11:42:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbcXY-000000002fv-0Nm5
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 11:42:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7YhjjBfOR0FGqmzk5FSm/HvVFI/Tj3cYFnow2EfKP18=; b=Sf3+bUNNegfjwxBvsHvPvMr3tG
 SXYCDjPkA9F7knhWM1jTjTmhMvzPIxxE+9hCxZQfRgs4+aT3q8I4A6y2zcbd+HnXhiuG1d35e9BH1
 pLDDdmLzV4ljo/MV0yKVzHQt6cuzRw6R3DQ2KrnsYXsmwPGTdlTjp6F7alk/8U3p+sgM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7YhjjBfOR0FGqmzk5FSm/HvVFI/Tj3cYFnow2EfKP18=; b=dgRkN2mBDJWDPWzdiUioI+0MRE
 AtQY9s5fc0+nMOW5GGD/B+sMTaNXEon+0AeieIHApUoVghCAz8wj+R1joSmI/fZUYVjJe7r0AFfXx
 88e7Up4oT0Etm1100G8zxR5hXorRf2WhhsjcHSkkpmitwKyY3tXYLgaqZnvLwv2ps4iE=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbcXW-000000005Qj-27E2
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 11:42:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CEE5F60C9E;
 Thu, 10 Dec 2026 11:42:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 541811F00936;
 Thu, 10 Dec 2026 11:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796902936;
 bh=7YhjjBfOR0FGqmzk5FSm/HvVFI/Tj3cYFnow2EfKP18=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=hrl4EyLAvPLfuJOB9bv8nX2KOejTYDkmHnC1vm7dhaHH5R42CnDj8goQOQ+lKPPxH
 ZqwZppI3E75eCsgkBC4BrjxWoKyWWDDY3h0PlWbpuBHCGzXb/SIkz0T1n/vd7aHE1W
 xx77gqBxwuH0xpRStLg06Vi07NaqFdJc2ZrPEswNMDFLPUm3iggmgxqKB4jwVcTGiN
 +3pvjOf0jG/EPDmorLaTzhXlJUZroprvabB+QABrMtSdUKXRvu1efM+5bFvngfQARH
 S1O2+5dbld92C5nsL2+PDwm0d1j0SU39tz12zkx3eupHUEb9GZzlK70KE5x0i5SOvw
 dPF1JlSPUq/7g==
Message-ID: <6989b7bd-2b9a-4040-94b2-d5a650943da1@kernel.org>
Date: Thu, 10 Dec 2026 19:42:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: keosung.park@samsung.com, "jaegeuk@kernel.org" <jaegeuk@kernel.org>
References: <CGME20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
 <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
Content-Language: en-US
In-Reply-To: <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbcXW-000000005Qj-27E2
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: fix to keep m_last_pblk across
 direct write mappings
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
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 18:48, Keoseong Park wrote:
> Since commit f0a7adfedcc8 ("f2fs: don't break allocation when crossing
> contiguous sections"), a direct write in LFS mode that allocates a
> block which is not contiguous with the current mapping ends the mapping
> and remembers the block in m_last_pblk, so that the next mapping starts
> with it instead of allocating again.
> 
> The value is carried over in iomap->private, but iomap clears the iomap
> between two mappings, so the next call never sees it. It allocates a
> second block and the first one is left unwritten in the log.
> 
> Keep the value in the private data of the iterator instead, which
> lives as long as the write.
> 
> alloc_mode=reuse below is only used to get a non-contiguous section
> with a single writer on a fresh filesystem. Concurrent direct writers
> lose blocks the same way with any alloc_mode.
> 
> Testcase:
> - mkfs.f2fs -f /dev/vda
> - mount -o mode=lfs,alloc_mode=reuse /dev/vda /mnt/f2fs
> - for i in 0 1 2 3 4 5 6 7 8 9; do
>       dd if=/dev/zero of=/mnt/f2fs/k$i bs=2M count=1 conv=fsync; done
> - rm /mnt/f2fs/k1 /mnt/f2fs/k3 /mnt/f2fs/k5 /mnt/f2fs/k7; sync
> - echo 1 > /sys/kernel/tracing/events/f2fs/f2fs_map_blocks/enable
> - dd if=/dev/zero of=/mnt/f2fs/dio bs=8M count=1 oflag=direct; sync
> - cat /sys/kernel/tracing/trace
> - cat /sys/fs/f2fs/vda/dirty_segments
> 
> Before, the f2fs_map_blocks trace events of the direct write show that
> the first block of each section it moves on to is lost, and
> dirty_segments reads 3:
>   file offset = 512,  start blkaddr = 0x1c01, len = 0x1ff
>   file offset = 1023, start blkaddr = 0x2001, len = 0x1ff
>   file offset = 1534, start blkaddr = 0x2401, len = 0x1ff
> 
> After, no block is lost and dirty_segments reads 0:
>   file offset = 512,  start blkaddr = 0x1c00, len = 0x200
>   file offset = 1024, start blkaddr = 0x2000, len = 0x200
>   file offset = 1536, start blkaddr = 0x2400, len = 0x200
> 

Cc: stable@vger.kernel.org

> Fixes: f0a7adfedcc8 ("f2fs: don't break allocation when crossing contiguous sections")
> Signed-off-by: Keoseong Park <keosung.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
