Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CB3606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=STMwAJgI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iW87jpFg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ff5Setlg;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=jzLcIgJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:To:In-Reply-To:Message-Id:MIME-Version:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=V6cIScS1kRI1L2zQgA9ndCLcovRf6BEjyTJ2fkIguhE=; b=STMwAJgIReFgaZhZ/sA883MZSV
	SMwXzHJsyjfSJ9fu5IGUcgHKt/e0DmJ4aTT8LnMGFRheulSfNXhCiBUaHRYgXerazJqfobogMjH+j
	MnSU/FBrEsiJ87LPcRfhOzWObshZaqyCDQQ5j4ZtO1xNddLaL8NJAyUKr0arRULhxpCA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYoDR-000000002Th-0VqH;
	Wed, 02 Dec 2026 17:34:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xYoDP-000000002TV-2mUk
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:33:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Cc:To:In-Reply-To:
 Message-Id:Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N3uT4wkHffmiom9fGO39eOFaKf1JC1H4L0GhUkzSStA=; b=iW87jpFgFZcOzFopjauK8w2kon
 Wl8GZQX+F+3EEj1y6cu5+poI0waoBL3816ZPyoOjaeD9z2QmlaRCTJ1FO7+zr5S/G+DAwSYLOgLFQ
 jjkHWDQvENrJQDaiMj4Dxoprp9JY+yhGVk1rpiydbgR5v5pK95eUvjB4cFeZLpKa01Mc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=References:Content-Type:Cc:To:In-Reply-To:Message-Id:
 Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N3uT4wkHffmiom9fGO39eOFaKf1JC1H4L0GhUkzSStA=; b=Ff5Setlgc1v/fBsjw89rM/CNmB
 JHU3GecVHl/UZLEmsMBulxtRJUiN3CmIlo/wlrnTF3/rFEmgw5wqFv7ewuibntRbAbbqEki2lpm8d
 jv+X16lwl+wS33rtlKsdkQZtnVa6NZWHHkp66QKc2HuM45nr7JLiHWi2tWZ28PeWDbyE=;
Received: from mailout2.w1.samsung.com ([210.118.77.12])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYoDO-000000001p2-0nPc
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:33:59 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261202173351euoutp024449c7706f2b91a2da34722dacdac982~tgD5DhVQ90843908439euoutp02Y;
 Wed,  2 Dec 2026 17:33:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261202173351euoutp024449c7706f2b91a2da34722dacdac982~tgD5DhVQ90843908439euoutp02Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796232831;
 bh=N3uT4wkHffmiom9fGO39eOFaKf1JC1H4L0GhUkzSStA=;
 h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
 b=jzLcIgJCU9Q3tj89cwW+QcVnw8nJics+yuHgLQLN7tnLoc0Rej6Jg87/nzvB96tjH
 rwGv3pX5/4m+X/bXlKjzN1cflVTOi1wu033Wi6SNWri3awGZAxWJuF/6KtKIFCmddP
 /oU4cjC1gL2rbnPyzf+ZsS251edf0togsHXpCWmg=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261202173350eucas1p2b748891d4947bd4c498b701c4357849b~tgD4p3GJ_2481824818eucas1p2D;
 Wed,  2 Dec 2026 17:33:50 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
 [106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261202173348eusmtip2c4160bcb2e07188be9e252753ba7d49b~tgD2uxjIt1047710477eusmtip2I;
 Wed,  2 Dec 2026 17:33:48 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-lz4-vendor-upstream-v3-3-a53bffa82fbb@samsung.com>
In-Reply-To: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,  Nathan Chancellor
 <nathan@kernel.org>,  Nick Desaulniers <ndesaulniers@google.com>,  Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,  Richard
 Henderson <richard.henderson@linaro.org>,  Matt Turner <mattst88@gmail.com>,
 Magnus Lindholm <linmag7@gmail.com>,  Russell King <linux@armlinux.org.uk>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  Helge Deller <deller@gmx.de>,
 Heiko Carstens <hca@linux.ibm.com>,  Vasily Gorbik <gor@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>,  Christian Borntraeger
 <borntraeger@linux.ibm.com>,  Sven Schnelle <svens@linux.ibm.com>, Thomas
 Gleixner <tglx@kernel.org>,  Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>,  Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,  Sergey
 Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, 
 Andrew Morton <akpm@linux-foundation.org>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2677;
 i=m.wilczynski@samsung.com; h=from:subject:message-id;
 bh=PDzWkBBf/CQntYJF/7UmGMbfELNBowzXmOENrrai9rw=;
 b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJU+WTPduFjthWjEf8apt79U973KsT7zbvqrORui5
 +uXWJwR6yhlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQATqdZi+GepGfkn7/jP/K9O
 Bu7voj7OPPVZx3Z/r5JJcbBl7f72sGmMDIf/yP74l3brm4WgwNFH53491dAM1Q/Z8c9fTSCh4qB
 xIDsA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
 fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173350eucas1p2b748891d4947bd4c498b701c4357849b
X-Msg-Generator: CA
X-RootMTR: 20261202173350eucas1p2b748891d4947bd4c498b701c4357849b
X-EPHeader: CA
X-CMS-RootMailID: 20261202173350eucas1p2b748891d4947bd4c498b701c4357849b
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173350eucas1p2b748891d4947bd4c498b701c4357849b@eucas1p2.samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYoDO-000000001p2-0nPc
Subject: [f2fs-dev] [PATCH v3 03/18] lib/lz4: add lz4hc_mem_compress()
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LZ4HC states are LZ4HC_MEM_COMPRESS bytes at every level. That stops
being true when the vendored compressor comes in later in this series:
upstream's levels 10 and up use an optimal parser whose ~64K workspace
follows the state, so a state for those levels is larger.

Add lz4hc_mem_compress(), which gives the size of a state for a
compression level, so that zram and f2fs can size theirs by it before
the switch. It returns LZ4HC_MEM_COMPRESS at every level for now.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 include/linux/lz4.h | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/include/linux/lz4.h b/include/linux/lz4.h
index 0df69e2b1ad523c291e3a96ab5595df9239f7252..156f493c4a2ca5eb689d9beaf6d25611dd4e9c83 100644
--- a/include/linux/lz4.h
+++ b/include/linux/lz4.h
@@ -156,6 +156,19 @@ typedef union {
 #define LZ4_MEM_COMPRESS	LZ4_STREAMSIZE
 #define LZ4HC_MEM_COMPRESS	LZ4_STREAMHCSIZE
 
+/**
+ * lz4hc_mem_compress() - size of an LZ4HC state for a compression level
+ * @compressionLevel: the level the state is used at
+ *
+ * Return: the size to allocate for the @wrkmem of LZ4_compress_HC() and
+ *	for a stream passed to LZ4_resetStreamHC() at @compressionLevel.
+ *	It is LZ4HC_MEM_COMPRESS at every level for now.
+ */
+static inline size_t lz4hc_mem_compress(int compressionLevel)
+{
+	return LZ4HC_MEM_COMPRESS;
+}
+
 /*-************************************************************************
  *	Compression Functions
  **************************************************************************/
@@ -314,7 +327,7 @@ int LZ4_decompress_safe_partial(const char *source, char *dest,
  *	value between 1 and LZ4HC_MAX_CLEVEL will work.
  *	Values >LZ4HC_MAX_CLEVEL behave the same as 16.
  * @wrkmem: address of the working memory.
- *	This requires 'wrkmem' of size LZ4HC_MEM_COMPRESS.
+ *	This requires 'wrkmem' of size lz4hc_mem_compress(compressionLevel).
  *
  * Compress data from 'src' into 'dst', using the more powerful
  * but slower "HC" algorithm. Compression is guaranteed to succeed if
@@ -327,7 +340,8 @@ int LZ4_compress_HC(const char *src, char *dst, int srcSize, int dstCapacity,
 
 /**
  * LZ4_resetStreamHC() - Init an allocated 'LZ4_streamHC_t' structure
- * @streamHCPtr: pointer to the 'LZ4_streamHC_t' structure
+ * @streamHCPtr: pointer to the 'LZ4_streamHC_t' structure, of
+ *	lz4hc_mem_compress(compressionLevel) bytes
  * @compressionLevel: Recommended values are between 4 and 9, although any
  *	value between 1 and LZ4HC_MAX_CLEVEL will work.
  *	Values >LZ4HC_MAX_CLEVEL behave the same as 16.

-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
