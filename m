Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D314F606A329
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mJntOWF1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=b9N+hT4H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F6X1Cwsl;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zp/jD10N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2VukIDElhHxOG8HkpMlON7pQeNGVme8ZAA9Ht3+h6U0=; b=mJntOWF1CTo1aT
	JLH+wF0z9lP9GIUxaOh+dDad1VQTc0bI8a2EeLtjtidJORKoSsQenheNndBk1choJ/yq+gE2Wketp
	Bj9WHXEXdqzTUrFJh61RKXE3Pu+eD0uTw0zr5tbKWXy9d3lA94qX7fz2qnaIrKTNtnoznlSeZ9piL
	nuA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xe7QB-000000000bR-1FJe;
	Thu, 17 Dec 2026 09:05:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xe7QA-000000000bL-36QF
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 09:05:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=00Vs2BTwX0xVgtOAm389XvAxYdu8G6ZWf22aAinDi3U=; b=b9N+hT4HWZ+PuvnEEKyXYuYEa8
 q9IdtcHxr+hL7QlQLtjI5u7k2DO+ftf8hweFWiFw5B94+nhCQRqzhZPWKlGBwV67xNtka8TBq9l9G
 hVBH4P2hxWgfmqrBjRkdc3YZtdz3mXRN3N90HmGZ0dBN+hFlVKsLXh7jsWXkzbqdxvjk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=00Vs2BTwX0xVgtOAm389XvAxYdu8G6ZWf22aAinDi3U=; b=F6X1Cwsl+qbXCCM/OpHvGtZsNv
 QIstXrf0BPAG9foJFlM4BMM47sPxpwE/5zIZdSgcw3cAs9GMlRYBh2fdLVrlNtvpN+SvR0siexvJF
 kGeultbqBRYuREe9xlLj2U9OQ10N/dhKdguXfQGXUBgB9EczslrSkkhblhT0/hZTf4Pg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe7Q8-000000002Na-1POc
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 09:05:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 050104164B
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 09:04:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2745D1F01567;
 Thu, 17 Dec 2026 09:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797498298;
 bh=00Vs2BTwX0xVgtOAm389XvAxYdu8G6ZWf22aAinDi3U=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=Zp/jD10NDWLYEfJU4DpfkLkRHCKPPYnyE7ZMPJcc631fYUu7dWriECKtTkGq8B6UH
 GCn974LqL09aD73ej6aYZ1aECgaKF4dJZIzIXzZL9rNTgZqHF25E8XqLAR6UfRdNX7
 GYv5AJJA8Q1ycCphvsaQdfY6OEnz9HX+6Jk4szwf0PCGawZRD23dS7JxTiOpqY/fSR
 yYmCHr2OYj1QfwpNumfbJ9U4022qSW4sBr65Xm7gs0wegkZ7jhLYbeur0CEuOMx4vf
 /M3b1IvMO1a1H6HV3J3VZCdixY2vgnpdjriMibeXytjf1CXfhEHXJj44KLyTI+fyLc
 1D2/cOYwqFq9g==
Message-ID: <e4e01cad-2e42-4ef6-be49-1d1e13c66290@kernel.org>
Date: Thu, 17 Dec 2026 17:04:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
 <20261215041936.1504826-2-jaegeuk@kernel.org> <ayMM6U7FasDOUp09@google.com>
Content-Language: en-US
In-Reply-To: <ayMM6U7FasDOUp09@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xe7Q8-000000002Na-1POc
Subject: Re: [f2fs-dev] [PATCH 2/2 v2] f2fs: flush dirty nodes on FG_GC
 -ENODATA when free sections are low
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 06:12, Jaegeuk Kim via Linux-f2fs-devel wrote:
> On small F2FS volumes under heavy small-file creation (such as xfstests
> generic/204 on 16KB-page / 4KB-block configs with compression or
> encryption where small files are not inline), f2fs_write_checkpoint()
> can hit f2fs_bug_on(sbi, !pinning) in get_new_segment() during umount
> or sync:
> 
> 1. Creating ~8,145 non-inline files fills user_block_count with ~8,146
>    inodes and ~8,144 delayed-allocated data blocks.
> 2. An initial checkpoint (via background balance or kill_f2fs_super())
>    flushes all ~8,146 inodes into checkpointed CURSEG_WARM_NODE
>    segments while leaving the data blocks dirty. At this point
>    dirty_segments(sbi) == 0 and prefree_segments(sbi) == 0.
> 3. Subsequent data writeback (e.g. sync_inodes_sb() during umount or
>    sync) allocates physical data segments, shrinking free_sections(sbi)
>    while updating i_addr[] and re-dirtying all ~8,144 inodes in the
>    node cache.
> 4. Once free_sections(sbi) drops below reserved_sections(sbi) +
>    __get_secs_required(sbi), f2fs_balance_fs() invokes f2fs_gc() in
>    FG_GC mode. However, prefree_segments(sbi) is 0 (so the entry
>    checkpoint is skipped) and dirty_segments(sbi) is 0 (the old
>    checkpointed node segments still appear 100% valid until the
>    re-dirtied nodes are flushed), so __get_victim() returns -ENODATA
>    and f2fs_gc() exits without reclaiming anything.
> 5. Data writeback continues consuming free sections until
>    f2fs_sync_fs() calls f2fs_write_checkpoint(), which tries to flush
>    all ~8,144 dirty nodes (needing ~16 sections) with fewer free
>    sections remaining. The old checkpointed node segments become
>    prefree during the checkpoint and cannot be reused until the
>    checkpoint finishes, exhausting all free sections and triggering
>    f2fs_bug_on(sbi, !pinning) in get_new_segment().
> 
> Commit 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
> gated the FG_GC entry checkpoint on prefree_segments(sbi), assuming
> dirty segments would otherwise be available for GC. When all obsolete
> blocks are still masked by dirty checkpointable metadata caches, both
> prefree_segments(sbi) and dirty_segments(sbi) can be zero.
> 
> Add has_not_enough_free_secs_for_cp() (excluding F2FS_DIRTY_DATA so LFS
> mode with large dirty data does not trigger unnecessary checkpoints,
> and requiring cp_secs > 0 so dirty blocks that fit in open current
> segments do not trigger checkpoints when free_sections <
> reserved_sections). When FG_GC gets -ENODATA from __get_victim() after
> unpinning any pinned sections, with segno == NULL_SEGNO, checkpoint
> enabled, and has_not_enough_free_secs_for_cp(sbi) true, write a
> checkpoint once per GC progress cycle (tracked via a local checkpointed
> flag) to flush dirty metadata caches under normal checkpoint locking
> and reclaim or dirty obsolete segments. If free sections are still
> insufficient (or GC still needs to make progress for err_gc_skipped /
> nr_free_secs), loop back to go_gc_more so newly dirtied segments can be
> collected immediately.
> 
> Root-cause analysis, patch drafting, and testing were assisted by an AI
> coding assistant (Jetski). Verified with W=1 compilation and an arm64
> 16KB-page / 4KB-block QEMU reproducer matching xfstests generic/204
> (115 MiB image, 15,361 34-byte files) across 10 mount configurations
> (compression, LZ4, encryption, LFS, active_logs=2/4, gc_merge, default)
> plus sync-without-umount and scattered-overwrite stress runs (16/16
> passing with clean fsck.f2fs). The full xfstests suite on GCE was not
> run directly.
> 
> Cc: stable@vger.kernel.org
> Fixes: 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
> Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
