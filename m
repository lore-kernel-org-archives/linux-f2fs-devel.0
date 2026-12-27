Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2CB606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 27 Dec 2026 10:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YbFxKENO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UF9ZYrck;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CQVmFlpQ;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TLv3v2VT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=bkp6OhezROnLsLEiOiyArvhaDr0W3dNCX0d7yG1L4YU=; b=YbFxKENOEyMA2x+3KmHHr4ffzR
	klbyiGkCcKQJBb+Nyj9DbQf9SiTpUdmnwlFaAAmVcbeMnjgwLKKgznGuYKn33SvON3Kh/jhUkLMlD
	k7GEkzGI8tXlqWIXRaI9d5Gfmc7YsGbpYu7DcZZsoCKXmf0OaTKcH3zOabNJbFx9Ofc0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhlI0-000000003vv-0AbZ;
	Sun, 27 Dec 2026 10:15:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <nzzhao.sigma@gmail.com>) id 1xhlHy-000000003vh-1TFW
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 10:15:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Gyki0oaCX0OQ++Hkt1FzYfZjfS+KlYz/cvHLMrBrzyo=; b=UF9ZYrckmGxL/pB8onSLO0Gm10
 DjJXmZLUa5tukjXhEzddY5JuGG+t+nJ3uBpA3bnYiKUVj91xztptAMdY8pBPpBW4TFXA6Vmok1RBe
 7gB17/r0PhrIzPo8WGVxcqByp0czZaREoC3NkMZVVJPCQeloUxGQvV/ouo1LbJh4gmx0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Gyki0oaCX0OQ++Hkt1FzYfZjfS+KlYz/cvHLMrBrzyo=; b=CQVmFlpQXJ83AM3QBrNjtxkpCW
 aSCh7c5rN5/b8sEdggtQ5SrU1cAQHgg4VZfUTZx7fEnAmR2/5hRUmf0W0XvC8w/76OCu0d7JdHkby
 YT4N5uJOtDmpHkhmRuGOYUXZ8rrQzEwnP51r5dc/eJfYzZj3OnF+vJF8P9YCeOaopa2g=;
Received: from mail-pj2-f2.google.com ([74.125.227.130])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhlHx-000000007im-3Y4S
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 10:15:42 +0000
Received: by mail-pj2-f2.google.com with SMTP id
 d9443c01a7336-2f547eb30e1so17439255ad.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 02:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798366536; x=1798971336; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gyki0oaCX0OQ++Hkt1FzYfZjfS+KlYz/cvHLMrBrzyo=;
 b=TLv3v2VTV9DiBbbN8wurBobI66rxO60XAm+Oef9mjxiwEhfC2FfrFVus8ODgvJ04sL
 J7qYec7BRpseVUtZ81cooC3WB6EFYZweXJLFOeqL5JfmUz9uah0Si8/6oxBuCds9ySWd
 n1bnb+3qLx8rXUIISEhXA5YXsFGOxmFl9ukfIhFo1LjQBlC2dD5Ktgrm+xbnmGpdqeiR
 6BO21oISbur3d375PdaESwuKUoLawblElAySGxfZPkYklUSlo5xIhH6EeBODbmQeCbfN
 Ccooj6UL2xyxclcMhJiTmVywmI5F2Ask3CkOwB8f3CYvBMH0ew07UdGJvoSc9TN2bu4u
 pgWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798366536; x=1798971336;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gyki0oaCX0OQ++Hkt1FzYfZjfS+KlYz/cvHLMrBrzyo=;
 b=kHVzp+h7TPZOnIqz9aDJJ9CZaiOUMj4b9H0jVvZYb064oVoEJ3c539qrwmRs7CpEVD
 k1Dj5MmFdLC8C1pd9kvZrJ9hX6CD7gq21X7lQ+nsuO1fgdxTpY1zeJc4w8X7CQesKgIa
 eVEEAahODdemK0nx88AfZ8kyaPjNJrWsPpMqNvE8smDfm2yjhS6cLMQflGqShVIYQ+gh
 qK6e0K5SxPPob72/picByiO5WpgPoo6/PmTl29APb0rquXQx/j5+wnJcQ3DF9Imz2ZFJ
 CCCXM0T78tuS+Pwhp0jH7n0calvlnJZneNiQrszjc2fhDvZt17I9JL01MJ8WU0Awsx0l
 IZLw==
X-Gm-Message-State: AB4q+uEMVO8LWzTuRyOQvHazEZjmXvbSjlmblivIja1ctZ949aIm5Ws6
 NFPOnS+YM3a/G16turQAFdsTMgEEUnuaPJ1mgSCWbRhx6tH8t4k9M+kst5KANZlI/Ro=
X-Gm-Gg: AZFdTZfGIUyfL8L5yVzZIpKtnlESQJQMFhNEiFn7IoNvXaAwsxKtrJB4TSACFAXVH66
 /RdiXtTBN6DlLOLg0cYhf7r/ruRrHjx5DiBKAFIJxemw1D5nDG4zmi2ZvixCbBqTMxCU9rATuu4
 tw5drqQIg873/xEmVefA/vIiwSqFsndusrhNV7JVYrk2J6r2G0eHUMt5m/JMHN6ZNWuJLswUIPf
 Wx0joG6UMWifmIWEsxZvQxlflENtLKt1qahjrYn0w7EUTHizVPFSJasiuAUKyb6Jvb7ScbuB2FZ
 sEwlckpp3jqrqxbvGggVyzB3yceIVuBvK+TJg0CtclAA3rfOhSo1JmDO1hM28IsX0otpy7Nrk/T
 cbs//kcJaURD37nosbYyrU2DFHlS/3wG0aAcqLVn+PYVLiSFVvFR035jRc2WVWttmAMvcclzcAE
 oWbDLyZ3tNfUv1rSqyUlw1sQGwBM/G6TtYvao+B/CRiqvoqZkryjrA/0iBjCBAG7LE9VjzaM1tU
 y2tOK3AWeUpcu5NyauaYH531gEcXNDfufQt1g+1scB4th7YoTQVVioN8qGnjsKuWCWCdaHcJEat
 SpDUIdComwzL6Bcuc6KZeLKFNcGmIAC0Y7rotzu8wS4XDv1QGZp0SKUNvubsRYiQFfTfOGM6hI2
 gWlDVCpEBDFP+O18T7HRRKfeRWmh/mDGZ3A==
X-Received: by 2002:a05:6a00:ae1b:b0:8f2:2769:31ba with SMTP id
 d2e1a72fcca58-8f274dd6145mr13828253b3a.28.1798366536021; 
 Sun, 27 Dec 2026 02:15:36 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cbb5sm18243146b3a.38.2026.12.27.02.15.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 02:15:35 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Kyungjae Lee <holyting07@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>,
 Chao Yu <chao@kernel.org>
Date: Sun, 27 Dec 2026 18:15:28 +0800
Message-ID: <20261227101532.349085-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225121931.2460982-2-holyting07@gmail.com>
References: <20261225121931.2460982-1-holyting07@gmail.com>
 <20261225121931.2460982-2-holyting07@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhlHx-000000007im-3Y4S
Subject: Re: [f2fs-dev] [PATCH 2/2] f2fs: update blocks in place while
 direct I/O is using them
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I've found the following race condition between writeback and O_DIRECT read
which was not covered by patch 2:

Let B_old be the old physical block address returned by f2fs_map_blocks_cached()
for the folio being written back, and B_new the block allocated by the
out-of-place write.  Assume B_old is the last valid block of its segment, so
after the out-of-place write marks it invalid the segment becomes prefree.

Thread A: buffered writeback                 Thread B: O_DIRECT read
------------------------------------------   -------------------------------------------
f2fs_write_cache_pages()
  folio_clear_dirty_for_io(folio)
  /* folio is no longer dirty */
  f2fs_write_single_data_page()
    f2fs_do_write_data_page()
      need_inplace_update(fio)
        -> i_dio_inplace == 0, choose OPU
      /* window: folio is neither dirty
         nor PG_writeback */
      f2fs_trylock_op()
      f2fs_get_node_info()
                                             f2fs_dio_read_iter()
                                               atomic_inc(&i_dio_inplace)
                                               smp_mb__after_atomic()
                                               __iomap_dio_rw()
                                                 kiocb_write_and_wait()
                                                   /* no dirty, no writeback tag */
                                                   -> returns without waiting
                                                 f2fs_map_blocks_cached()
                                                   -> returns B_old from extent cache
                                                 iomap_dio_submit_bio(B_old)
      __folio_start_writeback(folio)
      f2fs_outplace_write_data()
        f2fs_remove_read_extent_cache()
        do_write_block()
          /* allocate B_new, invalidate B_old */
          update_sit_entry(B_old, -1)
        f2fs_update_data_blkaddr(B_new)
      /* release cp_rwsem read lock */

Thread D: checkpoint
  /* f2fs_lock_all() waits only for A's cp_rwsem read lock,
     not for B's in-flight direct read */
  flush node/SIT -> clear B_old in ckpt_valid_map
  set_prefree_as_free_segments() -> segment is free

Thread C: O_DIRECT write to another file
  /* takes only its own inode/allocation locks, not A's
     i_gc_rwsem[READ] or A's i_dio_count */
  allocates B_old from the freed segment
  writes file C's data to B_old
                                             [B's read bio to B_old]
                                               -> returns file C's data

The root cause is that f2fs_do_write_data_page() calls need_inplace_update()
before __folio_start_writeback(), while f2fs_write_cache_pages() has already
cleared the dirty bit; in between, the folio is neither dirty nor under
writeback, so the O_DIRECT read's range wait returns without waiting and
f2fs_map_blocks_cached() still gets B_old from the extent cache before
f2fs_outplace_write_data() removes it.  The in-flight direct read only holds
the target inode's i_gc_rwsem[READ] read lock and i_dio_count, so checkpoint
and another file's block allocation can complete while the direct read is
still in progress.  Once B_old is freed and reused by another file, the
direct read returns that file's data instead of the data of the file being
read.

A minimal fix maybe:

--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4043,27 +4043,31 @@ int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 	/*
 	 * If current allocation needs SSR,
 	 * it had better in-place writes for updated data.
 	 */
+	__folio_start_writeback(folio, folio_test_dirty(folio));
+	smp_mb();	/* pairs with smp_mb__after_atomic() in DIO */
 	if (ipu_force ||
 		(__is_valid_data_blkaddr(fio->old_blkaddr) &&
 					need_inplace_update(fio))) {
-		__folio_start_writeback(folio, folio_test_dirty(folio));
 		f2fs_put_dnode(&dn);
 		if (fio->need_lock == LOCK_REQ)
 			f2fs_unlock_op(fio->sbi, &lc);
 		err = f2fs_inplace_write_data(fio);
 		if (err)
 			folio_end_writeback(folio);
 		else
 			set_inode_flag(inode, FI_UPDATE_WRITE);
 		trace_f2fs_do_write_data_page(folio, IPU);
 		return err;
 	}
 
 	if (fio->need_lock == LOCK_RETRY) {
 		if (!f2fs_trylock_op(fio->sbi, &lc)) {
 			err = -EAGAIN;
+			folio_end_writeback(folio);
 			goto out_writepage;
 		}
 		fio->need_lock = LOCK_REQ;
 	}
 
 	err = f2fs_get_node_info(fio->sbi, dn.nid, &ni, false);
-	if (err)
+	if (err) {
+		folio_end_writeback(folio);
 		goto out_writepage;
+	}
 
 	fio->version = ni.version;
 
-	__folio_start_writeback(folio, folio_test_dirty(folio));
 	if (f2fs_folio_has_ffs(folio)) {
 		ffs = (struct f2fs_folio_state *)folio->private;
 		atomic_inc(&ffs->write_blocks_pending);

Not sure whether moving __folio_start_writeback() earlier is the best way to
fix this; open to other suggestions.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
