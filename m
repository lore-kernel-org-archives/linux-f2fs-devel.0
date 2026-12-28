Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE94606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 15:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DjJGmzts;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lcHj1djM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OZYE2HUw;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=I8H714R7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:In-Reply-To:From:To:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=mFjWmhFOP9SAEN5wLA+OOEHvCamh5XF3t1mXD32vlrY=; b=DjJGmztsyL4lwgYPcWo7OS06Z1
	XBGexjitlNjcDW5R0dEfBSSyypynqOMtvFVOSErlicah4ihz3JIZlC/NLhqJiY3KsF4uVI4u1LcDu
	utUA4rAqHvUEFWPmJ01lXfyGCACzxix98qah5GJFlD5B+HGm6npmikyICLHK2xKxHwS8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiCgO-000000007Xf-3krE;
	Mon, 28 Dec 2026 15:30:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xiCgN-000000007XU-16Wj
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 15:30:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Content-Transfer-Encoding:
 In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pIiVDxZ0Ky9sTiFvTNJOqvNiNsgTuOfTMy0lRKkizwM=; b=lcHj1djMOJUwgopBHBe0mGAzac
 kpWoQQVwnWmQWx/21iJnvkXXmWSm0FolDCOpcWcDs9OQS760BARHr2uE2Kpqi6hFbQeU+dMePgUT2
 C01ao8PmoIE+0kg5LiLIynX8ggsW9UlxvDJYUGo6r4bBjgkRV67v8fr2La1bN6Ry/Yd8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:Content-Type:Content-Transfer-Encoding:In-Reply-To:From:Cc:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pIiVDxZ0Ky9sTiFvTNJOqvNiNsgTuOfTMy0lRKkizwM=; b=OZYE2HUwkU3I8arljXCcyjnxGr
 QKX2KUw80BV811mLr+Xm5OWTD4zCntiCRCanzvDPa/S7LQs7OLbUZJiqRZUSkyhNfVuZ7QmhAm3g+
 Zi2Ega+cllZGFkJCImN7cb82juxL2ofKBjmGpqp84cF9oJtS8mQpi71Ba+19XNqcPD44=;
Received: from mailout2.w1.samsung.com ([210.118.77.12])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiCgL-000000004hW-1XaO
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 15:30:43 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261228153034euoutp020017fea392b04f297d89405bc6e6de79~1dJrNB4G61428814288euoutp02w;
 Mon, 28 Dec 2026 15:30:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261228153034euoutp020017fea392b04f297d89405bc6e6de79~1dJrNB4G61428814288euoutp02w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1798471834;
 bh=pIiVDxZ0Ky9sTiFvTNJOqvNiNsgTuOfTMy0lRKkizwM=;
 h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
 b=I8H714R76Rd0NjLkjQ4nyrXZKiNy/ihDkEgQM/7lEijWA4+fKzMeb3DPYQev3W2vH
 Ba0JL/cv4MsRmYwppJRdRS5KTtRvx3UHd2slB6NBNtglLWGUlkQwsJBkMG9rRDooqV
 4U4XVsEIvn4jnvPL2/CB+xeEDYhozFVVfzTN6JFo=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261228153033eucas1p1fb359db808c51480ad3a5ed07c8bc113~1dJqdFXBA2124921249eucas1p1Y;
 Mon, 28 Dec 2026 15:30:33 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261228153031eusmtip17721d89d6f7ffe33bef8b6e5adacc00c~1dJogy9bl2546225462eusmtip1x;
 Mon, 28 Dec 2026 15:30:31 +0000 (GMT)
Message-ID: <6cb8cee1-ab47-4b11-ab32-40cbfaa8756b@samsung.com>
Date: Mon, 28 Dec 2026 16:30:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers
 <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt
 <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>,
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer
 <tsbogend@alpha.franken.de>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, Helge Deller <deller@gmx.de>, Heiko
 Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander
 Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
 <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>, Sergey
 Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, Andrew
 Morton <akpm@linux-foundation.org>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
X-CMS-MailID: 20261228153033eucas1p1fb359db808c51480ad3a5ed07c8bc113
X-Msg-Generator: CA
X-RootMTR: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
X-EPHeader: CA
X-CMS-RootMailID: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
References: <CGME20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3@eucas1p1.samsung.com>
 <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
X-Spam-Score: -1.5 (-)
X-Headers-End: 1xiCgL-000000004hW-1XaO
Subject: Re: [f2fs-dev] [PATCH v4 00/18] lib/lz4: stop forking upstream LZ4,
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
Cc: linux-doc@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sungguk <sungguk.na@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-s390@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Corbet <corbet@lwn.net>, David Laight <david.laight.linux@gmail.com>,
 Eric Biggers <ebiggers@kernel.org>, Yann Collet <yann.collet.73@gmail.com>,
 Gao Xiang <xiang@kernel.org>, "S. Biplab Raut" <Biplab.Raut@amd.com>,
 linux-block@vger.kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
 linux-arm-kernel@lists.infradead.org, Nick Terrell <terrelln@meta.com>,
 linux-parisc@vger.kernel.org, linux-mips@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
 linux-alpha@vger.kernel.org, linux-erofs@lists.ozlabs.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 22:04, Michal Wilczynski wrote:
> The in-kernel LZ4 is a fork. The decompressor was last synced with
> upstream v1.8.3 in 2018 and the compressor with v1.7.3 in 2017, both by
> hand. Upstream has made over 600 commits against lib/ since, and the gap
> is maintained one cherry-pick at a time.
> 
> That has left real bugs in place: for example, the forked
> LZ4_decompress_fast() has no bounds checks on its input, so corrupted
> input reads past its end and before the output buffer.
> 
> This series vendors the upstream sources unmodified and adapts them at
> build time, so a re-sync becomes a directory copy:
> 
>   upstream/lz4.c, upstream/lz4.h    verbatim upstream sources
>   upstream/lz4hc.c, upstream/lz4hc.h
>   lz4_deps.h                        the build environment
>   lz4_kernel_api.h                  hands the LZ4 names back
>   freestanding/                     ISO C headers -nostdinc drops
>   lz4_compress.c                    the kernel's entry points
>   lz4_decompress.c
>   lz4hc_compress.c
> 
> 
> ---
> Michal Wilczynski (17):
>       lib/decompress_unlz4: use LZ4_decompress_safe() before boot
>       lib/lz4: remove LZ4_decompress_fast() and its variants
>       lib/lz4: add lz4hc_mem_compress()
>       zram: lz4/lz4hc: size the streams by the library's constants
>       f2fs: size the lz4hc context by the compression level
>       lib/lz4: import upstream LZ4 sources verbatim
>       lib/lz4: take upstream's larger in-place decompression margin
>       lib/lz4: take upstream's rename of the local variable current
>       lib/lz4: take upstream's lz4hc pattern analysis rework
>       lib/lz4: take upstream's lz4hc hash chain search without a dictionary
>       lib/lz4: add the build environment for the vendored sources
>       arch: boot: put the LZ4 freestanding headers on the decompressor path
>       lib/lz4: switch the compressor to the vendored sources
>       lib/lz4: switch the HC compressor to the vendored sources
>       lib/lz4: switch the decompressor to the vendored sources
>       lib/lz4: replace lz4_kernel_api.h's prototypes with <linux/lz4.h>
>       MAINTAINERS: add an entry for the LZ4 compression library
> 
> S. Biplab Raut (1):
>       lib/lz4: add KUnit tests for compression and decompression
> 
>  Documentation/filesystems/f2fs.rst   |    2 +
>  MAINTAINERS                          |   10 +
>  arch/alpha/boot/compressed/Makefile  |    3 +
>  arch/arm/boot/compressed/Makefile    |    3 +
>  arch/mips/boot/compressed/Makefile   |    4 +
>  arch/parisc/boot/compressed/Makefile |    3 +
>  arch/s390/boot/Makefile              |    3 +
>  arch/x86/boot/compressed/Makefile    |    3 +
>  drivers/block/zram/backend_lz4.c     |    6 +-
>  drivers/block/zram/backend_lz4hc.c   |   13 +-
>  fs/f2fs/compress.c                   |    2 +-
>  include/linux/lz4.h                  |  261 +--
>  lib/Kconfig                          |   15 +
>  lib/decompress_unlz4.c               |   22 +-
>  lib/lz4/.kunitconfig                 |    5 +
>  lib/lz4/Makefile                     |   17 +-
>  lib/lz4/freestanding/limits.h        |   14 +
>  lib/lz4/freestanding/stddef.h        |   15 +
>  lib/lz4/freestanding/stdint.h        |   14 +
>  lib/lz4/freestanding/string.h        |   14 +
>  lib/lz4/lz4_compress.c               |  946 +----------
>  lib/lz4/lz4_decompress.c             |  724 +--------
>  lib/lz4/lz4_deps.h                   |  119 ++
>  lib/lz4/lz4_kernel_api.h             |   34 +
>  lib/lz4/lz4defs.h                    |  247 ---
>  lib/lz4/lz4hc_compress.c             |  799 +--------
>  lib/lz4/tests/Makefile               |    2 +
>  lib/lz4/tests/lz4_kunit.c            |  912 +++++++++++
>  lib/lz4/upstream/lz4.c               | 2955 ++++++++++++++++++++++++++++++++++
>  lib/lz4/upstream/lz4.h               |  873 ++++++++++
>  lib/lz4/upstream/lz4hc.c             | 2348 +++++++++++++++++++++++++++
>  lib/lz4/upstream/lz4hc.h             |  402 +++++
>  32 files changed, 8038 insertions(+), 2752 deletions(-)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20260904-lz4-vendor-upstream-4bc2202d0ffc
> 
> Best regards,

Hi,

Upstream LZ4 has released v1.12.0, which contains the four upstream
commits patches 7-10 carry. When I'm back on 7 January I'll send v5,
rebased on v7.5-rc1 and importing v1.12.0 directly, so those four
patches go away.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
