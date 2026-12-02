Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F2C606A69A
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ly2V+yXV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Dr8Aljq8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V9GEk8s3;
	dkim=neutral header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OZV0CdCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:To:In-Reply-To:Message-Id:MIME-Version:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=f8sqro4Inr3XJTJKKSdQfYmKSn2fsvDFPfRGrYDpDg0=; b=ly2V+yXVs0534UPhYLllgSVuO4
	qFIMi4nOvNuzdMq0iksaAIB7z7NfVH2+FqvUJCwgNmDHisfCFrJ4A/F/UQ97kDbRL3ESp9Ysc0pYH
	TgTSi8VXIU2hTZOe/BRHfvIK+G5bhJVr+XsVEShTrZA/71fBkcRwXD6Vz6qMbXHKiKl0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYoDO-000000005bG-27pg;
	Wed, 02 Dec 2026 17:33:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <m.wilczynski@samsung.com>) id 1xYoDM-000000005b6-1ICh
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:33:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:Content-Type:Cc:To:In-Reply-To:
 Message-Id:Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=; b=Dr8Aljq8zYLPUi7RWn95/E5Msr
 IA4P1pn+Z+uql4RHHKv4ej3v4RzdxWG64/DNOfXQyo2lKis37zWZ6oEGabSfj5Wm4CiAYoFo3N/Gm
 48fHDtE5vHg4UDnHgHNqIVSyrLwqIxX/q+QmDNrDcFjaTx8LL0yjqYxntVLnGrg4QGYo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=References:Content-Type:Cc:To:In-Reply-To:Message-Id:
 Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=; b=V9GEk8s3I90w5XDQLwyAS4t9wV
 tZvFffxJ3+KQe7c34wroRWcJtkLPZiyy/U/oynfYufb1yBWt2q5N4u5B2SmUhmQxgf/1Dishi/Sxa
 17Yr9KwFU2zJ3I6Inm33Qi4Kl1n+li+D86S19K6+59Is/x4kWWL/TSZt8ZMhX+DiqfJU=;
Received: from mailout2.w1.samsung.com ([210.118.77.12])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYoDK-000000001ob-4Asc
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:33:56 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261202173347euoutp02afbeb7662d78a078ad8e9d13bef84ae5~tgD1T9_5-0309303093euoutp02V;
 Wed,  2 Dec 2026 17:33:47 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261202173347euoutp02afbeb7662d78a078ad8e9d13bef84ae5~tgD1T9_5-0309303093euoutp02V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796232827;
 bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=;
 h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
 b=OZV0CdCF6q4W5aA5bFExKJJgWmxO2i5BLAEHKmaMhMuTnQ81hlMW/+NQ1h3IOsg0k
 tuxQ9IPtSlOE6Ul/y2bmdyNfddeWOa/6blIYyy6Ku+ERQWS+Iq/cJOcQdDMkvzMToX
 JUUoaJ3JlLiZPNW6JUimTm77hLgBQlag5YRekmuU=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b~tgD0wogRL2221322213eucas1p1F;
 Wed,  2 Dec 2026 17:33:46 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
 [106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261202173344eusmtip2fcb8496f17d41873bbaa59c01e338f9c~tgDy64RUH1047710477eusmtip2H;
 Wed,  2 Dec 2026 17:33:44 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-lz4-vendor-upstream-v3-1-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908;
 i=m.wilczynski@samsung.com; h=from:subject:message-id;
 bh=S2UWHcSgaAX71pb2+4hjD0+sLmUM/o2lpjf0h09YJPM=;
 b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJXa2T38WFMV7BB44Ne7Nb5Ntn+mlLz8flai1HlS0
 q/1S8QFO0pZGMQ4GGTFFFnObow2kvzH8LT8+ONfMHNYmUCGMHBxCsBFvjP84dT5s5JzWQufyaX2
 WScu/l55fg5HpkEPw7YWd88l8bar9zH8lZzfseEaI/e3TL+eNe/5r4e8y555uX7L3dscL/fe5PM
 +zQAA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
 fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b
X-Msg-Generator: CA
X-RootMTR: 20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b
X-EPHeader: CA
X-CMS-RootMailID: 20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b@eucas1p1.samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYoDK-000000001ob-4Asc
Subject: [f2fs-dev] [PATCH v3 01/18] lib/decompress_unlz4: use
 LZ4_decompress_safe() before boot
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

The pre-boot decompressor is the only in-tree user of
LZ4_decompress_fast(), which upstream has deprecated since v1.9. It
never checks the input against the chunk length in the header.

Decode with LZ4_decompress_safe() instead, bounded by the chunk length
and by the output expected of the chunk. Count every chunk against the
size the image ends with: fail a chunk that decodes to any other size
or comes after that size is reached, and an image that ends before it.

x86 decompresses in place; the margin arch/x86/boot/header.S reserves,
(output >> 8) + 128K, is well above the safe decoder's overshoot.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/decompress_unlz4.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/decompress_unlz4.c b/lib/decompress_unlz4.c
index 86e9aaec04f6d3b7c49e5ad113a172779884149a..fa8d0615dd290b1a93ceb1f4325f38400e5c9adc 100644
--- a/lib/decompress_unlz4.c
+++ b/lib/decompress_unlz4.c
@@ -155,14 +155,16 @@ STATIC inline int INIT unlz4(u8 *input, long in_len,
 			}
 		}
 #ifdef PREBOOT
-		if (out_len >= uncomp_chunksize) {
+		if (out_len >= uncomp_chunksize)
 			dest_len = uncomp_chunksize;
-			out_len -= dest_len;
-		} else
+		else
 			dest_len = out_len;
+		out_len -= dest_len;
 
-		ret = LZ4_decompress_fast(inp, outp, dest_len);
-		chunksize = ret;
+		ret = LZ4_decompress_safe(inp, outp, chunksize, dest_len);
+		/* A chunk once the image's stated size is reached is corrupt. */
+		if (!dest_len || ret != (int)dest_len)
+			ret = -1;
 #else
 		dest_len = uncomp_chunksize;
 
@@ -197,6 +199,12 @@ STATIC inline int INIT unlz4(u8 *input, long in_len,
 
 exit_3:
 	ret = 0;
+#ifdef PREBOOT
+	if (out_len) {
+		error("data shorter than its stated size");
+		ret = -1;
+	}
+#endif
 exit_2:
 	if (!input)
 		large_free(inp_start);

-- 
2.34.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
