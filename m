Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2114606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=d0G+OgDN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cob6+RHp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EXzKepbN;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGehqok+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:To:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u/lVxgRyGVnvYW/PF723QaXRDGsD0uFlpDYJmQ66Wvc=; b=d0G+OgDNDCbkkRZHhO3MC93T8k
	bLpQ8frbOLEQGcyBjhjZEyI9B+j8gGyw1vmFkcD8wlq+S+QLPXHgfP+MO7hO3gSi/5/qUIxzir99i
	yaAokfZwWyB61SYRbN8nt2uMrVhOWoQUpmFntcp9iqwXPSLa4iW2+N2eHTMV1fmjHOMo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhXpg-000000007jI-2t8Y;
	Sat, 26 Dec 2026 19:53:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xhXpX-000000007j7-0nqq
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 19:53:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:MIME-Version:Message-ID:Subject:Cc:To:
 From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GE3AcxilXJe5wBS1hLxPLaYBsGJaZrInewIYv8iUg7A=; b=cob6+RHpo8+lObptIHNim50vbS
 JUt4He5N8P3zatbi6IyUwrY2k0w6X40NZLXQzxmMyAUN2P0BY/kBNrPRpiC0oIA2ItQMQqQ7be1Hq
 palcziLYhzf5oaY6MxmbntoLcmpO7IkAOQw0YBe4aZn7//GR+Z/+ndm72/3LB5FtEFOs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:MIME-Version:Message-ID:Subject:Cc:To:From:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GE3AcxilXJe5wBS1hLxPLaYBsGJaZrInewIYv8iUg7A=; b=EXzKepbNOuyWIKWB9rvnOLhbdi
 pZstvibvcxf1invd4HkwA82iRftFLldBK8+X2CnDImomXo6hDrRmr9/fAVhG4dRRCcaEeZFu9l3cz
 1tMMYulxQuhff4gppytMmfgIgsjmRv+oD5jH/6CdgmDfbnJdn/t02BbO9ekCIpzv6VUE=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhXpW-000000007XL-11YK
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 19:53:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CBCA3438E6;
 Sat, 26 Dec 2026 19:53:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D0031F000D9;
 Sat, 26 Dec 2026 19:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798314800;
 bh=GE3AcxilXJe5wBS1hLxPLaYBsGJaZrInewIYv8iUg7A=;
 h=Date:From:To:Cc:Subject;
 b=oGehqok+CzDy5itXoJYzHQZzQJJTmozHQrQLgpdZOw/kP8tWG4WbJjiUoYsfvp3sP
 HWX2zGV/kBA3WjrZgqWvAgYo+L5SBN0N1mjRhAVYcESgIZ781hP7RJ68t+p2DRdMo0
 7Yeepn/3qLZATqldTC2tSmjMijGrbzftHN4Iv5FoRhUZqSBe0UdfX6yp5BWKHTBDyn
 Azy42YV7vQURibd3B851Yea6l+vfYPDntUIyXcIniWObvFR2CDQi7YJgBLpYrPiNAG
 fTQgx/CpjDjOhDCqvOuu9n1Q/KP7dabmFE5Ix3cO1MRSt7g1WaxjwCL0AZdbpBENEo
 /ZePtkrR8d41A==
Date: Sat, 26 Dec 2026 19:53:19 +0000
To: Linus Torvalds <torvalds@linux-foundation.org>
Message-ID: <azAbL-7gBnrs0lfp@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xhXpW-000000007XL-11YK
Subject: [f2fs-dev] [GIT PULL] f2fs for 7.5-rc1
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux F2FS Dev Mailing List <linux-f2fs-devel@lists.sourceforge.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Could you please consider this pull request?

Thanks,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs.git tags/f2fs-for-7.5-rc1

for you to fetch changes up to 7b9e3243d8c3b553e14c283d111f274308f8975a:

  f2fs: drop data area in folio.private layout (2026-12-17 23:13:00 +0000)

----------------------------------------------------------------
f2fs-for-7.5-rc1

In this round, key enhancements enable subpage block size (block size <
PAGE_SIZE) support and implement large folio write-path support for
writeable files (not yet enabled by default), building on the metadata
cache and dynamic block layout work from the previous cycle. We also
switch async write completion throttling to global module parameters, add
checkpoint timing stats to debugfs, enable memory-failure recovery for
poisoned folios, support non-blocking timestamp updates on write, and make
num_compress_pages independent of PAGE_SIZE.

Alongside these features, critical bug fixes resolve fsync durability and
checkpoint/recovery issues, tighten ioctl permission and flag checks, and
prevent data loss in atomic writes, post-EOF zeroing, and section discard.
Additional stability patches fix deadlocks and locking bugs in GC, segment
allocation, and metadata cache, along with online resize, device aliasing,
and quota remount issues.

Enhancement:
 - enable subpage block size (block size < PAGE_SIZE) support across f2fs
   features and expose subpage_block via sysfs
 - implement large folio write-path support for writeable files (buffered
   I/O, writeback, mmap, atomic writes, GC; not enabled by default yet)
 - replace max_atc_write_bio_{entry_cnt,size} with
   max_write_bio_{folio,entry}_cnt module parameters
 - add checkpoint step timing statistics to debugfs
 - support memory-failure recovery via generic_error_remove_folio()
 - support no-wait timestamp updates and suid/sgid removal on write
 - make num_compress_pages independent of PAGE_SIZE

Bug fix:
 - fsync/cp: wait for node writeback on the first fsync after checkpoint,
   persist extended i_size, keep strict fsync atomic, checkpoint after
   warm node log moves, and return -EIO on cp_error
 - recovery/sanity: avoid BUG_ON/WARN on corrupted orphan/dentry/node
   entries, reject invalid inline_data inodes and undersized user areas,
   and handle stale NFS file handles cleanly
 - atomic: disallow shrinking via truncate, avoid modifying the original
   inode on preallocation or post-EOF zeroing, and keep committed data on
   write failure
 - ioctl: require write permission for compress and pin_file ioctls,
   reject immutable/append-only files, truncate meta cache on secure trim,
   and preserve 64-bit FITRIM minlen
 - gc/segment: checkpoint on FG_GC -ENODATA when dirty metadata holds free
   sections, fix locking in get_new_segment() and GC, avoid discarding
   valid segments with discard_unit=section, and fix GC UAF
 - resize/alias: fix multi-device resize div-by-zero, avoid running out of
   free sections in resize dry run, fix locking/curseg migration in device
   aliasing, and prevent available block underflow
 - cache: fix meta cache writeback deadlock with GC, init writeback info
   at mount time, use __GFP_RECLAIMABLE, and switch refcount to refcount_t
 - write/io: keep m_last_pblk across direct write mappings, detach IPU bio
   on error, account entry_cnt for all write bios, avoid blocking in
   no-wait writes, and zero post-EOF data on disk
 - quota: recheck quota flush in checkpoint, fix UAF/leak of quota file
   names on remount, and report sub-block project quotas in statfs
 - compress/unicode: avoid sleeping in atomic context during decompression
   and fold long casefolded names properly
 - remount/misc: fix LFS remount with ipu_policy=NOCACHE, clear
   SBI_IS_CLOSE on failed ro remount, fix free-space accounting bugs, and
   update ctime on exchange rename

And, the series includes a number of minor bug fixes.

----------------------------------------------------------------
Chao Yu (27):
      f2fs: fix to persist i_size extended inside last block for fsync
      f2fs: fix to return -EIO from f2fs_sync_fs() if cp_error is set
      f2fs: fix to return -EIO from f2fs_write_checkpoint() once cp_error is set
      f2fs: fix to truncate meta cache entry in F2FS_IOC_SEC_TRIM_FILE
      f2fs: cache: fix to initialize f2fs_writeback info at mount time
      f2fs: fix to account entry_cnt for all write bios
      f2fs: introduce max_write_bio_{folio, entry}_cnt module parameters
      f2fs: remove max_atc_write_bio_size
      f2fs: fix to zero post-EOF data on disk in zero_range
      f2fs: fix to zero post-EOF data on disk in move_range
      f2fs: fix to avoid zeroing post-EOF data of atomic file via original inode
      f2fs: drop obsolete f2fs_compress_aops
      f2fs: doc: add document for num_compress_pages module parameter
      f2fs: make num_compress_pages independent of PAGE_SIZE
      f2fs: fix to clear SBI_IS_CLOSE in __f2fs_remount()
      f2fs: atomic: fix to disallow shrinking atomic file via truncate
      f2fs: cache: fix to submit cached DATA bio when waiting writeback of meta cache
      f2fs: quota: fix to recheck quota flush after taking node_change in checkpoint
      f2fs: atomic: fix to avoid preallocating blocks in original inode for atomic file
      f2fs: atomic: fix to keep committed data of atomic file in f2fs_write_failed()
      f2fs: fix to avoid blocking in f2fs_write_checks() for no-wait IO
      f2fs: support no-wait in timestamp update and suid/sgid removal on write
      f2fs: fix to add missing trace_f2fs_writepage()
      f2fs: fix to check curseg w/ sentry_lock in do_garbage_collect()
      f2fs: cache: use refcount_t for f2fs_cached_block.refcount
      mailmap: update entry for Chao Yu
      f2fs: drop data area in folio.private layout

Daeho Jeong (26):
      f2fs: use block-based index and size calculations in more paths
      f2fs: support subpage block size superblock and mount
      f2fs: extend f2fs_folio_state for subpage blocks
      f2fs: support subpage blocks in directory operations
      f2fs: convert inode dirty page counters to dirty block counters
      f2fs: support subpage blocks in data read path and GC
      f2fs: support subpage blocks in data write path and writeback
      f2fs: adapt range operations and mmap for subpage blocks
      f2fs: support subpage blocks in pinned files
      f2fs: support subpage blocks in collapse and insert range
      f2fs: support subpage blocks in move range
      f2fs: support subpage blocks in defragmentation
      f2fs: support subpage blocks in swapfile activation
      f2fs: support subpage blocks in fs-verity enablement
      f2fs: support subpage blocks in atomic writes
      f2fs: preserve inline data in subpage block mode
      f2fs: support subpage blocks in online resize
      f2fs: support subpage blocks in compression
      f2fs: count compress cache entries in pages for its memory limit
      f2fs: enable subpage block size support
      f2fs: expose subpage_block feature via sysfs
      f2fs: avoid underflow in get_available_block_count()
      f2fs: write a checkpoint in fsync after the warm node log is moved
      f2fs: cover the checkpoint of device aliasing ioctls with gc_lock
      f2fs: don't run out of free sections in the dry run of resize_fs
      f2fs: let f2fs_write_cache_pages() flush a partially written folio

Daniel Zheng (1):
      f2fs: fix multi-device resize div-by-zero

Hengyu Liang (1):
      f2fs: fix to reject inline_data inode which has blocks

Hojeong Park (1):
      f2fs: doc: fix broken Flash Card Survey link

Huang Zheng (1):
      f2fs: add checkpoint step timing statistics to debugfs

Hungyu Lin (9):
      f2fs: update inode ctime on exchange rename
      f2fs: preserve 64-bit FITRIM minimum lengths
      f2fs: report sub-block project quotas in statfs
      f2fs: reject immutable and append-only files in move range
      f2fs: reject immutable and append-only files in secure trim
      f2fs: reject immutable and append-only files in atomic replace
      f2fs: require write permission for F2FS_IOC_SET_PIN_FILE
      f2fs: require write permission for F2FS_IOC_RELEASE_COMPRESS_BLOCKS
      f2fs: require write permission for F2FS_IOC_RESERVE_COMPRESS_BLOCKS

Jaegeuk Kim (3):
      f2fs: do f2fs_zero_post_eof_page for all the time
      f2fs: fix swapped arguments in __get_secs_required()
      f2fs: write checkpoint on FG_GC -ENODATA when dirty metadata holds free sections

Jan Prusakowski (1):
      f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()

Jiahao Luo (1):
      f2fs: avoid false corruption report for stale file handles

Kelvin Zhang (1):
      f2fs: cache: mark cached block allocations as __GFP_RECLAIMABLE

Keoseong Park (2):
      f2fs: fix to keep m_last_pblk across direct write mappings
      f2fs: do not discard valid segments with discard_unit=section

Kurt Lin (1):
      f2fs: let memory-failure remove poisoned page-cache folios

Kyuwon Cho (2):
      f2fs: migrate all curseg types when reserving device alias
      f2fs: reject a user area smaller than one segment

Nanzhe Zhao (15):
      f2fs: extend folio state for large folio write path
      f2fs: carry subpage offset and count in write IO
      f2fs: support regular file buffered writes on large folios
      f2fs: support atomic file large folios buffered write
      f2fs: support large folio writeback
      f2fs: account large folio dirty data at block granularity
      f2fs: prepare mmap write faults for large folios
      f2fs: make GC migration large-folio aware
      f2fs: optimize small block size large folio read
      f2fs: support partial uptodate large folio read
      f2fs: handle partial truncate of large folio dirty subpages
      f2fs: fix zeroing paths for large folios
      f2fs: handle block cloning within the same large folio
      f2fs: allow large folio support to writeable files
      f2fs: make compressed files compatible with large folio

Nikolai Dokutovich (1):
      f2fs: reference F2FS_IOC_SHUTDOWN in the going-down flags comment

Pengpeng Hou (1):
      f2fs: sysfs: use IS_ENABLED(CONFIG_UNICODE) for linear_lookup

Sasha Levin (1):
      f2fs: do not sleep under segmap_lock in get_new_segment()

Seongjae Jeong (3):
      f2fs: skip further SIT updates for already invalidated blocks
      f2fs: fix to use atomic write for strict fsync on the inode update path
      f2fs: detach remaining IPU bio on error in f2fs_inplace_write_data()

Seungbum Ju (1):
      f2fs: wait for node writeback on the first fsync after a checkpoint

Wentao Liang (1):
      f2fs: log the inline-data inode before dropping its reference

Yangyang Zang (1):
      f2fs: fix unsigned underflow in has_enough_free_blks()

Zhan Xusheng (6):
      f2fs: fix use-after-free of quota file names on failed remount
      f2fs: free the quota file name that remount drops
      f2fs: don't BUG_ON a missing orphan inode at mount
      f2fs: don't BUG_ON an inconsistent node ino in roll-forward recovery
      f2fs: fold casefolded names of F2FS_NAME_LEN bytes or more
      f2fs: don't WARN on a dentry of a missing inode in roll-forward recovery

Zhiguo Niu (3):
      f2fs: remove unused codes left by cache conversion
      f2fs: simplify f2fs_invalidate_folio()
      f2fs: fix LFS remount failure with ipu_policy=NOCACHE

 .mailmap                                |    2 +
 Documentation/ABI/testing/sysfs-fs-f2fs |   23 +-
 Documentation/filesystems/f2fs.rst      |   43 +-
 fs/f2fs/cache.c                         |   57 +-
 fs/f2fs/cache.h                         |    4 +-
 fs/f2fs/checkpoint.c                    |  105 +-
 fs/f2fs/compress.c                      |  589 +++++--
 fs/f2fs/data.c                          | 2600 ++++++++++++++++++++++++++-----
 fs/f2fs/debug.c                         |   30 +
 fs/f2fs/dir.c                           |  134 +-
 fs/f2fs/f2fs.h                          |  420 +++--
 fs/f2fs/file.c                          | 1086 +++++++++----
 fs/f2fs/gc.c                            |  220 ++-
 fs/f2fs/inline.c                        |   26 +-
 fs/f2fs/inode.c                         |   38 +-
 fs/f2fs/iostat.h                        |   11 -
 fs/f2fs/namei.c                         |    9 +-
 fs/f2fs/node.c                          |   28 +-
 fs/f2fs/recovery.c                      |   13 +-
 fs/f2fs/segment.c                       |   54 +-
 fs/f2fs/segment.h                       |   35 +-
 fs/f2fs/super.c                         |  241 ++-
 fs/f2fs/sysfs.c                         |   10 +-
 fs/f2fs/verity.c                        |    5 -
 include/linux/f2fs_fs.h                 |    2 +-
 include/uapi/linux/f2fs.h               |    2 +-
 26 files changed, 4497 insertions(+), 1290 deletions(-)


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
