Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4085606A690
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BL0E/nO6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gsnk665f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gORUOtOZ;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=E4hXEoBK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:To:In-Reply-To:Message-Id:MIME-Version:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=u493mfZ/eZ5gIgjukiIEnFOICadWtbUPS8D7w84rIF4=; b=BL0E/nO6oxXcPrABu1/B1Zzl1Y
	zZgyGQuqp9encdOVPzzdUkEHAojsI3/k4Q9GlVaRAZqaLLWYtANQX63iVuNzwzvIboo6iKvslrRDi
	6UMAMVA1tPasoL00DS7hleGb/3vSjL1Nt+29uHWiMNO/2ci2iXJuR4AnyzGWaB8RQAAU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYoEF-000000001iF-32pG;
	Wed, 02 Dec 2026 17:34:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xYoE9-000000001hN-3yaP
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:34:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Cc:To:In-Reply-To:
 Message-Id:Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OeQgX8awhbtZ1cd3RnDYN4Y9iQ4KHx/t6zYFA4+NnoM=; b=gsnk665fZiQsjeT80mv+WpcD/M
 IV2FEGLhY3lwS+eBPSUpgenXU1uLr6+K27uOTaR8RwU27TpsLAkoJF6LIGI/qaoSlxqyfxmsBk4dA
 9XuajlZV70bCUFBFynTghDeB18KZQDkZx2k1vSjUCxsKD/ClpZpqBOGFyl5+qSjl+uO8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=References:Content-Type:Cc:To:In-Reply-To:Message-Id:
 Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OeQgX8awhbtZ1cd3RnDYN4Y9iQ4KHx/t6zYFA4+NnoM=; b=gORUOtOZNvbFq5l+IDVCDKg1Gl
 cXARbitQj8Uh5zp2NioparfFQexs5fFb83uItxVR1IoFS9OHGYfArjTvBAGhn0vCtPFdMk/Y8HQJd
 QzVk++lC7LsfjO40T38o5mvtbPXi7SJjI7sMLB7j5xMnnyviBn49ftWLFU5UUJXVR1Xg=;
Received: from mailout1.w1.samsung.com ([210.118.77.11])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYoDt-000000001tP-3KbX
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:34:33 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261202173423euoutp015f3c617005bb0c0391ca7c1d32a8fa20~tgEXEw-Yg1896918969euoutp01r;
 Wed,  2 Dec 2026 17:34:23 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261202173423euoutp015f3c617005bb0c0391ca7c1d32a8fa20~tgEXEw-Yg1896918969euoutp01r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796232863;
 bh=OeQgX8awhbtZ1cd3RnDYN4Y9iQ4KHx/t6zYFA4+NnoM=;
 h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
 b=E4hXEoBKCe7freN8u6bzh0R7pP0qv3XTcAnxq2ROoAr3Qz+cq9A6zoI74wWgFeuXL
 GXWpgqf9lgnchzxvdBhFYUGcpWmImsQwNfgDTlT/VRVw+S5BsovK+IgmNdo45PkWDW
 8BAMoDO+5QKquLfeVsdL9oPyA34FBgI8k54cWbdE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261202173422eucas1p1c0bded15d94152e6de9c610fee428531~tgEWPDw3r2217822178eucas1p1l;
 Wed,  2 Dec 2026 17:34:22 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
 [106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261202173420eusmtip2ed0a8144b1650ac721bd003c389ec8bf~tgEUMdS8f1126211262eusmtip2Q;
 Wed,  2 Dec 2026 17:34:20 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:33:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-lz4-vendor-upstream-v3-18-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2643;
 i=m.wilczynski@samsung.com; h=from:subject:message-id;
 bh=8wb6e0uoA5gPwA1KVgByG3xERlmnvrsB3+hBIcJJS8s=;
 b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJU1CxbXns/YPCXkMsPfuFvcEw+8Lcm5flzJb3ru0
 uAnDBnOHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAioQsZGR6d3X3u86f5l6/6
 vHvIe/9mb7j2gb5GtyLrxUfe/Yiee7Ob4X+BYMHLrt5fWR9DLmw8cq1htgxrgtiFglkGU47Pn/Z
 3kSY/AA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
 fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173422eucas1p1c0bded15d94152e6de9c610fee428531
X-Msg-Generator: CA
X-RootMTR: 20261202173422eucas1p1c0bded15d94152e6de9c610fee428531
X-EPHeader: CA
X-CMS-RootMailID: 20261202173422eucas1p1c0bded15d94152e6de9c610fee428531
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173422eucas1p1c0bded15d94152e6de9c610fee428531@eucas1p1.samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYoDt-000000001tP-3KbX
Subject: [f2fs-dev] [PATCH v3 18/18] lib/lz4: leave out lz4hc pattern
 analysis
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

Pattern analysis lets lz4hc levels 9 and up jump over long runs of a
single byte. The fork never had it. In v1.11.1 its code sits in the
match search every level runs. It causes most of lz4hc's slowdown at
level 9, zram's default: with a dictionary, v1.11.1 is a third slower
than the fork there on the memory of real programs.

zram stores pages that hold a single repeated value without
compressing them, so pattern analysis seldom pays off there. Set
LZ4HC_PATTERN_ANALYSIS to 0 in lz4_deps.h.

With this commit and the two before it, zram's write speed on the
anonymous memory of four programs (headless Firefox and Chrome, cc1
compiling kernel/sched/core.c, Python running scripts/kernel-doc), in
a KVM guest on one core, median of 5 boots of 20 passes each, against
today's kernel, before and after these three commits:

                lz4hc:3        lz4hc:6        lz4hc:9   9, 16K dict
  Firefox     -6.0  -1.3     -4.2  +2.3     -1.0 +10.9    -32.2 +10.4
  Chrome      -6.1  -0.7     -3.1  +3.0     +2.5 +10.8    -31.4  +8.2
  gcc (cc1)   -6.1  -1.1     -2.5  +4.1     -2.5 +14.4    -33.8 +12.5
  Python      -5.0  -0.5     -2.2  +4.5     -5.8 +12.1    -40.4  +9.0

in percent. Compressed size stays within 0.05% of today's.

The other lz4hc users are f2fs and the crypto API's lz4hc. They lose
the speedup on long runs of one byte too: at levels 9 to 12 such input
compresses up to 22 times slower and up to 7% larger in upstream's own
benchmark, and level 12 on source text is 8-18% slower. Levels 9 and
10 on binaries and text get 6-29% faster. On other input, output at
levels 9 to 12 grows slightly: by under 1% in most cases tested, up to
1.8% at level 10 on a 4K block with a dictionary. Levels below 9
compress the same.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/lz4_deps.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/lz4/lz4_deps.h b/lib/lz4/lz4_deps.h
index 2c6f5ecdccc6566e4433962149988e2b91fa9e48..baa9a75fd22e8f4f2d44a2e916f77b62ad952532 100644
--- a/lib/lz4/lz4_deps.h
+++ b/lib/lz4/lz4_deps.h
@@ -45,6 +45,12 @@
 #define LZ4_HEAPMODE 1
 #define LZ4HC_HEAPMODE 1
 
+/* Pattern analysis only helps lz4hc levels 9 and up on long runs of one
+ * byte, and its code slows the match search of every level.  zram stores
+ * pages of a single value without compressing them, so leave it out.
+ */
+#define LZ4HC_PATTERN_ANALYSIS 0
+
 /* Failing stubs; nothing in the kernel reaches these. */
 static void *LZ4_malloc(size_t s) { return NULL; }
 static void *LZ4_calloc(size_t n, size_t s) { return NULL; }

-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
