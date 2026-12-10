Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A55606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hVEVUPjW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=F52I7s4b;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WCSxLUsf;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1yUBnKT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=EOuhRchdCrCVPpwjL62JUQ26sy7YDFCPh/iduccvqdw=; b=hVEVUPjWY72u4wKmjhteiXWDLY
	KpA8LX7i4IjFcHsa5J2hbZ6xJaGTRlzRowKfSUFVHKlAohQLbp9tssLB9SYhxeIjEF1gYu2zBcoLe
	zn+D2ZmBooiG/iMM8GZVfZrnV+zTSEKodSj9PgUEHaM1Qfk3YBdOmSDyh+Ke97ybzag4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZCf-000000002Zm-28zD;
	Thu, 10 Dec 2026 08:08:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xbZCe-000000002Zf-2S4x
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KhXzLRQdNbnB0c11qg/01hWeCQ09XU6LDRj7AQKh28w=; b=F52I7s4bF1x0fw3wK9kOztsjOJ
 MPrywywJAwfIk0Bea1JNSSVKCxYTl19r9fvxzxahJ0O4vzbYrge5JPn1adDlu0FUZoe8FOOsyhcWe
 FegNigi+4gb/uja9lZxMuuzBgSYJj532OTckof1SyOrCgHNDpELBu62jpm48um8xOJDo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KhXzLRQdNbnB0c11qg/01hWeCQ09XU6LDRj7AQKh28w=; b=WCSxLUsfUuKTpA2cKZDlI/Ud8R
 QjF8a5XhIhlv1b4hWk127t2k+2luYs0NObj1S/dbFii+nZWIlmuprQ0W8pwQ48WBUsuJGKhi/4EYM
 h8vDVTNQdMtW3MpYqaa04icm++9M2zf21gvwo+uOlXkKjlefBCYbLiuKteRNFT3pivcU=;
Received: from mail-pj2-f3.google.com ([74.125.227.131])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbZCd-000000004LR-3chf
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:36 +0000
Received: by mail-pj2-f3.google.com with SMTP id
 98e67ed59e1d1-3b52896ae66so863528a91.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 00:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796890110; x=1797494910; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KhXzLRQdNbnB0c11qg/01hWeCQ09XU6LDRj7AQKh28w=;
 b=e1yUBnKTMCmu7tclcW7prnX5gSKvba9ra02YX8b7pxr969nkmjSwkgeELTh2LOZLuP
 lA2YSmLgh/Jn/ebkgNsLC6765OY499ijxNPj6/f/HUBvK8urOSgUDYPGJQcZeboi30/1
 RnRwAOyFKQGNr7cukjR9Y/B5mSkTw603kjiH1C4PnPWqhx/IetAOeHqxIUNKw3C5jxKZ
 JbK7o8DaO3tc0rsV7iC8xSipsXZrxV6zjxavD43Z2SfpYlw1JBFf+WgvIyigJ7pZc1AV
 ZQ4zMRf29+JO1neCjN/gobYEFCLsne/IySsOlwAcKoZhdUd5ZJEKVJ+6w8kWIEZvm3T8
 zhpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796890110; x=1797494910;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KhXzLRQdNbnB0c11qg/01hWeCQ09XU6LDRj7AQKh28w=;
 b=JITH0wtgEUIeqZMZr5bs8CGqfpNktxxiNOqKZIAz46CwwHMWCQNsR8NXFO2oT9jnnJ
 GwIbkSEB8ZLs9WENzKwYDMTjvccEWeWtw1IP8kKNFfTcLWvV/IMdzkLMGrI9nIRtsuAt
 YdDYGKtuYIN7H9RSh/z4EJEllToRAhNQ7LBRxFBq/YFpWjhMEZa0dE0p/hUnHIgwLDmj
 SsA0SVANbPmm4ncD394x5t3TXcgazx+V5lnu5p392UC607ru0n5Zu+TT9KavjTYLw34z
 r3rSxOlhwRZvfJnYsKSQobLYMj4P2sBd/7rl2LiIUJskJg4EA+As9t3jAQGSUda77ND0
 oG0g==
X-Gm-Message-State: AB4q+uGE4mMeFbyJyovNnduy/vfiRm2BuUTj4m0oZvUzcuuu9jxmj7Kz
 4cWfUC78i76OT+pWjS6Oq+TdazvsQoAdF9AQlMZqrFoozlM7u9d082LJ5yzmTWrBMpG9Mw==
X-Gm-Gg: AZFdTZd/AZZn0yTB8yShp1xv23OqawxCiOZqr5jYSom6IMgYxiKGxlkZ0ZYyjAIrXl0
 ZdX8ynCYAl+c8S86KQi+i5CSvIMc+miEcYKZZI/nEdMTmFSXhFkyAyrhlRra4czLicFCLWSuaKT
 H3E7Kpv8o9jAafIH+AiKMt7RguK4eLcHWT30VCqccDYW6rSDfcKh6+eNF/576tLtVq7nH0lEb2t
 p3cfBbNbmq1ocR8QEi2lAS5r+HF4cSmAolGv4p2tUpA4u3KEsXOIki1jzDKzN0Zh63AoU4UmpaD
 1Yhdoxgd2Mh9snfrWDBA4GfCSmQuYLdQAQlWKvvRKHBuL6KjmAn8dZBbufj8LMdWRPlTqVogtyb
 NQNxsFIdEcEecMc67bVgIgSuNa59f66sET0w66VYRA9p5liWIUy6kuCkHlxuVe1wYqNQv87JIWS
 r82puZYwjCV5+V4h0ds+kGFWBbJ8weyTgQ9RF2LSSG+nQRli6a0P1MoAW92nf95TXTR21KY5cBk
 y8oRMsesMUsRISEYLT8M+MRMQOXCpDN6w2X9fzIXzyMt7N3pNhCNB+5gaJIvvk321A173RD6vUr
 seJCw5Gdzpaf3saXTKKaQNOz50dS5WBycIH7cfmLog==
X-Received: by 2002:a17:90b:2ec4:b0:3a8:185:cf40 with SMTP id
 98e67ed59e1d1-3b86f35a79dmr5014660a91.10.1796890110099; 
 Thu, 10 Dec 2026 00:08:30 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:08:29 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Thu, 10 Dec 2026 08:08:20 +0000
Message-Id: <20261210080820.538533-4-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080820.538533-1-yifeichu24@gmail.com>
References: <20261210080820.538533-1-yifeichu24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xbZCd-000000004LR-3chf
Subject: [f2fs-dev] [PATCH 3/3] f2fs: report a failed sync in f2fs_unlink()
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

On a dirsync mount f2fs_unlink() calls f2fs_sync_fs() to make the deletion
durable and then drops its return value, so the operation that hit the
failure does not report it.

f2fs_sync_fs() does not only fail when writing the checkpoint: it also
returns -EAGAIN before trying, while post-recovery work is still in
progress.  Any non-zero return means the deletion is not known to be
durable, which is what this call site has to report.

Observed on 7.2.4 with the block layer failing writes (fail_make_request,
probability 100): the sync call returned -EIO and unlink(2) returned 0.

Returning the error from ->unlink() is not an option here: the directory
entry is already gone, and vfs_unlink() skips dont_mount(),
detach_mounts(), fsnotify_link_count() and d_delete() when ->unlink()
fails, which would leave a dentry in the cache that no longer matches the
directory.  Report the failed sync with the inode involved, so the
operation that hit it can be identified.

This only covers ->unlink().  The other IS_DIRSYNC call sites keep the
previous best-effort behaviour on purpose: for create/link/mkdir/mknod the
object exists after the failure and reporting an error there changes the
retry semantics of those syscalls, which deserves its own patch.

Fixes: b7e1d800031c ("f2fs: implement -o dirsync")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

---
 fs/f2fs/namei.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 451a0ed..edb78d9 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -622,8 +622,21 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 	if (IS_ENABLED(CONFIG_UNICODE) && IS_CASEFOLDED(dir))
 		d_invalidate(dentry);
 
-	if (IS_DIRSYNC(dir))
-		f2fs_sync_fs(sbi->sb, 1);
+	if (IS_DIRSYNC(dir)) {
+		int ret = f2fs_sync_fs(sbi->sb, 1);
+
+		/*
+		 * The entry is already gone, so ->unlink() must not fail: on
+		 * error vfs_unlink() skips dont_mount(), detach_mounts(),
+		 * fsnotify_link_count() and d_delete(), leaving a dentry in the
+		 * cache that no longer matches the directory.  Report the failed
+		 * sync instead of returning an error.
+		 */
+		if (ret)
+			f2fs_err_ratelimited(sbi,
+					     "%s: failed to sync after unlink (ino=%llx, err=%d)",
+					     __func__, dir->i_ino, ret);
+	}
 
 	goto out;
 corrupted:


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
