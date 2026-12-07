Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC2E606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=W2yx9lu1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hwHI30dM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WB4YrzOj;
	dkim=neutral header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VsFnc9t/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=o/XM3w4UQthquIcQg2JbZ0LWC9y8uK0xpUhukUzfF9M=; b=W2yx9lu1CRfaUJZ52eXBLEVeWK
	r7Nx4w/mHO921mNZPY5h1BXqjwnib90uwNonztGKacf6/yb67UR+AOaHMddQzs0Gpf6GWo6Retwv7
	CGA2vqs/Vivu6FX2ahBAd6aux66qW/TbpPTdlfpV/ExbE+xztfi6IThLqbzSPxZKBxE4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaOyz-000000006Vb-2WE0;
	Mon, 07 Dec 2026 03:01:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <senozhatsky@chromium.org>) id 1xaOyx-000000006VV-40sM
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 03:01:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=; b=hwHI30dMxoOQj8bkfOPgkK8NEx
 U+u6DJk+1kBeZFDS3G93q6+RocKR5njeAMIJNEPKBm2CH/wnHnJy5g1iy4sfBi2/G4L9qlwGtF64r
 4Y+vzR7lj4ez+VAYaBlhQRU2VZLC0okjxrNivG+bsr6tr5uBbuOsVlUdCo1oUBXnGK7A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=; b=WB4YrzOjfKJrdPA78KWmtAjISV
 Ob3dlGpS14IAmR2nYnfCRXfkx6VqZDfzw3TH/2jMaw9FMyqvI1pKME2J0eZLIoX/lidYYnB0t3UbD
 3cyOXKmM6q+k8fbD4PwxiA00qtzk3H6MtPal5L0nJu7XY7P514pZKWFEdUcGJDjugS3g=;
Received: from mail-dy1-f169.google.com ([74.125.82.169])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaOyv-0000000058v-1hue
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 03:01:39 +0000
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-3874cf36e63so4357153eec.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 19:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796612492; x=1797217292;
 darn=lists.sourceforge.net; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
 b=VsFnc9t/ZWWNiOKhv1awku3Y3j+HljMG9N4ATv5YUWoicSFQF94cASfZNR0YnyHqCP
 X1dHv95nk4FNHFh/XFowolIJowC5Z9598o+OJI/l0nxM2fDdzCXMmxBg4rRzRggQCEII
 Twy3ipUdbmYZPYeauRPqEXWXCN4dmbrTPKNwA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796612492; x=1797217292;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
 b=cly5doeYkQkpe1TCrzHXX9ej1XO52oX4+oomaloOBsIT8VJwRkCa3gwRsf5St7dC6a
 dzE6UMPVNRflixm24hLbqDJW16N3z6n3nORgj1iXL4H51fKqOJmJ/OaCG8IMBJnV5Plo
 jsrG765fQIIei5n38pmn0ewz9ztOLnUvVa8t1mkvyCw0dGIZUCifwcnWtb/1wPquUCsp
 6LnOySfvIrLgDS5u2i8L1gmfc/Isq/zy7ngU1egrGzdVC2uT9gKUizKvF49Ltg2/nHAX
 n8XZHS9/l+LRoGdmbmpElxO2pJBf1xMBsukUyu82Dc2KJXMWTmwz6Xu0EtrlH7a/bien
 io5g==
X-Forwarded-Encrypted: i=1;
 AL+hErElQ+SLQfhnMTx0vHkAMFKJDfOm5aQgVov28iyettbU90oXeL5dS1dLUyQlgXTzZFJeHTJ1m2cLsuX2ON/DfZ8E@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGxfqYOpYPvu+OfC8UhaFJasr05OBG/6o6PUtsijJyPXQGfPqMt
 Nta4hqZlIzbN5sxmuzC8ceUAfQTwG8sSA3gzZj6uNrltEN3ObzEcGY/t7oaxlbLymA==
X-Gm-Gg: AZFdTZei4EUTeSGSydDoEcEoIS5QZRiyLf661q4uqAYVh0rb+lMBL9krZxf2faGRs2f
 c51IekqugRO+s3aUkIbdsOCAm/Md/CPyhXLOttBxEIfGnZDTyTtu+tDPoJEzEQd37oH1uzG/unf
 O3Yb4fyPogC2sjjm9kazeEuHfyFUSF7BECKUy+ZVKLpdfo3tsVjOo59BHUm2e1Dth7iwmDz909d
 hxAdU7pqN4RLHYbvODJ2Xu51Y/fPanNlibt7iRpTY/655Kj3Dizsv/qRtNl2FdvyFBcSDwsUG16
 NdnVjX9ittLOA6w2LzIhyEqywQgzOpMEP742zMidPpItSIyIXL791Njd/Dw6qjW5HvO25FAlEYH
 ncSIjI+DTU5MJYDLvEN2D+PxE2YRVKIPi3xC2h5xS7zQ+OU3WrwuIJEUg8uPJgYSFY6IFepgYEm
 md7H98KC0E1tUvQc2LHSKlMNYT8SzZIjyJUmzbDm/vIqcA+1ayn+U//gEj3VgDmEpTa9i8YS8eT
 1H2do1y2u9SjGj5qGpgcxswemVO4d6zgE8xmmEBQ9wDkKrr+VZWHApP8+ziw7s0ek6L+WII38Lm
 tv199ri5/pvfYY2cbees5suKxD0UtnbYLzIwIH3g/PtgyDXtDfP1EOdS8dGJcf1C0nelqFxrlSC
 m60O71g/gNWYa6g==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id
 5a478bee46e88-38752142299mr9435113eec.21.1796612491748; 
 Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38752204591sm42751552eec.21.2026.12.06.19.01.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Date: Mon, 7 Dec 2026 12:01:22 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Message-ID: <axYg7RGyOhgTTheN@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axYgcgKnVdGxkv2M@google.com>
X-Spam-Score: 2.2 (++)
X-Headers-End: 1xaOyv-0000000058v-1hue
Subject: Re: [f2fs-dev] [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc
 hash chain search speedup
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-doc@vger.kernel.org, Dave Hansen <dave.hansen@linux.intel.com>,
 linux-mips@vger.kernel.org,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/07 11:58), Sergey Senozhatsky wrote:
> On (26/12/02 18:33), Michal Wilczynski wrote:
> > lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> > LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> > than x86_64 has general-purpose registers, and tests for an external
> > dictionary on every candidate, even when none is loaded. On the 4K
> > pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> > replaces.
> > 
> > Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> > up the hash chain search without a dictionary": input without a
> > dictionary gets its own copy of the search, without the external
> > dictionary branch, which checks the maximum match length on pointers
> > it already holds. Output is unchanged.
> > 
> > The pull request is not merged yet. If upstream changes it, this patch
> > follows; once a release has it, the next re-sync replaces this patch.
> > Note the change in lz4_deps.h's description of upstream/.
> > 
> > Link: https://github.com/lz4/lz4/pull/2216
> 
> Worth noting that this and next PRs are not merged upstream yet,
> as far as I can tell.  Do we want to wait until they are merged?

Ah, #2217 was closed in favor of #2230.  It probably makes sense
to not take any un-merged PRs (now and in the future).


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
