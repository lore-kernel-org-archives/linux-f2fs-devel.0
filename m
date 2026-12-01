Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70939606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZnABnZKK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ktg1fNhh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iVKpxOZB;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbPEfKtK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-Id:MIME-Version:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=2USr5zxEtghiiS7GgTFWfccfaVQgmCcq7cBNqDsxyr4=; b=ZnABnZKKLWRI18nQ3xUmw+1SXw
	CjoeBViGsQ/I8ZmER3wpBI/HxVdRXhDvlWTzB4rT8TQisoSAw3Q7tx6jiwPwCjuHqZhFH5WuKA3sp
	1H44oj0uAFdSHfyAhJjkzlYpeux3HWY/sXulNs27ldtjZYpBT0zsbbzjoDn/OM243qqw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYRSf-0000000055t-384x;
	Tue, 01 Dec 2026 17:16:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <lylin1023@gmail.com>) id 1xYRSO-0000000055Q-37nZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:15:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=T89bBx3RWMSmju2HwArOfr9E9B+AJ7P4dBheuEaDiH8=; b=Ktg1fNhhAD3GaEKNoGwjrgFP+9
 PKEDqz9IfsEuy7kj7VMxykQdlRZXrEIV+SWScNmqkS9VsSbeI/DAnfQ8/WvltWR2Bv2L/K52hkec2
 JdOch8iclmOH4tBarf9NF2T6SJvXuqKD5EXzfnPjeRUSrUfLQgg27UplP/awVpR1i/y0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
 Subject:Date:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=T89bBx3RWMSmju2HwArOfr9E9B+AJ7P4dBheuEaDiH8=; b=iVKpxOZBEjNzq+itCcriR7xpyU
 eERS/SCYDbKn/74r5D2xYCzIHfJXLGKPWg7YCBmWUsV51sJpDIwj7lTa1ONNpgHCt6hdesBvPbkLP
 RT9ZkLVYoRIlQXB/1R3eCJPLnBvMoE7h55ma++Q3D3SRtyJ56nU4xO/dQXfLdfk34n60=;
Received: from mail-pl1-f178.google.com ([209.85.214.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYRSO-000000005iu-0wQr
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:15:56 +0000
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so70530085ad.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 09:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796145350; x=1796750150; darn=lists.sourceforge.net;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=T89bBx3RWMSmju2HwArOfr9E9B+AJ7P4dBheuEaDiH8=;
 b=KbPEfKtKM4OW+692DobZs7HpmBSzbxdQC8Jhui2BcQ1O4tCEM/sCPMzgCnXF3BYh57
 XqnCMdXmZhq6/NhVn3uls+mVPIZbNVA/ttnpzwRroouOsHZ/B5yRMP/xpzQx5Hdesp8l
 82YQcKN9u14JiMft4ELfd42VUrb/nBkJ+c+VC3fVypI2vRlpu0DZkP0aZl9zzG12oThf
 El6k11BMGq1lA3olNplSwWUsIusw2aMlTca7TDfe0RLkTT6+z01EmhrshmDZEaXrwZbP
 tvjZ/y000GKdhFKqiAS3JLROXZFgHTJ9OqAex5+YVMWsLVfL/WrdtlLEQXFR59OnnnPE
 lDgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145350; x=1796750150;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=T89bBx3RWMSmju2HwArOfr9E9B+AJ7P4dBheuEaDiH8=;
 b=RGAN7BNRnwn99ofZjPJOFzzPwwusRmdmlNDSdygPSnXOJRxTIqR/u2/KIOaxr4cGPE
 YRVsI87PTW6cW5J6LVeA+XmZ9HQDtOXeIQT8jZsd77N3Q5s3RgMjociHXjMbiztUfVPH
 ZXwQMPw3BXJE43PVAqAYbWBPdK9P+VauCHtDdmEu7qNUmhdR0CMxxzShgHXZjrJDVOyD
 4HBhlcXv3UZ8tcOrOEUwTI1H2ChWcd9Pac9pwqlzFagZsPnX/gGAHefZF6uQ31bQvpJ9
 9WmOCWmyRCu4iIuo00EevZuSlAa8ygczoRRLozebmTaCQ1zTRfXd7KH277/eIYOAO4i1
 0t/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEeg/kXXc9qKdYhilQEBJeWrHSkJsvwK8m15a+6KQZTF4fyvyMB4q/nwbJwEdd3ea5a8J+2QbBG5hzXGfg3fnGJ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z97MsMmzoISJQYDoQHorP5GhN9xOKJbuW8jHs5APnnb//5RihVq
 PDmoBpGJkBiBhwOCLnmxQUZmrWJ5dB+WRXmVQKsmiAuecwN+th7Hwlhc
X-Gm-Gg: AZFdTZek4EzQkBut/kBXVR4dFp9z9NlzbEX4CZ4CRxeo1iE2fBDTxRB9Hw8tDVHrhAu
 /V5tm8T1rjYu9mqOF6vlPXJMVgw7sP3FWGCKhMHA4QQN1GnePuTAx8OX4I7BPdyBemtjwnnwSoy
 CAvd8/e/ZdRx0emOGEJBPr9Lohzh1F5IHJAHflrjhQxGgqD8nwyRBvQVwB9Yry3goIPz+PtcV13
 yrX5+YbC06fq0AkZUaU8zbotzMjnGhlteLPnnxriP72dKSGVb6qv8pZvH6n2yE4Zyi6vLfXktCJ
 StLbc7dmXDka6E8I0GN/IZ6jlYcybbmYeEj1dYBjwy1MTG51LZelGTdHIXqDeAwvnLk0d2YGP01
 +EUASPbVz1qw8hfsuhwz1hoAerLeBCCYL/ju2eJIdVjHMl4HnWgaqp8B16pUxrAIxd7NJcXIwGb
 Ujh7b/NZKCTTZunxLP04KFXSqyJm3luhgN+lMQsKSWDtUbUZTubmhVjEGdt/lTfgxURGRBIbv5T
 3JzJcqRX2WuWTfSIBmMaZkKGMDV8aVfOfv1YOCKJuJpb7IhCBvF7fadGnAXT7C8wBBIu83Ekb7F
 lEF09ar+8YhygpNvOX25vhtncu6IYcFf/gf9rFYIwxh9QgPCgLwZJfGpNV9EccdhAZ6crMmby0C
 0rQQ=
X-Received: by 2002:a17:902:da48:b0:2f0:382c:5597 with SMTP id
 d9443c01a7336-2f03f1a52aamr368010465ad.62.1796145350454; 
 Tue, 01 Dec 2026 09:15:50 -0800 (PST)
Received: from [192.168.18.15] (218-35-178-218.cm.dynamic.apol.com.tw.
 [218.35.178.218]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f1207f1sm187738735ad.64.2026.12.01.09.15.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:15:50 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Wed, 02 Dec 2026 01:15:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCQAwF0KuEv26gGbHVuYp0oTXRgDaSgSKU3
 l3wHeBtaJquDZU2pK7ePBZUko4wP6/LQ9nvqITSl0FKL2zFGmtmJKe+Y1W2eHnwYZyPMoznk9w
 MHeGTav79z5dp339/IO0gaQAAAA==
X-Change-ID: 20261201-f2fs-error-remove-folio-37c5167981bf
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.14.3
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xYRSO-000000005iu-0wQr
Subject: [f2fs-dev] [PATCH] f2fs: let memory-failure remove poisoned
 page-cache folios
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Miaohe Lin <linmiaohe@huawei.com>, Kurt Lin <lylin1023@gmail.com>,
 linux-kernel@vger.kernel.org, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
falls back to mapping_evict_folio(), which cannot remove a dirty folio.
So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:

  Memory failure: 0x6289: Failed to invalidate
  Memory failure: 0x6289: recovery action for dirty LRU page: Failed

madvise(MADV_HWPOISON) returns -EBUSY and the poisoned folio stays in
the page cache. read() keeps returning its contents without an error,
and the next fsync() writes it back to disk before reporting -EIO. With
a real memory error, the kernel keeps reading the poisoned memory.

Set ->error_remove_folio() to generic_error_remove_folio(), as ext4,
xfs, btrfs and others do. The folio is then truncated at the time of
the error, and f2fs_invalidate_folio() drops its dirty accounting:

  Memory failure: 0x742b: recovery action for dirty LRU page: Recovered

madvise() returns 0 and nothing is written back. fsync() still reports
-EIO, and an atomic write with a poisoned page still fails to commit
with -EIO and is rolled back.

Found and tested with the help of an AI coding assistant.

Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
Tested on f2fs dev b61a029304bb in a QEMU x86_64 guest (4K blocks) with
MADV_HWPOISON on a dirty mmap'd page. The two kernels differ only by
this patch:

                               before            after
  recovery action (20 runs)    Failed 20/20      Recovered 20/20
  madvise()                    -EBUSY            0
  that page on disk after      poisoned page     not written
    fsync() (O_DIRECT read)
  fsync()                      -EIO              -EIO
  atomic write commit          -EIO, rolled back -EIO, rolled back

With the patch it is also Recovered in a compress_algorithm=lz4
directory (chattr +c), and in a 4-page file the other three pages read
back intact. fsck.f2fs shows nothing new. The mm memory-failure
selftest passes with and without the patch, as it does not check the
recovery result.

Not tested: block size smaller than PAGE_SIZE, large folios, a real
memory error.

This is the f2fs counterpart of Andrew's FUSE patch:
https://lore.kernel.org/all/82801b542ac4481a85ec2c869294ca28.1@linux-foundation.org/
---
 fs/f2fs/data.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index cdc9e6e8633c..6df85fb7d5af 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -6403,6 +6403,7 @@ const struct address_space_operations f2fs_dblock_aops = {
 	.migrate_folio	= filemap_migrate_folio,
 	.invalidate_folio = f2fs_invalidate_folio,
 	.release_folio	= f2fs_release_folio,
+	.error_remove_folio = generic_error_remove_folio,
 	.is_partially_uptodate = f2fs_is_partially_uptodate,
 	.bmap		= f2fs_bmap,
 	.swap_activate  = f2fs_swap_activate,

---
base-commit: b61a029304bb5531312ebc133b2a895d14dc3fee
change-id: 20261201-f2fs-error-remove-folio-37c5167981bf

Best regards,
-- 
Kurt Lin <lylin1023@gmail.com>



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
