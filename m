Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2361606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fVZlDK6d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BMT1y3At;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=S/pFOS1i;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDBuPqGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=XB69HLfHnW5ZyFu9K388hoQbGX6cKR8scfzi5MzG/dk=; b=fVZlDK6d6x4DMVWfUcaXyQETSA
	S3dzUFByy5NY5cfRD/hjXwF1utELd/1bZTLBXfUtPWHju5Dkt2847SrRMVxE+elSmOhXvNv7J5Fbg
	iUC2ONM4Rt8pWsNsPaxuubfqWE+pSsUzM+E2z4C+37Xiv17sKNroaNWXHg9hTiEIdxeI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjfjS-000000002Fs-2nfb;
	Fri, 01 Jan 2027 16:43:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <karimjobeily@gmail.com>) id 1xjfjJ-000000002Fe-3kfB
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 16:43:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=; b=BMT1y3AtljmEmnIlyzGPrjvUH/
 xp4Cde7Ngb/l7nNK8rxncTI26UmxpQe+rfZW7bB90cNYnhk7BJ3Cw/zdmM4jCNu1y/Dv4Zxj+faqj
 snayetJqZGUVCWcO3sCjoSkzR9fToPxD366MKR/u1dmkq4q9arMMttI0Lzt5FRvJ9u58=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=; b=S/pFOS1iN+rcAVEijY/Pu2u2kF
 gi6sN0UU3/0pZ0DREEP/+w1J0vqETxiFTDaBnzX/f67r6zyQ063TgJr7amh2bwFSwpjADA4X8sHC7
 R6DF9ilNKu7NsKvKumLSjzT5PyrX7jG0np4l8KRAmesmr4oZ38vzxlyo8Bh8/wYBz4q8=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjfjJ-000000001Iv-1mhj
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 16:43:49 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f16819c856so3547418f8f.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 08:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798821823; x=1799426623; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=;
 b=EDBuPqGN9i4R5hCiROtl5tyTy4Q26SS0FyMm3t4cn3AKAI9FpoKRWrWX0vJDUtKFHk
 F5KduGiMYt/6nPUlJS2SflCKFvEeIHHIOfPtEKWZjU8uwi5zelgtbQnTWctEzCIrhAKy
 7OhRL0CyUO0HFQMPJAJnESPN7sdZlKat5cPmFp6WwbirXUKlBUsxxPDOS6qc7HN9Vdz4
 dWfcxpfK+D/8eujxqqRmSiPLEJVwRVQxE2VCJ9vOQcH2ZykGFN7X/xQz1t0vYEtH1MR2
 tmfc4gG8yyrVfvqSk+O2KBjRSsAVaskJz2b/YZjGRGO2Nqw8lpcwQcZnaPu1FJUX+hiF
 TgBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798821823; x=1799426623;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=;
 b=zEtRoCvNGCOaT1/OjOp1sHA/ayiqW/FgcdtduZL9Djmqu+j+YjrrXuAN4tB/1QUR8J
 uoMFUIUXRESn7kNz8jJeBQ8HVB6CoK9WWERYW3tX26aIRJxn55pBAYdSz34CmxaLJhvi
 wpc0kqw7G79dsFn8kDIQtK42NrpeuuhpUKZ/7aOJVH8rQF/+so9p122eHca2G3yokXoI
 BEG+RRLXuEVsWDbQRjyMvsb/ZLRmURMesH+bPaxI7o0p3xs8grPBLdGKB4SxEQs/511j
 2C8vf5I81+NOZYWwKBvf5IHSc2nSQ4UeJlh/TdIL0+5+FuvR+pQr0KdIlIMlGH38BTet
 W+wg==
X-Forwarded-Encrypted: i=1;
 AL+hErEPf4X7dxpMaAJ1yru/DjK1v7Zxd/liynNNwHx1BV0r27jUk8huixpf+Sg184/QtmBoE9CHiSXo43cXKYuvEFSc@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGj4bj7xAFbwtHrNmGkvuRrJmg36ulNhfS6WRpOkPf4i6X3DBcp
 xOV2o80I7lxQR/vdsoz6OweoIYShRapKXpS7bmW5b9f5XWNYk0Q3PjnF
X-Gm-Gg: AZFdTZfvfOJuXAlMht/9GfvwlHBTrMT1lM4kFrW1MB/bpqaIbkB4iSeS1HiM186WBqt
 qB8rmfuiIdb4nxlowjvsFy/AJrxvoM7q7NsBzXTE1oE00P36qsUQVP4DUoBGg61iaDSlpvGyJU8
 +BHDtbF3Yf9BP0lVjLy1KwZNZ2AMv8pfbees3kI8nihahhOyoN4FHhzX/9VgzKK3qXlJcyrUJ16
 0414RrKzLei/Sy9J78CVo0THnRSQYO7zOvX3gky1OSlQKa4S5i+WoUXPAj4f+olveqx2Ld+WAGZ
 lyPWBW9m25T13LMvn3hWd+Ayy0A58w38/CPVDRWvuCD2PfrZF3sOJnnxIByqcuu+QcDTIw7+TdY
 GxQEsXUEO6V6+NY3RMBtD2yG+3suj+Q1lD9KgjEuOC9svubWRwXcXkQGaKH+Y+mWbSHEZwPhjX5
 jlwhqNSFYGTifW1BI46ztR0B+LuRbZme+wEW1ccSz2v1AQzvSK4C7GE9b07qnCZ3s/uDh8t4mkQ
 MmrZ+wJllR3SCpHOTNa1BqK62+gb4k+1RwTmiSGBrVrTWHEJZUzQTbU43z2tpyA7q/uCY22yYZh
 MLNwkhLHyrhQ4QyDH9sKwwwGlZiFNWnaxrb3MtgXmczAxfUeJKI8YQJUyWadBo4=
X-Received: by 2002:a5d:5c03:0:b0:4f1:43f3:7956 with SMTP id
 ffacd0b85a97d-4f143f379f5mr44992379f8f.16.1798821822799; 
 Fri, 01 Jan 2027 08:43:42 -0800 (PST)
Received: from LENOVO.localdomain ([185.81.140.122])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm80906173f8f.23.2027.01.01.08.43.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 08:43:42 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Hengyu Liang <hengyul@cs.unc.edu>
Date: Fri,  1 Jan 2027 18:43:39 +0200
Message-ID: <20270101164339.472348-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261117023917.1583819-1-hengyul@cs.unc.edu>
References: <20261117023917.1583819-1-hengyul@cs.unc.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xjfjJ-000000001Iv-1mhj
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix data loss when zeroing post-EOF
 data of a compressed file
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: regressions@lists.linux.dev, Jaegeuk Kim <jaegeuk@kernel.org>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hengyu, Jaegeuk, Chao,

I ran into the same corruption independently and found this patch when I
went to report it. Three things that may help it along:

1. It is now in mainline with default mount options. fda0c0dcefc2 ("f2fs:
   do f2fs_zero_post_eof_page for all the time") came in with the
   f2fs-for-7.5-rc1 pull (merge 29cdc8230e13), so on f69035c81d74 a
   compressed file loses data on extension without fsync_mode=strict:

     mkfs.f2fs -q -f -O extra_attr,compression /dev/vdb
     mount -o compress_extension=txt /dev/vdb /mnt
     yes | head -c 16000 > /mnt/a.txt
     umount /mnt; mount -o compress_extension=txt /dev/vdb /mnt
     md5sum < /mnt/a.txt; echo end >> /mnt/a.txt
     head -c 16000 /mnt/a.txt | md5sum          # differs

   5eced87b7d19 itself is in v7.3 and v7.4 and was also picked up by
   6.6.y, 6.12.y and 6.18.y (6882d458d2e4, 32c7f11a2426, 91ec55ddc097),
   where fsync_mode=strict is still needed to hit it.

2. The damage is not always zeros. fill_zero() reads the block the slot
   points to. When the old EOF is in the last block of a cluster and that
   slot holds one of the cluster's compressed blocks (easy to get with
   lz4), the page is filled with those raw compressed bytes and written
   back as file data. When the slot is NULL_ADDR it is zeros, as in your
   report. fsck.f2fs finds nothing wrong in either case.

3. The patch no longer applies to mainline, but only because of context:
   "index" is now "bidx" in do_zero_post_eof_page(). With that renamed it
   builds without warnings. (I also wrote sbi->log_blocksize instead of
   PAGE_SHIFT for the cluster start; same value on my 4k setup, your
   call which is right.)

Tested the rebased patch on f69035c81d74 (User Mode Linux, x86-64, 4k
blocks, lz4 and zstd):

 - 37 scripted sequences that extend a compressed file by write,
   O_DIRECT write, truncate and fallocate, with cached and uncached
   tails, each followed by a full compare: 19 fail before, 0 fail
   after, the same with lz4 and with zstd.
 - a randomized single-file exerciser that compares every read with an
   in-memory model (buffered, direct and mmap I/O, truncate, fallocate
   modes, remounts): 75 runs of 2500 operations, lz4 and zstd, no
   mismatch. One of 40 runs fails without the patch.

Not tested: real hardware, xfstests, the stable trees.

Tested-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

For transparency: I used an AI coding assistant (Claude) to write the
test programs and to analyse the failures. The results above are from
runs made with it on my machine, and I can share the test programs.

#regzbot ^introduced: 5eced87b7d19

Thanks,
Karim


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
