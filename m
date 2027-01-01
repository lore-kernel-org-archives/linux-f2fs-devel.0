Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31984606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  1 Jan 2027 11:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=e4bf/yDy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Sj3etpT4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gZPNrs1E;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADEDYL1a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=OqlW6Z6kXMnMaVyHULdutxWpBRKbDExM4F3pQXPrIV0=; b=e4bf/yDyq6EaB8TSTnCVHA2KFy
	GN44tZbOwMUNmaqfcmuRizVIB6oQ8pFyI/XWwvGoVrDD7WOnGOUCwT4jk5USkmI7/CDSSoWaJIvAP
	jlCM0FnBtNpLuueT3V5pvZn3qGvXJsTeuXhvEji6TsoWtGc6AdBmnRNxVWYYdlcbg2Bc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjb0b-000000001cL-3u4I;
	Fri, 01 Jan 2027 11:41:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <karimjobeily@gmail.com>) id 1xjb0a-000000001cD-1RGt
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:41:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vJT1m5fex4zpSr5hbEz4sh0kNABe06fLJ/TENE7xEnI=; b=Sj3etpT4xGIsd25Bsja6bP4Al8
 2mU4kDvmKsyM6ArZKz0dMPTX/lZsmjo09DibgDppPJnsMPYd9Vccm9ek+fEckN8A088NAtEBelI8a
 rjfjW6QxW/D/sJVbe2yVY6Kg1Dqw9gSEPIo8HXQ7sg42lG2IGq3CTJBfQQpKbJ4vItmU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vJT1m5fex4zpSr5hbEz4sh0kNABe06fLJ/TENE7xEnI=; b=gZPNrs1EVIqUQhSU8ZZKAsuLXq
 yZuEj5wqX3iIn+/TioP54jJCKNDJzvaHSj9sRv/8QNN+soWpVDTsCy6ZLY5ie9T/Ef/GG0x0aeeHW
 MNzqWxhIm0xhO3H0mhE3YUhi/HY4YMxz4szMd6WiJIkZlaf9ylTPI4P9G8wng6Rzx84A=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjb0Z-000000008Go-3E6d
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:41:20 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bf49fea8a8so7506995e9.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 03:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798803673; x=1799408473; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vJT1m5fex4zpSr5hbEz4sh0kNABe06fLJ/TENE7xEnI=;
 b=ADEDYL1arp1qNfov1C7ITXVyXlnuOPpkhzt9HAK9W7+qL4dwcIPD7VUNPz5xe1QruI
 QYhYp6rrXaG8S37AnrGxOZi4omwGahVMCsptfD7J7YVuW4h5zescTUVehonHFjEEmj4X
 FluG/ReUrwOXjaY5iDg2VL2myvtmZfiM+Z66kQbumC/0KKtYwRnfOyaA1d2vqR+5z6XQ
 As0RuhHWLM8ycsLMurJxCTLozP7yCYpjA+IUELhHbFiZtpYh9qOsYabyCmOgetjQsd8X
 KlZZV9rmSfSoWMyi1NlW3c1u8vIFwBYlY1iBZaN7CzEYltFnWrnOxK+nQpp6xYNaWh7K
 G/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798803673; x=1799408473;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vJT1m5fex4zpSr5hbEz4sh0kNABe06fLJ/TENE7xEnI=;
 b=MWfNNFdAWmdj6w6uMEXsUZrD62eXKxZMFejm2AK+AOGcOlIn8cSaPeDBYyNgFYtir/
 YU9rz4SaDTIShgSrZJupwEaDWdFilC9z+uw9ZIVBQzYs0iS+svOrsNJHOTLgZkrge06Z
 E2l3WZEKdZBDYWoBc6DNkmNi6q5nibn5cC5I+ijLsgmUI02fNEAj3ajFZ0qN+hKpMO+x
 /E5Ze5AwgnEQ28H9KHFR4mD1CI8fmPr6upqx/zYBidRPN7QJE6s2swd8uK/mpYlfInSp
 +ioCSlQMBos5BSbk9Qhrt2ztcsYdno/oarmjWE54X/MKI4VJZlAyk+jPdaMb7jo3WYQR
 qQpg==
X-Gm-Message-State: AB4q+uECK5lPR4c4/e/8Aeb644Lvd5QyeetnQp8Mzw5NuO4ZIGNisdad
 mbyVohioSCU0Fe7Nm/vthXswttBF8woTBamnuN/ywAqjvo/Mf69u6nkNJ8qkuIKV
X-Gm-Gg: AZFdTZcPiCzSCv7YNrCXVGadP1oOjpTsx8NaimpyN1yvlaQqkWZAVE5Nj9Gs8KYmAUh
 mxuKrJNLOALw6/mIZvI4RpuzLtcfEcPufm/sklTtdn4GvTRa7U92+QSuJ32JMIs/iU8m0snBPPq
 8V07A0Z2VGmw9zJKeS7Emww5QKwIY0VkU5mC+3J4REAsEBYUf3KS0pILizFmgUGqmtN04DgD7C2
 uVW2ZIYg8uIRoESkiwM82Iyr7IYZC6sMVwGTKw2NhS4HKBcscdWqZDS/a3fPORXIkJoyuvKx4dC
 3BiNCeMFc7Pcd29q552/uKfBDB896hWrqg8ldvIcv4CqOqTzfGYHUF2tg9VuF8njw4cqvue1IZr
 DMrY89VaXXa5knNp4SAqUb4fDJ2G4ke08InOxPIeImSJisZCHjC8tcyWEOkJS1CMhFlYUVEV6m4
 sEx2Gq+eAgL9k70xsWlz0L3gPMpJ/dz7bEUul5t0isxLTfrwaf09Ionpxi6H/467WmAWCWDO9Ap
 +Wm1hseWG5Xi4MV/l7LrDn1YWOFGnf2YZ3lI1RPFStu2Ab4Hv2uQe3NEuOtCfUS9KyNa/cKsNa3
 aNCRnqyLPql1nRK88fx3ljamJf+ITBhupTY=
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id
 5b1f17b1804b1-4bdcf8b5cbemr517226305e9.16.1798803673170; 
 Fri, 01 Jan 2027 03:41:13 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm1198588255e9.3.2027.01.01.03.41.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 03:41:12 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri,  1 Jan 2027 13:41:08 +0200
Message-ID: <20270101114111.455182-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjb0Z-000000008Go-3E6d
Subject: [f2fs-dev] [PATCH 0/2] f2fs: fix hole punching at and beyond i_size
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two problems with FALLOC_FL_PUNCH_HOLE when the hole reaches beyond
i_size.

Patch 1: a hole that starts inside the file and ends, not block
aligned, beyond i_size makes the file larger after a power cut.  A file
of 500000 bytes has 1003520 bytes after recovery; with a hole that ends
16G further it has 16G.  Without a power cut, one block stays allocated
beyond i_size.

Patch 2: a hole that starts at or beyond i_size is ignored, so a hole
punch cannot give back the blocks that FALLOC_FL_KEEP_SIZE preallocated.
XFS, btrfs and tmpfs free them.  ext4 is being fixed [1], and the
generic test that comes with that fix [2] fails on f2fs until patch 2.

Patch 1 stands alone and is the one for stable.  Patch 2 needs patch 1:
without it, the first block of such a hole would be reserved as well.

For patch 1 I also looked at setting FADVISE_KEEP_SIZE_BIT in
f2fs_punch_hole(), as commit 17cd07ae9507 ("f2fs: fix to set KEEP_SIZE
bit in f2fs_zero_range") did for zero range.  That keeps the size, but
the block is still reserved beyond i_size for nothing.

Tests, on f69035c81d74, QEMU/KVM, x86-64, 4K blocks, default mkfs.f2fs
and mount options:

 - seven positions of the hole relative to i_size, each with fsync and a
   power cut: three have the wrong size without patch 1, none with it.
 - falloc -k, then a hole punch beyond i_size: 2048 sectors stay
   allocated without patch 2 (and on ext4), 8 with it (as on XFS, btrfs
   and tmpfs).
 - the test of [2]: fails without the series and with patch 1 only,
   passes with both.
 - a random power-cut test (write, truncate, fallocate, mmap write,
   direct write and fsync or fdatasync, then sysrq-b, mount and compare
   with what was synced): 200 of 200 runs are right with patch 1, 494
   of 497 with both.  The three others fail in the same way without the
   series: old data is back after truncate and fsync.  That is fixed by
   "f2fs: write a checkpoint in fsync after a node block is removed",
   which I sent separately; with all three patches 300 of 300 runs are
   right, with files up to 32M.
 - fstests: the 147 tests of the quick group that are in log, shutdown,
   punch, zero, prealloc, collapse or insert, without and with the
   series: 132 pass and 15 are not run in my setup, either way.
 - PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and F2FS_CHECK_FS, with all three
   patches: the sequences, 3 x 3000 random operations and 40 power-cut
   runs without a warning.
 - v6.12.124 has both problems; the series fixes them there after small
   changes to patch 1.

Not tested: zoned devices, compression, encryption, 16K blocks.

An AI coding assistant (Claude) was used to write the power-cut test
that found the first problem, to find the causes, and to write the
patches and their descriptions.

[1] https://lore.kernel.org/r/20261213152842.56121-3-dingf3ng@gmail.com
[2] https://lore.kernel.org/r/20261212075112.90119-1-dingf3ng@gmail.com

Karim Al Houssam al Jobeily (2):
  f2fs: don't reserve a block beyond i_size when punching a hole
  f2fs: punch holes that start at or beyond i_size

 fs/f2fs/file.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
