Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6AE606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BclaZQax;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ce7I7BQO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X7NciAH9;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+SWB4Lc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=djBOPz8iWcmKxcV28OML5FPzDcGpe28w5Y4zBd6ksig=; b=BclaZQaxj7GxMRmmRW+alP/K/0
	I8qEVOYjqxcC/4qDL6+kCgoysSt2FqBVGmKBfkn4hyqRG5yuuf14qKxMjzVVeIAWBZa519MZyyCJn
	fBmq3AuMcdWNNatJdOKbKvzspmSBTEQwalli9Usghq7/FlWmRzyqz6lHttjKPNeDS018=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaVhJ-000000003cg-2Giv;
	Mon, 07 Dec 2026 10:11:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <xiang@kernel.org>) id 1xaVhH-000000003cY-2Qao
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 10:11:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=; b=ce7I7BQO3uOXhOWXIFXkBu1oJN
 KqS2BS+6tMr14k4zTS5jUqE6xgTZYODCjw21htrZ1RtoYDmaFfC0CZTJN4awYvM6AHp7ldSUgBnUB
 Gnp+R257U06OADLdZBBXbKqfXo6PFzQqSp8BXR7cyxKUXmsNNt2n0mD4qg5HYPoT/8O0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=; b=X7NciAH9VKWimfosOpWNiwqQ/o
 DG144q2Q+Q/pvjiWgH4iUZeTaW6fwhivhYutVRTuq6EpONZLbgAD3ETHFN+QJs/15yGxBaFSvv8tb
 QDOhK3TYF76R3bz+88SMjCH9u2AIosIqTMfg93akrpvQUM4kUShNTpn+r9wr3zUPjlOY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaVhF-000000007bc-4Aun
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 10:11:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 935EB4397A;
 Mon,  7 Dec 2026 10:11:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787671F00936;
 Mon,  7 Dec 2026 10:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796638304;
 bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=V+SWB4LcodFi53b0zkERZq2k3bqMGoeT/X8DkbZIIXBN1jDHYM58tB7xtI1O6IRVY
 mayUWmdS5Ahagkr/Q0bdJVVxCABSxI8vgBY8FEfvojQ5qGb6TKLVMoT5TQWsz79CYu
 9Hd5NwDbEhjpU7LCqocSoQChwBEZlNEDDrApI9SiAcUAXPfzi+u22IKV1r6GYZx13w
 DCgb4lrga7iHcCd5lApNwyogKz0DQbmk6BpfapvYdNW3b4XDt9qWc0fM3ZUbL7nVYP
 RO46ask1FjkITw8SACQX/aRl1bYKWNvbBa9D5x3QVxHT4kTOUeTuR4dQM7cpbFI90a
 D4vH83WsBKvxw==
Date: Mon, 7 Dec 2026 11:11:25 +0100
To: Juhyung Park <qkrwngud825@gmail.com>,
 Yann Collet <yann.collet.73@gmail.com>
Message-ID: <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
Mail-Followup-To: Juhyung Park <qkrwngud825@gmail.com>,
 Yann Collet <yann.collet.73@gmail.com>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>,
 Justin Stitt <justinstitt@google.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Matt Turner <mattst88@gmail.com>,
 Magnus Lindholm <linmag7@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Jens Axboe <axboe@kernel.dk>,
 Andrew Morton <akpm@linux-foundation.org>,
 linux-doc@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sungguk <sungguk.na@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-s390@vger.kernel.org,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Corbet <corbet@lwn.net>,
 David Laight <david.laight.linux@gmail.com>,
 Eric Biggers <ebiggers@kernel.org>, Gao Xiang <xiang@kernel.org>,
 "S. Biplab Raut" <Biplab.Raut@amd.com>, linux-block@vger.kernel.org,
 Jaegeuk Kim <jaegeuk@kernel.org>,
 linux-arm-kernel@lists.infradead.org,
 Nick Terrell <terrelln@meta.com>, linux-parisc@vger.kernel.org,
 linux-mips@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-crypto@vger.kernel.org, linux-alpha@vger.kernel.org,
 linux-erofs@lists.ozlabs.org
References: <CGME20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaVhF-000000007bc-4Aun
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Gao Xiang via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Gao Xiang <xiang@kernel.org>
Cc: linux-doc@vger.kernel.org, Dave Hansen <dave.hansen@linux.intel.com>,
 linux-mips@vger.kernel.org,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 linux-mm@kvack.org, Bill Wendling <morbo@google.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Alexander Gordeev <agordeev@linux.ibm.com>,
 Sungguk <sungguk.na@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-s390@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>,
 Magnus Lindholm <linmag7@gmail.com>, Helge Deller <deller@gmx.de>,
 x86@kernel.org, Russell King <linux@armlinux.org.uk>,
 Eric Biggers <ebiggers@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Yann Collet <yann.collet.73@gmail.com>,
 Michal Wilczynski <m.wilczynski@samsung.com>, Matt Turner <mattst88@gmail.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 "S. Biplab Raut" <Biplab.Raut@amd.com>, Sven Schnelle <svens@linux.ibm.com>,
 llvm@lists.linux.dev, Vasily Gorbik <gor@linux.ibm.com>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Heiko Carstens <hca@linux.ibm.com>, linux-alpha@vger.kernel.org,
 Richard Henderson <richard.henderson@linaro.org>, linux-crypto@vger.kernel.org,
 Nathan Chancellor <nathan@kernel.org>, Nick Terrell <terrelln@meta.com>,
 Borislav Petkov <bp@alien8.de>, Jaegeuk Kim <jaegeuk@kernel.org>,
 Gao Xiang <xiang@kernel.org>, linux-arm-kernel@lists.infradead.org,
 Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-parisc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, Nick Desaulniers <ndesaulniers@google.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Minchan Kim <minchan@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-erofs@lists.ozlabs.org,
 David Laight <david.laight.linux@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Juhyung,

On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
> FYI,
> 
> 1. The 'current' macro rename is merged upstream:
> https://github.com/lz4/lz4/pull/2112
> 
> 2. Latest LZ4 tag causes EROFS decompression corruption.
> I've been personally running latest LZ4 and encountered this recently while
> working on Android.
> 
> This was fixed upstream via https://github.com/lz4/lz4/pull/2102
> but not released as a tag yet.
> 
> Once other merge concerns are resolved, might wanna ask Yann to drop a
> stable release. I'm sure he'll cooperate if it's for kernel merge.

Yes, thanks for catching this.

LZ4 v1.11.1 codebase is now broken, it should be fixed before
this series lands into the kernel:
  either this patchset merges the inplace LZ4 fix or
  wait for another new LZ4 release tag.

Thanks,
Gao Xiang

> 
> Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
