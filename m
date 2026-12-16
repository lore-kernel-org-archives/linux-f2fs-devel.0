Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343E8606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IaoxuIvT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iatn7UH6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LhyilBGH;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EN3SWw6f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fhXC6zsJYkIQPggKiG6angSOvngfJ7EA1NBXss99nqc=; b=IaoxuIvTGCvY1E
	tBChia5TVrBZbly2R64YBKclUSNXyf3Rs+OJm02WugHNbopkpQHThjcIVsCRJFwnssKish87incCf
	VCaqMwD+xp1clYAh9mhM4ZA+Uf46D1R0Envf+09E6sywZKoQzfBJ8B/oiEIT/xGMZcYMj8LaV1Pg5
	p7c=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdmYh-000000007S6-3uKP;
	Wed, 16 Dec 2026 10:48:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdmYg-000000007Rz-0Kie
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 10:48:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Cs8AdV3BqL4sVHWMyHvnlV7D6MC6EKrvFXFMQIJtOPk=; b=iatn7UH6ux6Ha/AmnqZaK06I3D
 reBdqSEd4KUaqPMmnaWg3LNyItk4aSh4S57TZifjD8snPjx4ZzS7TjsVrvNTcH3hmZAaJSnBitKsA
 GCQ98r1Qo2llLWvyxjRVlxcwAIxsft/ikw6bZECELfa0d1OSEEDUo1sZI4ali5Y6amE0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Cs8AdV3BqL4sVHWMyHvnlV7D6MC6EKrvFXFMQIJtOPk=; b=LhyilBGHdpKeOB4ChvDsyNsiAo
 ndcn/gwzGdCLUcJe1TnvasUjdEnQ39eqV4JJ+VITy3IF+ZxYVgU6kbtJAO8yf7IncywsiDFz0CwHy
 H4EvF1qmEmFh0Kp4mEiSWcX6B0hfiblQpj6rARInd6gfIMAJRbx6MzY6e5RZSqEnR998=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdmYd-000000002sU-19rO
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 10:48:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E490C44424
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 10:48:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D1571F01565;
 Wed, 16 Dec 2026 10:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797418101;
 bh=Cs8AdV3BqL4sVHWMyHvnlV7D6MC6EKrvFXFMQIJtOPk=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=EN3SWw6fIfi22hnz/Ibr1QqTrzjnlvdHF2F72FQ3rWkc4lkKujNTP17+QYWdxJ/mV
 xlAL8GJ7Ha7smMaRUQ3+IqiOA67LP/wziK/oVeDeuatWs4ZAycheqyZeikgRpX4c5u
 iq7IQ4ks9hV8FX2gOOmipBJzGvAEr2viUS28WE5A2K1kiNWPo3hZk8FGE4sU4ipZ4S
 i7WxAzbelPROnOQM2CiC0pDx2wVo+QidZHvorcZ3+F6a3s7H3Mgx59JALS5iYcZK/U
 nO17EZEsbRt/s/ADFqUM1Q4IA+E53SDEiwnQ5h8r8JcINTgZqhx34LuJq7pW9NTRye
 wH+FErkq9MBSw==
Message-ID: <9b14fedb-5ab5-49b8-ace6-74502fbb4319@kernel.org>
Date: Wed, 16 Dec 2026 18:48:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
 <20261215041936.1504826-2-jaegeuk@kernel.org>
Content-Language: en-US
In-Reply-To: <20261215041936.1504826-2-jaegeuk@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdmYd-000000002sU-19rO
Subject: Re: [f2fs-dev] [PATCH 2/2] f2fs: flush dirty nodes on FG_GC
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 12:19, Jaegeuk Kim via Linux-f2fs-devel wrote:
> On small F2FS volumes under heavy small-file creation (such as xfstests
> generic/204 on 16KB-page / 4KB-block configs with compression or
> encryption where small files are not inline), f2fs_write_checkpoint()
> can hit f2fs_bug_on(sbi, !pinning) in get_new_segment() during umount
> or sync:
> 
> 1. Creating ~8,145 non-inline files fills user_block_count with ~8,146
>    inodes and ~8,144 delayed-allocated data blocks.
> 2. An initial checkpoint flushes all ~8,146 inodes into checkpointed
>    CURSEG_WARM_NODE segments while leaving the data blocks dirty
>    (dirty_segments == 0, prefree_segments == 0).
> 3. Subsequent data writeback (e.g. sync_inodes_sb() during umount or
>    sync) consumes physical data sections while re-dirtying all ~8,144
>    inodes in the node cache.
> 4. Once free_sections(sbi) drops below reserved_sections(sbi) +
>    __get_secs_required(sbi), f2fs_balance_fs() invokes FG_GC. Because
>    prefree_segments(sbi) is 0 (entry checkpoint skipped since commit
>    8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")) and
>    dirty_segments(sbi) is 0 (old checkpointed node segments still appear
>    100% valid until the re-dirtied nodes are flushed), __get_victim()
>    returns -ENODATA and f2fs_gc() exits without reclaiming anything.
> 5. Data writeback keeps draining free sections until
>    f2fs_write_checkpoint() tries to flush all ~8,144 dirty nodes
>    (~16 sections) with fewer free sections remaining, hitting
>    f2fs_bug_on(sbi, !pinning).
> 
> When FG_GC gets -ENODATA from __get_victim() with insufficient free
> sections, enough free sections to safely absorb one section of node
> writes across node logs (> NR_CURSEG_NODE_TYPE), and at least one
> section of dirty nodes cached, flush one section of dirty nodes via
> f2fs_writeback_node_caches() (at most once per f2fs_gc() call). If
> flushing invalidates old node blocks and produces prefree or dirty
> segments, loop back to gc_more so existing FG_GC logic can reclaim them
> via checkpoint or GC.
> 
> Also pass io_type == FS_CP_NODE_IO (instead of !do_balance) as
> checkpoint_context to f2fs_get_node_info() in __write_node_cache(), so
> non-checkpoint callers with do_balance == false do not take
> curseg->journal_rwsem while holding nat_tree_lock concurrently with a
> checkpoint.
> 
> Root-cause analysis, patch drafting, and testing were assisted by an AI
> coding assistant (Jetski). Verified with W=1 compilation and an arm64
> 16KB-page / 4KB-block QEMU reproducer matching xfstests generic/204
> across 10 mount configurations plus sync-without-umount and
> scattered-overwrite stress runs (16/16 passing with clean fsck.f2fs).
> The full xfstests suite on GCE was not run directly.
> 
> Fixes: 8fd5a37efa0b ("f2fs: avoid frequent checkpoint during f2fs_gc")
> Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
> ---
>  fs/f2fs/gc.c   | 31 +++++++++++++++++++++++++++++++
>  fs/f2fs/node.c |  2 +-
>  2 files changed, 32 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
> index d2d62a18856f..b18836661596 100644
> --- a/fs/f2fs/gc.c
> +++ b/fs/f2fs/gc.c
> @@ -2066,6 +2066,7 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
>  	};
>  	unsigned int skipped_round = 0, round = 0;
>  	unsigned int upper_secs;
> +	bool node_flushed = false;
>  
>  	trace_f2fs_gc_begin(sbi->sb, gc_type, gc_control->no_bg_gc,
>  				gc_control->nr_free_secs,
> @@ -2121,6 +2122,36 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
>  	}
>  	ret = __get_victim(sbi, &segno, gc_type, gc_control->one_time);
>  	if (ret) {
> +		/*
> +		 * Re-dirtied nodes in the node cache can keep old checkpointed
> +		 * node segments 100% valid, causing FG_GC to see -ENODATA with
> +		 * no dirty or prefree segments to reclaim:
> +		 * - ret == -ENODATA && gc_type == FG_GC: only when FG_GC finds
> +		 *   no victim segment.
> +		 * - !node_flushed: flush at most once per f2fs_gc() call to
> +		 *   prevent looping when remaining dirty segments are pinned
> +		 *   or concurrent writers keep dirtying nodes.
> +		 * - has_not_enough_free_secs(): only intervene when free
> +		 *   sections are actually below the required threshold.
> +		 * - free_sections() > NR_CURSEG_NODE_TYPE: ensure writing one
> +		 *   section of nodes across up to 3 node logs cannot exhaust
> +		 *   free sections in get_new_segment().
> +		 * - F2FS_DIRTY_NODES >= CAP_BLKS_PER_SEC(): batch at least one
> +		 *   full section so repeated FG_GC calls do not issue tiny 4KB
> +		 *   sync node writes on every file operation.
> +		 */
> +		if (ret == -ENODATA && gc_type == FG_GC && !node_flushed &&
> +		    has_not_enough_free_secs(sbi, 0, 0) &&
> +		    free_sections(sbi) > NR_CURSEG_NODE_TYPE &&
> +		    get_nr_caches(sbi, F2FS_DIRTY_NODES) >=
> +		    CAP_BLKS_PER_SEC(sbi)) {
> +			f2fs_writeback_node_caches(sbi, CAP_BLKS_PER_SEC(sbi),
> +						   true, false, FS_GC_NODE_IO,
> +						   NULL);
> +			node_flushed = true;
> +			if (prefree_segments(sbi) || dirty_segments(sbi))
> +				goto gc_more;
> +		}

How do you think of just calling write_checkpoint directly for such case? I think
it will be clear than 1. writing out one section dirty node -> 2. prefree section > 0
-> goto gc_more -> f2fs_write_checkpoint().

Thanks,

>  		/* allow to search victim from sections has pinned data */
>  		if (ret == -ENODATA && gc_type == FG_GC &&
>  				f2fs_pinned_section_exists(DIRTY_I(sbi))) {
> diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
> index 3ddf5d7adffe..f843a41b18ec 100644
> --- a/fs/f2fs/node.c
> +++ b/fs/f2fs/node.c
> @@ -1821,7 +1821,7 @@ static bool __write_node_cache(struct f2fs_cached_block *entry,
>  		goto redirty_out;
>  	}
>  
> -	if (f2fs_get_node_info(sbi, nid, &ni, !do_balance))
> +	if (f2fs_get_node_info(sbi, nid, &ni, io_type == FS_CP_NODE_IO))
>  		goto redirty_out;
>  
>  	f2fs_down_read_trace(&sbi->node_write, &lc);



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
