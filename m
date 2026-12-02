Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6241A60A260B
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=V4dt02tq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VBXJYRPv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l14CGUUw;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=EOczwcnu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:To:In-Reply-To:Message-Id:MIME-Version:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=TBe9LGGGqxKcG9OxWnW4MStyEnOdeVQFE3kWbe5tueQ=; b=V4dt02tqwVy6SAtXUF+ipDEVQS
	CT/aD2C905BP4b4aODpahfE66jWuK9rpCrlELBWg+DkhJ0e4U/pSf4WG1oBfs1GJ81PKC4y0+KKPu
	2fg9kDaaWod9GeVTkdlWoB5Wpyzo+0/McAT7ZvMvzkTDqZRvGS9gPTUP1uR7G4q/2ocU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYoEB-000000005hr-0W30;
	Wed, 02 Dec 2026 17:34:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xYoDu-000000005gK-0B9w
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:34:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Cc:To:In-Reply-To:
 Message-Id:Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9WtISeVyzAkielhTd1e1ANPhO10zUsiq2bX+sYVNuFY=; b=VBXJYRPv3I6DsAW9WkXaCIcwEb
 Pldbc3TlH5F8tC0o9nDSVPaIukV7Bf5ICNc7NF/bjKgr/wumLWtglNDGgS/CzkGHx4lSjrtrq5a9L
 RY7Y8WrlmXCwW1i4ULIfeKaz1v8i81/WsUrsPe7VudUDXrxuhod1U9NHWUNNCL8n85EM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=References:Content-Type:Cc:To:In-Reply-To:Message-Id:
 Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9WtISeVyzAkielhTd1e1ANPhO10zUsiq2bX+sYVNuFY=; b=l14CGUUwkP4IWeEZbB9qzAxhvM
 10XRraglFRw08l1VnSzYQLOYdsqKrIGTk+Rg54act8Do0pOMT/Flb/Ju7JLhF9XDI2olfICUNr2IT
 tStLsnFlq1wKI0lxv9HfxsNZCy++gbOpULNm7wBBSL5XZ5B94nGJo7SfJ39V1Yfb46oo=;
Received: from mailout1.w1.samsung.com ([210.118.77.11])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYoDp-000000006dH-0Mfw
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:34:28 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261202173418euoutp01ca126135655a84d7b315bc1e320ec5f6~tgESowmYE1910419104euoutp01n;
 Wed,  2 Dec 2026 17:34:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261202173418euoutp01ca126135655a84d7b315bc1e320ec5f6~tgESowmYE1910419104euoutp01n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796232858;
 bh=9WtISeVyzAkielhTd1e1ANPhO10zUsiq2bX+sYVNuFY=;
 h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
 b=EOczwcnuv1Nu6AaRVy++Dyx/4yvhYduJoUUr9NpkyZWuK+4ZXcipdrZPNzEQDMVVo
 vx7pzlmgG2hwqgsLFWU24OCbuTFjWi8L0xDbB1hPDJeZer4Asyh6tLx7xc5i40Iri7
 XNKPWxmtunTydFJXNI6PCb8wY1hjMILfLV/jV3iw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747~tgESJT13r2464124641eucas1p2F;
 Wed,  2 Dec 2026 17:34:18 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
 [106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261202173416eusmtip29ad69b65e6e6eee6f7b07a7ba2f046fe~tgEQR0FFn1047710477eusmtip2M;
 Wed,  2 Dec 2026 17:34:16 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:33:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6740;
 i=m.wilczynski@samsung.com; h=from:subject:message-id;
 bh=VVm13CAYzj3Du2WrJXOLBOw4T/LIiScFEbDYUppRHTo=;
 b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJUxvrKeYvSotP0Uy+OCNXpRZtseBbsUvn5nrnY7d
 OGiue4qHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAiEmsZGS4snnOiv6uO992f
 45+8P5jocd8/N1Mo6+DUYIvY6To/deYw/K+wn34lVVBo1pkHzmfv8BZYvlpr+GpO8ie20MCG1/b
 8v7gB
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
 fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
X-Msg-Generator: CA
X-RootMTR: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
X-EPHeader: CA
X-CMS-RootMailID: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYoDp-000000006dH-0Mfw
Subject: [f2fs-dev] [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash
 chain search speedup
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
than x86_64 has general-purpose registers, and tests for an external
dictionary on every candidate, even when none is loaded. On the 4K
pages zram compresses, v1.11.1's lz4hc is slower than the fork it
replaces.

Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
up the hash chain search without a dictionary": input without a
dictionary gets its own copy of the search, without the external
dictionary branch, which checks the maximum match length on pointers
it already holds. Output is unchanged.

The pull request is not merged yet. If upstream changes it, this patch
follows; once a release has it, the next re-sync replaces this patch.
Note the change in lz4_deps.h's description of upstream/.

Link: https://github.com/lz4/lz4/pull/2216
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/lz4_deps.h       |  7 ++++---
 lib/lz4/upstream/lz4hc.c | 43 +++++++++++++++++++++++++++++++++++++------
 2 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/lib/lz4/lz4_deps.h b/lib/lz4/lz4_deps.h
index dc5112a146ac91f7a06189f7baec8629f83e4b59..65ed729be6158fba6a6974f35cb185e7a0a7adf9 100644
--- a/lib/lz4/lz4_deps.h
+++ b/lib/lz4/lz4_deps.h
@@ -5,9 +5,10 @@
  *
  * Build environment for the vendored upstream LZ4 sources.
  *
- * upstream/ is LZ4 v1.11.1, unmodified.  Replace it with a later release
- * rather than patch it.  The three entry point files include this header
- * first.
+ * upstream/ is LZ4 v1.11.1, plus the lz4hc change of upstream pull
+ * request #2216, not yet merged.  Replace it with a later release rather
+ * than patch it further.  The three entry point files include this
+ * header first.
  */
 
 #ifndef __LZ4_DEPS_H__
diff --git a/lib/lz4/upstream/lz4hc.c b/lib/lz4/upstream/lz4hc.c
index b394c3961d35d80a8e89a4b0838ff8eea42adfe6..9f8985a7b166917c629b1e5673e9a409d6fb71ac 100644
--- a/lib/lz4/upstream/lz4hc.c
+++ b/lib/lz4/upstream/lz4hc.c
@@ -75,7 +75,9 @@
 
 
 /*===   Enums   ===*/
-typedef enum { noDictCtx, usingDictCtxHc } dictCtx_directive;
+/* noExtDictHc : no dictCtx, and no external dictionary either (lowLimit == dictLimit) :
+ * every candidate is within the prefix, so the match search leaves out the external dictionary code. */
+typedef enum { noDictCtx, usingDictCtxHc, noExtDictHc } dictCtx_directive;
 
 
 /*===   Constants   ===*/
@@ -1085,15 +1087,19 @@ LZ4HC_InsertAndGetWiderMatch (
                 ipIndex, matchIndex, lowestMatchIndex);
 
     /* Candidates only replace the current match if strictly longer,
-     * so stopping once @longest reaches @maxLength doesn't change the result. */
-    while ((matchIndex>=lowestMatchIndex) && (nbAttempts>0) && (longest<maxLength)) {
+     * so stopping once @longest reaches @maxLength doesn't change the result.
+     * Without a dictionary, the same test on pointers keeps one variable less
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
@@ -1109,7 +1115,7 @@ LZ4HC_InsertAndGetWiderMatch (
                         DEBUGLOG(7, "Found match of len=%i within prefix, offset=%i, back=%i", longest, offset, -back);
                         HEX_CMP(7, ip + back, ip + back - offset, (size_t)matchLength);
             }   }   }
-        } else {   /* lowestMatchIndex <= matchIndex < dictLimit : within Ext Dict */
+        } else if (dict != noExtDictHc) {   /* lowestMatchIndex <= matchIndex < dictLimit : within Ext Dict */
             const BYTE* const matchPtr = dictStart + (matchIndex - dictIdx);
             assert(matchIndex >= dictIdx);
             if ( likely(matchIndex <= prefixIdx - 4)
@@ -1440,6 +1446,26 @@ LZ4_FORCE_INLINE int LZ4HC_compress_hashChain (
 }
 
 
+/* The hash chain compressor, once without an external dictionary and once for the
+ * other cases, each out of line : inlined into LZ4HC_compress_generic_internal(),
+ * compilers instantiate it per call site and directive (clang : 2 to 3 times), and
+ * its search loop's register allocation then varies with the surrounding code. */
+LZ4_FORCE_NOINLINE int
+LZ4HC_compress_hashChain_noExtDict(LZ4HC_CCtx_internal* const ctx,
+    const char* const src, char* const dst, int* const srcSizePtr, int const maxOutputSize,
+    int const maxNbAttempts, const limitedOutput_directive limit)
+{
+    return LZ4HC_compress_hashChain(ctx, src, dst, srcSizePtr, maxOutputSize, maxNbAttempts, limit, noExtDictHc);
+}
+
+LZ4_FORCE_NOINLINE int
+LZ4HC_compress_hashChain_anyDict(LZ4HC_CCtx_internal* const ctx,
+    const char* const src, char* const dst, int* const srcSizePtr, int const maxOutputSize,
+    int const maxNbAttempts, const limitedOutput_directive limit, const dictCtx_directive dict)
+{
+    return LZ4HC_compress_hashChain(ctx, src, dst, srcSizePtr, maxOutputSize, maxNbAttempts, limit, dict);
+}
+
 static int LZ4HC_compress_optimal( LZ4HC_CCtx_internal* ctx,
     const char* const source, char* dst,
     int* srcSizePtr, int dstCapacity,
@@ -1481,7 +1507,12 @@ LZ4HC_compress_generic_internal (
                                 src, dst, srcSizePtr, dstCapacity,
                                 limit, dict);
         } else if (cParam.strat == lz4hc) {
-            result = LZ4HC_compress_hashChain(ctx,
+            if (dict == noDictCtx && ctx->lowLimit == ctx->dictLimit)
+                result = LZ4HC_compress_hashChain_noExtDict(ctx,
+                                src, dst, srcSizePtr, dstCapacity,
+                                cParam.nbSearches, limit);
+            else
+                result = LZ4HC_compress_hashChain_anyDict(ctx,
                                 src, dst, srcSizePtr, dstCapacity,
                                 cParam.nbSearches, limit, dict);
         } else {

-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
