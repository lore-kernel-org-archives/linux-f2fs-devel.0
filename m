Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA89606A330
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Nf4WqUbc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jdDFhKiF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Zwl9T5cO;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8OMIpgt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MurEho0PmN3wq+fB/ky5lVMZoAHgvK6jUNFVJbs0UHg=; b=Nf4WqUbcAgDwmWVoLOTbD8p0y8
	odLUuLP5c+aGKj66YhC+SSaVi7a2PXiRDexcFkjC4sfNL9NhJ+SQnxoXZQ3vkRuLREbkF3py60nAi
	suKGXcvPYW4JSKSXBwdcDNNvXlQ+uRMxcK9/pKQKzK5iOIN3YuPBin914iYWsi+vtamc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcvn2-000000000Zn-23DH;
	Mon, 14 Dec 2026 02:27:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xcvn0-000000000Zf-3A02
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:27:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8WgDHW+bdGSK33bQXwNDo+tf0WYPTlEJKNaWrnyWFpg=; b=jdDFhKiFGxtTqJWP66PjlEMQ8Y
 CUECS5bojZ8XgisU4tpbfSfnyHjKpCo+UHApxv/DkPeUPFN8slp3N76p8Zm7oHlAm4cwL6iQnjlh3
 t8fko6DpxR9TaPMrzCJKuSIG4CoC+p2sZWIre5MelpUp6F8Vr544CjuPo6jFVz5EFt1o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8WgDHW+bdGSK33bQXwNDo+tf0WYPTlEJKNaWrnyWFpg=; b=Zwl9T5cO7hEXX2K6ijaMRXYHPu
 vL8LJLX8kfkfn/cXQwML125SnYUESwZhATDZVpcuF3NC3fK+fKRg2xEk/k4gkV2vrhzKQHJHm3dQc
 0xctexx55vzRnCLcWhDa0UwtLovuqEqYHnUpJDdfZSUe2dQ63udBs7vaPCb1cc3xurCM=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcvn0-000000007Ab-1G4e
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:27:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0581F429CD;
 Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B131F01565;
 Mon, 14 Dec 2026 02:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797215260;
 bh=8WgDHW+bdGSK33bQXwNDo+tf0WYPTlEJKNaWrnyWFpg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=c8OMIpgtSxCHYEuM97b5hcnwvvoHcQl7TLErMh86fVCj7qhDX5Awd5V1uFWWnDsFk
 aPKA2+9qeps8cEsmlfB7skBzByHvEDspu6/5AYRwIYCDtIxIjTfqZYI6wOtb9nKkXO
 hxVys3GpvyGGt4BDca+T8KbplWhfseFb2Q6IdG2XpMWeOWLFak0A1rYFpSzpaWnipI
 /JX2v9uC78hS71Ml+AUSw9g0zdzyYIuXzsgrxrM5nUzF4PXJVmsdmnfE9t5URrFk/K
 7Z5MjnITOJkq8Z6uUUAY9jfuZqIRGYa63iM6rMLUgCS4ngfDOdqSdLIh893V9PR++o
 7Csv8jYW8ITxA==
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Date: Sun, 13 Dec 2026 18:26:05 -0800
Message-ID: <20261214022608.72385-3-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
In-Reply-To: <20261214022608.72385-1-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcvn0-000000007Ab-1G4e
Subject: [f2fs-dev] [PATCH 2/5] blk-crypto: Add blk_crypto_try_get_keyslot()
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

Add a non-sleeping counterpart to blk_crypto_get_keyslot() that uses
blk_crypto_find_and_grab_keyslot() to look up an already-programmed
keyslot under RCU without blocking or programming a new keyslot.  It
returns NULL if the key is not currently programmed in any slot.

This allows blk-crypto-fallback to look up a keyslot for decryption from
atomic context, and fall back to a kworker only on a keyslot miss.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 block/blk-crypto-internal.h |  4 ++++
 block/blk-crypto-profile.c  | 21 +++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/block/blk-crypto-internal.h b/block/blk-crypto-internal.h
index 2c7a0446572aa..33b605e0b169e 100644
--- a/block/blk-crypto-internal.h
+++ b/block/blk-crypto-internal.h
@@ -75,6 +75,10 @@ blk_status_t blk_crypto_get_keyslot(struct blk_crypto_profile *profile,
 				    const struct blk_crypto_key *key,
 				    struct blk_crypto_keyslot **slot_ptr);
 
+struct blk_crypto_keyslot *
+blk_crypto_try_get_keyslot(struct blk_crypto_profile *profile,
+			   const struct blk_crypto_key *key);
+
 void blk_crypto_put_keyslot(struct blk_crypto_keyslot *slot);
 
 int __blk_crypto_evict_key(struct blk_crypto_profile *profile,
diff --git a/block/blk-crypto-profile.c b/block/blk-crypto-profile.c
index acf392d9a3373..89a88f7d93c3a 100644
--- a/block/blk-crypto-profile.c
+++ b/block/blk-crypto-profile.c
@@ -378,6 +378,27 @@ blk_status_t blk_crypto_get_keyslot(struct blk_crypto_profile *profile,
 	return BLK_STS_OK;
 }
 
+/**
+ * blk_crypto_try_get_keyslot() - Try to get a keyslot without sleeping
+ * @profile: the crypto profile of the device the key will be used on
+ * @key: the key that will be used
+ *
+ * Try to acquire a reference to a keyslot that is already programmed with @key,
+ * without blocking or programming a new keyslot.
+ *
+ * Context: Any context.
+ * Return: The keyslot if @key is already programmed, or NULL otherwise.
+ */
+struct blk_crypto_keyslot *
+blk_crypto_try_get_keyslot(struct blk_crypto_profile *profile,
+			   const struct blk_crypto_key *key)
+{
+	if (profile->num_slots == 0)
+		return NULL;
+
+	return blk_crypto_find_and_grab_keyslot(profile, key);
+}
+
 /**
  * blk_crypto_put_keyslot() - Release a reference to a keyslot
  * @slot: The keyslot to release the reference of
-- 
2.98.0.rc0.2.g460126620f



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
