Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB0D606A33F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EjAjQhKu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Nf/6U8w1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l4jP4yCc;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=cheiv3Jm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:To:In-Reply-To:Message-Id:MIME-Version:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=QI1xvydX4hUVm+NbNyV/2G5HTAp3m8+Rrsixo0gxTHA=; b=EjAjQhKuD81qa1DSfi0CwKUNf4
	BOMzX8+O2mFi7EMzwkbCA0EYTAAVV1o/Un+BQK7rSuiPzhPPcSyV9lTzHb5SsVBnobM1uFB3RO/l5
	X3X/mdpYPrNYCt1V6vPkKoJltz1DwREsy5cPUUJb9AnGby5cHLQLNwiL1jr4Q5LlH2HM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xblKB-000000006iA-2GoA;
	Thu, 10 Dec 2026 21:05:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xblK4-000000006gv-33oV
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:05:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Cc:To:In-Reply-To:
 Message-Id:Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ji2f7mXhJce6VQx4l/+u0sfZ4jPQZQUmFtUd+8Xuu5I=; b=Nf/6U8w1nH+3hvloLXnVRcecrc
 CS/lMgmn7QTkh9bPt7qJPPWcwe8JtYMbZyiQmxXR/YboMSTCfwvM0XVAsEIr+DO7QiIlYWZ/cT0Cv
 b4hLvmOHzO0g+5bvSvLnZbpbKf9f9ZLHo0Z9HiBizFmfWqofliINDcXjnEdQRvsjnkSg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=References:Content-Type:Cc:To:In-Reply-To:Message-Id:
 Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ji2f7mXhJce6VQx4l/+u0sfZ4jPQZQUmFtUd+8Xuu5I=; b=l4jP4yCcE77fcYZn9Qra8kE98j
 WmeMngiEHUS1WRDmaQL0SjYLfVJY57cauUigaqR1Zi31Sg9XHoTOBzqlNxlmHEOFuhLoJjLifGld4
 XPPMIdASLtxNh4K2v/zlXl95Vkfs+b2EkP+i2iJMloPvk+RHlINxACFMMWA0f3XbWwyg=;
Received: from mailout2.w1.samsung.com ([210.118.77.12])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xblK3-000000005ir-09wW
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:05:04 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261210210456euoutp02fe4ba84b1ef24bc0641b025d09890bb6~wAGe3YRPY2429824298euoutp02T;
 Thu, 10 Dec 2026 21:04:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261210210456euoutp02fe4ba84b1ef24bc0641b025d09890bb6~wAGe3YRPY2429824298euoutp02T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796936696;
 bh=Ji2f7mXhJce6VQx4l/+u0sfZ4jPQZQUmFtUd+8Xuu5I=;
 h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
 b=cheiv3Jm7ar2Exto6Fiqus10fuMqPjO2ukVIhIJ1SzBtbutKri7fyey6tqaPxoP45
 OqjTAEsa5NO/MJ42DlHXQoMg3pQaGMJ4QlN9pTdtaUD/UJKkFEStEnK3Z5bFlsW8FB
 ncAQnYjkj43IRLWFLzPjyMg/+0N60LI6DqGOZacI=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261210210455eucas1p286f8018298a956a68080c274f2adfe5a~wAGd4d9o50090600906eucas1p2q;
 Thu, 10 Dec 2026 21:04:55 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
 [106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261210210453eusmtip2da69ea73fe1119117aca79599a3ea8d0~wAGcAio5C0680006800eusmtip2G;
 Thu, 10 Dec 2026 21:04:53 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-lz4-vendor-upstream-v4-10-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5922;
 i=m.wilczynski@samsung.com; h=from:subject:message-id;
 bh=h9Q0UfWStI8w4zApiMGZp4EWVI68SOx7KQ+lby9ElM4=;
 b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC993TPgiYm54rqfG6SlTy0eZcN5bl3Wrl74T0/GJm
 q2vVDuzo5SFQYyDQVZMkeXsxmgjyX8MT8uPP/4FM4eVCWQIAxenAEzE5AwjQ69JQkNt5KJp8ib7
 frJZLJXN4r+yYeZVJh/G75vtjU85TGdkmMEbUz9r0xz1LwEab9epl/PU3FVy03yS8sDaXXb52TB
 TbgA=
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
 fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210455eucas1p286f8018298a956a68080c274f2adfe5a
X-Msg-Generator: CA
X-RootMTR: 20261210210455eucas1p286f8018298a956a68080c274f2adfe5a
X-EPHeader: CA
X-CMS-RootMailID: 20261210210455eucas1p286f8018298a956a68080c274f2adfe5a
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
 <CGME20261210210455eucas1p286f8018298a956a68080c274f2adfe5a@eucas1p2.samsung.com>
X-Spam-Score: -1.0 (-)
X-Headers-End: 1xblK3-000000005ir-09wW
Subject: [f2fs-dev] [PATCH v4 10/18] lib/lz4: take upstream's lz4hc hash
 chain search without a dictionary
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In v1.11.1 the hash chain loop of LZ4HC_InsertAndGetWiderMatch() tests
for an external dictionary on every candidate, even when none is
loaded, and keeps more values live than x86_64 has general-purpose
registers.

Take upstream commit 8ea12870852f ("lz4hc: speed up the hash chain
search without a dictionary"), lz4 PR #2235 by Yann Collet, based on my
PR #2216, on upstream's dev branch after v1.11.1, applied to
upstream/lz4hc.c unmodified; its NEWS entry is left out. Input without
a dictionary gets its own copy of the search, which has no external
dictionary branch and checks the maximum match length on pointers it
already holds. Output is unchanged. Nothing builds upstream/ yet. The
next re-sync to a release that has the change replaces this patch.

Link: https://github.com/lz4/lz4/pull/2235
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/upstream/lz4hc.c | 45 +++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/lib/lz4/upstream/lz4hc.c b/lib/lz4/upstream/lz4hc.c
index 647fa752cbf8ecf838c0808759f7c08e8bdf2b61..8ab9d37a8ff35e41aeecc76e30b970b11aa0abff 100644
--- a/lib/lz4/upstream/lz4hc.c
+++ b/lib/lz4/upstream/lz4hc.c
@@ -75,7 +75,9 @@
 
 
 /*===   Enums   ===*/
-typedef enum { noDictCtx, usingDictCtxHc } dictCtx_directive;
+/* noExtDictHc : no dictCtx, and no external dictionary either (lowLimit == dictLimit) :
+ * every candidate is within the prefix, so the match search leaves out the external dictionary code. */
+typedef enum { noDictCtx, usingDictCtxHc, noExtDictHc } dictCtx_directive;
 
 
 /*===   Constants   ===*/
@@ -1094,15 +1096,19 @@ LZ4HC_InsertAndGetWiderMatch (
                 ipIndex, matchIndex, lowestMatchIndex);
 
     /* Candidates only replace the current match if strictly longer,
-     * so stopping once @longest reaches @maxLength doesn't change the result. */
-    while ((matchIndex>=lowestMatchIndex) && (nbAttempts>0) && (longest<maxLength)) {
+     * so stopping once @longest reaches @maxLength doesn't change the result.
+     * Without an external dictionary, the same test on pointers keeps one variable less
+     * live in the hash chain search. */
+    while ((matchIndex>=lowestMatchIndex) && (nbAttempts>0)
+        && (dict == noExtDictHc ? iLowLimit + longest < iHighLimit : longest < maxLength)) {
         int matchLength=0;
         nbAttempts--;
         assert(matchIndex < ipIndex);
+        assert(dict != noExtDictHc || matchIndex >= prefixIdx);
         if (favorDecSpeed && (ipIndex - matchIndex < 8)) {
             /* do nothing:
              * favorDecSpeed intentionally skips matches with offset < 8 */
-        } else if (matchIndex >= prefixIdx) {   /* within current Prefix */
+        } else if (dict == noExtDictHc || matchIndex >= prefixIdx) {   /* within current Prefix */
             const BYTE* const matchPtr = prefixPtr + (matchIndex - prefixIdx);
             assert(matchPtr < ip);
             assert(longest >= 1);
@@ -1118,7 +1124,7 @@ LZ4HC_InsertAndGetWiderMatch (
                         DEBUGLOG(7, "Found match of len=%i within prefix, offset=%i, back=%i", longest, offset, -back);
                         HEX_CMP(7, ip + back, ip + back - offset, (size_t)matchLength);
             }   }   }
-        } else {   /* lowestMatchIndex <= matchIndex < dictLimit : within Ext Dict */
+        } else if (dict != noExtDictHc) {   /* lowestMatchIndex <= matchIndex < dictLimit : within Ext Dict */
             const BYTE* const matchPtr = dictStart + (matchIndex - dictIdx);
             assert(matchIndex >= dictIdx);
             if ( likely(matchIndex <= prefixIdx - 4)
@@ -1491,15 +1497,26 @@ LZ4HC_compress_generic_internal (
                                 src, dst, srcSizePtr, dstCapacity,
                                 limit, dict);
         } else if (cParam.strat == lz4hc) {
-            /* 2 instances : levels 3-8 without pattern analysis, level 9 with it */
-            if (cParam.nbSearches > 128)
-                result = LZ4HC_compress_hashChain(ctx,
-                                src, dst, srcSizePtr, dstCapacity,
-                                cParam.nbSearches, limit, dict, pa_longRuns);
-            else
-                result = LZ4HC_compress_hashChain(ctx,
-                                src, dst, srcSizePtr, dstCapacity,
-                                cParam.nbSearches, limit, dict, pa_off);
+            /* 4 instances : {without, with} external dictionary x {levels 3-8 without pattern analysis, level 9 with it} */
+            if (dict == noDictCtx && ctx->lowLimit == ctx->dictLimit) {
+                if (cParam.nbSearches > 128)
+                    result = LZ4HC_compress_hashChain(ctx,
+                                    src, dst, srcSizePtr, dstCapacity,
+                                    cParam.nbSearches, limit, noExtDictHc, pa_longRuns);
+                else
+                    result = LZ4HC_compress_hashChain(ctx,
+                                    src, dst, srcSizePtr, dstCapacity,
+                                    cParam.nbSearches, limit, noExtDictHc, pa_off);
+            } else {
+                if (cParam.nbSearches > 128)
+                    result = LZ4HC_compress_hashChain(ctx,
+                                    src, dst, srcSizePtr, dstCapacity,
+                                    cParam.nbSearches, limit, dict, pa_longRuns);
+                else
+                    result = LZ4HC_compress_hashChain(ctx,
+                                    src, dst, srcSizePtr, dstCapacity,
+                                    cParam.nbSearches, limit, dict, pa_off);
+            }
         } else {
             assert(cParam.strat == lz4opt);
             /* level 10 : pattern analysis only for long runs, like level 9 ;

-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
