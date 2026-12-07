Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA73606A68D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 23:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SDR4fQX9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L7chGoIx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H0Sm8z3k;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5Er29B3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=c+KJrSEvGCm8UReJeZYwojVkKG+QGNw3W43tELWkDp4=; b=SDR4fQX9Of3RGQ+FTLvuyo7/qu
	gb47/ry8riW6ISVxalWZNPf4ipv6CrirLseMmB+T7stwZDgPYRMfnoj1olCnGDqpQ7xxnjCWrAba8
	U/eROzJQrxHAZkq9aUAXtW//L9O5C4VZvPfbWv5pwax32VxuQgQRS9A3ZYvGdo+tJyf0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaiVn-000000002EU-208L;
	Mon, 07 Dec 2026 23:52:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xaiVm-000000002EO-1Cjr
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 23:52:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WvUlOeDanurqLbDS6/09GivlgebJIQFHQ91QWYUQty8=; b=L7chGoIxUZdB+AK3PUbXT9UHT9
 SqfiGTcg2F1JvIrya0PT1QW9mqBOewyxSivdJiGOFH7xjv1cDGrohZHFIEGfF4mfwzvbGyL3Nk1UN
 UugGy2L42Rn1eUsSM6xuPIr/HkU9H4fTdQvV/PlKZWl2htCjwzjxxaczEVXLkMtY2da0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WvUlOeDanurqLbDS6/09GivlgebJIQFHQ91QWYUQty8=; b=H0Sm8z3kL04P2CZpGmh2wr1Vdc
 FdoeJoHroDjuAXr0gwf5m1bj77v9awdw0DKvYiQjFKUjb7JqfS/JrDRYtOvk/vgLbPm8Fb/q9l8tz
 X1UoDN8e1hUa4yozFHsC32sq/6K+0OMtN8i/bHUp1fjTYYUkvzA144owFebYOFQpUKn4=;
Received: from mail-dl2-f4.google.com ([74.125.229.132])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaiVk-000000005DH-3vvl
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 23:52:50 +0000
Received: by mail-dl2-f4.google.com with SMTP id
 a92af1059eb24-1b5e3f5d33eso1325176c88.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 15:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796687563; x=1797292363; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WvUlOeDanurqLbDS6/09GivlgebJIQFHQ91QWYUQty8=;
 b=G5Er29B3CMcUI3ucUcLGe+I+kZ4p1txWX8iZ/zwjnFWwIdNhsnJoWVJnzb53X7tFWe
 SH2IORYXjtTVpGLbU1DCI7+1nDNX8fkvpZ7rlaDenkiRYg3iH1eRdETLYQXhOowXUOyt
 WCP5GUab1SAxp4twGEuLpaYMv3caQ5h2EVXhSa2wJHubqT/HeQ2/syqSaTNLLJ2nYHnA
 61e2Q4ykMWlfyPUBQ6pdBHx2uinSxiotkAQN5n3KHWfu5UKufA1HM9CcSJOoVr2H7PJK
 oaOjMxBOEwdu99k+8kqM0lP0043tppUfSG5Y2vse+WNEYoOqgepWo3CRtcDkkW54wF8Y
 CK4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796687563; x=1797292363;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WvUlOeDanurqLbDS6/09GivlgebJIQFHQ91QWYUQty8=;
 b=1K+7ZX7WYNdfzwBzwdwLlVI8BawQDt7haKb6ILmNTAQe1HuJTvHE6eltWqrLsyQNgW
 AUap3MWe4Srxvi/4m8m11uMZb2BwmAc/d4rUdjh8f4JgzKTqfr1TA0bz5Nqi3CBQ3kJ3
 Fg0gEe0xcx9ZEK8w47QChTQIrkVerenXBPJHYTABbuUIQYQiqqszoFU3PWZwKVyp/yLQ
 1iAPN8P+Hd0nBUk2TIBW8yHdm2AZU64rBu/XXVna8n2j1EbJTw2l/PSaC/b4L/dipcKJ
 B2dI43nGuWpPp/fKr8YA8HZtaaBo/SPhxBICOEn1lQiOje7S9rpNY9JDyJV/tPWIfhtp
 r7jw==
X-Forwarded-Encrypted: i=1;
 AL+hErEDarM/jN6rDqCKZaCc32ytTwwX40KaMOaP68V2j5WE9waceQQXUC6Y2OAAbXxD4pb8il87b02EpGvbZJyUgsZs@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8BJMD1sCrZ88NE0VFKZVYGE8AjyX7zKMmLzQzKgBBR3CBszCGz
 8NYwHoCU+yk23OfPDC/SQptBG9ib7OLI4hHl8CvOkyyIoCX/0TMbQonB5FymX3b/iIKeaw==
X-Gm-Gg: AZFdTZd+dF9QVW+KSgEd1zfOueI01UbidD6/em94Q1Kneao4HUr84lveXGPdjBcgsH9
 XjDcNZBrMaHIFSfR9AKHUS10AVp1TILjgE/ap2TNBM+DTIc4ffx7s7xBQCVBUjPys9JgJu4ht4Q
 qJTZweoSGBTcpEHhAk4+nceJmsSaQcFvnbE0ktj/tRwig09AYTJpt77f8yZR3xda6/UW3w/K7Ul
 6d55XOeJNvl7N/b/dxsr94+l2mSMWtXaL781vXovF+DjFypUhAsDGreWYJjZ2MY4QdJ/V7RcFIs
 wfjsyZN0zpxts9P68TD31HPuLejvsuMwceLlzpNnsrfu3cLP9slhVCr6vT4lTy5ZGZbWU94ANxJ
 KtMZni5H1oUUTLle/SBF+MjeAiqUGjPzQ469V+rCg96ocFV6DAWpNYVgNHvB8/QSG9R0B71jEWr
 rIRS1faQR45ktaH3g+tFWIi7JUwX/h7gu0Oh9NqbgJ8+G7PaSylFJvcOSxummHQzhwLJ0cVoDIR
 c1QZyFiHrdIcgE1TpQyJPE4S+fP/8KB0SvTaQE9P85eCSmuHAdC6x3Ussn+x6OYyUxHye32gCTE
 zCN0T14SoJcqyQ0I84Fipl9aNAUQLcV0LttwCNcpsKiTJWj1rZSUUxNgG+dxDWBjnyvymQnpgew
 I+AaptF7dyNgdcHm6UAGgLBuGZqBPY9b9+fxWhjzO
X-Received: by 2002:a05:701b:240f:b0:177:9a5b:a89 with SMTP id
 a92af1059eb24-1b5d7103a66mr11652557c88.29.1796687563128; 
 Mon, 07 Dec 2026 15:52:43 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm39328319c88.1.2026.12.07.15.52.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 15:52:42 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Mon,  7 Dec 2026 23:52:31 +0000
Message-ID: <20261207235233.26615-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207235233.26615-1-dennylin0707@gmail.com>
References: <20261207235233.26615-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xaiVk-000000005DH-3vvl
Subject: [f2fs-dev] [PATCH v3 1/3] f2fs: require write permission for
 F2FS_IOC_SET_PIN_FILE
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, dennylin0707@gmail.com, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS_IOC_SET_PIN_FILE does not check who the caller is. Any user who
can open a file, even read-only, can:

 - pin it while it has no data blocks, after which writes that extend
   the file fail with -EIO;
 - unpin it, so that garbage collection may move blocks that a user of
   F2FS_IOC_SET_PIN_FILE expects to stay in place.

The ioctl checked inode_owner_or_capable() when it was added. Commit
aff7b628ac2d ("f2fs: set pin_file under CAP_SYS_ADMIN") replaced that
with a CAP_SYS_ADMIN check, and commit b13bdf03bb80 ("f2fs: allow all
the users to pin a file") then removed the CAP_SYS_ADMIN check, leaving
the ioctl without any permission check.

Require write permission on the inode. Users can still pin files that
they can write to.

Fixes: b13bdf03bb80 ("f2fs: allow all the users to pin a file")
Suggested-by: Chao Yu <chao@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/f2fs/file.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2c0f5083313..cfd24a5fa271 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3664,6 +3664,9 @@ static int f2fs_ioc_set_pin_file(struct file *filp, unsigned long arg)
 	if (!pin && IS_DEVICE_ALIASING(inode))
 		return -EOPNOTSUPP;
 
+	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
+		return -EACCES;
+
 	ret = mnt_want_write_file(filp);
 	if (ret)
 		return ret;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
