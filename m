Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3348606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B+OWqKkd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QUoID/Hl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X3b8Minb;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZkT7jMG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z3+qRJLi4E19v7obFkP34GACc0IiKXNr91BAgfkWs0w=; b=B+OWqKkdmQjpj/IDksrM8PjX2U
	jmXdxEifoFObUUNTU//Vl76YvudbyIqyop/8bilhobbSD+S77veYLqlcjws68vXCoeTS7x3inMy2X
	lYZdaW2/iZOytM0r8MGhHW51xZ0+pTmFDoqBbXgFTxJvAOB1fBPf0CcczVeMXCFpsXsY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcvn2-000000006IY-3vBO;
	Mon, 14 Dec 2026 02:27:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xcvn1-000000006IR-0CP5
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:27:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jysd39i6wV2nVu+E2eFURTRJjbJQTEWP76pphBF9DE4=; b=QUoID/HlYxVSISY6+BbsqwRZ3u
 w0kERHHaRKwAE68083u806/lb1pZZdxQeFppr4/E0a0P8fHTyDdUk7ZPfWW71a1ImAoBPEyIRrTa3
 hi6X8OhW6GxFdwcGiIGS9oYPnH4TzD4RU9yj/ag40tISzxhtVoN9qu1lCExJmy9yFbxc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jysd39i6wV2nVu+E2eFURTRJjbJQTEWP76pphBF9DE4=; b=X3b8MinblfG50JhXGTbAjQm+yF
 FPVyEg232R9pDfn3uWwQsbLCakze7wCs6dk8+W8jiIZMR4ufBFIDarFfAWWX1vqx69JLGmsok6oAJ
 8h2PUeTjydlelOziwHKsrGGFxybTkOeg6SbChS8O5ZpAC4CrLhYYGMCaMYeIeKq4mwyo=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcvn0-000000001Ho-2Wyz
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:27:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5255E446A4;
 Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE8B1F01564;
 Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797215261;
 bh=jysd39i6wV2nVu+E2eFURTRJjbJQTEWP76pphBF9DE4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=oZkT7jMGwMBgpLKJIagXGNzDXPD3Pr9twgfJtBej+GQ9a1UUcy3RqhDQWDyF6IQi/
 x0k4teXrJE/Jh+FKWPyx9MTGFIsVkYDA5dsN0xpUrXP1aWfuPJ56IatuiR3Bxf7h7n
 fvJMKpFhCYVWoIcpDcWphm7l+OjskWeVj1Iq4X7NmzhOqjhNpEzsqh10S3ka2/lxva
 8+ytKD5rtDKbIMeOCslW3K328gyXikNJGIJwOIF1//ZMhNT2ElaY7K7d1M8t3/6QT/
 /qLxOZarr7Rvx/AzeDu1uwGIzvv5UjwrOVUz4eF17NfbEbuoP1Z9Wz5wH7t7gZgBjt
 HWaciTGy0px3w==
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Date: Sun, 13 Dec 2026 18:26:06 -0800
Message-ID: <20261214022608.72385-4-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
In-Reply-To: <20261214022608.72385-1-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcvn0-000000001Ho-2Wyz
Subject: [f2fs-dev] [PATCH 3/5] blk-crypto-fallback: Pass flags=0 to
 skcipher_request_set_callback()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Eric Biggers via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Eric Biggers <ebiggers@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org,
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CRYPTO_TFM_REQ_MAY_BACKLOG has no effect when used in
blk-crypto-fallback, since blk-crypto-fallback uses synchronous skcipher
algorithms only.

CRYPTO_TFM_REQ_MAY_SLEEP has no effect in practice here either:

- It makes crypto_skcipher_{encrypt,decrypt}() sometimes call
  cond_resched() if the data spans multiple pages.  However, data units
  in blk-crypto-fallback are at most one page.  cond_resched() is also a
  no-op on most kernels these days anyway.

- It makes crypto_skcipher_{encrypt,decrypt}() use GFP_KERNEL instead of
  GFP_ATOMIC for any memory allocations.  But this is a bad place to be
  allocating memory anyway, and indeed there are actually no memory
  allocations in practice here since blk-crypto-fallback uses only
  synchronous skcipher algorithms and aligned data units.  (Note: the
  crypto code has also slowly been getting fixed to no longer allocate
  memory even for arbitrarily misaligned data.)

So neither of these flags is actually needed.  Remove them.  This is
also helpful because it makes it possible to start doing decryption from
an atomic context without violating the nominal API contract.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 block/blk-crypto-fallback.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
index be6aee3d1e9d0..604661536f62d 100644
--- a/block/blk-crypto-fallback.c
+++ b/block/blk-crypto-fallback.c
@@ -255,9 +255,7 @@ static void __blk_crypto_fallback_encrypt_bio(struct bio *src_bio,
 	struct bio *enc_bio;
 	unsigned int i;
 
-	skcipher_request_set_callback(ciph_req,
-			CRYPTO_TFM_REQ_MAY_BACKLOG | CRYPTO_TFM_REQ_MAY_SLEEP,
-			NULL, NULL);
+	skcipher_request_set_callback(ciph_req, 0, NULL, NULL);
 
 	memcpy(curr_dun, bc->bc_dun, sizeof(curr_dun));
 	sg_init_table(&src, 1);
@@ -384,9 +382,7 @@ static blk_status_t __blk_crypto_fallback_decrypt_bio(struct bio *bio,
 	const int data_unit_size = bc->bc_key->crypto_cfg.data_unit_size;
 	unsigned int i;
 
-	skcipher_request_set_callback(ciph_req,
-			CRYPTO_TFM_REQ_MAY_BACKLOG | CRYPTO_TFM_REQ_MAY_SLEEP,
-			NULL, NULL);
+	skcipher_request_set_callback(ciph_req, 0, NULL, NULL);
 
 	memcpy(curr_dun, bc->bc_dun, sizeof(curr_dun));
 	sg_init_table(&sg, 1);
-- 
2.98.0.rc0.2.g460126620f



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
