Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480E7606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CmtVEa9g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=nHGamJK3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IqGd9QTs;
	dkim=neutral header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cDZ3lF0P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=yWcpwIoed4ll6E7KLW4gwWb4GCCcjVSUS6zcIjx3kss=; b=CmtVEa9gPAASyxm6Ht96vaEdal
	P7jeRESTMw0XtLv7et+Y2I2YkoXCmstqxtkveWNlnXwb8zCyJVqqBIj6hdgv5g3NHMVcAX3vMkcaY
	JhWrhJEDr9GIfHerxi7YZrmxDUJ1Uowcb624sgGqSjZrU1fijhH1ks8fTa+YttvkC1vI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYwxz-0000000073w-11T1;
	Thu, 03 Dec 2026 02:54:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <senozhatsky@chromium.org>) id 1xYwxv-0000000073e-35Z8
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:54:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=; b=nHGamJK30AXpXiaY2tzpA6eQ6q
 KmxgRu2WVUi/4XIgByY4Bat6PMEmzhmwtPbbBJ78NSDG1XAdqczgHLyl23+utQvCNogdr9QZJvi/M
 vJCI4i4wZRYUxqfpMLVKRoETHLSw6WZtO9NylYD+/7411NOG7Sg0HrUCPq20kjPqX5ZA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=; b=IqGd9QTswjOEqv79nIQAevdEWb
 JkegrxUZ2BL/uJFgyMG4guwdJfMQpj2k30sF2PE4ZAZ+H0vBcXVH+R2LgfS1QSfQqEIoBHtSRVylW
 11fi9x3XcQkC3ayi9HRIMxEQiQDHYNNQZThhu+i8hz98HebKMUtmaeYRpFJX9HhWI0dE=;
Received: from mail-qt1-f182.google.com ([209.85.160.182])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYwxv-000000002e3-17MB
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:54:35 +0000
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-53664b4860bso147657201cf.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 18:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796266469; x=1796871269;
 darn=lists.sourceforge.net; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
 b=cDZ3lF0PDJw11DTzBboFpWp6nYipIRVV9DJByf+dvM1nTbhpat2IQ64kk1LceNcF9Q
 vP/hSuuMXElPlEpRoircGd+zI8Fm703iErpnJmIDgwmRk0JrTWHwZYQJGZxIN7mr8kdh
 +IMoBzQoYqAgh/VeT15avzbH4ZUr3qhw5wIps=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796266469; x=1796871269;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
 b=JRHRJcIlxq2UFj7khF1fD3Z/9BkiOyMSZZJCGUhmH6minvea0kNE/oe2XinmvJtci7
 LU1YCKJ0pPLF9birAhNohHK8RQ/Zb+vAAjtKV2BUrEzWqc67aO2KeNOVjUlsZlvC77NP
 1fC1kdJbMX9DxrWxQasGOcX8PKq46VKLFSIdhqwECGXkfjN0lAl39pifbQ10/YXNjuni
 bhyYF/dLsdMaUE1S+L+0LNbSySwpdczR0ovD3rZYyU1dxwJ6vIFrkd96VNPo/LDA9ZWP
 9KTRGw2Lp/CX2AHtx1QsElNhty8Z0RPOa8+TpHmj0NNxhIRIfvW1I5e1ZFN3KMNf5yAu
 tqBw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7imAcAoBvHjZSnq9/rPbEY5q+jPKeWVOi/h2J4CXXhItNK3hgDB5zHh6GhJ9OKGb7hoAYdedYJM4FTHA8FLyj@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+YABuqI9zajRv3qtCyIWwzD3VaNn94Q7bWYckgvABtfRL71rBJ
 smKuSg1fz2p0wChYzfMvd6fsVnfN638vLaF4JTpYl3b7dXsdTQoXN2ieXO3/RTG7sVJcwBgklRw
 EaYI=
X-Gm-Gg: AZFdTZfkR34iv692VwPNUgNXzxlFL/ROlxFrbdlFwVeclxflA5LUN25eGjxF01B5D9v
 C6goVjnb7TH/KKFDp7FVAsALG6LcwcgCihpj7NdRKjwpRKDpigBxY/q6gOg+awnZ7F4PNx1FtcO
 FRYxp8THY1+7Nr/GpT7usms4Z7MS9/eSIWuRv6pLvTi73Sw6rmGhCjfn4WwUaiH6MBVGL5k7eG4
 C1jDkhqvpspWD6LXWtcnxQkOT0NvFqR09SSxhY0rgEYmp1o+kyE/KGLYpIVX1unC6Ng0dYkROTA
 CHs1yo3lQWYYcI0GUIQ890lI4YHV7OSL5gvZGge8Wb1JilJ1llb7lq+WLv1UzI3cpJbL/B/++Su
 FXDoh1JoM5bYemhqPwOVrd9Ti/qa1JHE42E+KXQ/0wO9+ij3/j9LjGKJnX2TA6uOcvN+tdWjhcN
 uOvQPeI81Mqlo0Gf4OHCtRhGx5DwVArEKPuuupJapgF6dfr0nI9o4EBDGHJMiF2ZtnL39IkAS87
 t9wDfx6GJigkdXZ9KEsPAFTPGNnNZe6CRQehdi9hpJe/NO9U/OQtU18s0hki10vKq8AO7fbRCsF
 70KwD7OgJVFkPUj0X/r0SuvRzh2jQ0q2M6t5WxE1qu2VrUFN0g3gwuBZW9HtKYED7yYRrJp4zvY
 qlSMSDy0iW37zeQ==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id
 d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319; 
 Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYwxv-000000002e3-17MB
Subject: Re: [f2fs-dev] [PATCH v3 13/18] zram: lz4hc: compress levels above
 9 as level 9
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
