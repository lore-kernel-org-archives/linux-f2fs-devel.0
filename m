Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7163606A329
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=g9lQyf9U;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CuTxXDSJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YpOHklUa;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaSt2JYn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ugqmyjMOB3Gm5UcCi+hrMzZOWEBaw55ajvqm/lvoDnE=; b=g9lQyf9UnGgkvwqPcrcg5sI2jT
	QTtYDamj/FBoyr3xe1LTcWWamXgDqdh9+SHU8QsTDPqJfhDSKTk9f1GNsebdBDSf87RLjW6cZzFNO
	LCAzY+Y5TnlrhfWLyyeML84h7q6Mj6hMR7VgV/ekEweVa8IY+WVntfwe0rQJC50pNYJg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcvmy-000000007ZW-3tsQ;
	Mon, 14 Dec 2026 02:27:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xcvmy-000000007ZM-1Z1x
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:27:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p8Hy3qHtiL7QT5C0wTQp/3yeopICtDojnlcpBvGx9eE=; b=CuTxXDSJFEAMzUHfabFtB23Ikw
 lZQvSScUqZq5osuZ2/3LiiqLjNJx03CN9x7/hAlZfph8bqMXJCgkCAQlxI0A1lci6el8QSJ8c1Q1i
 7gEnIynNCELTugGTgV06eYze7SaKQpY2R48Kq0X99JGQn4xGmaNV6XXlW9UjB5Na3PRA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p8Hy3qHtiL7QT5C0wTQp/3yeopICtDojnlcpBvGx9eE=; b=YpOHklUaBhtM0aUlnNGftfnjPy
 WrvK2I55/9xeXUUBoak+vcY1kQmHhfJMWakBI489H/e/DIzKQ5vZrHPJAChGy6ge0EJfbSbA4o8Ca
 AMDDysNy2TimTkJc33+iu2N0tut2X6U08rjRUtG115gpe8Qq/mMC6HP7BMcEXwXgBPkY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcvmx-000000001HZ-3i49
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:27:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8789642CBB;
 Mon, 14 Dec 2026 02:27:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD2A1F00936;
 Mon, 14 Dec 2026 02:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797215258;
 bh=p8Hy3qHtiL7QT5C0wTQp/3yeopICtDojnlcpBvGx9eE=;
 h=From:To:Cc:Subject:Date;
 b=OaSt2JYn+W49+agL9H4KisvoJhrwUEKMzToVktAxBf8go3onwqz20gbKw4Q54IDyw
 rJUN5UCGK/TXFA9dcMZs8NsDTAIhHBopDBkGZvIM5jfLyd5WnlZcMSGOCAu3hNadq1
 NxFuIgHJKra6Rt8BEcsFLl8Fl751IHHLsuzMHE06KD/DJnLPN85OOVDGA20q3Av2aF
 MCuGQ6hb5xAPM7D7vz1FhZM9JdYwT1p2lxEAiwtJ7WWmmQStsfrAxn/jwz445xm6kx
 L8zwpqI0sN0IgpulM09rCBUMBEXZXgSP3MMQiP71vXhUrBVkbY+eiLY9N7VnBKiQOE
 QLe1FfB1Z5TfA==
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Date: Sun, 13 Dec 2026 18:26:03 -0800
Message-ID: <20261214022608.72385-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcvmx-000000001HZ-3i49
Subject: [f2fs-dev] [PATCH 0/5] blk-crypto: Avoid kworker overhead and
 optimize keyslot lookups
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, blk-crypto-fallback queues every completed READ bio to an
unbound workqueue for decryption.  This is the path now taken by
fscrypt's file contents encryption on systems without inline encryption
hardware.  (The now-removed filesystem-layer file contents decryption
code in fs/crypto/ used exactly the same approach too.)

For small reads on fast storage, waking a kworker and switching contexts
dominates the cost of decryption itself on nearly all modern systems.
It can also wake idle CPUs via IPIs and cause large scheduling delays
when CPUs are busy.

Separately, every blk-crypto keyslot lookup acquires a global
rw_semaphore, both with and without inline encryption hardware present.

This series addresses both bottlenecks.

First, patch 1 makes blk-crypto keyslot lookups lockless, benefiting
both hardware inline encryption and blk-crypto-fallback.  It also
enables the atomic-context lookups needed by patch 4.

Second, patches 2-4 decrypt small bios inline or in softirq context
instead of always punting to a kworker.  Strict size limits and
need_resched() checks keep the impact on scheduling latency minimal, as
confirmed by cyclictest.  Large reads, high queue-depth bursts, bios
deferred for need_resched(), and keyslot misses still fall back to the
kworker.

Patch 5 adds a KUnit test for the blk-crypto keyslot management.

Benchmarks show large improvements with random reads, especially under
CPU load.  On ext4 with fscrypt AES-256-XTS in a 4-vCPU KVM guest on an
AMD Ryzen 9 9950X using fio with --direct=1:

- 4K random read QD=1:
  - virtio-blk on tmpfs (hardirq -> BH):   +29% IOPS, p99 30.3 -> 23.4 us
  - null_blk irqmode=2 (hardirq -> BH):    +42% IOPS, p99 23.4 -> 16.8 us
  - null_blk irqmode=1 (inline softirq): +1201% IOPS, p99 18.3 -> 1.32 us

- 4K random read QD=1 under CPU load (1 CPU-bound task per vCPU):
  - virtio-blk on tmpfs: +5562% IOPS, p99 2114 -> 28.8 us (-99%)
  - null_blk irqmode=2:   +144% IOPS, p99 2114 -> 17.3 us (-99%)

- 4K random read 4-thread QD=16:
  - virtio-blk on tmpfs: +8% IOPS, p99 317 -> 251 us
  - null_blk irqmode=1:  +45% IOPS (1.89M -> 2.74M), p99 59.6 -> 36.6 us

- 128K sequential read QD=16:
  - Unchanged: 7.7 GiB/s on virtio-blk, 9.7 GiB/s on null_blk irqmode=1.

See patch 4 for the full benchmark results.

Eric Biggers (5):
  blk-crypto: Use RCU and hlist_nulls for keyslot lookups
  blk-crypto: Add blk_crypto_try_get_keyslot()
  blk-crypto-fallback: Pass flags=0 to skcipher_request_set_callback()
  blk-crypto-fallback: Selectively avoid the kworker for decryption
  blk-crypto: Add KUnit tests for keyslot management

 block/.kunitconfig                 |   3 +
 block/Kconfig                      |  12 +
 block/Makefile                     |   1 +
 block/blk-crypto-fallback.c        | 168 ++++++--
 block/blk-crypto-internal.h        |   4 +
 block/blk-crypto-profile.c         | 227 ++++++++---
 block/blk-crypto-profile_kunit.c   | 611 +++++++++++++++++++++++++++++
 include/linux/blk-crypto-profile.h |  13 +-
 8 files changed, 949 insertions(+), 90 deletions(-)
 create mode 100644 block/.kunitconfig
 create mode 100644 block/blk-crypto-profile_kunit.c


base-commit: c75841263e0cb922c363806750f22f962f2aa123
-- 
2.98.0.rc0.2.g460126620f



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
