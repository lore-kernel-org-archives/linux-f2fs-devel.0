Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777AA606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 02:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=j1XAv2Yx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QMJUOzEK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SfQIOrLY;
	dkim=neutral header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=drtYSFQ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=TWMEIIsTykz0oClFdzmmjPfvPu1eP2gfoswwmG0lFd4=; b=j1XAv2YxfuyUpAMeXJ4ckvPiqG
	O4RgGCgcpxPCEnMp5L+vWEqiAFNwwHxDaROAbir+N6tVV13jhScwSTZQhI3V7ZpTW/rAe0t02n2+Q
	DZVG5sopDL7FJISRf1eNRmV8DjMbjYrMda0UqhpkSzkE7MiagtIRiSPePf+cgc3IhPHQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaOGv-0000000055p-3zPo;
	Mon, 07 Dec 2026 02:16:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <senozhatsky@chromium.org>) id 1xaOGt-0000000055h-3F29
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 02:16:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=; b=QMJUOzEKdeqzZQ7zY/vsb/TD+k
 9mmWBW4QVqnkRvPuvGiB5IpZxg4WBPEPbn4dxxry5buQp61Z2IclLkbJUn/uj9FkVf4mKU5txfotb
 XtjgRsENSqBQTh/fl2E/rhgLllVr5N+IR4/jhEme6ivHFLY2ybFsO07Ir7vCmVztj+E4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=; b=SfQIOrLYzKQP9X0ou52EFjP3EV
 QpwLFPBun+ribFO9+HNU+7iaPcKTSr/QkJ442Um5mn0RqQYrCXUSu1FHv1rwix4xvjxRDSgRFaQtn
 lliIncygyI/CPE264GRpa9JzRGsuujbjG5h1pQCWYYKilw6Pq2Zlcr8D7bbxuM79dmnU=;
Received: from mail-vk1-f177.google.com ([209.85.221.177])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaOGs-000000004Lx-0lMD
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 02:16:07 +0000
Received: by mail-vk1-f177.google.com with SMTP id
 71dfb90a1353d-5f0394b923aso275263e0c.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 18:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796609760; x=1797214560;
 darn=lists.sourceforge.net; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
 b=drtYSFQ0s6sirKYq5duoA59yQgXTS/8gKFGea34a6i8bi/tX5IJiV663IwLtPAJ9ZL
 4waLLwCtziBcf8eDpVZ2wBVchyiSTpR4Tzg3h6i2UGkXT9Ui1P1qq4GOLIYLbcoG7S2o
 AO4wne1KhMGeOaQmGtdFJ6Di/r6ozfoDEQQ1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796609760; x=1797214560;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
 b=kBd/IlaGhB81Phopr/QDFLXXWHpry+jxiUf1u9ti+03HnSyo016sXIKiRx/eYKb/o9
 aFWSaKKEPg3tMqc46paRsJ7cLBv9G4GuJssMME8x5uRXnLS0VhbL3Jiq8P39XT01afRi
 q55uxcdGbhl4nwqSasZBh8h6Cls5KooNAg9N1GpCMlA1KcMseCFaIailtt76pIbhVx0R
 mn0jnZFaO70uLpNhiW4jyI2QRbcpLyhBT1Psbgxd/TNogZBAcxF9Fuak2utUsxNjNJze
 MlAmT5nVcJhcfpxknmS5tvqppFdpx1+23ETwHvD5MSpxdYFTLwrLJEj82M/uaNLnR/SC
 U6UA==
X-Forwarded-Encrypted: i=1;
 AL+hErE42bSAP5Z8DVHRVHHjQL1uFAZTqcIkAg1A4cxevm86vMConWEWrFHZUrimiz0Z151xV/K+8enunUtWkYX6Evmu@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFdWzPOIHubkyYPiyLHt3hV7/Xd9gdZjq2/QwLYCtRMNi+56J2r
 p661G7egw7+Z7J5l6t+BUL3gqnOSVP3RqN3ABxEeMKRcv/cIxb3CVYCnbsm2+zhK9Dogmv/Ubkx
 qCZA=
X-Gm-Gg: AZFdTZfYISXP2iO0zT5Vwrvojucr/sLpvs/e0GBaYanHFZSg+3YJh5F+suYf0v5KIrk
 04ojwQB+vk2b4svgfqfBUxfAOj0IwWwpe6wGe8eZj5kY6ZqpZsz0BBrIIZfuPfIYW0D/B7s5vdf
 1+DjFf3OpgGPjqxSywIxhcAAB/m+9nFwBOYL4hdpbq3psKUGFqd1DpsiXWSjiimT2njmdNSt7on
 J4rD6/5biUJseKyD9J8Jpubx4zTakdZLBfOhoRc8h0JsRzeQiE+Bd79Kw4cH+oONzu0TPvzeXOD
 XsdeBXbgPZY6fkxY8dRePwY3/6maaZElBn7ZJfwWSzMRlun6ez0jlkA6BkXQk72GI4g5JlHNL1V
 2M9hXRsOMCzletpGN9xu0VzjD9NMpXRC53uu6OG3WS5f96wpwDhcBH73FiTgMP9nbhujxL/Q5Tt
 Jx9ngVD8osK6aPdIR9cR4cVzgOr/EkFMerY7svqGvOD/jrW7S8nYxzmXovWHuEnYvg3lXLN3wek
 mfZWnnfWydcCWqv1j6AdqO1xqI/VqHCRJP9zZCONxASE0yFNpG/sJnrhauU87zEatX0NWJ3vgGv
 ULKFvoXAE1uV3yyoqyuU2e0aR8q9OqJDiyJ8Y2muCbmOZU5rbNPHnngN/P3+KoCF6vr0
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id
 5a478bee46e88-38752129223mr9035367eec.25.1796606066300; 
 Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
X-Spam-Score: 2.2 (++)
X-Headers-End: 1xaOGs-000000004Lx-0lMD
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
 Heiko Carstens <hca@linux.ibm.com>, linux-alpha@vger.kernel.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Jonathan Corbet <corbet@lwn.net>, linux-crypto@vger.kernel.org,
 Nathan Chancellor <nathan@kernel.org>, Nick Terrell <terrelln@meta.com>,
 Borislav Petkov <bp@alien8.de>, Jaegeuk Kim <jaegeuk@kernel.org>,
 Gao Xiang <xiang@kernel.org>, linux-arm-kernel@lists.infradead.org,
 Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-parisc@vger.kernel.org,
 Minchan Kim <minchan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Thomas Gleixner <tglx@kernel.org>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-erofs@lists.ozlabs.org,
 David Laight <david.laight.linux@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
