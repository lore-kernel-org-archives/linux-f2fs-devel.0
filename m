Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6059A606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mgnfLbwL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DHhDnucH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=T87Y87V0;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VELJtWr3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NiaYWilto3fQOgjJ1mRKqm1HSFtEX8vdjqAKddjLAKw=; b=mgnfLbwLKYMrJ1
	w09kMQbSn6momOlK4fLpAVfLnAug8847SHvHeoKnRKrBlko6x+M0jvAJ2RbSQ7i78vqZACL6lKa6V
	xlCYZCkNIlRniOA2wFPQ4J+if40zyBA0IC6vOrArB8+Ko+1WDSa1gWJ9BbIK0uXHylUc0U3Imfdy7
	Xr0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbYKY-000000003x5-0LMn;
	Thu, 10 Dec 2026 07:12:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbYKW-000000003wu-494l
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:12:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EuYf/jnm2B7/DaQF42joHxlNZ55sy1mpGoQ2Yine3CY=; b=DHhDnucHPC5xDWvWwAgiMBSukK
 9dJmJWx+I2EuKlKDOM6i6JtUsNtf70pGoEhfOAbTNsQbuWu4JvAv6n3WEAkB1VXVR5VfMfrA7f8+L
 r+55xjpZi1ya3koFxMEJ6tlNC0xx9RYX3olL/5isPdgj0zLW2T3FzXtY1S/oXYCGbk6c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EuYf/jnm2B7/DaQF42joHxlNZ55sy1mpGoQ2Yine3CY=; b=T87Y87V09scfgO4UQObhoQoKIT
 fll9FT4oVB9U/uLdsV+R6yu+FkLX27FMjzL9LhVMOcX3Ezue5t5ln+IbolYtM+TnQnHHRJOlLTj4j
 phKat6mD0GjvefE7xFkdqAx5Ochjswmv2L5A4gWga04KrWjkCsYXLVQvyDQPzuRwAGmY=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbYKU-000000002WH-10tv
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:12:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9D1606117A;
 Thu, 10 Dec 2026 07:12:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2915D1F0092B;
 Thu, 10 Dec 2026 07:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796886752;
 bh=EuYf/jnm2B7/DaQF42joHxlNZ55sy1mpGoQ2Yine3CY=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=VELJtWr3muerKaAfrKGllwrYa9cQPxjNDLL2mRDKIry0cIeH0XF7oO0eNEzENYxRV
 QHiKoMGrQ9q9E7J/3NH2/pQdW0QqACHXEzDqWOwgtx0TZZlEUNbD02nuOGGltrhbfO
 sTWz37OCc5ggc+m43NkFP2hj9jmBlwE6YxB2rnyLPvd+llKkmdvX4Lay7DJTiFMLHB
 1sNrP6C2fA9WgbANBZCtFwf4/KiarhLLtAKOAkZyIn0WfdGyAZfbcU/JMlRrK9zrKO
 is53p0OBu+b/zICv0d2sLLZ3ARH7/DfOB2c6JNRyOH5nq7PFGEdeNLJYlOFKAXITWg
 +b0x6mAhzwpCw==
Message-ID: <30c84826-253b-410d-b9bc-371da7eb6c4f@kernel.org>
Date: Thu, 10 Dec 2026 15:12:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: bo cao <treebacker@foxmail.com>, linux-f2fs-devel@lists.sourceforge.net
References: <tencent_13F84AEDEBCC170BE121ADA2D44EA69CEA07@qq.com>
Content-Language: en-US
In-Reply-To: <tencent_13F84AEDEBCC170BE121ADA2D44EA69CEA07@qq.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbYKU-000000002WH-10tv
Subject: Re: [f2fs-dev] [PATCH] f2fs: disallow size-changing truncation on
 atomic files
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
Cc: daeho43@google.com, jaegeuk@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/30/26 15:30, bo cao wrote:
> ftruncate() (and open() with O_TRUNC) does not go through ->write_begin,
> so it bypasses the COW inode and modifies the original inode directly:
> it updates i_size and releases the original inode's blocks in
> [new_size, old_size) while the file is in atomic write mode.
> 
> 06dfe4a7eb69 ("f2fs: disallow mmap write and data-modifying fallocate on
> atomic files") rejected mmap stores and data-modifying fallocate for
> exactly this reason, but the truncation path slipped through: the
> ATTR_SIZE branch of f2fs_setattr() has no f2fs_is_atomic_file() check
> (compression, device aliasing and pinned files are all checked there,
> but not atomic).
> 
> Consequences observed with a reproducer (Ubuntu 7.3.0-9-generic, arm64):
> fill [0, 1MB) with a non-zero per-page pattern (page pg filled with
> the byte (pg | 0x50), so page 24 reads 0x58), fsync, and verify the
> baseline: 946176 non-zero bytes in [100KB, 1MB).  Then
> F2FS_IOC_START_ATOMIC_WRITE, rewrite [100KB, 1MB) with the byte 0xB1
> (goes to the COW inode), then ftruncate(fd, 100KB).  The
> ftruncate succeeds (it is not rejected) and:
> 
> - On F2FS_IOC_ABORT_ATOMIC_WRITE, f2fs_abort_atomic_write() restores
>   i_size to fi->original_i_size (1MB) while the blocks in
>   [100KB, 1MB) have already been released.  Note that
>   f2fs_i_size_write() skips f2fs_mark_inode_dirty_sync() and
>   FI_AUTO_RECOVER for atomic files, further persisting the damage.
> 
> - On F2FS_IOC_COMMIT_ATOMIC_WRITE, __f2fs_commit_atomic_write()
>   computes the commit length from the truncated i_size_read(inode)
>   (25 pages) and silently drops the 231 dirty COW pages beyond it,
>   breaking the all-or-nothing atomicity.
> 
> Reproducer output:
> 
>   abort:   i_size=1048576, nonzero bytes in [100KB,1MB): 946176 -> 0,
>            fiemap@100KB: no extent
>   commit:  i_size=102400, range [100KB,1MB) past EOF, 231 dirty COW
>            pages silently dropped, first 25 pages of original data intact
> 
> After the abort, the final state of the file can be verified directly
> with stat and hexdump:
> 
>   $ stat /tmp/a12-mnt/f
>     File: /tmp/a12-mnt/f
>     Size: 1048576         Blocks: 200        IO Block: 4096   regular file
>   Device: 7,0     Inode: 4           Links: 1
> 
>   $ hexdump -s 0x18ff0 -n 0x30 /tmp/a12-mnt/f
>   0018ff0 5858 5858 5858 5858 5858 5858 5858 5858
>   0019000 0000 0000 0000 0000 0000 0000 0000 0000
>   *
> 
> stat: the inode claims Size=1048576 (1MB) but holds only
> Blocks=200 * 512B = 100KB of physical blocks.  hexdump: 0x18ff0 is the
> tail of page 24, the last live page (its pattern byte is 0x58 =
> pg24|0x50); from 0x19000 (= 100KB exactly) the file reads as zeros.
> The boundary falls exactly at 100KB -- 924KB of data silently gone,
> with no extent behind it.
> 
> Note that the file is not sparse: the [100KB, 1MB) range was filled
> with non-zero patterns, fsync'ed, and read back (946176 non-zero
> bytes) before the atomic write started.  The zeros after the abort
> are lost data, not holes -- unlike a sparse file, where the extent
> table legitimately records never-written ranges as holes.
> 
> The committed file shows the mirror-image damage: every step succeeds
> (the 231 pwrites, the ftruncate, the commit ioctl), yet the file ends
> up identical to one that was never written to beyond 100KB:
> 
>   $ stat /tmp/a12-mnt/f2
>     File: /tmp/a12-mnt/f2
>     Size: 102400          Blocks: 200        IO Block: 4096   regular file
>   Device: 7,0     Inode: 6           Links: 1
> 
>   $ hexdump -s 0x19000 -n 0x100 /tmp/a12-mnt/f2
>   0019000
>   (no output -- 0x19000 is exactly EOF; the range does not exist)
> 
> Found by extracting the invariant of 06dfe4a7eb69 and diffing all 24
> f2fs_is_atomic_file() call sites (none in the setattr/truncate path)
> against operations that modify the original inode while bypassing
> ->write_begin; ftruncate() is the only uncovered entry point.  The
> analysis was assisted by an LLM and confirmed at runtime by the
> reproducer above.
> 
> Reject size-changing truncation on atomic files, mirroring the
> fallocate check added by 06dfe4a7eb69.  Return -EOPNOTSUPP like
> fallocate does.  f2fs_setattr() covers ftruncate(), truncate() and
> open(O_TRUNC) alike.

Hi Bo Cao,

Thanks for the patch.

I think we'd better to keep expand truncation for SQLite to avoid break
the existing logic like below patch did:

https://lore.kernel.org/linux-f2fs-devel/20261201110842.1825797-12-chao@kernel.org

For "post EOF" bug, I have a separated patch to resolve it.

https://lore.kernel.org/linux-f2fs-devel/20261207111801.3397360-8-chao@kernel.org

How do you think?

Thanks,

> 
> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-f2fs-devel/20261010024133.2444761-1-daeho43@gmail.com/
> Signed-off-by: bo cao <treebacker@foxmail.com>
> ---
>  fs/f2fs/file.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index e2c0f5083313..5ed1f3176f70 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -1165,6 +1165,9 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
>  			F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
>  			return -EINVAL;
>  
> +		if (f2fs_is_atomic_file(inode))
> +			return -EOPNOTSUPP;
> +
>  		if (f2fs_is_pinned_file(inode)) {
>  			/*
>  			 * It may break section-aligned fallocate recovery



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
