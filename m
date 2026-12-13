Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0284E606A327
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 04:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VIlCyHoF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HEmYHfpj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AQhJXfbg;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CP88G7Ab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=nHzIJwD38CW4PxnCLjBDlZa+736N1gFJmFs76NGcACY=; b=VIlCyHoFeIiUnnvnD/rabYMhXX
	mLYZkHcnaj85wLWOKpvFdHVMDkwTenaBt+QjizcFC54OLtg9LoqrAfsnodEq88gUP38zd3PkCEULW
	nFX9h12USpxxaWy3Bzj3I5BXqMLeaV+7A9ESMpvQ6aGm5CprTHFSDhXpOfwSGPMFrImE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcays-000000002Ub-32sb;
	Sun, 13 Dec 2026 04:14:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xcayr-000000002UU-0mVX
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 04:14:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YPlwkSWdbA2cKCQeDnPvXVp99dlTvZe0A9H5rKPdvig=; b=HEmYHfpjAHR/16/oi/RmkC+ENY
 hBibrDMXrkeBsYBm1NufxtVH78X8RLL1AK8RHz2219M/RX/EwVoP23i3JllSV6FcVkRRDafcis3W4
 +9ADNCIydDBYCoAEluj9IOndXdod6y4QMH7HZAJgPNjdrVbGv1WYFjCyqFPAojvhjrMw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YPlwkSWdbA2cKCQeDnPvXVp99dlTvZe0A9H5rKPdvig=; b=AQhJXfbgO6Z+k7KWu65jO67OTz
 uN6CkVMiuI30ps86Qze/d8ucaM6Cd1XHUrTQRtc2Y1mbCwthMxoMnM9t5ghKkTrfSqEytmoEreQfn
 Df81R6uJCjJ0AqODtAQv63F3g40hAhle37k6Q4CRsg6iMfrQRBFIqsquDUwXDd0q7BeI=;
Received: from mail-pj2-f4.google.com ([74.125.227.132])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcayq-000000005x3-3cvX
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 04:14:37 +0000
Received: by mail-pj2-f4.google.com with SMTP id
 d9443c01a7336-2f066a193bbso24428765ad.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 20:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797135271; x=1797740071; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YPlwkSWdbA2cKCQeDnPvXVp99dlTvZe0A9H5rKPdvig=;
 b=CP88G7AbeZSoxnwfBcmUkpm0O4VA5Go00Xlv4rFu4lHBCVheerl/CzzmObZpLayndV
 kYF9V26iz1bXJbhL2Ltn9IV8T0p3oq3mbobr1EkQV4fwGjkaggIMQjbnjMtKsxVocYhZ
 H3F+nUl9klUtyQjtFvQnKcumqt9FC1Xl4Tc9d6wZtCg8r5gCltFyAc++ZIHv0rnNwxWG
 ifYI4HFq6zYlsBXzhsxNHqmef9WzVMkMFfbh/ZS0DUqmSStRiwTHqkxu/vlS7osTzqbA
 TcjEf1stOZZ7z6Rwc596FDQNQj0oL5R1KKnHk9X4EpK5sKvHPe20Z+cki6THwtETy9g4
 yqFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797135271; x=1797740071;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YPlwkSWdbA2cKCQeDnPvXVp99dlTvZe0A9H5rKPdvig=;
 b=zt8iWFyKFg2YYvIrsQip+kr4o+g9MG04mSFPQbRZr1CcbK6xfMsjXpIzGqYH5Ro8Hz
 T/AXNWrV1OL3Y14VBpIlR+zy2PqZudTa/UMvUl9hRG47YQUKh5BV1VZUTSU6iszv3NSx
 F48fYrAomY9s2pw+SzmPiwjSEXOXCbcH18YUYcI3jQvUKcYkqYCNBxMsX9fQxJwdcYKG
 xTe1V7xKTLbMMcW66uls2CKJe5BHo0nHxbqj8YdxBTAQJVTuh/138HUpPySgr3om3y8+
 DZWTPUbR6xsr8uxVGUjRGgx4NBJU0TMdVXOquR+t9zqyD+wo9QkaXmKJxe4UFj5pHJk2
 Oshg==
X-Gm-Message-State: AB4q+uHC7oA5SqRYnruEZiJLf2tcqiG30Baxlj/cJoswEbrzq78dVEKp
 LtgVs+kfZTUjPcsaVaFq5XLbMJHlNe6ZEHSfXtzR7udFsF8m7VK5C6Pk4cRopHIVWU4=
X-Gm-Gg: AZFdTZfOxGllenRX6wd14wSbb5UbPlyIpkDDfI96hi+JNDs+FgOGfCPc6BwEVgtFILP
 s/Uh/nKW/rOEZbAIQPUmQO0X5QmWjevucuXlXw4VjGNXxKwBWytS9D+gspm1AXj4ZXqxlsHvxOf
 Dons+P28YSyzKFaGkNbdm7qryzElnOMCdYwc8N5uFVtWN4a3obn5x6Et7IjrPEbVt+KfRuXP4lT
 UfY2CBf+p7FfJTP6ZYxbWqYCoGvV6jRkt3Ck32Cct8imnHTyU+5TQvRAvRrbu7KHN8gEYXZlqHx
 ZKwaqIzTVaTeXqnlWlIALBpthG8ZsPNoWb/m2cDgmZIED6n/uNCYa8g3RXlQYw7TTgS1IbFkpoh
 iwOUkui+/Un1SdG4P5S3bG4NldFMwn8gWIOjrBBGX1sQKcsrQnJ+xcS+IsvFeyO5zc3Ve6mOhq1
 EtSYxiYINRfyH8PWpUEmsuGkuwE+rABpPAYtG8uKg9km3qjcxl+SMZqtedOjDqEBjyK5sGYKE0O
 6Ko7iVQ8A+z4JL3xr9s5BqfbweN36GaIUUzFJriUM+yZkVDBbUntYZEKo+3q0+lBNeptSzOBNK1
 4qdrVUk5unfnNNnGsSOfw7tiGN57UmJWrFDrdP5Bhw==
X-Received: by 2002:a17:902:ec82:b0:2f0:41c7:9a3c with SMTP id
 d9443c01a7336-2f49f389176mr26769395ad.8.1797135271074; 
 Sat, 12 Dec 2026 20:14:31 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b9d175sm11120935ad.68.2026.12.12.20.14.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 20:14:30 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Sun, 13 Dec 2026 04:14:26 +0000
Message-Id: <20261213041426.918348-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211124813.719943-1-yifeichu24@gmail.com>
References: <20261211124813.719943-1-yifeichu24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xcayq-000000005x3-3cvX
Subject: [f2fs-dev] [PATCH v3] f2fs: log a failed symlink rollback
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 Yifei Chu <yifeichu24@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When page_symlink() or fscrypt_encrypt_symlink() fails, f2fs_symlink()
takes the name back with __do_unlink().  When that fails -- cp_error,
quota, or no orphan inode slot -- the code keeps the dentry consistent
and deliberately leaves a broken symlink behind, but the failure itself
is not recorded anywhere: the branch has a comment and no log.

Add an f2fs_warn() with the error, so a rollback that failed is visible
in dmesg.  No behaviour change.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/f2fs/namei.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index aaf5d98..1c0911f 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -742,6 +742,8 @@ out:
 unlink_free_inode:
 	ret = __do_unlink(dir, inode, &dentry->d_name);
 	if (ret) {
+		f2fs_warn(sbi, "%s: failed to roll back symlink (ino=%llx, err=%d)",
+			  __func__, inode->i_ino, ret);
 		/* Give up and leave a broken symlink. */
 		d_instantiate_new(dentry, inode);
 		goto out;


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
