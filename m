Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90489606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  1 Jan 2027 11:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SLFMY6G4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OHagywT4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PMaFdeDZ;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGQ2QyPW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=3Q2bL7b1woY0sx+DtOJfpz9PHfb0ajXYU5HjjblIULY=; b=SLFMY6G4gMxNPYJ0+ea9Ml9xQw
	uNUzLAZ4oKlyfvDNblZWhqyK6blBogSmJ1t9FDWHGUf1ML2k+7PZoWs5GZTGnY+8AjdIRkFKyL8s8
	HOnX1TcOB5lW9Izaqb3p4oqmKKLsg990KFzLPwoCwDVu8Boqtijhq2oR0yen+BZx2IGg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjasL-000000000Hw-2P89;
	Fri, 01 Jan 2027 11:32:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <wuchiachih@gmail.com>) id 1xjasJ-000000000Ho-2f7W
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:32:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wdP44yJo5DZHLZE6WSy/Imy6GcAvswMLVToyZ7aOb6o=; b=OHagywT47P1XDk5sfvl+rBsw08
 NQ3SJxQb6HL4ikSTbmYf8MfciJCvq5fJG3KjsCnSXWFwM0XNsXLI3sz/imkd/xnEIilwxFlCUJKcN
 9sIW9oGVqF+WyJLlONMzOSkePLeOis0o0h7wyzDm/RuKghFgTZYGq9CQl8RBgtgk1oZg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wdP44yJo5DZHLZE6WSy/Imy6GcAvswMLVToyZ7aOb6o=; b=PMaFdeDZzJdEVx5hmPWNqyGGuk
 mqTc0LJV5qOn+2YoCq202wTrGQ68erkeoVTpfgHbh/Qs9mMUPxaO/INqegHYiQ7uYLLYy+sl8WrKU
 3QNlCLshyRNO8Bg94UOiSk+j5yit4jO8o6YGj4WB6CoAPPEqcCEzqYS9HX3mdZSlOSdA=;
Received: from mail-pl1-f172.google.com ([209.85.214.172])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjasJ-0000000083b-0bMF
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:32:47 +0000
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f71330bc20so74420755ad.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 03:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798803161; x=1799407961; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wdP44yJo5DZHLZE6WSy/Imy6GcAvswMLVToyZ7aOb6o=;
 b=rGQ2QyPWzFFVleLu0l9vFDUAEy0U6UdfTxdyrWwu34KyULVbqGJxQV6gV0BSchmRKM
 cvwOBY2ZPGQk2LByIxETP3ByqtEGmen+Z/TTTZ6Yz1iG4f4QU4VD/OJN6uyfc1yLVdbF
 vKOT7hVETFza5KM3lD2+6U+xZh/l9KRrZ9N1r9T5ChZhS+SWkuFeyp4s0Tpt5dlUcHjQ
 TdbwXbUIdd+P4S3R8v2CudTLEtoQvC+AP+q02z/6Rpl2Lrbk8HSOS3Hcr4jRZugBmzfQ
 IWxhZkXQ0g5in7xeeZFYHSCJtjmmOGNuyrZN7MS4Y3EdI0aN6hs1QkCzzG2oYT1GZDDI
 Gz5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798803161; x=1799407961;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wdP44yJo5DZHLZE6WSy/Imy6GcAvswMLVToyZ7aOb6o=;
 b=AFNAN5rpLfu/i4zr3W2PUUstT9cGJ24N3/RwX1KWy4XV8ooP0+CQWsohtZgKn4yDgd
 SUb+4FcORNV1Ntqt2bq64ZL8BkmZO0OqwX/0c8YutCPJFCuFHzob6vI7vLXKRC9TxCAB
 cFXq9D3zWGeGFLyziuESKvNTfC0UEsENYKChhO4uK4fm2lJVaIbeDgEvzWz7q5B7OCTd
 HDn31emPym7On1O29Y0hU/4Nus2BRtsNC34QzDFrXKvjn4e9U3XDqmhVQwTCbYBDG3ns
 sCwhBGXTz/nHIjZmx7mVSE7Uf0VjV3RKyWAdsvlNBDM1s6+dUaoIJEjQUJT5Q2TNR94j
 rH0A==
X-Gm-Message-State: AB4q+uGZXC8mNRxHxUIQ1CAfrYotag4ii7BzjnCXWJWCpqRt9UXK56bI
 xQ5MuXOF9lD52z8BdVHchbelW+3o5Ibc6DMcbQ35UqwWESfTq00Ob05C
X-Gm-Gg: AZFdTZdnZ1JoTju5gJUlqWGiJo7HFF69iNyTrt1JEAsFjfdZ/hkLMY1x/abCZ87By2n
 7VCFHd9ncsjG3VFnZyQ23H1ImcteJCo0vVjpzKCkF3qzSfnZhCobTBgdU5JLCoB7O0rJGtNufMV
 wUbw/m6b57VuT+ua/bA8A4ADwCF256dieoQti4BuE+U1saL2ayNf4qRKskQMCq3dlRTf4LqLLMb
 vyIK6BT0kc7LKjRF8qz0Z67DEEaqtbim+phpQn7WxEmaVp+wnAjkdD336FczQj743HEksF3BuaO
 Re3S1nOslbYt2zNbHn2Mt271CZEjrYgsu8D53mD2rZdLL5iGL9Aufhl2uOP19pl+Kkrks3suy7/
 k7K3vsJjDtPaUVKTqoMDZSfQSb+g7eA5AYzJbmNDOSKSFwRSy8TdTMQGq7fRlkjpqrKp8fra44r
 eV4ooNQnXyeYTlrVthbQjJyUBt9P7TSLCxEbKSDWAOXwRJgqgaQP0Li7RIt94ax7YcFPdgZyBz1
 sOv2w2sK1+yYERyIxukNYPCIPvRoxiQyIiRe6x+bydZ00alphMG1uEOv/MTc/QdZhYkl8UpfJ74
 8+7G4zCisEpl5vzWfQlacbFMZtoXG6tAwRgte0TPypbyy5oKh/darnZw+R4xEb7wah2qOdnQsDm
 BUIrLl3DkQAbV1A33/D2s
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id
 d9443c01a7336-2f772375286mr284610255ad.36.1798803161315; 
 Fri, 01 Jan 2027 03:32:41 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623aa64sm28245751b3a.10.2027.01.01.03.32.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 01 Jan 2027 03:32:40 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri,  1 Jan 2027 19:32:37 +0800
Message-Id: <20270101113237.93070-1-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjasJ-0000000083b-0bMF
Subject: [f2fs-dev] [PATCH] f2fs: fix to not free an in-use nid due to
 duplicate NAT journal entries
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a corrupted image, the NAT journal of the current checkpoint can
contain more than one entry for the same nid. f2fs does not handle such
entries consistently:

- f2fs_lookup_journal_in_cursum(), used to look up a node address,
  returns the first entry of a nid.
- scan_curseg_cache(), used to build the free nid list, processes all
  the entries, so the last one takes effect.

If they disagree, a nid which is in use can be added to the free nid
list. Once it is allocated again, the new node replaces the existing
one, and the file or directory which owned the nid is lost, without any
error reported at that time.

Let scan_curseg_cache() skip a free entry if it is not the first one of
its nid, so that it agrees with the lookup, and set SBI_NEED_FSCK.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI
assistant, was used to analyze it and to write this fix and changelog.
The fix was tested with a reproducer on x86_64 (QEMU) and UML.

Fixes: e05df3b115e7 ("f2fs: add node operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chiachih Wu <wuchiachih@gmail.com>
---
Reproduced, and the fix tested, on f2fs dev at ec4bfec84a86 (x86_64 in
QEMU, 2 CPUs) and on mainline at a79543c10 (UML). Not tested on real
hardware.

xfstests on f2fs dev at ec4bfec84a86 (UML, 3 GB devices, default mkfs
options), quick generic tests and the f2fs tests, 678 in total: 387 pass,
284 do not apply to f2fs or this setup, 7 fail (generic/131, 398, 571,
603, 689, 786 and 787). The results are the same without and with the
patch. generic/615 was left out.

A reproducer is available for the maintainers on request.

 fs/f2fs/node.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7ad..7f4cfe691 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -2543,13 +2543,29 @@ static void scan_curseg_cache(struct f2fs_sb_info *sbi)
 	for (i = 0; i < nats_in_cursum(journal); i++) {
 		block_t addr;
 		nid_t nid;
+		int first;
 
 		addr = le32_to_cpu(nat_in_journal(journal, i).block_addr);
 		nid = le32_to_cpu(nid_in_journal(journal, i));
-		if (addr == NULL_ADDR)
-			add_free_nid(sbi, nid, true, false);
-		else
+		if (addr != NULL_ADDR) {
 			remove_free_nid(sbi, nid);
+			continue;
+		}
+
+		/*
+		 * NAT lookups use the first journal entry of a nid. If this is
+		 * a later one, the nid may well be in use: do not free it.
+		 */
+		first = f2fs_lookup_journal_in_cursum(sbi, journal,
+						      NAT_JOURNAL, nid, 0);
+		if (unlikely(first != i)) {
+			f2fs_warn_ratelimited(sbi,
+					      "duplicate NAT journal entry for nid %u, run fsck to fix.",
+					      nid);
+			set_sbi_flag(sbi, SBI_NEED_FSCK);
+			continue;
+		}
+		add_free_nid(sbi, nid, true, false);
 	}
 	up_read(&curseg->journal_rwsem);
 }
-- 
2.43.0

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
