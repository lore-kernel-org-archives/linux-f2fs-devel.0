Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FC2606A69E
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q2ryHFM8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QmNLFVtP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aprU+98j;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K7qrF8Jz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JMez1s0o3mjyZI6SRyPaLVA7qpj/E//8nEnt3lIF+PI=; b=Q2ryHFM8UvoguvGM8U6vSxNFZJ
	5IwYEb8zP5Rdks8b0J+52lBx7XV4mif+KH0EU1/Rzl7ZImFM4luua6/e1tIlENpPngYWaq7fwG+xI
	FZAHIC62QnMK6NmFoPX0/k28aktQZ4FBIsMM5V/VJZIiDXpEVKyMFUuw8aORTKbgRycM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZpv-000000004S7-0AEw;
	Mon, 07 Dec 2026 14:37:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3gsQWawwKAMUu0253lvz73vtrzzrwp.nzx@flex--jprusakowski.bounces.google.com>)
 id 1xaZpu-000000004Rz-00f8
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 Mime-Version:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j8twOrHZu4A1/xgDcIgf13XaB2iHfP7BRrrKM6PlzPY=; b=QmNLFVtP7a5WWnYp13ttqP+QVx
 dMkk06OVY27t4YeGaW+pPotySDHKg7x/XaffgLK2YS1BMn9UZ26oOdTYIUgBAL7YYx+bHa1AeZ70L
 AxCBscvH2H06+LkPEJsufHT0oOK71or4nNlpV1QN2N6VqhzXe49kfswdf6MmI2X8K0nk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j8twOrHZu4A1/xgDcIgf13XaB2iHfP7BRrrKM6PlzPY=; b=aprU+98jue56G+CsIYphZ7EK4+
 h3Wxl1hqR9bZOYZjXyRi3+AB4q8avp01c3wzQbEAOfKld3aqNY2QFMJrupIxlUlaqE79ZwRmfb1US
 ny1PA8EATdZu5t79/yiWWbRLijBusysolU0DQZoRIYVKHMvF38N8FSRKV0gKp41pYwPg=;
Received: from mail-ed1-f72.google.com ([209.85.208.72])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZpp-000000002ax-2KWK
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:37:01 +0000
Received: by mail-ed1-f72.google.com with SMTP id
 4fb4d7f45d1cf-6bbeb078044so2945840a12.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796654211; x=1797259011;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j8twOrHZu4A1/xgDcIgf13XaB2iHfP7BRrrKM6PlzPY=;
 b=K7qrF8JzHWOyTAo9fsI5YyWqBSYBm/FSlL3gGJDD42yo/NVNxkhMKN18H3bfg5jGIk
 VxH9/dj3W18pYTQVasSCinocLTo9q+ZnBsHtOsRbdUC1n6ChIHYjsYw2xUiV4geyGXtj
 36jyTPJo7xEsTuMlGfT9gJ5eNnHgy8HO59AQl5l8iY43K/T3k+PGKCmSkxwsLy0864Np
 6CMTLXeu49MozKCXlIyrKV4qR3V/at59h2XZwngox9Jx4+HA9mybCvBbHmwRr7YJzowD
 RngUA+P8sJ/Z59QNrefnIRFtJYXaXRgWgH6zlp0x5wVn7So5yrRIRI8krMgQ5LL/Om9f
 MikQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796654211; x=1797259011;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j8twOrHZu4A1/xgDcIgf13XaB2iHfP7BRrrKM6PlzPY=;
 b=yIlNuYr5B3E9b9VIABy5F3vC+nU+dsDd1v5sudPCtqZixZtiIX6zlcuIwOFnS6PX8R
 7hVkmjgCwpgQt9AN0HlSfMDsEvMHAfMvnbFOsZKIRvKlD57qms8OUMd10Q9xQ4+d05bR
 YVwvvYYd9uOEbMPTWnfczXap8t37jp+hntkP7duNqyJ3vY+oc0eEaFlmAPFTujijED+w
 UfCdfzffYFN2mIICGrdKlE/0j042qX1/4NLcGpVS8WHG9CbZf3Ei41r1JbTPSXfVuAkV
 uqfER2FPqa4VrFwFUPfWoK3c/T+Qy9I579hCp449Afc3p9ZTNpKLaQcnSZlHmYhDxMYP
 USCw==
X-Forwarded-Encrypted: i=1;
 AL+hErEsjlIU+XCN5FePKMNSpFOJXU1czH3hMa6suXn4nCYXqEAPXTh5VkLC8KQqzNOn456clocAzZ8gAWzZvXH2tHyD@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHN8e6fcxagpDR4vJPRw0z85yYl/syZHmifWfcS/0cYfTUxO7NV
 /yVfpZjT6UDywfz2s6UyMPtk2gLpC8+VGh7U9Gwu01pbfmYLUFY4lHUP4iQ+JnOivCdf1kCu+25
 5Rsbcpr5T//i30o2JI88N/ezKaOX5pg==
X-Received: from edev12-n1.prod.google.com
 ([2002:a05:6402:a2cc:10b0:6bb:3e87:10ac])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:e02:b0:6b5:646b:2c39 with SMTP id
 4fb4d7f45d1cf-6bcc2142432mr5284840a12.30.1796654210721; 
 Mon, 07 Dec 2026 06:36:50 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:53 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207143458.4107398-1-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZpp-000000002ax-2KWK
Subject: [f2fs-dev] [PATCH 0/5] f2fs: defer block address updates of
 buffered and compressed writes until I/O completion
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

This is the third and final series addressing stale data exposure on
failed writes and crashes, replacing the rollback-based buffered and
compressed write patches from v1 [1] (following review feedback [2])
and building on the in-flight block tracking and f2fs_lock_commit()
infrastructure added for direct writes in Series 2.

[1] https://lore.kernel.org/lkml/20261112143355.2923939-1-jprusakowski@google.com/
[2] https://lore.kernel.org/lkml/awBwVtp4y_bYK7fn@infradead.org/

Out-of-place buffered writes (LFS/SSR) and compressed cluster writes
still update the dnode and invalidate the old blocks at submission time.
If a write fails or the system crashes after a checkpoint before the
data reaches disk, the file points to unwritten blocks (or, for
compressed files, a partially overwritten cluster that can no longer be
decompressed).

Summary of patches:
1: Prepare GC (move_data_block(), ra_data_block()) to wait for folio
   writeback before taking the node lock / reading the block address,
   and treat reserved blocks under writeback as data in SEEK_DATA.
2: Extend do_write_block() with fio->defer and add
   f2fs_outplace_write_inflight() to write to in-flight blocks (keeping
   deferred and immediate writes in separate bios and recording the
   first block on struct f2fs_bio).
3: Add a dedicated bio set (f2fs_inflight_bioset) and commit workqueue
   (sbi->commit_wq, flushed on umount) to commit or abort in-flight
   blocks in f2fs_finish_inflight_bio() before ending folio writeback.
4: Enable deferred block address updates for plain buffered out-of-place
   writes (excluding checkpoint-waited data such as quota/GC, atomic
   writes, swap-file migration, and temporarily compressed files).
5: Enable deferred, atomic whole-cluster commit for compressed files
   (lifting the temporary exclusion from patch 4) so failed cluster
   writes leave the previous cluster intact.

What this fixes:
- Crash-time stale data exposure for buffered out-of-place writes
  (including large folios).
- xfstests generic/250 and generic/252 in compress mode (via the
  buffered fallback of O_DIRECT writes).
- Intermittent generic/455 md5sum mismatch in compress mode.

Dependencies:
- Requires Series 1 [3] (standalone fixes; compressed generic/250 and
  generic/252 rely on its error propagation and read-error abort fixes)
  and Series 2 [4] (in-flight block infrastructure and
  f2fs_lock_commit()).

[3] https://lore.kernel.org/linux-f2fs-devel/20261207141258.4085122-1-jprusakowski@google.com/
[4] https://lore.kernel.org/linux-f2fs-devel/20261207142723.4099745-1-jprusakowski@google.com/

Testing:
- Tested the full 15-patch stack (Series 1-3) after rebasing onto
  029b14ff22f2 with no regressions in xfstests (default, compress,
  and encrypt configurations with lockdep and kmemleak).

Jan Prusakowski (5):
  f2fs: prepare GC and SEEK_DATA for writeback that updates the node
    block
  f2fs: let do_write_block() write to an in-flight block
  f2fs: commit the in-flight blocks of a bio when it has completed
  f2fs: update block addresses of buffered writes at I/O completion
  f2fs: compress: update block addresses of a cluster at I/O completion

 fs/f2fs/compress.c | 198 +++++++++++++++++++++++++++++++++++++--
 fs/f2fs/data.c     | 226 +++++++++++++++++++++++++++++++++++++++++++--
 fs/f2fs/f2fs.h     |  18 ++++
 fs/f2fs/file.c     |   9 ++
 fs/f2fs/gc.c       |  29 +++---
 fs/f2fs/segment.c  |  52 ++++++++++-
 fs/f2fs/segment.h  |   4 +-
 fs/f2fs/super.c    |   6 ++
 8 files changed, 507 insertions(+), 35 deletions(-)


base-commit: 72a848fb1e4c8935357a858f945160212af5e069
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
