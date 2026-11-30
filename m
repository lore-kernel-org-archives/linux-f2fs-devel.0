Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA160606A325
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eFspBYTG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JJ/Ae+3/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QfBg/7pg;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCmL4Kk5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=IWEVHaS3NkS64+fgqtZ0RRfD/3g4CGg9U8DMWNFVjRU=; b=eFspBYTGRxVK8+jEkKfwnsKJPi
	kvvxJboNqVVGx89fWuDnb7/k/be6SYCL3oXQW9MAZwTv1Kx2v8W+mX2EjOiZxOLn3kxkgAVmZ4MjV
	nF2KzCk361FBi6ienjDN/Y7RttAcyfoTEZxc4OkXqKYJnUbNM8SJ3+j2E0DrnZF7TcRU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xY4qG-000000007Ke-2fhw;
	Mon, 30 Nov 2026 17:07:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <vanzha.kirill@gmail.com>) id 1xY4qE-000000007KV-3q3l
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:07:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cfnXvviFz9mf1kvovRS8Hceb1o9AK1VxWbrdmRDSjRE=; b=JJ/Ae+3/II9tqxHsgy1M+vvHtd
 G0wGeiCqVgjvm/wIp0wDPab574IMMO1sz7KygJXWoGIXQOl/oN6qbmQMe/Z/yA89I6Y0/t24HNifP
 Sa1k4XdzcReBPO15/spfnT7vOGLX6wfbIl7yQ35macfhlDlIVs8ptMxQRTTmRbR4IZU4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cfnXvviFz9mf1kvovRS8Hceb1o9AK1VxWbrdmRDSjRE=; b=QfBg/7pg+2DZO9BFGdgNi/3rQY
 yXNe+DB0GDXX4cQX8ubYDnBXyXvzwv3rLclg+IbpyhdI6+C7DMpiGnCKTgHDP7iGlJ2jgU0oCm/vn
 za+VCptvMCVOz+1wTLp4nsyfU0xWsTPFr3DKp4UucQTuTwM2pevQUzkCwB2HDc3MFB9E=;
Received: from mail-lj1-f175.google.com ([209.85.208.175])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY4qD-000000004yj-2g4P
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:07:02 +0000
Received: by mail-lj1-f175.google.com with SMTP id
 38308e7fff4ca-3ae854fd0f5so82910761fa.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796058415; x=1796663215; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cfnXvviFz9mf1kvovRS8Hceb1o9AK1VxWbrdmRDSjRE=;
 b=OCmL4Kk54JaAl8L/R+qjYw+09BiPpm8vlJTzR2P3Nx6VuDBiSES3/x3o+LKCU6gIDW
 wpQ0dWK519zb2saA0+AJHYKSooMqvJ2tHK/lmqmSAyTQ8ouHGAZaWHCyXSsYtduZcd9f
 nb6WdnauebgX6TA68xYZ9qK88hZSP4iB5Zj4fgqw5SwmqenHpN//e73wU1uLwI9oe7ZP
 4xRauKfBwi+GFfw3kOq7LbE9hGxQ5Le/Y4dMQItVdJozTlN9y9QacoTtFlsNdiInYHaP
 nAeyjtwHqT+nNmtj1BRPst/y/XiBRZDpVO3RNYDZWfxVIKgCFQDg7ltVjhxLXpLfYUcq
 H4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058415; x=1796663215;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cfnXvviFz9mf1kvovRS8Hceb1o9AK1VxWbrdmRDSjRE=;
 b=VQJbsZbwy6dBX01dwNOYWCOaZiUZf8bGh1b0+XJaeU/8WJCUAeFc3rFxU5TMu7Kjy/
 nViA8lM45aMVQE7Kh4/Z39ymt0umIdy+gkZFLDgDqC5Axm/GbkVJn8dI5Vw1nbaH2+6I
 9f7JyzrpbQd78sIyBUOgtjo6VRYLpAj5vpXamXnAhk3Yi4Z3ktmwLIpZYhamkM6EAaav
 fNddj2W/l0nNePVsV+WYn/kZkqCk5W+Fkq1psa9rCxN2wVxUmTDr6zZmK6n0SzEI8v/V
 qrICTVkicfOI7oQJ0HdbhN60fKIM1Eo8uJ6dd6QctChnhdWxhaCv0U7Nevj07fkbrJFD
 6Qcg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbFfhbmfjo1lu5VxrClMtRi2T5teKWa3p2B7gQMaY/QZUqhCRZiYXzPoitwrCzcyBKOVmxb5YgmtNQ+GAUKwfT@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9ekszsZsPt1MUHimfzM4Fbaykzahp22Wr8QV3CwUmY6bVnyRuT
 hpf7nhgUrCKk04OkLNS79pSddFpPDPQikF6hjVcVx7IwDq8tdBMsW1wF
X-Gm-Gg: AZFdTZfVn+5mulMZH9XRNU/i51HCnNrL4ZVmvLEv3yLgM+KySvT9yIP9R120qFcXIrW
 LKlAs/DdVUHgm5FXLMRJcdoM4qGJO9OTjSBosI5tqFIxVhmG94WdF1lwUIgKBT0we9C5uWAjwFy
 Y0GWk7pq0m1zzAlYoiXlh13ROy0rolI8Q9O/f3ilYfi03umxMBlSbRpUb0dt1H9NNeLlls9sYT8
 VCHTtNyOQov6IWVyzys/dsN2yewEQPNZJCJho+vFI3ilWTdkYNq2Kzzs2O5K2yhCcwqqDVnydnZ
 9hiwf1sc7VhvTiWqAy7PZng5QlGI2wdi9bx0Fs9dy7JuyY/cXo4ei7SX9OK1yJjfeSqQDmZuSm/
 q32fjRtkj/GrTs/sF8p7bOdN1+YOPOF+HSVn5L5W1Ln3AFgU/dl9p9af7/USGcmp97ZrRN+D9xK
 Qc2nPf86iAnSA0BfACJ8heJjs+OrS2DIM2WdrEYkAORDChquSH+08ElsTTCUa2HZTdeSEVgbymz
 +2VvLyDl4aXIkQcCokHaEMP1M68Bj8k5Kkv2eZfmDByE8PAoC31anLpY0to0VF1fP6XUlR6UaMf
 bYTQa57+2Z03cWvkTY/lLjDpMLT78kw=
X-Received: by 2002:a05:651c:418c:b0:3ab:716d:6406 with SMTP id
 38308e7fff4ca-3ae7f9f4057mr74302401fa.17.1796058414677; 
 Mon, 30 Nov 2026 09:06:54 -0800 (PST)
Received: from archlinux ([92.36.107.34]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae805575aasm85403981fa.33.2026.11.30.09.06.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:06:54 -0800 (PST)
From: Kirill Vanzha <vanzha.kirill@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Mon, 30 Nov 2026 20:06:11 +0300
Message-ID: <20261130170615.150247-2-vanzha.kirill@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xY4qD-000000004yj-2g4P
Subject: [f2fs-dev] [PATCH] f2fs: flush s_error_work on early mount failures
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-f2fs-devel@lists.sourceforge.net,
 Kirill Vanzha <vanzha.kirill@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, frank.li@vivo.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,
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

A crafted image with a single-segment checkpoint area and zero-length
SIT/NAT/SSA areas passes sanity_check_area_boundary(), which makes
main_blkaddr == cp_blkaddr + 512.  f2fs_get_valid_checkpoint() then
reads checkpoint pack 2 at cp_blkaddr + 512,
f2fs_is_valid_blkaddr(META_GENERIC) rejects the address and calls
f2fs_handle_error(ERROR_INVALID_BLKADDR), which schedules
s_error_work.  Both checkpoint packs are unusable, the mount fails
with -EFSCORRUPTED, and the cleanup frees raw_super/sbi with the work
still queued.

Flush s_error_work at free_sb_buf before raw_super and sbi are freed.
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
The patch is based on the bugfix/common branch of the f2fs development
tree:
https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/log/?h=bugfix/common
 fs/f2fs/super.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 0cbcc1bc9c42..e300e5445641 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -5245,6 +5245,7 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	init_f2fs_rwsem(&sbi->quota_sem);
 	init_waitqueue_head(&sbi->cp_wait);
 	spin_lock_init(&sbi->error_lock);
+	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 
 	for (i = 0; i < NR_INODE_TYPE; i++) {
 		INIT_LIST_HEAD(&sbi->inode_list[i]);
@@ -5268,7 +5269,6 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 		goto free_sb_buf;
 	}
 
-	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 	memcpy(sbi->errors, raw_super->s_errors, MAX_F2FS_ERRORS);
 	memcpy(sbi->stop_reason, raw_super->s_stop_reason, MAX_STOP_REASON);
 
@@ -5702,6 +5702,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	/* no need to free dummy_enc_policy, we just keep it in ctx when failed */
 	swap(F2FS_CTX_INFO(ctx).dummy_enc_policy, F2FS_OPTION(sbi).dummy_enc_policy);
 free_sb_buf:
+	/*
+	 * s_error_work may be scheduled on early error paths that bypass
+	 * stop_ckpt_thread's flush, make sure it is flushed before
+	 * freeing raw_super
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
