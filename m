Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0966B606A6BC
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lw7D7jWn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fBrndPgM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MeA8cqVC;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=W0j+ncGU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:To:In-Reply-To:Message-Id:MIME-Version:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=gQZ1LpWx+QRy86WQV6uq65JgFVhSgSCETZbJ1Wb1mXc=; b=lw7D7jWnMUBpnfq3s6pZ2puoUA
	LE1wex+NOnnyPibmt332njGlswS1GPqbd0NKPEozDYQXQq9vVBiiT1+0sDsDgY/MI7UEz41bNK/Ob
	FsPTvMI0ODspgwvTbb+IpsKDiAZu9VxMJCfTUPwgXQe2lP+UQgBPliZvRTI6VWkfMTDY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xblKt-000000003ot-35IC;
	Thu, 10 Dec 2026 21:05:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xblKW-000000003m7-39Y9
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:05:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Cc:To:In-Reply-To:
 Message-Id:Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C3z9ALj10j4TzorL0WKGZtTQH65NrToviXFF8ZhS2Ng=; b=fBrndPgM7VgUM3Vog2HDJlRlT5
 kXmOV/e/XCp1mYABhnIGpCVkKRph34vN2hCdq6H58f5HZd3m1Myko9qAZ1Z8KMHlC0uqt/2iKOFKt
 aPLQA6NtLkTtNe2+ydJupo6eBuoW6LBxCvz8xyaYuzKVVH0FtOT7Mrh/OQgifjtnQ4xY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=References:Content-Type:Cc:To:In-Reply-To:Message-Id:
 Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C3z9ALj10j4TzorL0WKGZtTQH65NrToviXFF8ZhS2Ng=; b=MeA8cqVCBGREq1lqgjr256lh9+
 Wp/zevX8ncG9uplYtHtlYUtF2FSXOdBa3a6gBZ6VnTApqDYrBNhCIa0ijsmzZ7dk6O7OwbJ+EGxRV
 zzF8DfiRyjtM0HQeT6IEhk0onwevdEK9R1lXRTVkM74AqNEhJFMDNho/FCxqqvuDSVy8=;
Received: from mailout2.w1.samsung.com ([210.118.77.12])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xblKJ-000000005Ce-1T00
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:05:25 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261210210513euoutp02ab01486bd18923ce4fcf88cad5fff033~wAGuFgVD50166201662euoutp02S;
 Thu, 10 Dec 2026 21:05:13 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261210210513euoutp02ab01486bd18923ce4fcf88cad5fff033~wAGuFgVD50166201662euoutp02S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796936713;
 bh=C3z9ALj10j4TzorL0WKGZtTQH65NrToviXFF8ZhS2Ng=;
 h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
 b=W0j+ncGUnex63YJVYALOJ8BedmHyAyraCjf8vHAUVmgSlrbMMdg4VuV+8XrcktKbN
 pHKh2qdGUWh4WUtFnCWXAbJ2z/9kHuSrN7XTyWrT7qLnO1RjR8ObhZFuFbh+UmejxN
 Y8nXUWNOwvRXD0w5qKt6P3fgRcg97e3PCI4pgAYs=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261210210512eucas1p209f4f141f355899c46eef5490aae303c~wAGtZ15Yf1771217712eucas1p2Z;
 Thu, 10 Dec 2026 21:05:12 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
 [106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261210210510eusmtip2eca835665dcb91d584aea8153ec009cf~wAGrj0SSW0680006800eusmtip2M;
 Thu, 10 Dec 2026 21:05:10 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-lz4-vendor-upstream-v4-18-3e06db958eee@samsung.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1440;
 i=m.wilczynski@samsung.com; h=from:subject:message-id;
 bh=edW1XvzWLnD1vamiKj8Gai+lonnzxRwSro+Il4aK5Xk=;
 b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLCz/oPrr/8WeHe/pLm/2P/Hjs/HgHG9Nf2+ZHuyoTj
 y4u8Ixa2FHKwiDGwSArpshydmO0keQ/hqflxx//gpnDygQyhIGLUwAm0l7IyDD1/Xd59RfBTFd5
 bA9WPm0QX65/SOHift5z8461fJPd5ifB8FfaQ/a9FV9n7KQX8SdcJ86ylNj1fOaN8h9h31N/60k
 LnmUGAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
 fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
X-Msg-Generator: CA
X-RootMTR: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
X-EPHeader: CA
X-CMS-RootMailID: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
 <CGME20261210210512eucas1p209f4f141f355899c46eef5490aae303c@eucas1p2.samsung.com>
X-Spam-Score: -1.0 (-)
X-Headers-End: 1xblKJ-000000005Ce-1T00
Subject: [f2fs-dev] [PATCH v4 18/18] MAINTAINERS: add an entry for the LZ4
 compression library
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lib/lz4/ has never had one: get_maintainer.pl returns only the LKML
fallback for every file in it, including include/linux/lz4.h, which eight
subsystems build against.

The entry also takes lib/decompress_unlz4.c and its header, which
decode LZ4 kernel images and initramfs through lib/lz4, the way XZ
EMBEDDED covers its own equivalents, and crypto/lz4.c and crypto/lz4hc.c,
the crypto API wrappers zswap uses, as ZSTD takes crypto/zstd.c.

This matters more once lib/lz4 is vendored upstream sources: someone
has to bump them to new upstream releases and decide what the
kernel-side glue may do. I am willing to do that, so add myself as its
maintainer.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c99721cce8346611c3f4312b14b237af..3eacac286443a933ff9f1ea523ba5f3b5d562ba7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16105,6 +16105,16 @@ S:	Supported
 F:	drivers/net/pcs/pcs-lynx.c
 F:	include/linux/pcs-lynx.h
 
+LZ4 COMPRESSION LIBRARY
+M:	Michal Wilczynski <m.wilczynski@samsung.com>
+S:	Maintained
+F:	crypto/lz4.c
+F:	crypto/lz4hc.c
+F:	include/linux/decompress/unlz4.h
+F:	include/linux/lz4.h
+F:	lib/decompress_unlz4.c
+F:	lib/lz4/
+
 M68K ARCHITECTURE
 M:	Geert Uytterhoeven <geert@linux-m68k.org>
 L:	linux-m68k@lists.linux-m68k.org

-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
