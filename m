Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57909606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EgxkocLX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Yx+L3KlK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lbzH6umN;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI23y3oH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yTnrEkfBesbGmyj0AYxKUbwg5FF2zZmLsZNpMcSEW6k=; b=EgxkocLX3gLxIGnqbykxIvzZG1
	zO9697yJZ1VeR3zvY/QH5rxPKFYG+iUIl1KJeNIl3nqAsh2kgzv9CRT4IvrgQn1CkmLR7tBxJ+yLV
	j/ZLA0oa48yAzn/8hAeSjno8/MpkU4D4c58yl8MgSd2OfWWzuG7Gr1Id8gdadRp27BKI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaps2-000000006CH-26lw;
	Tue, 08 Dec 2026 07:44:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <xiang@kernel.org>) id 1xaps1-000000006CA-0HAl
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 07:44:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Fds9q1AT2I/k+dwvpoM24++exz356B2+RYGgsXA5EvE=; b=Yx+L3KlKJDKVvlKBKVcUaI5Dt2
 xqYcuzBeeU7MxysqJiLE8TvtqQD5Zr0xXKCKK3SFSnNaGfhiCSvSbyb/1oHhFar1aaxzVdqIdw+Gr
 iuC4fetE0+vmEYFQii1HcyaYPLupB3xNfv/H1MW4UyAVyjdHqR0WE1sGPel+8+WyHodw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Fds9q1AT2I/k+dwvpoM24++exz356B2+RYGgsXA5EvE=; b=lbzH6umN1WHlwyw0WrhkofqMyC
 SjlVALMRMAMcD0d4cTc9OKsBhYqhmjOGf9Yt2mjjAM1j+t/9quaDhyvpKVseSplbikQs+BlD8Jk17
 XsrtwpcBQVK7RjyE/XRVXbs+ii92sC21Rp7z0gDWenbhsAkzxmzYDIIAKewJhwHsNnzI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaprz-000000005iJ-1G2V
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 07:44:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9797E41622;
 Tue,  8 Dec 2026 07:44:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE021F00A04;
 Tue,  8 Dec 2026 07:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796715849;
 bh=Fds9q1AT2I/k+dwvpoM24++exz356B2+RYGgsXA5EvE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=QI23y3oH65n4cgUfXE/Swu419Fi2nQTExYS/HGv5UJlx8s/qXxra4Zd4FnPu6biFD
 anB9+OTIQ2jT2L+baGH1Rt0uvEVr3gA06Pnsja49ieUJdfdmHsxkZ4jWb1pDkt+qdC
 DJ5UvwTaW2UTzxBTTQT4czvIiygRfY1zso+Az2PD7/K56Q7FIOs2RDhFDNWDwlnhcz
 ko0kyRNpHOHSFJw2qL0RLpDsyFuI72jzt6PeTjfYxi0zfQGQwpnP9bAOrsJamwhAJX
 eYoR07VAJbdcUwB5OkGg4KhlaOMtstwyfI/ti/rVp1pF7i8Tpr89oV+opUA7EeE6Ev
 bgfRSwAHHbyNg==
Date: Tue, 8 Dec 2026 08:43:49 +0100
To: Michal Wilczynski <m.wilczynski@samsung.com>
Message-ID: <axe1NAT1WHz_c6xT@XiangdeMacBook-Pro.local>
Mail-Followup-To: Michal Wilczynski <m.wilczynski@samsung.com>,
 Juhyung Park <qkrwngud825@gmail.com>,
 Yann Collet <yann.collet.73@gmail.com>,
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
 <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
 <93b6c492-cfa7-49dc-8ae8-8053945c5ef6@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <93b6c492-cfa7-49dc-8ae8-8053945c5ef6@samsung.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaprz-000000005iJ-1G2V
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
 Yann Collet <yann.collet.73@gmail.com>, Matt Turner <mattst88@gmail.com>,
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michal,

On Mon, Dec 07, 2026 at 07:44:55PM +0100, Michal Wilczynski wrote:
> 
> 
> On 12/7/26 11:11, Gao Xiang wrote:
> > Hi Juhyung,
> > 
> > On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
> >> FYI,
> >>
> >> 1. The 'current' macro rename is merged upstream:
> >> https://protect2.fireeye.com/v1/url?k=ba6d4c94-dbe659a2-ba6cc7db-74fe485cbff1-25b24f9b970be76c&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2112
> >>
> >> 2. Latest LZ4 tag causes EROFS decompression corruption.
> >> I've been personally running latest LZ4 and encountered this recently while
> >> working on Android.
> >>
> >> This was fixed upstream via https://protect2.fireeye.com/v1/url?k=412bb13f-20a0a409-412a3a70-74fe485cbff1-d3e4a4bb5a70934d&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2102
> >> but not released as a tag yet.
> >>
> >> Once other merge concerns are resolved, might wanna ask Yann to drop a
> >> stable release. I'm sure he'll cooperate if it's for kernel merge.
> > 
> > Yes, thanks for catching this.
> > 
> > LZ4 v1.11.1 codebase is now broken, it should be fixed before
> > this series lands into the kernel:
> >   either this patchset merges the inplace LZ4 fix or
> >   wait for another new LZ4 release tag.
> > 
> > Thanks,
> > Gao Xiang
> > 
> >>
> >> Thanks,
> > 
> 
> Hi Gao, Juhyung,                                                                                                                                                                                                               
> Thanks for looking. v3 already carries that fix as patch 11 sets
> LZ4_DECOMPRESS_INPLACE_MARGIN() to upstream's new + 65 lz4 PR #2104.
> 
> Agreed it is cleaner to take it from upstream though. #2104, #2112 and
> #2230 are all merged, so v4 will pick those upstream commits and drop
> the override. I've also asked Yann for a release with them in previously
> closed #2230 PR thread [1].

Thanks, but that is not a blocker for this series.

> 
> Gao, could you have a look at patch 11?
> 
> [1] - https://github.com/lz4/lz4/pull/2230#issuecomment-7492288313

Thanks for the explanation, yeah, I checked it,
that is fine.

It looks okay to me now.

Thanks,
Gao Xiang

> 
> Best regards,
> -- 
> Michal Wilczynski <m.wilczynski@samsung.com>
> 


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
