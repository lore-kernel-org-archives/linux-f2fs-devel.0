Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583D7606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 02:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HpOn/de1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=c+DLdhQW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KElItJzI;
	dkim=neutral header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZpQnx3fO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=FMzCh8u3Vlb/pv+ECQs2G0zcBD7bUaz+P2BePJVVFOo=; b=HpOn/de1CDCW2y7cPdjgluIPl9
	FcUzIuNdnp5uECVoq2v8k82LioIZ59ciNx8bNLnOcrokMFyD8zb/D+Uq6WLDIAinyRtPdPYXrd9Be
	smSR6iuYKCn65N8biNLy7FW6+y3ZnWgKBtpdQ4u7Ip6ASYwmP1Xe2stmNAAaRW1ULUcc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaOvt-000000005c8-0NjJ;
	Mon, 07 Dec 2026 02:58:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <senozhatsky@chromium.org>) id 1xaOvi-000000005bw-2Ezk
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 02:58:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=; b=c+DLdhQWy/4eVmL4i99GaJqnpU
 8bZI+ND0eShvzRr1EejnpArPUWMIIKX8Vvr+4ENzpO8OGFsNB+2bfTGPCYSwtf0R5/FBCPb6vC6XC
 31n714/DwHtvKg3DIb7Q7nE1VmpLV+HUceYmLC+tWchi4RjBBLQmGs8q26t1VSAdNZHM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=; b=KElItJzINvncw3hMhWrzLR4RPZ
 F+SS4KCDW6zLpSGTSHIEszGBU/zR8gBll5jKYEzQ2AJL6V2XvHcwRrmKahfSur+uujqbykfd4auhR
 sideFcEJjNEsI8QifBbSPUhw2CcNqGniaBchsGDlhnoQnzzI9XnZbugAwJhHLa50kuZE=;
Received: from mail-dl1-f51.google.com ([74.125.82.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaOvg-000000002Sv-3ylU
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 02:58:18 +0000
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1b546061d58so6536564c88.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 18:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796612291; x=1797217091;
 darn=lists.sourceforge.net; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
 b=ZpQnx3fObGpduhV3E1L2PXCLgTBmdJRkzFsqoUuDIoszi4Rwua2HFgV++aL/2KTGhZ
 C+HVxsmCE4FOxpqfIgsj6lJan7berCfzD4wxosmuxCxKPwDDXRSJ1+kPeNjIKZ06e3rm
 T2gspRVKFPv7+bRF31ZD2yoSasTsiQ+ItzZbI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796612291; x=1797217091;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
 b=LSuCxCEBdvllXv8q5hSm6ub3M8kf+tzeCTDYq+Hklz0kGQkuLDwiVvmiHu7wlWcD3h
 OmztUX1L4Eiw/QA/aZGuLaGcohAU8AV559itAJWHjbLNyrTmrbSI7FHSGuZ2A92jwAzH
 dUA6IBnp2HD5dL3aLQWUauzQWuhGML8p8Cbe3B3xb8ih4GjzpaFsMV4231Z1CQfXJq7x
 pHUeoKsYS6Dg8uV/fg17zLldC03AxshUDor5MTLh6ePjn4pcDRGacZmjfUFAp1i46lqU
 y7xjvTQuAoKiAKqPkRu2T+mlQEFXvK2ZfQfvQ07P3X3f8qFbIrM/9+5DNf5POfFdOGJc
 rghA==
X-Forwarded-Encrypted: i=1;
 AL+hErHo+F+K0FnDZJJR24wtoBdmUbjdQyIj8BtVLsV2n84uyIcvLZM250waitBf5eCBwXC8HDRiuEP31EvxxXKwezEg@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/azfwxSNgRSn+9m+MUpt+/eL+cCkoGZQa++lCJaXYu/AfUFSKT
 W3KiSPuEsMjA9RsWsy31NA53bSj32haLTVsNX0J73+0xcQj9x5U7TINnNvmRbmH0bA==
X-Gm-Gg: AZFdTZdbwxakAxFH2r6/7RIDuyki6gaWoxVaED4kBZr1Zd0v3t2KM5lee4XWhab98Fx
 dewRaVQRCNskGass1pDxn0RaIfs8Au76EYdstidMJvI+Dksu3LHvQJ/S2oVQcelwceguc5ODAld
 xAvjfYB+g3bt115MSysVL2Xyvecny/uWKhAVAuCRGflZztOBH1PO2KF9dJ+x6dhcKXiInw0DEO1
 Bd3CYLWsfvqwP4pZ+3KMHOOAFNX1KK50GPvC1uh2ggW7ZuDHzGNznPb/iSyX5aiqcMK2YxXY06H
 TIAMCTPTP+Z07LZuF5XrH+f4XxmhBuKmGiZ0zwUHi8QmuRhLy8U8NTTYsjYgDZqfVWz5iVlb3gv
 Q704/3+M4427Dy9RGnzm8meEMd/bgESOBmQVO9gVN41Ear/z93R1cZVSvE49J8ch/HUKqM/2Z7I
 qyis8LFInFAX+l4SrztfPkdCNqvuqETwKTT51zbfdD0TUvTC91bVsY8Y1zvil2iEkh6fMqHque/
 T0Sz2nKh53eZ/+GZRleqY+eUMkyO2q5GOf8n4xUxwHTTOiEE8ESpsyKZiT6dl/dQcKUW5RM+0Of
 W74Lbt18P1RZsQjWYHSbnmjR3cyETS+pOjgse0CURnwu1LSJ3+bYE1NoXpDfQqIRZUBw
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id
 a92af1059eb24-1b5d710bb33mr9853377c88.30.1796612291287; 
 Sun, 06 Dec 2026 18:58:11 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6323d8esm34601597c88.0.2026.12.06.18.58.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 18:58:10 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:01 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Message-ID: <axYgcgKnVdGxkv2M@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
X-Spam-Score: 2.2 (++)
X-Headers-End: 1xaOvg-000000002Sv-3ylU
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

On (26/12/02 18:33), Michal Wilczynski wrote:
> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> than x86_64 has general-purpose registers, and tests for an external
> dictionary on every candidate, even when none is loaded. On the 4K
> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> replaces.
> 
> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> up the hash chain search without a dictionary": input without a
> dictionary gets its own copy of the search, without the external
> dictionary branch, which checks the maximum match length on pointers
> it already holds. Output is unchanged.
> 
> The pull request is not merged yet. If upstream changes it, this patch
> follows; once a release has it, the next re-sync replaces this patch.
> Note the change in lz4_deps.h's description of upstream/.
> 
> Link: https://github.com/lz4/lz4/pull/2216

Worth noting that this and next PRs are not merged upstream yet,
as far as I can tell.  Do we want to wait until they are merged?


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
