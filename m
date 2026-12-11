Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BCA606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MG9Cp2VF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HvdPfIHM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BHGWbrnB;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BxS2KOyK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=AH+c4yBLSwChgOGULmyEMW13hPdNwBytaq+XIqhN14k=; b=MG9Cp2VFMRtAsWUGMXntlhT/8a
	cT2aq7LaDIedJR5qMODJxfruVRoQzORhoDI15fNq4I+CCKZy8V8vBT1vo7x5FXYDsHXi6OKuc7aYl
	NXK85oiTx9f4U6i3UODK6DNupMBXSA68UCqeg0h40Iwovn7N95UhPtB5n3p5mdcIonhY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xc038-0000000083I-3XPv;
	Fri, 11 Dec 2026 12:48:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xc033-00000000839-22YR
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 12:48:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=; b=HvdPfIHMIVz3/aBoiDdi8BiUEp
 7awrXjaXINknP3/qgAZNM8k+39IuZQOwnVG1xbD7k3Qtbuvc3pwPJxuOg5DTpBFJ0s+c8pn1i+qZx
 7QiKC1sTBJOmJ7j1dExe6l4CNIgUhlHMo7WS1613D/lnbZXXJ153U86za15q3GYQg1Us=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=; b=BHGWbrnBnNiR814BbmcNufRfWB
 GFXaR/B8WSQXamN8hJMIoBmlPbwn1OMK5VZHn2F+zGPKgD6dr31AxCKKLGGKvcp+7IjaH9+TtKfbd
 xE7CxQu7ZbM3tgrNrg8SZiL+ykVFMAsSkU56jsdxUh/sANDfWKscEfhK+UvllZjCRHYA=;
Received: from mail-pi2-f9.google.com ([74.125.227.201])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc033-0000000072q-0LQS
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 12:48:29 +0000
Received: by mail-pi2-f9.google.com with SMTP id
 41be03b00d2f7-cdd9779aac8so209068a12.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 04:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796993303; x=1797598103; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=;
 b=BxS2KOyKdCOzfC2h0JxMmKCNyzH7zlMW2xxDWHCclDAEAY8g5GG1gGJQHtmb1/c8w/
 186t3/bm9Kkn2nKHBY8ZBYQxL4V8gV4eXF3YXDCLHTp3TP6OWXzBMSXVBlE0Mtq7vJ4D
 oWQ8p+Ia8asxp43bD6+8EjDBLfGCCpro6ee9LTTg/LpqP7+BFy0r+evVFAdkxu9Xaeom
 DTpzop4aeN84i+s21J6EvrNKPTLnuuBwaCEnEhaxSisfr04ZqDIJXOxgS6thVlXcQqPs
 2ex7pb+PvrX47h6y1U4UiIwCO57Gmbocf+2cXqgUJB+blx1/U0y3wHuwGxhtq6KWqJEu
 ctQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796993303; x=1797598103;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=;
 b=fcd8MR7ThauZfj0+wLVnQ/9v5q71K2iquOerTaY0YiZMh3E1dduuKM/RIe4yjGLRfS
 cdtcsWD1PaZYshRFvwPFpvQcPuSE9OCIekDW9oYoLHhT9maV88UrCK5ty/rw0puk5AGD
 +LMaI0Ia8Rbe1imWBB0J5Mp3FDfou7jRJGATNcdyCgoSNV/wlORnmq+F0b2K+EB1Kk3C
 p+1F+5/z5tSIXMo3wYRs9L3tb7d3kogyoVgb6IebDw6MM/tMikkdS8pnIXhiHRbrSVRf
 kKzr6pWsQFP9nnBtXQmp6CY/sK1d4/o+ScYcajiDVLOSS1gZFoSXXIMxJznunVTX6ozT
 BlRg==
X-Gm-Message-State: APuU4Z+1PabGerQt2YUI0D2sjNhn/iMjLB2YcQy7/Setsp9xTrQ6mmsv
 tVlyPAeepi7VP0FA27WWkE/XJHLCbnkBwOngn8knTe88Wiz2qPQI2bgTgO9V9rovMGk=
X-Gm-Gg: AZFdTZeGTQC5ygui0Q4w5X5qo669d2gSaPpLlNaTOwcOFsqRlc14Ve8CpLY/i9IJPkZ
 5sl+oVNobye+YhmsUax1WU+11o9nxNjOfWWi03pb6KBueoHvhQIbF+1HNzO22/vilx6diehhqge
 TpLUZDQVo7OA64cBuTd6AsirWiepXTkxjI+eCxoz9vsVL97lYRYQJ5wdaPlsEOygMs//p36EdTL
 ze4y5Y1WyPF1/aSemNkz6U7SSYyk86UCtTTnIOugNGibopLnipK7fFnr8cUAjUfSzH05USPjnC4
 6whf5XutSHla8g/Gcm90yDVfl3Y+VlKFGII51t5jBxSddY8LWxYF1HMzsS2qUhkZwdNvI+xrhKe
 do3qPQid1xZUlk0ffCLrTNALE6j3FSxrHUTX4dKqYwlP/QDWYRetmp8hDunBp2BOXRtT9kF+RlS
 0YNtftSSkP4DIn6nzhT9u97YjOZlUc2xCFhixoSWQ+HjcP5zcxRnxS3VmfzIO77L5qq/kFOWmb4
 vt8/4A4fxhBwBBchhNBq22s04mAbKAnlIXfqMGz+0HftS2wDy4AWVYycQVMyCNmjq1L7L823RYq
 /F3tsTtB9IXGU1+O6DwZ9RBHBJlUO7IgSlSpqe+yTg==
X-Received: by 2002:a05:6a00:14d3:b0:8e4:342b:5f12 with SMTP id
 d2e1a72fcca58-8e7c3fb2dcdmr2562328b3a.1.1796993303270; 
 Fri, 11 Dec 2026 04:48:23 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e8be0859casm551981b3a.27.2026.12.11.04.48.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:48:22 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Fri, 11 Dec 2026 12:48:13 +0000
Message-Id: <20261211124813.719943-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211124813.719943-1-yifeichu24@gmail.com>
References: <20261211124813.719943-1-yifeichu24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xc033-0000000072q-0LQS
Subject: [f2fs-dev] [PATCH v2 2/2] f2fs: don't hide a failed symlink rollback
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
 stable@vger.kernel.org, Yifei Chu <yifeichu24@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When page_symlink() or fscrypt_encrypt_symlink() fails, the inode is
already linked and the dentry instantiated, so f2fs_symlink() calls
f2fs_unlink() to take the name back.  The return value is discarded.

f2fs_unlink() can fail on that path: f2fs_cp_error() (-EIO),
f2fs_dquot_initialize(), a failing f2fs_find_entry(), or
f2fs_acquire_orphan_inode() running out of orphan inode slots (-ENOSPC).
When it does, the directory entry may stay behind, pointing at an inode
whose symlink body was never written, and nothing tells the caller that a
name was left over.

Observed on 7.2.4 with the f2fs fault injection points FAULT_PAGE_GET and
FAULT_ORPHAN set so that page_symlink() fails with -ENOMEM and
f2fs_acquire_orphan_inode() fails with -ENOSPC: symlink(2) failed with
-ENOMEM, the entry was still present after a remount, and readlink(2) on
it failed.

Keep the error of the operation that failed -- that is what the caller
asked about -- and log the failed rollback.  d_drop() runs for both
outcomes on purpose: d_instantiate_new() binds the inode to the dentry
before the rollback, which makes it a positive dentry, so even a
successful rollback leaves a dentry that no longer matches the directory.
d_drop() makes the next lookup look the entry up again.

Fixes: a6be014e1d28 ("f2fs: fix error path of ->symlink")
Cc: stable@vger.kernel.org
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/f2fs/namei.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 4f93e1e..451a0ed 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -717,7 +717,18 @@ err_out:
 		if (IS_DIRSYNC(dir))
 			f2fs_sync_fs(sbi->sb, 1);
 	} else {
-		f2fs_unlink(dir, dentry);
+		int unlink_err = f2fs_unlink(dir, dentry);
+
+		/*
+		 * The dentry is positive after d_instantiate_new().  Drop it so
+		 * the next lookup rechecks the directory entry after the
+		 * rollback attempt.
+		 */
+		if (unlink_err)
+			f2fs_warn(sbi,
+				  "%s: failed to roll back symlink (ino=%llx, err=%d)",
+				  __func__, inode->i_ino, unlink_err);
+		d_drop(dentry);
 	}
 
 	f2fs_balance_fs(sbi, true);


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
