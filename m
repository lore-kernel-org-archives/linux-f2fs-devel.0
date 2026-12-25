Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19445606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 25 Dec 2026 13:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NrnbtakB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GVxRCVhN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lJVRh22J;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbmRVdjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=JPLmcOf2NJ7BKM6pyDAIm8N2JN+Tb25fqVrViFlRRUI=; b=NrnbtakBAwBjCWK1lTW8Fy/7jX
	pIu5DTnEzfVbnq+JaH3Cajmi5sRSCfoN2Lhf6AFWkfmF9oJA6wn1tTG5hc37wKtWrQvmU6dtg8wQQ
	ZMKxw/NP5nhAOMD8Ryy9qSqgd0IHHQrkZZLZkt74lcM7Y/CpxLP52QevNYu/54Qbw5KU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xh5EE-000000007oq-2TpT;
	Fri, 25 Dec 2026 13:21:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <vanzha.kirill@gmail.com>) id 1xh5ED-000000007oa-0VHY
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 13:21:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=; b=GVxRCVhNBlcARJQz6x0GUJ/bNT
 ja57ETbaG8DzGBzyL4ykkfekeL+taRnK4to92SmCLjkoBInGUFo8C3m4/lNYFWXIa3YesiwnotwGW
 cKsExErz8cSN9ayjtjVT+6uFlTQFW3KXXLNp3VySKw7q9jxl/3vQBNuu6BDLGUxIeiZA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=; b=lJVRh22JFCF5WRlQG9GDeEtUEc
 lY8z4RCa4Z2sVmIwJX3oUhhu354ZXlXYxcV1DuZMToPEE6mM9Gt9Ig/frJ8dpcrQLiwNEVkFXWfFJ
 nLQ+uRO+EPggxZ7oBbO3wb7KzTbsy2vCOm/4nzmgEBB8AMEdiKEpQfmUZxywnQJonaW8=;
Received: from mail-ej1-f53.google.com ([209.85.218.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh5EC-000000001Fk-2D0L
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 13:21:01 +0000
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c598afac7ebso464301266b.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798204854; x=1798809654; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=;
 b=bbmRVdjPnClm7dFi8tD4Vd4C+rk1ziRELuIlifPHQOxDuZtWEcPg1r7X/4cD2mNvJu
 jnOZAkQe4DWfO1P7/aDjxFB5eamR1xUjweOIxL7vF87e0wePDn5Y0pGtWN74VfmZJOc0
 R/yJA4/uxms5lFFHJu24aL7D9IrfNEdpPwHr+kRsygEg37yKHkTDQe3VnL0bVfkcUEua
 mO4VpZZJYVQ54QHKuTUwAssuXr/UeQr/SoxcdSUCaU8DXmpq87sUEV2xyNKCg8uq1Yur
 5ciHUNO+9I2aMJiT3KrSeLWmCME0Z3MWx1sjtFrQJZZgO4wDtawWkcUIWUHszUq3imJ+
 jWtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798204854; x=1798809654;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=;
 b=udDnZUd5IuLrP1JuQGKVUl5rW2r9ILCpo+mu7bsbsxD1qmu4W2/OrZNJnUiJg0GKDv
 RILYZoqWq4hYDPaPCkDJyKuO2RXcsULhPTzePLV2Cni6wuG0TSVkYFEaV/XAzcZxptww
 gOVwDm8V0YV1/I5oG6oINl+w5tEzltsqeeXIRQ/qsJ4tgNBMor8g+dzz/oWmC0bwM26Z
 ETfJQHBg/D1Kl94Qrj9j6CM3zApZbRIw1EHOsGSKyxv7BG11nRVr+wwDj4gNpjCulZN0
 aHlyay4Ab54uYfA1hbpsNm/qRVk0xLMWm7smn88rHbHgqwPjoxsXIF73D5LcAiRj/Ufo
 aUlw==
X-Forwarded-Encrypted: i=1;
 AL+hErGN8tSntdeGnyBiqAO8q6XStay6fuCbmODefGu0Mjof+LlReKpKxxVVdUDo8LxPSD4phR7Mi0VrXlJjbMGKlb3M@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHw3/lucVoQ4iSAmYSjgEuTx7/MdZCPljJrfUvGGSjoy5P+CiOQ
 PAW8G2XIGsWg+rOsZWzkAQ+fVSN68hLocW785mBk76rW14b5PHqgN5Du
X-Gm-Gg: AZFdTZcYBfV5YHHiooLELEJsA1uWlfIRnhMSMNAIRwxgx9srT3lhiQM2Ag0mduPDo6L
 LWoq8ZhnwH3Zox4wodxMpu+gvIfsd3ZwzaTLp9McjtRmLhlhG4s32wm0n30mwc9foXvV5J3qd64
 6G2S64nQwNmOPdrMhk+iMwQyf1j5Gam4yrR+fEgAFA7R54jvsUGqgiAFhCVtYkbrFj/2HcY8GrD
 4jCRJdlknYD8U51VR1lS8Mvy012N0rXZr3xf7FKpwkpIlAopln0eWr48Rrn6CfcGuRg9odQ2dI5
 f2OKAxqv+LtvrTqnqy2beDO4OF9qdXdauYDIhdNkbAJyRW7kQ8qvqAPvjEXNlEFR6m1kY51DWEn
 +4002ekv7vGbi0O1B+Qr7ZzzkJLQQy2m3XR1eliIS0pnwazMzAMFFWK21cnqIlsQP+4JTmYCJFt
 GOX04lo0M3OxasY6AYkle53rFtvwm3oAFjoM5goqRE8FOb2NIRC0J2/AT0dqUlv9n3lrDqSeEyy
 TPPwvP1D/rSzAKOU22ZTlBOw0pSC9H/6Iga2UCa+EmMAhW6SuWmzxF/yQeiHW5cIkI2gf3s55ay
 54ZQ5NHtBDqC4Q9rTni38SovYiqAIxy8XDVhByFkPjnSi/m3NKmudlJfuO6PysEtaQ==
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id
 a640c23a62f3a-c59ea4cd657mr721051666b.0.1798204853642; 
 Fri, 25 Dec 2026 05:20:53 -0800 (PST)
Received: from archlinux.dubki.hse.ru ([31.77.236.36])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm521189166b.32.2026.12.25.05.20.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 05:20:53 -0800 (PST)
From: Kirill Vanzha <vanzha.kirill@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Fri, 25 Dec 2026 15:43:07 +0300
Message-ID: <20261225125358.560130-2-vanzha.kirill@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xh5EC-000000001Fk-2D0L
Subject: [f2fs-dev] [PATCH v2] f2fs: flush s_error_work on early mount
 failures
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Kirill Vanzha <vanzha.kirill@gmail.com>, lvc-project@linuxtesting.org,
 frank.li@vivo.com, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_fill_super() initializes s_error_work early, but the only
flush_work() on the mount failure paths sits at the stop_ckpt_thread
label.  Failure exits that jump to labels located after it in source
order skip the flush while still freeing raw_super and sbi, a pending
f2fs_record_error_work() can run afterwards and touch freed memory.
The same holds for sbi->devs: exits to free_devices and below destroy
the device list while the worker may still reach FDEV(i).bdev via
f2fs_commit_super() -> f2fs_hw_is_readonly().

A crafted image with a single-segment checkpoint area and zero-length
SIT/NAT/SSA areas passes sanity_check_area_boundary(), which makes
main_blkaddr == cp_blkaddr + 512.  f2fs_get_valid_checkpoint() then
reads checkpoint pack 2 at cp_blkaddr + 512,
f2fs_is_valid_blkaddr(META_GENERIC) rejects the address and calls
f2fs_handle_error(ERROR_INVALID_BLKADDR), which schedules
s_error_work.  Both checkpoint packs are unusable, the mount fails
with -EFSCORRUPTED, and the cleanup frees raw_super/sbi with the work
still queued.

Flush s_error_work at free_devices, before the device list is
destroyed, and at free_sb_buf, before raw_super and sbi are freed.
Also move INIT_WORK() above read_raw_super_block(), the
sb_set_blocksize() failure path jumps to free_sb_buf before the
current INIT_WORK() site flushing a never-initialized work.  On these
early failure paths no background threads are running and the error
worker does not requeue itself, so a plain flush_work() is sufficient
and preserves pending error recording.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: ca8b201f2854 ("f2fs: fix to avoid potential deadlock")
Cc: stable@vger.kernel.org
Signed-off-by: Kirill Vanzha <vanzha.kirill@gmail.com>
---
v2: Move flush_work() from stop_ckpt_thread to free_devices, so it
runs before destroy_device_list(), as suggested by Chao Yu

The patch is based on the bugfix/common branch of the f2fs development
tree:
https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/log/?h=bugfix/common

 fs/f2fs/super.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c8ed294ed74c..409960deefec 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -5326,6 +5326,7 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	init_f2fs_rwsem(&sbi->quota_sem);
 	init_waitqueue_head(&sbi->cp_wait);
 	spin_lock_init(&sbi->error_lock);
+	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 
 	for (i = 0; i < NR_INODE_TYPE; i++) {
 		INIT_LIST_HEAD(&sbi->inode_list[i]);
@@ -5356,7 +5357,6 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 		goto free_sb_buf;
 	}
 
-	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 	memcpy(sbi->errors, raw_super->s_errors, MAX_F2FS_ERRORS);
 	memcpy(sbi->stop_reason, raw_super->s_stop_reason, MAX_STOP_REASON);
 
@@ -5758,10 +5758,14 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	f2fs_destroy_segment_manager(sbi);
 stop_ckpt_thread:
 	f2fs_stop_ckpt_thread(sbi);
-	/* flush s_error_work before sbi destroy */
-	flush_work(&sbi->s_error_work);
 	f2fs_destroy_wq(sbi);
 free_devices:
+	/*
+	 * f2fs_record_error_work() may access sbi->devs via
+	 * f2fs_hw_is_readonly(), so flush s_error_work before
+	 * destroying the device list.
+	 */
+	flush_work(&sbi->s_error_work);
 	destroy_device_list(sbi);
 	kvfree(sbi->ckpt);
 free_compress_cache:
@@ -5789,6 +5793,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	/* no need to free dummy_enc_policy, we just keep it in ctx when failed */
 	swap(F2FS_CTX_INFO(ctx).dummy_enc_policy, F2FS_OPTION(sbi).dummy_enc_policy);
 free_sb_buf:
+	/*
+	 * s_error_work may be scheduled on early error paths that bypass
+	 * the flush at free_devices, flush it before freeing raw_super
+	 * and sbi.
+	 */
+	flush_work(&sbi->s_error_work);
 	kfree(raw_super);
 free_sbi:
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
-- 
2.56.1



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
