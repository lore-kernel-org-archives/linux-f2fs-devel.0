Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31196606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LtUPAJ1D;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X8sK1v7C;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AfrfnbW4;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a5nQA9+6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vDSnPmtjgK4XgLkEQa8QOW53VbH4EygNOKFESxmM/to=; b=LtUPAJ1DRgRGGSfYO07d2TY8KP
	p1gpv3tUZ2KDYEobUPB38cIOCoKPI7S6XGrblB+gwbwrkFhy7qurwf+/1TdBgNzyh2OehkHFD9FKu
	/p4XXDMw5vGAHyx9ER/emzGKq5100T6uZqOSylSPAhEBa05me+OJabp4IrTsHN+fjfbs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZgp-000000004By-2sKi;
	Mon, 07 Dec 2026 14:27:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3UsIWawwKAJE4ACFDv59HD5319916z.x97@flex--jprusakowski.bounces.google.com>)
 id 1xaZgn-000000004Br-3G1m
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 Mime-Version:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ca7qTflicjmePPZKwA4VYaQRkeVterAjeowiPRDNVsg=; b=X8sK1v7CXYIKghK3hfhlXYSODR
 zhXyDp2y4ebt9qCwrJU77s1lChYenBaEfFdsQF9zB9iZ3DUFN8egRUx19ZXcYypDjjpIgIw3Llh7e
 j5PoycEuHkPanjrHkKJ5WzwROjXJpQDhhsPptJVMgdQBsUnv4V4HKvy/ySATzvI7B3N4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ca7qTflicjmePPZKwA4VYaQRkeVterAjeowiPRDNVsg=; b=AfrfnbW4BxwZCi4mNp1QF27VLo
 J0/LOVlJ2SilTAoSXPci1skWyFa02qaYCwArld5exYcEI/8exTNBVDBke396kblfoayhJVulL03UW
 qWqPBiSTVoTsoA7ESA0lOhfytC+chdDWNims6T7Yre0q1UrWH/LIkmvsf63gPOWA5kuQ=;
Received: from mail-ed1-f69.google.com ([209.85.208.69])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZgn-000000005jV-0zUb
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:27:37 +0000
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-6babdbe05e8so2721586a12.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653651; x=1797258451;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ca7qTflicjmePPZKwA4VYaQRkeVterAjeowiPRDNVsg=;
 b=a5nQA9+6nIA04T68aIiAppv2OS+Dc4eaT5i0HzfPk9g0xd6gAmWqezKZyf14nW0f34
 1rH3dlQ3tkv77qTtgfVtOzR9li2te5l4kdLGQ0IFyE9qjnOVv16YggNgYTH9O3HreykF
 rnkoV57wA4y5rZaYj9l3fnZOgVj78YZMTpS5f1gebayq9JCzZVxwhy0ypOln9kt9zoma
 f5ZGRQgC3F38k6pZcPZU/Zpp6dj7srlsUnjz11KyHywYGeMcAEK2MH0ultu9sz5zzAcu
 pofmwFUNjIXScWkmzyQgZb/Z+g+7kFT/GOPsp/sO+RDNpprwqJPjk27LxUtSp9ZFNmNj
 9oLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653651; x=1797258451;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ca7qTflicjmePPZKwA4VYaQRkeVterAjeowiPRDNVsg=;
 b=PKM2by3KnYAG3yDiAlvRGpeQgy6w4y0uXkgBN9YnRwqITO/T3NAi1LO/tNprm/xEIR
 HWsriSv7yK1esF5/I3tinob5lcuPkTY4ttrVeFzP+NXWBpg3KDK0Sz/kHq5J3awDZGmm
 WICmS7QasvCJ1MNQFPI06D0fImhlk6h9iFdHf0oA5rmZ2EfvsYDuLk4Kzmr5JuBE8xSv
 mru0v7v0pxmks/lIGesbshzXx4qaQPvZN/fS1IX9X//vFyUTRQgNmdBHcyauBnXE1Gmb
 mxtz9BeNwkrUomsF0AVsTSu/gN5zsm7invleZD8lYqkJiRL7TRs5LI8pf6LSUqU/0SI3
 HfFw==
X-Forwarded-Encrypted: i=1;
 AL+hErF9ZaFd1IKMT6r/NVG92584AtB++osk/IQst5m6yxH+3q6xf+0Z6Jx9i9zKiVR/Ygp7FTsWysE7NDkboEHC9YEZ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFQF3rQyEvIk1BoOJ65yHNNvC5e22UQAI/Mkzn1Ii5+WLCfJKCS
 4K8lxnc4E+7VquZbLyslCPuwJGprbijJU+zlbvR6uHsISPdhr1HxiBfFNwTRVHUotSSki3WLyfe
 8rOgtJwaih5/1T2ng//BFOwsJquV6IQ==
X-Received: from edh19.prod.google.com ([2002:a05:6402:5053:b0:6b8:7992:6727])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1952:b0:6bb:bf76:37a0 with SMTP id
 4fb4d7f45d1cf-6bcc104d201mr6273008a12.32.1796653650519; 
 Mon, 07 Dec 2026 06:27:30 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:18 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-1-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZgn-000000005jV-0zUb
Subject: [f2fs-dev] [PATCH 0/5] f2fs: defer block address updates of direct
 writes until I/O completion
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: Christoph Hellwig <hch@infradead.org>,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 Eric Biggers <ebiggers@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the second of three series addressing xfstests generic/250 and
generic/252 and the crash-time stale data exposure issue on failed or
interrupted writes.

In response to feedback [2] on the earlier v1 rollback-based
submission [1], rolling back dnode and SIT updates on I/O failure does
not protect against a crash after a checkpoint has been written before
the data reaches disk. Instead, this series introduces in-memory
tracking of in-flight blocks and defers updating the dnode and SIT
until I/O completion for direct writes (mirroring how filesystems with
unwritten extents handle this, reusing NEW_ADDR on disk for
holes/appends).

[1] https://lore.kernel.org/lkml/20261112143355.2923939-1-jprusakowski@google.com/
[2] https://lore.kernel.org/lkml/awBwVtp4y_bYK7fn@infradead.org/

Summary of patches:
1: Add per-segment in-flight block tracking in the segment manager
   (xarray of bitmaps), f2fs_reserve_data_block(),
   f2fs_commit_inflight_block(), f2fs_abort_inflight_block(), and
   f2fs_lock_commit() / f2fs_unlock_commit().
2: Prevent dirty/prefree transitions, GC victim selection, and
   checkpoint free_segment_count accounting from freeing or reusing
   segments with in-flight blocks.
3: Add per-write reserved extent tracking (sbi->dio_writes) and
   f2fs_finish_dio_write(), called from f2fs_dio_write_end_io() and the
   early-exit path.
4: Change f2fs_preallocate_blocks() to only reserve blocks for direct
   writes (F2FS_GET_BLOCK_PRE_AIO) so physical allocation happens in
   f2fs_iomap_begin().
5: Switch direct writes to reserve in-flight blocks and map them as
   IOMAP_UNWRITTEN so completion runs in process context and commits
   written blocks (aborting unwritten ones). Drops m_last_pblk and the
   LFS read-side inode_dio_wait().

Notes on two design details shared with the planned third series:
- Patch 1's f2fs_reserve_data_block() accepts a struct f2fs_io_info *fio
  parameter mirroring f2fs_allocate_data_block(). In this series the
  direct-write caller passes NULL; the planned third series (buffered
  out-of-place and compressed cluster writes) passes a non-NULL fio.
- Patch 1 introduces f2fs_lock_commit() (taking node_change and
  node_write for read instead of f2fs_lock_op()), and its comment in
  fs/f2fs/checkpoint.c mentions folio writeback as an example. That
  locking model is shared with the planned third series, which will
  reuse the same in-flight block infrastructure to defer block address
  updates for buffered out-of-place writes and compressed clusters.

What this fixes:
- generic/250 and generic/252 in default, encrypt, and LFS modes.
- Crash-time stale data exposure for allocating direct writes (holes,
  appends, and LFS out-of-place writes).
- Buffered out-of-place writes and compressed files (generic/250 and
  generic/252 in compress mode) will be addressed by the planned third
  series.

Dependencies:
- Stacked on Series 1 [3] ("f2fs: fix error handling in direct-write
  fallback and compression paths"), whose patch 4 propagates partial
  direct-write fallback errors (e.g. generic/299). Patch-wise, this
  series also applies cleanly directly on linux-f2fs/dev (029b14ff22f2).

[3] https://lore.kernel.org/linux-f2fs-devel/20261207141258.4085122-1-jprusakowski@google.com/

Testing:
- Tested the full 15-patch stack (Series 1-3) after rebasing onto
  029b14ff22f2 with no regressions found.

Jan Prusakowski (5):
  f2fs: add in-flight blocks to the segment manager
  f2fs: don't free or collect segments that have in-flight blocks
  f2fs: commit the blocks that a direct write reserved when it completes
  f2fs: only reserve blocks when preallocating for a direct write
  f2fs: update block addresses of direct writes at I/O completion

 fs/f2fs/checkpoint.c |  24 +++-
 fs/f2fs/data.c       | 294 +++++++++++++++++++++++++++++++++++++++----
 fs/f2fs/f2fs.h       |  43 ++++++-
 fs/f2fs/file.c       |  53 +++++---
 fs/f2fs/gc.c         |  22 +++-
 fs/f2fs/segment.c    | 236 +++++++++++++++++++++++++++++++++-
 fs/f2fs/segment.h    |  37 ++++++
 fs/f2fs/super.c      |   3 +
 8 files changed, 657 insertions(+), 55 deletions(-)


base-commit: 5b7b4ed5c4d96bfcf489bb5fda08a7109e46ab43
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
