Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3F6606A339
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jQo87nJR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Swr2EHpH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=A6YDZLIP;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h0Rk6ln1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:In-Reply-To:From:To:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=cKcCBX1vEEk90AQlq22w3docWA/X/yYMHlIPMw7gzug=; b=jQo87nJRJAPNqHabFsWumvPY8e
	sfFMmmkC2XO6IVpaAkd7/K1pUJRZCJhQgkkGQBsiIsD+dQEn8U01naxMxIWOSqBrhIaT0A3GldIg3
	T/bypeSZ516DEiEVQJPwKxDSJ7O+k2M6AYaRyC0jD76S+kuPt6VZlE1Vw3ERPJt4b9xY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xadMB-000000005Es-1kWG;
	Mon, 07 Dec 2026 18:22:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xadM9-000000005El-3FDe
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 18:22:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Content-Transfer-Encoding:
 In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=; b=Swr2EHpHRkvAEQ159S4JZEFEFW
 bmvXAN82WB5TOBNEiI+c7lCI4bqHMKMEYhB3ibiNY8T5zD32SPSaUfFPjGIsxlfYYITtl/YFhIKGT
 u3qBn7hQ+EykiY7Ekp8015HeeRChmj2DYykDG9LTKJ5ktfQ0s89y2oTMY1eC2ZV/QRuQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:Content-Type:Content-Transfer-Encoding:In-Reply-To:From:Cc:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=; b=A6YDZLIPp3RokCks+Ok0a6t4Mq
 fn3aK8tNB6qfPKGiurLbycNCcMNNgy7XapyRxl9aSVv1i3YnGcu0DMjNVq7yrh4SPmEcp/W+f2/iO
 QB7e/8zzKjHXgg1dfmc3JZt+wFolOIR4Et+esu9sjAhroTlHqhYKTNCTcL91ddmgZCpk=;
Received: from mailout2.w1.samsung.com ([210.118.77.12])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xadM7-000000004IX-3oit
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 18:22:33 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261207182224euoutp02ab7b9c6106456e6b49917dcc2072d5cb~vC8tabt7X0684006840euoutp027;
 Mon,  7 Dec 2026 18:22:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261207182224euoutp02ab7b9c6106456e6b49917dcc2072d5cb~vC8tabt7X0684006840euoutp027
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796667744;
 bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=;
 h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
 b=h0Rk6ln19s80kwcezpd3wl6zDMTTNYa7eb4kfnzNfkb5qWadcZuKHKWangcMcksbH
 VH39eXJuwp68O/lt7OZR2D6d1On56TjsoLv+oyJBTvInAHdjkp83vI1JKCxa1mAfZ3
 mj9ln/9YlfKpK+OZkoOwAbhuw69o3AO+A03ANLWs=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261207182224eucas1p1b7586d4bf92053aee53ef12b4d9d223c~vC8tKtd_z1164611646eucas1p1G;
 Mon,  7 Dec 2026 18:22:24 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261207182222eusmtip15a8acf0127ba68b74a827892d5bd1447~vC8rOi5Mm2962829628eusmtip1a;
 Mon,  7 Dec 2026 18:22:21 +0000 (GMT)
Message-ID: <b4d2a4cb-50c0-45ec-9228-5cda23e21fae@samsung.com>
Date: Mon, 7 Dec 2026 19:22:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <axYg7RGyOhgTTheN@google.com>
X-CMS-MailID: 20261207182224eucas1p1b7586d4bf92053aee53ef12b4d9d223c
X-Msg-Generator: CA
X-RootMTR: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
X-EPHeader: CA
X-CMS-RootMailID: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com> <axYg7RGyOhgTTheN@google.com>
X-Spam-Score: -0.5 (/)
X-Headers-End: 1xadM7-000000004IX-3oit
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 04:01, Sergey Senozhatsky wrote:
> On (26/12/07 11:58), Sergey Senozhatsky wrote:
>> On (26/12/02 18:33), Michal Wilczynski wrote:
>>> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
>>> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
>>> than x86_64 has general-purpose registers, and tests for an external
>>> dictionary on every candidate, even when none is loaded. On the 4K
>>> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
>>> replaces.
>>>
>>> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
>>> up the hash chain search without a dictionary": input without a
>>> dictionary gets its own copy of the search, without the external
>>> dictionary branch, which checks the maximum match length on pointers
>>> it already holds. Output is unchanged.
>>>
>>> The pull request is not merged yet. If upstream changes it, this patch
>>> follows; once a release has it, the next re-sync replaces this patch.
>>> Note the change in lz4_deps.h's description of upstream/.
>>>
>>> Link: https://protect2.fireeye.com/v1/url?k=5b5d5526-3ad64061-5b5cde69-000babff99aa-cc3caba8e94f1042&q=1&e=6caaac6b-409b-47c1-97e5-17a95b024f96&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2216
>>
>> Worth noting that this and next PRs are not merged upstream yet,
>> as far as I can tell.  Do we want to wait until they are merged?
> 
> Ah, #2217 was closed in favor of #2230.  It probably makes sense
> to not take any un-merged PRs (now and in the future).
> 

Agreed, the intention is to carry only merged changes, ideally released
ones (#2230 is merged already, just not released yet).

I carried those patches in v3 so as not to regress zram, as explained in
the cover letter. v4 will drop 16-18 and take only what upstream has
merged.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
