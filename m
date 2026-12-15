Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C170B606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NQybbeAb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lrqOw/21;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WBqpFdXv;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGDt5cnU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RrLx2/6EtqFEwKdsYL2CR7nJUesWELRfyortAxFRlSs=; b=NQybbeAbCoqbS5XCPp0unakPXU
	yvoBTOi1UiEF0GeufFS8crBl7aHFKBM8qma4gCH3PAMv9NilCr4rQBMOKMEO5kDrLAZ7SkUv7GeTt
	BHvbNogzooi/14tg5nrxNxwvPdlMH2prwyw+qDQLjS82Rpyieyo+aL3iWkE/YzWUeY2o=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdLv0-000000001kX-3Po0;
	Tue, 15 Dec 2026 06:21:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xdLuz-000000001kQ-22bC
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 06:21:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cWSYOwm9ZARVz0UtOi6W7nilpGyccIkK2Sse+uWTUCA=; b=lrqOw/21AoAM91R8AS9aBkxmXt
 rtPkpZ8Tr50QTzJyanixOnlYxFURE3/++qUROrlhTJjXizaS5y5JV9N0DgEFbqqT15m+Th2hFLY1a
 Ug3pRlvpjVO/GXBNGRLTrja1OfcZ/QpL/IvUu6GT4ft+n0vkL8enSoW3Pem5s5niXAxM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cWSYOwm9ZARVz0UtOi6W7nilpGyccIkK2Sse+uWTUCA=; b=WBqpFdXvvpER0D/JmAyNvT34UH
 8EcQYvQ46XRMs/vUUGdl0dMQZobHUk6AQNf7wPLoZnBAyqhHrevpFojFqRiX7CGQfjiPDXYLhMMyy
 fMh7hLJXKcO4XnvcEkuc0eIXylsHP3IYd2UxO8/WL32oRZNmkcwJlTXNG3d8Xi4TRz4U=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdLux-000000005SW-3XJB
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 06:21:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AB4060EEA;
 Tue, 15 Dec 2026 06:21:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96CC1F00936;
 Tue, 15 Dec 2026 06:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797315697;
 bh=cWSYOwm9ZARVz0UtOi6W7nilpGyccIkK2Sse+uWTUCA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=TGDt5cnUjj+rCXsSE2tJop2kxARzIyIJUExLUNa5ZGDNnyVZylwpPCtkxn3bg3YEr
 y2t7W5NNGVMMOx3+LbN5XzvY3kolGGCtjGRRtWLRI2+Bu6IAwWb1wLmhfKU9YTWQ+9
 UaSgIKgdZoVF7kSIE6B+k2fHt96kNoTUeK5iZa0q0DietCSWIHU6LSspxVsZX7GIeV
 /el6ion1pm1c/xaITh1WGemNKEK+8pnivTfX5J3roGhi57FPZt8JsnrLwr1qxOJCmI
 NSXdqGA6dePtcBhcBy0Hrfx6Uc6yUCOiQ+mkZzQgTWb5Wa6WTRvflS/bPLF3HcwgPX
 iSUrLObA4kvGg==
Date: Mon, 14 Dec 2026 22:21:36 -0800
To: sashiko-reviews@lists.linux.dev
Message-ID: <20261215062136.GG2830@sol>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-5-ebiggers@kernel.org>
 <sashiko-outbox-267699@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-267699@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdLux-000000005SW-3XJB
Subject: Re: [f2fs-dev] [PATCH 4/5] blk-crypto-fallback: Selectively avoid
 the kworker for decryption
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
Cc: Jens Axboe <axboe@kernel.dk>, linux-fscrypt@vger.kernel.org,
 linux-ext4@vger.kernel.org, tytso@mit.edu,
 Eric Biggers via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:46:02AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] blk-crypto-fallback: unbounded inline decryption bursts in
>   BLOCK_SOFTIRQ
> - [Medium] blk-crypto-fallback: inline decrypt under spin_lock_irqsave
>   on PREEMPT_RT
> - [Low] blk-crypto-fallback: outdated workqueue-only note in
>   inline-encryption.rst
> --
> 
> commit 49f28f715e6b80480dbae0d29be8808bc46e7032
> Author: Eric Biggers <ebiggers@kernel.org>
> 
> blk-crypto-fallback: Selectively avoid the kworker for decryption
> 
> This commit changes blk_crypto_fallback_decrypt_endio() to decrypt small
> read bios inline or via system_bh_wq instead of always deferring them to
> blk_crypto_wq.
> 
> > diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
> > index 604661536f62d..27f6abb78836d 100644
> > --- a/block/blk-crypto-fallback.c
> > +++ b/block/blk-crypto-fallback.c
> 
> [ ... ]
> 
> > @@ -438,31 +467,130 @@ static void blk_crypto_fallback_decrypt_bio(struct work_struct *work)
> 
> [ ... ]
> 
> >  /**
> > - * blk_crypto_fallback_decrypt_endio - queue bio for fallback decryption
> > + * blk_crypto_fallback_decrypt_endio - decrypt bio or queue for decryption
> >   *
> > - * @bio: the bio to queue
> > + * @bio: the bio to decrypt
> >   *
> > - * Restore bi_private and bi_end_io, and queue the bio for decryption into a
> > - * workqueue, since this function will be called from an atomic context.
> > + * Restore bi_private and bi_end_io, then decrypt the bio (either inline or
> > + * deferred to a softirq or a kworker, depending on various conditions).
> >   */
> 
> [Severity: Low]
> Should Documentation/block/inline-encryption.rst be updated as well?  The
> blk-crypto-fallback section still states "Decryption happens from a
> workqueue, as it may sleep.", which no longer matches the new inline and
> softirq decryption paths.

I'll update that.

> > +	if (bytes <= BLK_CRYPTO_BH_MAX_BYTES && !need_resched()) {
> > +		int cpu;
> > +		local_t *queued;
> > +
> > +		/*
> > +		 * If not in hardirq context and hardirqs are enabled, then just
> > +		 * decrypt inline.  If the block layer completes a lot of
> > +		 * consecutive bios in softirq, we're still limited by
> > +		 * !need_resched() above.
> > +		 */
> > +		if (!in_hardirq() && !irqs_disabled()) {
> > +			blk_crypto_fallback_decrypt_bio_atomic(f_ctx);
> > +			return;
> > +		}
> 
> [Severity: Medium]
> Can high queue-depth bursts of small reads completing in BLOCK_SOFTIRQ
> decrypt unboundedly inline on one CPU?
> 
> Unlike system_bh_wq, this branch has no per-CPU byte cap, and
> blk_complete_reqs() drains all pending completions in an unbounded loop.  If
> no runnable task on the completing CPU sets TIF_NEED_RESCHED (for example,
> when the submitter runs on another CPU), need_resched() stays false.
> 
> On a single-hardware-queue device, a full burst of <= 16 KiB reads is then
> decrypted serially on one CPU instead of spilling to blk_crypto_wq, reducing
> multi-CPU decryption throughput and delaying other softirqs on that CPU.

As far as I could tell there's no way to limit the max bios decrypted
inline per BLOCK_SOFTIRQ while !need_resched() without maintaining
bookkeeping information elsewhere (like in blk-mq.c itself).  blk-mq
itself has no hard limit.  This is already guarded by !need_resched() on
a per-bio basis, and this inline path will be taken primarily for
single-queue devices where decryption throughput exceeds I/O throughput.
So I think this comment is not worth trying to address.

> [Severity: Medium]
> Will this run inline decryption while holding a driver queue lock on
> CONFIG_PREEMPT_RT?
> 
> On CONFIG_PREEMPT_RT, virtblk_done() runs in a threaded IRQ (in_hardirq() is
> false) holding spin_lock_irqsave(&vblk->vqs[qid].lock, flags), which leaves
> irqs_disabled() false.  Since blk_mq_complete_need_ipi() returns false under
> force_irqthreads(), completions run synchronously inside that lock.
> 
> Consecutive <= 16 KiB completions then run software decryption with
> vblk->vqs[qid].lock held and virtqueue callbacks disabled, blocking
> concurrent submissions in virtio_queue_rq() and delaying stopped-queue
> restarts.

We can exclude PREEMPT_RT from this path if needed.

- Eric


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
