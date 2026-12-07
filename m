Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D6D606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DeKSdJ8C;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QXWE3e66;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aERRXU4o;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XMPWd/5k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=g2OI30xvPMzITF4ux9AuxVAKANNK9JhRk84lYnV56rw=; b=DeKSdJ8CYjX69lJ/6ZzXEAfuOD
	2XNTqZP10ZNyGzCt0EsUiTi2iT5mpAgiLFQuks/vxy2y4AFHk1BgGp9D255lEIJL9xS1jtwKTV47d
	lk7KeB0964/yITO2K/dWxQwuSdWhMP020Y1/kE+SkvmWlD5A8iku27eFTycRn4dNtnVU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZY9-0000000040i-3PxB;
	Mon, 07 Dec 2026 14:18:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3-74WawwKADQZfhkiQaemiaYWeeWbU.Sec@flex--jprusakowski.bounces.google.com>)
 id 1xaZY6-0000000040a-19je
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:18:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 Mime-Version:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8E0wcJTUMiYPXZTv5YjWj6pldHuQPigQHvIUpgtQqNc=; b=QXWE3e66ZloNH58E5bNkQlv9XW
 IxB9nhym2JgmK7inu//SzL9GIZDyZ5qqNVV8+gqxIX/SIuYLShfGJgy1yEsSHPRjlG7GmY+bPGyd2
 nsX4FAOlkp0VxqnH0W1GFEECuCEjRb5Ijjil1ZSKCrw4+AgtR0bC1xeeQyHlgZkeveOo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8E0wcJTUMiYPXZTv5YjWj6pldHuQPigQHvIUpgtQqNc=; b=aERRXU4oJeXKmpCXNsnWlPId2U
 Mia2ytPAs2od00LfhONqkkwG6BYcbCLZ37jWl/QX/LpibyieQMXye/DgkU3bu+Gtxk+LWTc5SWdiW
 yo5o+NIyJAOOl7hFnYSBclcg+uPb3YQFuZjAe3F69aRcelhdwlXrTHEQO/ixld1WfafA=;
Received: from mail-ed1-f71.google.com ([209.85.208.71])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZY5-00000000286-2yly
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:18:38 +0000
Received: by mail-ed1-f71.google.com with SMTP id
 4fb4d7f45d1cf-6bab3771146so517560a12.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653111; x=1797257911;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8E0wcJTUMiYPXZTv5YjWj6pldHuQPigQHvIUpgtQqNc=;
 b=XMPWd/5k2xzMbayDNqOTJohLt5ZrefGAL/iaTfB7oS8VHTSQqBZMTsHf6WE3420ufb
 18HatYNdMg9Q8IerYMHK95jotDaVwGzRdjfy4sCm8FemB7ECyhwRyhySXkyzT13BchE3
 jISZJ3bX+hRa5QTwLEWbViyabHUpNON7LCG27R7IvXV+PJnrXEh0FwymVyBFLuBqg3RA
 VnWuDZO4ISya3oSe9UmJUh+y8DeyVeIORQVrNpVMMor9om3IuF7Gjpnj0qHIzyMFGM8+
 ZZJWiSnEPbyrhXBqdiahXyIbB+ShrGbnRIxqGVDSej008AMJivcB9aQeRl5jzvqS6ijN
 XMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653111; x=1797257911;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8E0wcJTUMiYPXZTv5YjWj6pldHuQPigQHvIUpgtQqNc=;
 b=TutrsXU50u24m8F/ZFMWe+OWTruj3DL+0rnXirJ7HQrtoa7NQgRvkVqRMzQnkAZLJt
 HRJD2rjbEdL6eMeWnmytzabduPQUIXa4nnhPiCZAk2iQ9fUAD5+/0YFmdIgvwzvrNBfc
 AM8pP6W2ZK6hyi4Iw29y2LZEcL6MbQzZhJnK6UgZtKxws6nzpPaz3sqFCfcaQkP0uNi6
 pw2h33zpLN9TOP+ciaqUtry02Qp3rnw/cOIz7oyLQHhrVDLkGq07xOrbGUeqo28CWccI
 vI8oza5ugzCp2i71zX+gy+1ijp3CGDCssQlN+tSayFbWZ+7BBoh4pz5a5jrzw1mWvksK
 FdoA==
X-Forwarded-Encrypted: i=1;
 AL+hErFazgnh/VVJ0XALjBa1M4+WkZi0QQMaP1qUCUO/j0kpE362SDj4u2h/khfOT7W37xz8syZVKGV+ktvcO9NM01Vn@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFjGO5dbZELGXEDybH+feuYe6FyqgaP58nXQxKlW4Vk7Wc9Sc/S
 gUT/Kcd2Bbot/oS6vohRzIpT3wY8MKExRa1aPYVWi8Nhg/0GMSsWJj5fYuoPEOgJJBsfv0My83Y
 ENJBJVnMgS8XQAEQlFVQrOjTn8D4LyA==
X-Received: from wmpo40.prod.google.com ([2002:a05:600c:33a8:b0:4bb:5dac:6e16])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id
 5b1f17b1804b1-4bbeb8c92b2mr209799055e9.24.1796652795345; 
 Mon, 07 Dec 2026 06:13:15 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:53 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-1-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZY5-00000000286-2yly
Subject: [f2fs-dev] [PATCH 0/5] f2fs: fix error handling in direct-write
 fallback and compression paths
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
Cc: Daeho Jeong <daehojeong@google.com>, Eric Biggers <ebiggers@google.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series collects five standalone bug fixes found while working on
xfstests generic/250 and generic/252 (stale data exposure on failed
writes under dm-error). They are split out from the v1 submission [1]
so they can be reviewed and merged independently of the deferred
block-address update work.

[1] https://lore.kernel.org/lkml/20261112143355.2923939-1-jprusakowski@google.com/

Two follow-up series will build on top of this:
- Series 2 (5 patches): in-flight block tracking and deferred block
  address updates for direct writes (fixes generic/250 and generic/252
  in default, encrypt, and LFS modes).
- Series 3 (5 patches): deferred block address updates for buffered
  out-of-place and compressed cluster writes (fixes generic/250 and
  generic/252 in compress mode).

Summary of fixes:
1: Use GFP_NOWAIT instead of GFP_NOFS when reporting fserror metadata
   errors from f2fs_decompress_cluster() outside task context.
2: Return -EIO instead of retrying until checkpoint shutdown on read
   errors in prepare_compress_overwrite(), and unlock folios before
   dropping references.
3: Keep the old block address in the dnode when an out-of-place write
   fails to allocate a block.
4: Propagate errors from the buffered fallback of O_DIRECT writes
   (matching direct_write_fallback()), flush whole compressed clusters,
   and return -EAGAIN rather than falling back on IOCB_NOWAIT.
5: Defer decrementing i_compr_blocks until an out-of-place raw write
   overwriting a compressed cluster is actually submitted.

Testing:
- Applies and builds cleanly, no regressions with xfstests (default, compress,
  and encrypt configurations with lockdep and kmemleak).

Based on linux-f2fs/dev (029b14ff22f2).

Jan Prusakowski (5):
  f2fs: compress: avoid sleeping in atomic context in
    f2fs_decompress_cluster()
  f2fs: compress: abort on read error in prepare_compress_overwrite()
  f2fs: keep old block address when out-of-place write fails to allocate
  f2fs: propagate errors from buffered fallback of O_DIRECT writes
  f2fs: compress: don't update i_compr_blocks if the write wasn't
    submitted

 fs/f2fs/compress.c | 27 +++++++++-------
 fs/f2fs/data.c     | 11 +++----
 fs/f2fs/file.c     | 77 ++++++++++++++++++++++++++++++++++++----------
 fs/f2fs/segment.c  |  7 ++++-
 4 files changed, 88 insertions(+), 34 deletions(-)


base-commit: 029b14ff22f28fddba992d58a216d30bda45586a
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
