Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C57606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QDG7Sjp6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VOm9dMg3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fBduu+Rn;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fS9yjus4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xt7vhus2sn7QI3cE4t/7po7aUDcHkCymfoU6IuyhKcY=; b=QDG7Sjp6RSdZBt/7hd2S7MTjo1
	g2g+kEdPftPcAiHY6kaCHklpN6tWQRKb6xlhH3GOiHZR7rYrYp7lP1tTNBI+RzjYaxipQgVV9+L8q
	BUAoK5w8l1GubrUAd10LMsz+tPbRmQ/3drweQx7Bs721pzNKQMlwlUfJzgksp8njeqcw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZTN-000000000Cr-2G19;
	Mon, 07 Dec 2026 14:13:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3_b4WawwKADYbhjmkScgokcaYggYdW.Uge@flex--jprusakowski.bounces.google.com>)
 id 1xaZTL-000000000Ca-3CTq
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:13:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Tp/a26TASq2Yi1k4ebrEP9YzqgyiVyrnlyY1WCGohz0=; b=V
 Om9dMg3OQ4ZZNBAzGsqFIVLbBm721RQ7zdEij1yBpgZhVjuC4vZwX3jFyzYXm0n1NeQIbDgrVxjrq
 1pEfwchEFfxEsA8p58A6+8BaBP6WmzSHVYVJQCC7S08NKNMGUQCknyWY01NnLXjmvxAnOsLOedy3a
 eqOcO9ZOimZIPGF4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Tp/a26TASq2Yi1k4ebrEP9YzqgyiVyrnlyY1WCGohz0=; b=fBduu+RnKDd+J+N4dYclw8fdL6
 MlGAPwlsCzutGH0a5OebKhhjqsM+hl/fjQqocXcJTzcG+d5jBiEv9rfez16vATbHozZSCs4UTlv9p
 278a2zxHh+wEgmlbhHCjGTbQMH6CfstrXkqq6QgLc/dut1aYTE42+smpjGfVia80arR8=;
Received: from mail-ed1-f70.google.com ([209.85.208.70])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZT2-000000001zN-3Ybn
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:13:27 +0000
Received: by mail-ed1-f70.google.com with SMTP id
 4fb4d7f45d1cf-6b879130a02so3064260a12.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796652797; x=1797257597;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Tp/a26TASq2Yi1k4ebrEP9YzqgyiVyrnlyY1WCGohz0=;
 b=fS9yjus43sq6FGZCjz5LaGmEpfpdQsgjAzkYoFksi99BQfjcmgZno1bSYmx+euAnA+
 YJ/QjA7jHFNkVQ0GnaqvNW0GaioqdhRHPV0PjkkvrBlEOMU/lk2Ysaow8UpQFRV5+eyZ
 8L3Jr2tEstCwykAY8Bt7sipsATR4Vychn7BMmdADANeysAeF/la5Sd9b+3gUK3FWdXPQ
 8++4zISWFuj4Ki0p22C6B7jN37J67ef6Jde0nDbczkJG5GAShxuYSY7RoRoevhvkggvZ
 P0RsWyZweAvsEMgd++1ft6/1FtdnVN8J9G+0VsXVhv5GqBYpgRLNknh2LrDLKb7+XJhB
 Z1aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796652797; x=1797257597;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tp/a26TASq2Yi1k4ebrEP9YzqgyiVyrnlyY1WCGohz0=;
 b=SrA7AR20GsMT09mb8KQMaSLrYebKiESOw42r2tLtJe9s9t5Syw7jzOVNTFg5gLFzxX
 1QP5+gXBYsAESB7QUiKnWAlFNmaZmb8LSAjVjNkQDE2w7vvJxZgaTuhv6BTNOkz1ujJf
 DGs6K0Uj0ckwtRc5SOZCFWnEMI8AN3jVFU+T6o2nViBIcko2iltcTZeZ4bdEou2hFgTT
 KQo6J+f7VSGLf32f1rh3QRBNQmORbe7Gmsgs3jspsoryT19WC62FJ/keZCQBW/LkoXZ+
 j3VShi3XMVOmj9Aj5irLO0UCazd39r7tiK8IQ832sRRco7ZtOFmtTNu2W77BzH4P8KKO
 bI4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEtZ5ZbGuuN4P6RSQUDr84iQYd+pTBjdEWX479Rny1/2KOfduUcmjd8LFVZBYWU5VcVWDT50xlBCgqQZ9h9KRiJ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFuojfcMPm8yWhjw6iBU0dX4OV8Sag7DpWVQCYpo7X1/DGfFvMh
 ZOFw9Me0bqN3ufGfraBCKUPUGnnurSOk6+SBr/29zp3Z70mDqkpW9PO+WjNnw1HAO0dAnmlY+xR
 Kvl0gYBKrESkDm3880fQxoAaNLH5tfw==
X-Received: from edcpr28.prod.google.com ([2002:a05:6402:c1dc:b0:6bb:6f5:e7d8])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:aa7:c710:0:b0:6b8:854:da16 with SMTP id
 4fb4d7f45d1cf-6bcc0c4f18cmr3945755a12.18.1796652797225; 
 Mon, 07 Dec 2026 06:13:17 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:55 +0000
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-3-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZT2-000000001zN-3Ybn
Subject: [f2fs-dev] [PATCH 2/5] f2fs: compress: abort on read error in
 prepare_compress_overwrite()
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

prepare_compress_overwrite() reads the existing pages of a compressed
cluster before they are partially overwritten. If a folio is still not
uptodate after the read, the function releases everything and restarts
from the beginning.

When the read failed because of a persistent device I/O error (e.g.
dm-error in generic/250 and generic/252), every retry fails the same
way. Commit 3147ee567dd9 ("f2fs: fix potential deadloop in
prepare_compress_overwrite()") bounded this loop with
f2fs_handle_page_eio(), so after MAX_RETRY_PAGE_EIO attempts checkpoint
is stopped with STOP_CP_REASON_READ_DATA. As a result, a read error in a
single data cluster shuts down the whole filesystem instead of failing
the write with -EIO.

Return -EIO as soon as a folio is found not uptodate. Keep calling
f2fs_handle_page_eio(), so that repeated failures on the same page
across calls (e.g. from background writeback) still stop checkpoint as
before. Both callers already handle errors: f2fs_write_begin() fails the
write, and f2fs_write_cache_pages() stops writeback of the inode and
returns the error, leaving the pages dirty.

A folio that disappeared because of truncation (filemap_lock_folio()
fails) still restarts via release_and_retry, which is now a separate
error path after the success return.

While at it, unlock the folios in cc->rpages before dropping our
references to them in both error paths, so that a folio is never
touched after its reference is released, and drop the check of ret
before the success return, which is always true at that point.

Fixes: 4c8ff7095bef ("f2fs: support data compression")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/compress.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index ecaabc19a98c..d7839bfd87fe 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -1287,23 +1287,27 @@ static int prepare_compress_overwrite(struct compress_ctx *cc,
 
 		if (!folio_test_uptodate(folio)) {
 			f2fs_handle_page_eio(sbi, folio->index, DATA);
-release_and_retry:
-			f2fs_put_rpages(cc);
+			ret = -EIO;
+			/* folio i has been added to cc->rpages as well */
 			f2fs_unlock_rpages(cc, i + 1);
-			f2fs_destroy_compress_ctx(cc, true);
-			goto retry;
+			goto put_pages;
 		}
 	}
 
-	if (likely(!ret)) {
-		*fsdata = cc->rpages;
-		*pagep = cc->rpages[offset_in_cluster(cc, lblk)];
-		return cc->cluster_size;
-	}
+	*fsdata = cc->rpages;
+	*pagep = cc->rpages[offset_in_cluster(cc, lblk)];
+	return cc->cluster_size;
 
-unlock_pages:
+release_and_retry:
+	f2fs_unlock_rpages(cc, i);
 	f2fs_put_rpages(cc);
+	f2fs_destroy_compress_ctx(cc, true);
+	goto retry;
+
+unlock_pages:
 	f2fs_unlock_rpages(cc, i);
+put_pages:
+	f2fs_put_rpages(cc);
 	f2fs_destroy_compress_ctx(cc, true);
 out:
 	return ret;
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
