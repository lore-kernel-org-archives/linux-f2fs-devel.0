Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4461A606A336
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gac4IOxX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gkKQ9YJg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VeQrogjp;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJnjruwY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4kzbFRey+BQlvfBdZR1VsK+9OHcnf2FVO3i4JwzkmcU=; b=gac4IOxXXoVjQLZ+QIZz5w9MqP
	jnGowfUdjlJbcLEZxWQY/GhtrdKNE6e1lrrJa8AXTsjmiyXe6XeGPukAjNAK5dgRscdK35ahZZBuO
	GNg9DqGx+ddDsaGzk2VTMjUQtwOB90NmERD993qE3ba+/Abr4N3kQ7AohcMZEx+e75SY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbuvZ-000000008Kp-2Hil;
	Fri, 11 Dec 2026 07:20:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xbuvT-000000008Ka-2iFM
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=eYqZVgGJ0/MXvHqM25hLWb7ncjSOzmydW212Gqxd3Dg=; b=g
 kKQ9YJg09ZBa9mgO9Z/GeEkdcfac3NuaVaJouDgVrtOwy/3L1kOzn6VnDWbIHcabAUtdmYefgfOyF
 ZHXdaY23Tz0usSK5krjYovYTKMLLVWN6uo5Xu4EEPfirahqnvSdIGdbH8in58qur4ehNOfamc0QcD
 JKpIXQAdVZgVTAN0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eYqZVgGJ0/MXvHqM25hLWb7ncjSOzmydW212Gqxd3Dg=; b=VeQrogjpio0eHQ+3E7ppng2yeU
 365rHLAxEpbiIgK9cUSO3187Jo63Y0fKBzFhR7PtNXQY15SqaQw19WGy/IsNm9/SZ3NxD9lYU8v8Y
 pupKbKNS/+eJniJx8HCd2Sn8ZvfuXMlmkQWv/9cBRxNBOaqErBuLhXJSQyoB63T39ZS8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuvQ-000000003Vf-0vMj
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 07:20:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8FAA660D2F
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:20:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F471F00A04
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973610;
 bh=eYqZVgGJ0/MXvHqM25hLWb7ncjSOzmydW212Gqxd3Dg=;
 h=Subject:From:Date:To;
 b=TJnjruwYRVhErDS7IImj//UF6oEIqkgE1AgzXU+0OfIfiyd8Xtc4U/Z37rHmhpaak
 6VGJ0nHbNM4mwjS7SFtj36gr6/vwBwsVuw8DWjj48rhyaxbeaWd+7femsRGsDECcB7
 Eq8iglo2GME/FSj84hSonkicOc3Xq5U2NcE6iofvf/wsa2sRIxvGsLMSBJoR5H4+KE
 r20lPu9oe6SZAvnDCVs0Z7ZDK3Y+d77EewffMnRYD3tUgMkgZ74TRrdd1CXeY2tnsq
 GwUU4KLFPFC22PwwT7tvosxfdCjZt7CowFA+vDrAc6UkzlxHRrTnxgNlio7D3v1zF/
 CEI4hkydooaeg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1F23B380044D for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:20:10 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179697360864.4142832.17352740269870271142.git-patchwork-summary@kernel.org>
Date: Fri, 11 Dec 2026 07:20:08 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbuvQ-000000003Vf-0vMj
Subject: [f2fs-dev] Patchwork summary for: f2fs
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: patchwork-bot+f2fs--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: patchwork-bot+f2fs@kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

The following patches were marked "accepted", because they were applied to
jaegeuk/f2fs.git (dev):

Series: [f2fs-dev,v2,1/2] f2fs: doc: add document for num_compress_pages module parameter
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1237980/
  Lore link: https://lore.kernel.org/r/20261210083130.3147508-1-chao@kernel.org
    Patches: [f2fs-dev,v2,1/2] f2fs: doc: add document for num_compress_pages module parameter
             [f2fs-dev,v2,2/2] f2fs: make num_compress_pages independent of PAGE_SIZE

Patch: [f2fs-dev] f2fs: reference F2FS_IOC_SHUTDOWN in the going-down flags comment
  Submitter: Nikolai Dokutovich <ndokutovich@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1225457/
  Lore link: https://lore.kernel.org/r/20261129014106.57296-1-ndokutovich@gmail.com

Series: [f2fs-dev,1/5] f2fs: fix to zero post-EOF data on disk in zero_range
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1234246/
  Lore link: https://lore.kernel.org/r/20261207111801.3397360-6-chao@kernel.org
    Patches: [f2fs-dev,1/5] f2fs: fix to zero post-EOF data on disk in zero_range
             [f2fs-dev,2/5] f2fs: fix to zero post-EOF data on disk in move_range
             [f2fs-dev,3/5] f2fs: fix to avoid zeroing post-EOF data of atomic file via original inode
             [f2fs-dev,4/5] f2fs: fix to avoid blocking in f2fs_write_checks() for no-wait IO
             [f2fs-dev,5/5] f2fs: support no-wait in timestamp update and suid/sgid removal on write

Series: f2fs: require write permission for ioctls that change per-file state
  Submitter: Hungyu Lin <dennylin0707@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1235089/
  Lore link: https://lore.kernel.org/r/20261207235233.26615-1-dennylin0707@gmail.com
    Patches: [f2fs-dev,v3,1/3] f2fs: require write permission for F2FS_IOC_SET_PIN_FILE
             [f2fs-dev,v3,2/3] f2fs: require write permission for F2FS_IOC_RELEASE_COMPRESS_BLOCKS
             [f2fs-dev,v3,3/3] f2fs: require write permission for F2FS_IOC_RESERVE_COMPRESS_BLOCKS

Series: [f2fs-dev,v2,1/6] f2fs: fix to clear SBI_IS_CLOSE in __f2fs_remount()
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1235424/
  Lore link: https://lore.kernel.org/r/20261208085814.1779213-7-chao@kernel.org
    Patches: [f2fs-dev,v2,1/6] f2fs: fix to clear SBI_IS_CLOSE in __f2fs_remount()
             [f2fs-dev,v2,2/6] f2fs: quota: fix to recheck quota flush after taking node_change in checkpoint
             [f2fs-dev,v2,3/6] f2fs: cache: fix to submit cached DATA bio when waiting writeback of meta cache
             [f2fs-dev,v2,4/6] f2fs: atomic: fix to avoid preallocating blocks in original inode for atomic file
             [f2fs-dev,v2,5/6] f2fs: atomic: fix to keep committed data of atomic file in f2fs_write_failed()
             [f2fs-dev,v2,6/6] f2fs: atomic: fix to disallow shrinking atomic file via truncate

Patch: [f2fs-dev] f2fs: reject a user area smaller than one segment
  Submitter: Kyuwon Cho <kyuwon.cho@skku.edu>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1230874/
  Lore link: https://lore.kernel.org/r/179621422451.2666571.12437649974941883500@skku.edu

Patch: [f2fs-dev] f2fs: reject immutable and append-only files in atomic replace
  Submitter: Hungyu Lin <dennylin0707@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1217078/
  Lore link: https://lore.kernel.org/r/20261120083857.40170-1-dennylin0707@gmail.com

Patch: [f2fs-dev,v3] f2fs: add checkpoint step timing statistics to debugfs
  Submitter: huang zheng <huangzheng9869@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1213491/
  Lore link: https://lore.kernel.org/r/20261117070016.3457670-1-huangzheng9869@gmail.com

Patch: [f2fs-dev] f2fs: fix unsigned underflow in has_enough_free_blks()
  Submitter: Yangyang Zang <zangyangyang66@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1191038/
  Lore link: https://lore.kernel.org/r/20261022061352.2590882-1-zangyangyang1@xiaomi.com

Patch: [f2fs-dev] f2fs: sysfs: use IS_ENABLED(CONFIG_UNICODE) for linear_lookup
  Submitter: Pengpeng Hou <hppiscas@163.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1231318/
  Lore link: https://lore.kernel.org/r/179635048007.74470.5060779512776858670@163.com

Patch: [f2fs-dev] f2fs: reject immutable and append-only files in secure trim
  Submitter: Hungyu Lin <dennylin0707@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1216160/
  Lore link: https://lore.kernel.org/r/20261119130814.79404-1-dennylin0707@gmail.com

Patch: [f2fs-dev,v2] f2fs: fix to keep m_last_pblk across direct write mappings
  Submitter: Keoseong Park <keosung.park@samsung.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1238155/
  Lore link: https://lore.kernel.org/r/20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8

Patch: [f2fs-dev] f2fs: make num_compress_pages independent of PAGE_SIZE
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1237776/
  Lore link: https://lore.kernel.org/r/20261210033741.2932904-1-chao@kernel.org

Patch: [f2fs-dev] f2fs: avoid false corruption report for stale file handles
  Submitter: Jiahao Luo <luojiahao.fs@bytedance.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1192656/
  Lore link: https://lore.kernel.org/r/20261024114316.1604043-1-luojiahao.fs@bytedance.com

Patch: [f2fs-dev] f2fs: let f2fs_write_cache_pages() flush a partially written folio
  Submitter: Daeho Jeong <daeho43@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1216661/
  Lore link: https://lore.kernel.org/r/20261119204229.3895622-1-daeho43@gmail.com

Patch: [f2fs-dev] f2fs: reject immutable and append-only files in move range
  Submitter: Hungyu Lin <dennylin0707@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1214126/
  Lore link: https://lore.kernel.org/r/20261117173757.15066-1-dennylin0707@gmail.com

Patch: [f2fs-dev] f2fs: fix to use atomic write for strict fsync on the inode update path
  Submitter: Seongjae Jeong <jsjlee1020@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1211763/
  Lore link: https://lore.kernel.org/r/20261115093413.118399-1-jsjlee1020@gmail.com

Patch: [f2fs-dev] f2fs: let memory-failure remove poisoned page-cache folios
  Submitter: Kurt Lin <lylin1023@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1228426/
  Lore link: https://lore.kernel.org/r/20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com

Patch: [f2fs-dev] f2fs: don't read inode->i_ino after iput() in gc_data_segment()
  Submitter: Suyuan Wang <shyckless@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1214988/
  Lore link: https://lore.kernel.org/r/20261118-f2fs-gc-v1-1-297612253f6c@gmail.com

Patch: [f2fs-dev] f2fs: fix use after iput() of inode in gc_data_segment()
  Submitter: Thomas Fourier <fourier.thomas@gmail.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1221944/
  Lore link: https://lore.kernel.org/r/20261125103502.30568-2-fourier.thomas@gmail.com

Patch: [f2fs-dev] f2fs: log the inline-data inode before dropping its reference
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1233964/
  Lore link: https://lore.kernel.org/r/20261207071104.3790955-2-chao@kernel.org

Patch: [f2fs-dev] f2fs: drop obsolete f2fs_compress_aops
  Submitter: Chao Yu <chao@kernel.org>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1237742/
  Lore link: https://lore.kernel.org/r/20261210025711.2901842-1-chao@kernel.org

Patch: [f2fs-dev,v3] f2fs: migrate all curseg types when reserving device alias
  Submitter: Kyuwon Cho <kyuwon.cho@skku.edu>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1232382/
  Lore link: https://lore.kernel.org/r/179641229992.1685598.5751326774683414900@skku.edu


Total patches: 35

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
