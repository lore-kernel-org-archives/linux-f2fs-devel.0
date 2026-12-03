Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BE8606A337
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hdHoAsqN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IX9iGv3M;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YAXHIFhj;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=o66O9JSs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:In-Reply-To:From:To:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=d7FZq/0+gz/Wchfy5JjIz7WsZ990L1BaLtBap4AGvQM=; b=hdHoAsqN5iA8U6xiI371AMh0xp
	AmRTQn4lLbfPivVOkgyavrOA2TCR/Dl8ewdw8ceFCpV3cfNnlblPKrHqB7FqWbKv0G9LkxxNzowYT
	cqWGaIxaL7Tiwp4IqzM48SjrYdQUu8g2JaY27dqEpp2kHI8FcqrNY5HiLV3+gGmhCGeE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZ7lG-0000000042e-2rtb;
	Thu, 03 Dec 2026 14:26:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xZ7l9-0000000042V-1Gee
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:26:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Content-Transfer-Encoding:
 In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=; b=IX9iGv3M69cqCd3INdJGxUNFra
 +xfRd8PEQ3RxZIEAb1/TVftNQVE88Hi3bpOUFa1/zpkEn34oiMNAuV9sHS6XN2VEMCaq832fUij+C
 QJ5Tm+PGevvN9MWiHQLHFNRgtTrVzSAmU0Mfu3bwJUCm5ihmpqrzni8ns6xXZMG4/exY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:Content-Type:Content-Transfer-Encoding:In-Reply-To:From:Cc:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=; b=YAXHIFhjvby9moAB4GkzyHhP4t
 xxf6AxmEkfsao3nWa57HuYgoLJhL0cfwnSVOZKv/huIDi1yJ58F4KnUr6sQ3AqJWXSPkIgghsWhfo
 WbxI61z6w12gUrJaSlvVbj7WUR+DKXtMBnUICZB9YIGj04BfqdTuhpI1JdcCKCz0ebTM=;
Received: from mailout1.w1.samsung.com ([210.118.77.11])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ7l5-000000000k4-066f
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:26:07 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261203142556euoutp01841db8d75f2f93d7ec0b5b9cdfdc12e6~txJGZGlUk1212212122euoutp01j;
 Thu,  3 Dec 2026 14:25:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261203142556euoutp01841db8d75f2f93d7ec0b5b9cdfdc12e6~txJGZGlUk1212212122euoutp01j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796307956;
 bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=;
 h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
 b=o66O9JSs8/pvGChhQclnOqP/j0tEZenzrvb0iKRMFHX2yIcRBJFCERXR1cJjt98jd
 pw1pNeTgP97e2DuEMULr/WvDlmHHoqkNCKINwQBhAzwBPmGtcyu4PQYrKG9pByeI0/
 uF1y8XxRq2wgzNvABvHlX6YwO7dKkGrv7Nd13mog=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261203142555eucas1p29fc674201e7bcd1f0d7f3b81e61637aa~txJGD4BY12761327613eucas1p2E;
 Thu,  3 Dec 2026 14:25:55 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
 eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261203142553eusmtip29d5c347e7eb1409f08b4c9cce401b1f5~txJEIx-Wb3180631806eusmtip2h;
 Thu,  3 Dec 2026 14:25:53 +0000 (GMT)
Message-ID: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
Date: Thu, 3 Dec 2026 15:25:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <axDTLreo7yRoRPrp@google.com>
X-CMS-MailID: 20261203142555eucas1p29fc674201e7bcd1f0d7f3b81e61637aa
X-Msg-Generator: CA
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
X-Spam-Score: -0.4 (/)
X-Headers-End: 1xZ7l5-000000000k4-066f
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 03:26, Sergey Senozhatsky wrote:
> On (26/12/02 18:32), Michal Wilczynski wrote:
> [..]
>> +++ b/drivers/block/zram/backend_lz4hc.c
>> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>>  		 */
>>  		pr_err("invalid compression level %d\n", params->level);
>>  		return -EINVAL;
>> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
>> +		/*
>> +		 * These levels select LZ4's optimal parser, which on a page
>> +		 * compresses 2-5 times slower than level 9 for well under
>> +		 * 1% smaller output.  It suits data compressed once and
>> +		 * read many times, not swap.
>> +		 */
>> +		pr_info("level %d compresses as level %d\n", params->level,
>> +			LZ4HC_OPT_MIN_CLEVEL - 1);
>> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>>  	}
> 
> My preference would be to just return an error.  We should not correct
> "bad" user input.
> 

Levels 10 - 12 aren't bad input today. Zram accepts them and they compress
within 0.05% of level 9. With the vendored lz4 they select the optimal
parser, which on 4K pages makes the output at most ~0.25% smaller
while compressing 2-4x slower.

The clamp is there to keep existing settings as fast as they are now.
-EINVAL would instead break them on a kernel update.

If you're fine with that, I'll return -EINVAL in v4.  Or I can drop the
patch and pass the levels through unchanged.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
