Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7B9606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fsT6J2ne;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DnhBetre;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Oc7Vze7m;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSRmWrNS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zDV5Gm0BFQEaxSgrBUXVfJhim5cqZx55EExGGdWKOeI=; b=fsT6J2ner0Iqk/iprBV1IYn0yQ
	93LwPd5ao6pJpdm+YnRDdTetmOtxTLhaFDTOt3LAcPha4Zl7m2yW7ikrV0x8R5p6KiKCE1gu64Gb+
	vtORuOeLfzMK63NiNDXwYsEFeY4GXicqtjsZyDiR4fo3B/guQq0FCNZ71srEqn2lQVDA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZZR-000000004ll-4BlJ;
	Thu, 10 Dec 2026 08:32:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbZZ8-000000004jB-3Ho2
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:31:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eBSHy3n35v5OiCIzxlv/CxIRSvn/TpV/VVM39fwiAxc=; b=DnhBetregWuT/QpaLLYaRVGYJj
 M3uc9JlREHJOyXQK93xt2hKv+8nh7el47LvmKZCYd9BRZCQw645iCGPQ6Ah51EgG+VSVJHA5e32zY
 L1nvyiJju/HQx53qKDK4Gr/6u0WwG77hQCMOXb+06r7zQ0IyfxCKb32v7DjhIlENm8Rk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eBSHy3n35v5OiCIzxlv/CxIRSvn/TpV/VVM39fwiAxc=; b=Oc7Vze7mox/40irgRW3DqLmYbE
 0aNEzWmiANQBO19mOgrnYXQzg2Guc12S9mH+LLPki+/GuzkNM+TCi8IDuyELKouFmJVeIXn3zDwBA
 NbVngHBl0l6jHb8ohueAZH31BQgZDmglB58I3BO8Vt22Z/0NQ1ygpJEJfg8MrlDKjrxQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbZZ2-000000005uX-1zYl
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:31:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D893A60619
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 08:31:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94CF51F0092B;
 Thu, 10 Dec 2026 08:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796891498;
 bh=eBSHy3n35v5OiCIzxlv/CxIRSvn/TpV/VVM39fwiAxc=;
 h=From:To:Cc:Subject:Date;
 b=aSRmWrNScg9tY+0C84Ewgas6zZiHPYW0X44eee8Wcf5QIMs/IUsvHHERdW3j3TwT3
 CdJpVhS9KpWJNg7gtKXkpTuDBkyoIVqoeNgXYmfGXyzz4O6yiLOFjw3XNAt9GdOGVr
 il/qInUozHOWB48bnY2o0HJ29wL8MrDpTamyZXsMtwoFu+JrN5rFwlkXCciCs3gJ2B
 +m1DBsOKTQ0a6WP1r1wXRrY1XcFnaVLGgx9lxTqvzNoyXtx3w2qh8dJP5QtqoeMJ3w
 bk6rqMNZ2z9feizVCVEhXkKc39IqlmVAnB0TpxxwLuDsw548wzuzqennXeGjvK0Iw1
 mrgs8Ztj+GjNQ==
To: jaegeuk@kernel.org
Date: Thu, 10 Dec 2026 16:31:29 +0800
Message-ID: <20261210083130.3147508-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbZZ2-000000005uX-1zYl
Subject: [f2fs-dev] [PATCH v2 1/2] f2fs: doc: add document for
 num_compress_pages module parameter
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

num_compress_pages was introduced by commit 5e6bbde95982 ("f2fs: introduce
mempool for {,de}compress intermediate page allocation") w/o any
documentation, let's add it to the "Module Parameters" section of f2fs.rst.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 Documentation/filesystems/f2fs.rst | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
index 22677bf54a01..08cafd6d558a 100644
--- a/Documentation/filesystems/f2fs.rst
+++ b/Documentation/filesystems/f2fs.rst
@@ -469,6 +469,12 @@ max_write_bio_folio_cnt	 Maximum number of pagecache folios in a write bio whose
 max_write_bio_entry_cnt	 Same as max_write_bio_folio_cnt, but for write bios of
 			 cached metadata blocks.
 			 Default: UINT_MAX, i.e. disabled.
+num_compress_pages	 Number of pages preallocated in the mempool for the
+			 intermediate pages of compression and decompression, i.e.
+			 the compressed pages of a cluster being written back, and
+			 the temporary pages of a cluster being read. Only available
+			 when CONFIG_F2FS_FS_COMPRESSION is enabled.
+			 Default: 512.
 ======================== ============================================================
 
 Usage
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
