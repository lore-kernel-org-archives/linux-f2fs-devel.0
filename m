Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8CC606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UJUx0fZ6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RD8Jgva+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JRBNeu/T;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blESaGi2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=lkYRXFerTZu5nKXtc4DIK1aUrLB1Pu8uDYxrL9TGEzo=; b=UJUx0fZ6QLe5DIz5ZsC/7feTvw
	ad+2mNeUhgNWjfIXCQGzY0WEj4cKmsY/7CaYysXd2x58MphGbPjIJm4/AJSAUXXX3NDLAS/xgH2Kj
	2SNSVdMo600jDX9V7+rHbyQIKY2Iq239W5tL9k/wrDmCHF9z/X4X6ON4kjFVEK0GnyOs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZCg-000000005l9-2OWG;
	Thu, 10 Dec 2026 08:08:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xbZCd-000000005kv-0Est
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=; b=RD8Jgva+VC4adqMnOr3eMQdCwU
 DIyO6skL+z8ti8KOrPAZtlMcYtdc6aO1mRHo80GYZ7jmpYhlxNoJH7KQSZXhyCnyyRMOJdjM/X0/e
 wFek7Tvx7LEAW8qSq5Mi32fqkBGa7u+/8/h7pGPFl+C6GT5SfGZqDBsFIU8rkF08rmL0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=; b=JRBNeu/TZZ2UgFspcbx+M/+1zP
 uAxXK/Mj4HDi8999c0xt4So786odmJgSRVFvVbRBSrkoxE+RX3IAgF7iSRSGLIZj+Uj4WeYMay51X
 7posfGFRgB8i4uA0qCZ8MhlRvepIXv6hCEdga4wTFOqow99hvtdgxSSeMkRBfwZ0+Hq4=;
Received: from mail-pj1-f67.google.com ([209.85.216.67])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbZCb-000000004LC-32Ri
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:34 +0000
Received: by mail-pj1-f67.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so404584a91.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 00:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796890108; x=1797494908; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=;
 b=blESaGi28zn/N5PGFpWHkmNJup/uux8WM8VL7YL7MCC5f4/Nmwo2qegtyvkssZY7pm
 sdp70k3p7ZQrQme6KoUpBC+xL0unerCkqmDatPjYGzsqSqz+znO0ouVq2fabJL0QWvaX
 Yu1IsN5No7PQ02dtRC65KtKRjtnCXXAyItl1ukJ6iQW1MOxFl5l/vSZCXhXT5EN4iO55
 +aJlrhJJpI6AnTOZWjE6Fu1fGReUCnxFgGg8U8wLrQm7qNJdemC5AGDD36SR+CxIxQ0I
 8DgGWcA9RljhYz/i7qwFv9Hf8fHh/gvct1Ak/Oy9ZVpGYoCRJfQ5YM0xpnBR5yjyk+aK
 rRDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796890108; x=1797494908;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=;
 b=mownzNHzaYtUImzsn7ThJ2tpb8vo4HAtK6t+c2Ug7uYE0RAdtu+2IWkKgpppPLe/5z
 FWS6NcFUdoR9tdacRSJiHSWkvDZ1Kdb6yxPiwTIx4DMZZJMPOXAVWnH3tW6j7XFSJ0YY
 ZbWEDeD3jbsJnOleSaYpF8TGSQwauZp1UKBB7vpYTXlnyRkovZchM8JBROcupMJcNsG4
 znZdec2HRMt7xT6OcCgFjkGoZqKmdzaTfNfIscl7MyPCqE9hVH2XoFl48+kQ/94ZBqB/
 oAr6eg4bP2liYgHdb28lds96Sr9gXTfK5Gc7BHLuiv3KFjEZjgMIjrdWDJnMMJGdLat9
 2m5g==
X-Gm-Message-State: AB4q+uFW2Y4TrOqtIHYtGUvrmM8BijSOmJi4pXVT8hrvnvp3crJ/QjRX
 9T2eAmHSMLgvmVEBG6alateRMYM3EYiJ2tbRUHxorLZr3+rL3M4oW9II5xMuqmJ9knXtQQ==
X-Gm-Gg: AZFdTZc9/3gyEDjFZHIXdkb6jripXOK13hLOeU+XOGbuHcJwxicQ3vRB0R3LeSmlBt4
 d1uF3cBKaprH3HiYPpoP9oGVF0mvty0wHNEM7NjrquwtR4uOVshK+/br+/flBACQ2GUlWdxMMR+
 YcLV3PofISmQ3uu/7wmgYGsiZ1kbolha2qAeaX8BZK7fD30Mr2y/T6oFfzIhtwTZqArwg8zXcU1
 q+nLvaxSPNG1C3AR9aQURXME1PRSvBd5/7M5IFHl1/PKiU/j4aCzGuo6SPvrIiXiP4b5UILtLYQ
 WtLIo1ZcLEbaw6u+jER+42xFWV2b7LkOPE3zvcTB0ZuvEV7Q2MEZsLJCAwLufrAf949Fi3uEaNM
 wqX57XzhV4rrMtM2jCvtDtk2XmYAK1567vdCrhusQqe8a9nHsPRd/C33K28vF0pqzJRsXVjcwIM
 WCJdvajMce/j7bxznq9DUelciskufamDsKpdK4NiJLXHCVu1jnlHz2NRrqthcdwc8s88L0/8vOX
 ErOAmilJKL9S8tNmMcih36At3QX/xAmuxSQpssvtQui3We11WZ4mhx9SBiQJcHY6vJwX20INswc
 XPEHjqYaeoRhwiHyd2GiMBSgaXNxhZ99phx2OZuHuQ==
X-Received: by 2002:a17:90b:33cc:b0:3b4:1d3e:3d5b with SMTP id
 98e67ed59e1d1-3b89d1eeffamr1475245a91.28.1796890107987; 
 Thu, 10 Dec 2026 00:08:27 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:08:27 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Thu, 10 Dec 2026 08:08:19 +0000
Message-Id: <20261210080820.538533-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080820.538533-1-yifeichu24@gmail.com>
References: <20261210080820.538533-1-yifeichu24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xbZCb-000000004LC-32Ri
Subject: [f2fs-dev] [PATCH 2/3] f2fs: don't hide a failed symlink rollback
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
